. ~/.cargo/env; cd ~/zk-chibicc/verif200/risc0; export RUSTUP_TOOLCHAIN=stable
git checkout -q -- Cargo.toml risc0/binfmt risc0/zkp risc0/core risc0/groth16 risc0/zkvm risc0/circuit/rv32im risc0/circuit/recursion risc0/circuit/keccak
for d in risc0/sys risc0/bigint2 risc0/build risc0/build_kernel risc0/r0vm risc0/zkos risc0/circuit/keccak-sys risc0/circuit/recursion-sys risc0/circuit/rv32im-sys bonsai rzup tools; do rm -r ./$d; done
python3 /mnt/c/Users/ewenb/AppData/Local/Temp/claude/s/156908477709/scratchpad/stub.py | wc -l
cp Cargo.lock.origine Cargo.lock
cargo update -w --offline 2>&1 | tail -6 || true
cargo update -w 2>&1 | tail -6
python3 - <<'P'
import re,pathlib,urllib.request
from concurrent.futures import ThreadPoolExecutor
c={p.name for p in pathlib.Path.home().glob(".cargo/registry/cache/*/*.crate")}
l=[x for x in re.findall(r'name = "(.+?)"\nversion = "(.+?)"\nsource',open("Cargo.lock").read()) if f"{x[0]}-{x[1]}.crate" not in c]
def f(x):
    r=urllib.request.Request(f"https://static.crates.io/crates/{x[0]}/{x[0]}-{x[1]}.crate",method="HEAD",headers={"User-Agent":"cli"}); return int(urllib.request.urlopen(r,timeout=30).headers["Content-Length"])
with ThreadPoolExecutor(8) as e: s=list(e.map(f,l))
print(len(l),"manquantes au plus",round(sum(s)/1e6,2),"Mo", sorted(zip(s,l))[-4:])
P
