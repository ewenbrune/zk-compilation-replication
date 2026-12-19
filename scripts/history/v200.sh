. ~/.cargo/env; cd ~/zk-chibicc; [ -d verif300 ] && mv verif300 verif200; cd verif200; rm -f Cargo.lock
if [ ! -d risc0 ]; then mkdir risc0; cd risc0; git init -q; git remote add origin https://github.com/risc0/risc0
git config core.sparseCheckoutCone true; git sparse-checkout set risc0/zkvm risc0/binfmt risc0/zkp risc0/core risc0/groth16 risc0/circuit/rv32im risc0/circuit/recursion risc0/circuit/keccak
GIT_LFS_SKIP_SMUDGE=1 git fetch -q --depth 1 --filter=blob:none origin a84bb1944392eccd13358e550c529eb8a1efc3b9 && GIT_LFS_SKIP_SMUDGE=1 git checkout -q FETCH_HEAD; cd ..; fi
git -C risc0 rev-parse HEAD; du -sh risc0 risc0/.git
grep -n "path = " risc0/risc0/zkvm/Cargo.toml risc0/risc0/groth16/Cargo.toml | head; sed -n '/^\[features\]/,/^$/p' risc0/risc0/zkvm/Cargo.toml | head -60
sed -i 's#^risc0-zkvm = .*#risc0-zkvm = { path = "risc0/risc0/zkvm", default-features = false, features = ["std"] }#' Cargo.toml
cargo generate-lockfile 2>&1 | tail -12
