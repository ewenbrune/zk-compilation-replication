#!/bin/bash
# Builds the tool with proving on an NVIDIA GPU.
. ~/.cargo/env
# Z contains cuda/; this repository is next to it.
R=$(cd "$(dirname "$0")/.." && pwd); Z=${Z:-$(dirname "$R")}; [ -e $Z/cuda/lib64 ] || ln -s lib $Z/cuda/lib64
export PATH=$PATH:~/.risc0/bin:$Z/cuda/bin:/usr/lib/wsl/lib CARGO_TARGET_DIR=~/.cache/zk-chibicc-cuda
export CUDA_PATH=$Z/cuda CUDA_ROOT=$Z/cuda CUDA_LIBRARY_PATH=$Z/cuda
export LIBRARY_PATH=/usr/lib/wsl/lib:$Z/cuda/lib/stubs LD_LIBRARY_PATH=/usr/lib/wsl/lib
cd "$R" && cargo build --offline --release -p tool --features cuda -j 8
