//! Banc d'essai : prouver la compilation d'un fichier C, compresser la preuve, vérifier, lire un reçu.
use anyhow::{bail, ensure, Context, Result};
use risc0_binfmt::ProgramBinary;
use risc0_zkos_v1compat::V1COMPAT_ELF;
use risc0_zkvm::{
    compute_image_id, default_executor, default_prover, sha::Digestible, Digest, ExecutorEnv,
    InnerReceipt, ProverOpts, Receipt,
};
use sha2::{Digest as _, Sha256};
use std::{env, fs, time::Instant};

fn chemin_guest() -> String {
    env::var("GUEST").unwrap_or_else(|_| "guest/out/main".into())
}

fn binaire() -> Result<Vec<u8>> {
    Ok(ProgramBinary::new(&fs::read(chemin_guest())?, V1COMPAT_ELF).encode())
}

/// Empreinte du programme, calculée une fois par `outil image` : ce calcul coûte bien plus que la vérification.
fn empreinte() -> Result<Digest> {
    let texte = fs::read_to_string(chemin_guest() + ".id").context("lancer d'abord : outil image")?;
    Digest::try_from(hex::decode(texte.trim())?.as_slice()).map_err(|_| anyhow::anyhow!("empreinte illisible"))
}

fn lire(chemin: &str) -> Result<Receipt> {
    Ok(bincode::deserialize(&fs::read(chemin)?)?)
}

/// Le journal commence par l'empreinte de la source ; le reste est l'assembleur.
fn decrire(recu: &Receipt) -> Result<String> {
    let (genre, morceaux) = match &recu.inner {
        InnerReceipt::Composite(c) => ("brut", c.segments.len()),
        InnerReceipt::Succinct(_) => ("compresse", 1),
        _ => ("autre", 0),
    };
    let image = recu.claim()?.value()?.pre.digest();
    let journal = &recu.journal.bytes;
    ensure!(journal.len() >= 32, "journal trop court");
    Ok(format!(
        "genre={genre} morceaux={morceaux} image={image} source={} asm_octets={} asm={}",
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
            let debut = Instant::now();
            let binaire = binaire()?;
            let lecture = debut.elapsed().as_secs_f64();
            let id = compute_image_id(&binaire)?;
            println!("{id} lecture_s={lecture:.3} compute_image_id_s={:.2}", debut.elapsed().as_secs_f64() - lecture);
            fs::write(chemin_guest() + ".id", id.to_string())?;
        }
        ["lire", chemin, asm] => {
            let recu = lire(chemin)?;
            println!("{} octets={}", decrire(&recu)?, fs::metadata(chemin)?.len());
            fs::write(asm, &recu.journal.bytes[32..])?;
        }
        ["executer", source, po2, asm] => {
            let env = ExecutorEnv::builder()
                .segment_limit_po2(po2.parse()?)
                .write_slice(&fs::read(source)?)
                .build()?;
            let s = default_executor().execute(env, &binaire()?)?;
            let tailles: Vec<u32> = s.segments.iter().map(|m| m.po2).collect();
            let cycles: u64 = s.segments.iter().map(|m| m.cycles as u64).sum();
            println!("sortie={:?} cycles={cycles} po2={tailles:?}", s.exit_code);
            fs::write(asm, &s.journal.bytes[32..])?;
        }
        ["prouver", source, po2, sortie] => {
            let (binaire, id) = (binaire()?, empreinte()?);
            let env = ExecutorEnv::builder()
                .segment_limit_po2(po2.parse()?)
                .write_slice(&fs::read(source)?)
                .build()?;
            let debut = Instant::now();
            let info = default_prover().prove_with_opts(env, &binaire, &ProverOpts::composite())?;
            let temps = debut.elapsed().as_secs_f64();
            info.receipt.verify(id)?;
            fs::write(sortie, bincode::serialize(&info.receipt)?)?;
            println!("preuve_s={temps:.2} cycles={} utiles={} {}",
                info.stats.total_cycles, info.stats.user_cycles, decrire(&info.receipt)?);
        }
        ["compresser", brut, sortie] => {
            let recu = lire(brut)?;
            let debut = Instant::now();
            let court = default_prover().compress(&ProverOpts::succinct(), &recu)?;
            let temps = debut.elapsed().as_secs_f64();
            court.verify(empreinte()?)?;
            fs::write(sortie, bincode::serialize(&court)?)?;
            println!("compression_s={temps:.2} {}", decrire(&court)?);
        }
        // Le chronomètre n'entoure que `verify` : ni lecture du fichier, ni calcul de l'empreinte du programme.
        ["verifier", source, chemin, essais] => {
            let id = empreinte()?;
            let recu = lire(chemin)?;
            ensure!(recu.journal.bytes[..32] == Sha256::digest(fs::read(source)?)[..], "autre source");
            let mut temps = Vec::new();
            for _ in 0..essais.parse::<usize>()? {
                let debut = Instant::now();
                recu.verify(id)?;
                temps.push(debut.elapsed().as_secs_f64() * 1e3);
            }
            temps.sort_by(f64::total_cmp);
            println!("octets={} verif_ms: mediane={:.2} min={:.2} max={:.2} essais={}",
                fs::metadata(chemin)?.len(), temps[temps.len() / 2], temps[0], temps[temps.len() - 1], temps.len());
        }
        // Les quatre attaques de l'article, plus un témoin. Le journal falsifié garde un format valide.
        ["falsifier", source, alteree, autre, recu, autre_id] => {
            let (id, recu) = (empreinte()?, lire(recu)?);
            let autre_id = Digest::try_from(hex::decode(fs::read_to_string(autre_id)?.trim())?.as_slice())
                .map_err(|_| anyhow::anyhow!("empreinte illisible"))?;
            ensure!(id != autre_id, "les deux compilateurs sont identiques");
            let accepte = |recu: &Receipt, source: &str, id: Digest| -> Result<bool> {
                Ok(recu.journal.bytes[..32] == Sha256::digest(fs::read(source)?)[..] && recu.verify(id).is_ok())
            };
            let mut faux = recu.clone();
            faux.journal.bytes.extend_from_slice(b"  ret\n");
            println!("temoin={} compilateur={} source={} sortie={} rejeu={}",
                accepte(&recu, source, id)?, accepte(&recu, source, autre_id)?, accepte(&recu, alteree, id)?,
                accepte(&faux, source, id)?, accepte(&recu, autre, id)?);
        }
        _ => bail!("usage : outil image | lire RECU ASM | executer C PO2 ASM | prouver C PO2 RECU | compresser BRUT RECU | verifier C RECU ESSAIS | falsifier C ALTEREE AUTRE RECU ID"),
    }
    Ok(())
}
