//! Test bench: prove the compilation of a C file, compress the proof, verify it, read a receipt.
use anyhow::{bail, ensure, Context, Result};
use risc0_binfmt::ProgramBinary;
use risc0_zkos_v1compat::V1COMPAT_ELF;
use risc0_zkvm::{
    compute_image_id, default_executor, default_prover, sha::Digestible, Digest, ExecutorEnv,
    InnerReceipt, ProverOpts, Receipt,
};
use sha2::{Digest as _, Sha256};
use std::{env, fs, time::Instant};

fn guest_path() -> String {
    env::var("GUEST").unwrap_or_else(|_| "guest/out/main".into())
}

fn guest_image() -> Result<Vec<u8>> {
    Ok(ProgramBinary::new(&fs::read(guest_path())?, V1COMPAT_ELF).encode())
}

/// Image ID of the program, computed once by `tool image`: this costs far more than verification.
fn image_id() -> Result<Digest> {
    let text = fs::read_to_string(guest_path() + ".id").context("run first: tool image")?;
    Digest::try_from(hex::decode(text.trim())?.as_slice()).map_err(|_| anyhow::anyhow!("unreadable image ID"))
}

fn read(path: &str) -> Result<Receipt> {
    Ok(bincode::deserialize(&fs::read(path)?)?)
}

/// The journal starts with the digest of the source; the rest is the assembly.
fn describe(receipt: &Receipt) -> Result<String> {
    let (kind, segments) = match &receipt.inner {
        InnerReceipt::Composite(c) => ("composite", c.segments.len()),
        InnerReceipt::Succinct(_) => ("succinct", 1),
        _ => ("other", 0),
    };
    let image = receipt.claim()?.value()?.pre.digest();
    let journal = &receipt.journal.bytes;
    ensure!(journal.len() >= 32, "journal too short");
    Ok(format!(
        "kind={kind} segments={segments} image={image} source={} asm_bytes={} asm={}",
        hex::encode(&journal[..32]),
        journal.len() - 32,
        hex::encode(Sha256::digest(&journal[32..])),
    ))
}

fn main() -> Result<()> {
    let args: Vec<String> = env::args().skip(1).collect();
    let args: Vec<&str> = args.iter().map(String::as_str).collect();
    match args[..] {
        ["image"] => {
            let start = Instant::now();
            let guest_image = guest_image()?;
            let read_time = start.elapsed().as_secs_f64();
            let id = compute_image_id(&guest_image)?;
            println!("{id} read_s={read_time:.3} compute_image_id_s={:.2}", start.elapsed().as_secs_f64() - read_time);
            fs::write(guest_path() + ".id", id.to_string())?;
        }
        ["read", path, asm] => {
            let receipt = read(path)?;
            println!("{} bytes={}", describe(&receipt)?, fs::metadata(path)?.len());
            fs::write(asm, &receipt.journal.bytes[32..])?;
        }
        ["execute", source, po2, asm] => {
            let env = ExecutorEnv::builder()
                .segment_limit_po2(po2.parse()?)
                .write_slice(&fs::read(source)?)
                .build()?;
            let s = default_executor().execute(env, &guest_image()?)?;
            let sizes: Vec<u32> = s.segments.iter().map(|m| m.po2).collect();
            let cycles: u64 = s.segments.iter().map(|m| m.cycles as u64).sum();
            println!("output={:?} cycles={cycles} po2={sizes:?}", s.exit_code);
            fs::write(asm, &s.journal.bytes[32..])?;
        }
        ["prove", source, po2, output] => {
            let (guest_image, id) = (guest_image()?, image_id()?);
            let env = ExecutorEnv::builder()
                .segment_limit_po2(po2.parse()?)
                .write_slice(&fs::read(source)?)
                .build()?;
            let start = Instant::now();
            let info = default_prover().prove_with_opts(env, &guest_image, &ProverOpts::composite())?;
            let times = start.elapsed().as_secs_f64();
            info.receipt.verify(id)?;
            fs::write(output, bincode::serialize(&info.receipt)?)?;
            println!("proving_s={times:.2} cycles={} user_cycles={} {}",
                info.stats.total_cycles, info.stats.user_cycles, describe(&info.receipt)?);
        }
        ["compress", composite, output] => {
            let receipt = read(composite)?;
            let start = Instant::now();
            let succinct = default_prover().compress(&ProverOpts::succinct(), &receipt)?;
            let times = start.elapsed().as_secs_f64();
            succinct.verify(image_id()?)?;
            fs::write(output, bincode::serialize(&succinct)?)?;
            println!("compression_s={times:.2} {}", describe(&succinct)?);
        }
        // Only `verify` is timed: neither reading the file nor computing the image ID of the program.
        ["verify", source, path, runs] => {
            let id = image_id()?;
            let receipt = read(path)?;
            ensure!(receipt.journal.bytes[..32] == Sha256::digest(fs::read(source)?)[..], "different source");
            let mut times = Vec::new();
            for _ in 0..runs.parse::<usize>()? {
                let start = Instant::now();
                receipt.verify(id)?;
                times.push(start.elapsed().as_secs_f64() * 1e3);
            }
            times.sort_by(f64::total_cmp);
            println!("bytes={} verify_ms: median={:.2} min={:.2} max={:.2} runs={}",
                fs::metadata(path)?.len(), times[times.len() / 2], times[0], times[times.len() - 1], times.len());
        }
        // The paper's four attacks, plus a control. The forged journal keeps a valid format.
        ["tamper", source, tampered, other, receipt, other_id] => {
            let (id, receipt) = (image_id()?, read(receipt)?);
            let other_id = Digest::try_from(hex::decode(fs::read_to_string(other_id)?.trim())?.as_slice())
                .map_err(|_| anyhow::anyhow!("unreadable image ID"))?;
            ensure!(id != other_id, "the two compilers are identical");
            let accepts = |receipt: &Receipt, source: &str, id: Digest| -> Result<bool> {
                Ok(receipt.journal.bytes[..32] == Sha256::digest(fs::read(source)?)[..] && receipt.verify(id).is_ok())
            };
            let mut forged = receipt.clone();
            forged.journal.bytes.extend_from_slice(b"  ret\n");
            println!("control={} compiler={} source={} output={} replay={}",
                accepts(&receipt, source, id)?, accepts(&receipt, source, other_id)?, accepts(&receipt, tampered, id)?,
                accepts(&forged, source, id)?, accepts(&receipt, other, id)?);
        }
        _ => bail!("usage: tool image | read RECEIPT ASM | execute C PO2 ASM | prove C PO2 RECEIPT | compress COMPOSITE RECEIPT | verify C RECEIPT RUNS | tamper C TAMPERED OTHER RECEIPT ID"),
    }
    Ok(())
}
