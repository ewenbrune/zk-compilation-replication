. ~/.cargo/env; cd ~/zk-chibicc/cosmic-turtle
echo "== journaux en mode dev, par dossier"; grep -rl "RISC0_DEV_MODE=true" --include=*.out --include=*.log . | cut -d/ -f2 | sort | uniq -c
echo "== prove, par dossier"; for d in processed-programs libsodium-processed-programs openssl-processed-programs; do echo "$d : $(grep -lE "cargo run -p c-guest-host" $d/*.make.out | wc -l) journaux, $(ls $d/*.receipt.bin | wc -l) recus"; done
ls -l processed-programs/*.receipt.bin | awk '{print $5}' | sort -n | sed -n '1p;$p'
for r in processed-programs/main_11.receipt.bin $(ls processed-programs/*.receipt.bin | tail -1); do ~/.cache/zk-chibicc/release/outil lire $r /dev/null 2>&1 | cut -c1-200; done
python3 - <<'P'
import pathlib,struct,collections
for d in ("processed-programs","libsodium-processed-programs","openssl-processed-programs"):
    print(d,"variante du recu (0=composite 1=succinct 2=groth16 3=fake) :",collections.Counter(struct.unpack("<I",p.read_bytes()[:4])[0] for p in pathlib.Path(d).glob("*.receipt.bin")))
P
head -3 processed-programs/measurements.csv; wc -l processed-programs/measurements.csv; ls csmith-programs | wc -l; grep -rn "csmith\|processed-programs" README.md | head
cd ~/zk-chibicc/verif300
for v in 2.0.0 2.0.1 2.0.2; do sed -i "s/risc0-zkvm = { version = \"=[0-9.]*\"/risc0-zkvm = { version = \"=$v\"/" Cargo.toml; echo "--- $v"; cargo generate-lockfile 2>&1 | grep -E "error|yanked"; [ -f Cargo.lock ] && break; done
grep -A1 'name = "risc0' Cargo.lock | grep -v "^--" | paste - -
python3 - <<'P'
import re,pathlib,urllib.request
from concurrent.futures import ThreadPoolExecutor
c={p.name for p in pathlib.Path.home().glob(".cargo/registry/cache/*/*.crate")}
l=[(a,b) for a,b in re.findall(r'name = "(.+?)"\nversion = "(.+?)"\nsource',open("Cargo.lock").read()) if f"{a}-{b}.crate" not in c]
def t(x):
    r=urllib.request.Request(f"https://static.crates.io/crates/{x[0]}/{x[0]}-{x[1]}.crate",method="HEAD",headers={"User-Agent":"cli"}); return int(urllib.request.urlopen(r,timeout=30).headers["Content-Length"])
with ThreadPoolExecutor(8) as e: s=list(e.map(t,l))
print(len(l),"manquantes",round(sum(s)/1e6,2),"Mo"); print([(round(a/1e3),b) for a,b in sorted(zip(s,l),reverse=True)[:12]])
P
