set -e
B=~/zk-chibicc; S=$B/cosmic-turtle; R=$B/replique; mkdir -p $R/guest/out/platform $R/guest/out/obj $R/platform/src $R/outil/src
cp $S/guest/*.c $S/guest/*.h $S/guest/*.ld $R/guest/
cp $S/platform/platform.h $R/guest/out/platform/
cp $S/platform/src/lib.rs $R/platform/src/
cat > $R/Cargo.toml <<'T'
[workspace]
resolver = "2"
members = ["platform", "outil"]

[profile.dev]
opt-level = 3
T
cat > $R/platform/Cargo.toml <<'T'
[package]
name = "zkvm-platform"
version = "0.1.0"
edition = "2021"

[lib]
crate-type = ["staticlib"]

[dependencies]
risc0-binfmt = { version = "=3.0.6", default-features = false }
risc0-zkp = { version = "=3.0.6", default-features = false }
risc0-zkvm-platform = { version = "=2.2.3", features = ["rust-runtime", "export-syscalls"] }
T
cat > $R/outil/Cargo.toml <<'T'
[package]
name = "outil"
version = "0.1.0"
edition = "2021"

[dependencies]
anyhow = "1"
bincode = "1"
hex = "0.4"
sha2 = "0.10"
serde = "1"
risc0-binfmt = { version = "=3.0.6", default-features = false }
risc0-zkos-v1compat = "=2.2.3"
risc0-zkvm = { version = "=3.2.0", default-features = false, features = ["client", "disable-dev-mode"] }
T
echo 'fn main(){}' > $R/outil/src/main.rs
cp /mnt/c/Users/ewenb/Documents/preuve-tests/Cargo.lock $R/Cargo.lock
