#!/bin/bash
# Builds a guest (the compiler that is proved) and computes its image ID.
# Usage: RISCV_GCC=/path/to/riscv32-unknown-elf-gcc TOOL=/path/to/tool scripts/build_guest.sh GUEST_FOLDER
set -eo pipefail
G=$(cd "$1" && pwd); R=$(cd "$(dirname "$0")/.." && pwd); T=riscv32im-risc0-zkvm-elf
export CARGO_TARGET_DIR=${PLATFORM_DIR:-$R/target/platform}
# The C code embeds the path of its source files (__FILE__), so this path is part of the image ID.
# These are the folder names under which the published binaries were built.
case $(basename "$G") in
  guest_february) N=guest_ancien;; guest_shared) N=guest_partage;;
  guest_entropy) N=guest_alea;; guest_trojan) N=guest_piege;; *) N=$(basename "$G");;
esac
# 1. The layer between C and RISC Zero: a static library for the zkVM target.
export RUSTFLAGS="-C passes=lower-atomic -C panic=abort"   # the target has no atomic instructions
(cd "$R" && cargo +risc0 rustc -p zkvm-platform --target $T --lib --crate-type staticlib --release)
# 2. The compiler's C files, then the link with the memory layout expected by RISC Zero.
mkdir -p "$G/out/obj"; rm -f "$G"/out/obj/*.o
for f in "$G"/*.c; do
  "$RISCV_GCC" -nostartfiles -w -c "$f" -o "$G/out/obj/$(basename "$f" .c).o" -I"$G" -D DEFINE_ZKVM -fmacro-prefix-map="$G=$N"
done
"$RISCV_GCC" -nostartfiles "$G"/out/obj/*.o -o "$G/out/main" -L"$CARGO_TARGET_DIR/$T/release" -lzkvm_platform -T "$G/$T.ld"
# 3. The image ID, written to out/main.id.
GUEST="$G/out/main" "$TOOL" image
