# zk-compilation-replication

Independent replication of "Verifiable Provenance of Software Artifacts with Zero-Knowledge Compilation" ([arXiv 2602.11887](https://arxiv.org/abs/2602.11887)): verification of the published proofs, then a rerun of the protocol. Work in progress, not reviewed by the authors.

**Read [RESULTS.md](RESULTS.md)**: results, errors found, limitations. The proposed improvements are kept separately, in [zk-compilation-improvements](https://github.com/ewenbrune/zk-compilation-improvements).

| Folder | Content |
|---|---|
| `guest/`, `guest_february/` | The authors' ChibiCC, from September and February 2026, with the exact binaries |
| `authors_verifier/` | The authors' verifier, without its tracing setup |
| `verif200/` | RISC Zero 2.0.0 verifier, **vulnerable version**: only for reading the published proofs |
| `tool/` | Our tool: execute, prove, verify, tamper |
| `platform/` | Layer between C and RISC Zero |
| `scripts/` | Campaigns and comparisons; `history/` keeps the one-off scripts as they were run, in French and with the old file names |
| `figures/` | The paper's Figure 4 and tables, redone (SVG, PDF, PNG, Markdown, LaTeX) |
| `results/` | Measurements and assembly, without the proofs, which are too large for Git |

The `results.csv` files also have columns about compression (`compression_s`, `succinct_*`): they come from the same runs and are not used in the replication.

## Environment

- Linux x86-64, `rzup` with cargo-risczero 3.2.0, r0vm 3.2.0 and Rust 1.97.0; libraries pinned by `Cargo.lock`.
- [cosmic-turtle](https://github.com/ASSERT-KTH/cosmic-turtle), commit `35ce353`, next to this repository (or the `COSMIC` variable).
- The scripts find our tool through the `TOOL` variable (path of the compiled binary).
- To recompile the guests: [RISC Zero C compiler](https://github.com/risc0/toolchain/releases/download/2024.01.05/riscv32im-linux-x86_64.tar.xz), sha256 `cc19497db5fd1ccd92fa3d315a33cacd4ba480f8d21b3c84dfb5493cfd68da0d`.
  Then run `scripts/build_guest.sh GUEST_FOLDER`, with `RISCV_GCC` set to its `riscv32-unknown-elf-gcc` and `TOOL` to our tool. On another machine, expect another image ID: the binary contains the path of the Cargo folder.
- For the NVIDIA GPU: CUDA 12.9.1 and `scripts/build_cuda.sh`.

`guest*/`, `platform/` and `authors_verifier/` come from cosmic-turtle, MIT license ([LICENSE-cosmic-turtle](LICENSE-cosmic-turtle)).
