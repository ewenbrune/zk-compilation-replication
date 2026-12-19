//! Vérifie un reçu publié, puis le falsifie de quatre façons. Usage : verif ID SOURCE AUTRE_SOURCE RECU [RECU_FALSIFIE]
use anyhow::{ensure, Result};
use risc0_zkvm::{sha::Digest, Receipt};
use sha2::{Digest as _, Sha256};
use std::{env, fs, time::Instant};
fn main() -> Result<()> {
    let a: Vec<String> = env::args().skip(1).collect();
    let id: [u8; 32] = hex::decode(&a[0])?.try_into().unwrap();
    let id = Digest::from(id);
    let mut faux_id: [u8; 32] = id.into();
    faux_id[0] ^= 1;
    let recu: Receipt = bincode::deserialize(&fs::read(&a[3])?)?;
    let ok = |r: &Receipt, s: &str, id: Digest| -> Result<bool> {
        Ok(r.journal.bytes[..32] == Sha256::digest(fs::read(s)?)[..] && r.verify(id).is_ok())
    };
    let mut t = vec![];
    for _ in 0..21 { let d = Instant::now(); recu.verify(id)?; t.push(d.elapsed().as_secs_f64() * 1e3); }
    t.sort_by(f64::total_cmp);
    ensure!(ok(&recu, &a[1], id)?, "source");
    let mut faux = recu.clone();
    let n = faux.journal.bytes.len();
    faux.journal.bytes[n - 2] ^= 1;
    println!("valide=true verif_ms={:.1} compilateur={} rejeu={} sortie={}", t[10],
        ok(&recu, &a[1], Digest::from(faux_id))?, ok(&recu, &a[2], id)?, ok(&faux, &a[1], id)?);
    Ok(())
}
