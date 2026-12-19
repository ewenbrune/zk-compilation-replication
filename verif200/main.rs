//! Verifies a published receipt, then tampers with it. Usage: verif ID SOURCE OTHER_SOURCE RECEIPT
use anyhow::{ensure, Result};
use risc0_zkvm::{sha::Digest, Receipt};
use sha2::{Digest as _, Sha256};
use std::{env, fs, time::Instant};
fn main() -> Result<()> {
    let a: Vec<String> = env::args().skip(1).collect();
    let id: [u8; 32] = hex::decode(&a[0])?.try_into().unwrap();
    let id = Digest::from(id);
    let mut forged_id: [u8; 32] = id.into();
    forged_id[0] ^= 1;
    let receipt: Receipt = bincode::deserialize(&fs::read(&a[3])?)?;
    let ok = |r: &Receipt, s: &str, id: Digest| -> Result<bool> {
        Ok(r.journal.bytes[..32] == Sha256::digest(fs::read(s)?)[..] && r.verify(id).is_ok())
    };
    let mut t = vec![];
    for _ in 0..21 { let d = Instant::now(); receipt.verify(id)?; t.push(d.elapsed().as_secs_f64() * 1e3); }
    t.sort_by(f64::total_cmp);
    ensure!(ok(&receipt, &a[1], id)?, "source");
    let mut forged = receipt.clone();
    let n = forged.journal.bytes.len();
    forged.journal.bytes[n - 2] ^= 1;
    println!("valid=true verify_ms={:.1} compiler={} replay={} output={}", t[10],
        ok(&receipt, &a[1], Digest::from(forged_id))?, ok(&receipt, &a[2], id)?, ok(&forged, &a[1], id)?);
    Ok(())
}
