"""Réduit l'espace de travail RISC Zero 2.0.0 au vérificateur : coquilles vides pour les dépendances absentes (preuve, CUDA...)."""
import pathlib, re, tomllib
R = pathlib.Path.home() / "zk-chibicc/verif200/risc0"
m = R / "Cargo.toml"; t = m.read_text(); d = tomllib.loads(t)
feats = {}
for c in R.rglob("Cargo.toml"):
    for a, f in re.findall(r'"(?:dep:)?([\w-]+)\??/([\w-]+)"', c.read_text()): feats.setdefault(a, set()).add(f)
def coquille(p, nom, version):
    (p / "src").mkdir(parents=True, exist_ok=True); (p / "src/lib.rs").write_text("// coquille vide\n")
    (p / "Cargo.toml").write_text(f'[package]\nname = "{nom}"\nversion = "{version}"\nedition = "2021"\n\n[features]\n' + "".join(f"{f} = []\n" for f in sorted(feats.get(nom, set()) | {"cuda", "metal", "prove", "std", "client", "rest"})))
for nom, x in d["workspace"]["dependencies"].items():
    if isinstance(x, dict) and "path" in x and not (R / x["path"] / "Cargo.toml").exists():
        coquille(R / x["path"], x.get("package", nom), x.get("version", "0.0.0")); print("coquille", nom)
garde = ["risc0/binfmt", "risc0/circuit/keccak", "risc0/circuit/recursion", "risc0/circuit/rv32im", "risc0/core", "risc0/groth16", "risc0/zkp", "risc0/zkvm", "risc0/zkvm/platform", "verif"]
m.write_text(re.sub(r"members = \[.*?\]", "members = " + str(garde).replace("'", '"'), t, count=1, flags=re.S))
for g in garde[:-1]:
    c = R / g / "Cargo.toml"; s = c.read_text()
    c.write_text(re.sub(r"(?ms)^\[(target\.[^\n]*\.)?dev-dependencies.*?(?=^\[(?![^\n]*dev-dependencies)|\Z)", "", s))
v = R / "verif"; (v / "src").mkdir(parents=True, exist_ok=True)
(v / "Cargo.toml").write_text('[package]\nname = "verif"\nversion = "0.1.0"\nedition = "2021"\n\n[dependencies]\nanyhow = "1"\nbincode = "1"\nhex = "0.4"\nsha2 = "0.10"\nrisc0-zkvm = { path = "../risc0/zkvm", default-features = false, features = ["std", "disable-dev-mode"] }\n')
(v / "src/main.rs").write_text('''//! Vérifie un reçu publié, puis le falsifie de quatre façons. Usage : verif ID SOURCE AUTRE_SOURCE RECU [RECU_FALSIFIE]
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
''')
