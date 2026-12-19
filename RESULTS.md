# Replication report

**Verifiable provenance of software artifacts with zero-knowledge compilation: an independent replication**

## Abstract

Ron and Monperrus [1] run a C compiler (ChibiCC) inside a zero-knowledge virtual machine (RISC Zero), so that a proof binds an assembly file to its source and to the compiler that produced it. We replicate their evaluation on the 52 real-world programs (31 from libsodium, 21 from OpenSSL). We first verify the proofs they published, then rerun their protocol on different hardware. All 52 published proofs are valid, their outputs are reproduced byte for byte, and the tampering scenarios of the paper are rejected. The main claims therefore hold for these programs. We also report ten errors or limitations, the most important being that (i) the reported verification time is dominated by the hashing of the compiler, not by the proof, and (ii) the verifier accepts a substituted compiler. The 200 csmith programs could not be replicated. This report concerns the arXiv version of February 2026; the paper has since been revised (section 6).

## 1. Scope and research questions

The original evaluation covers 252 programs. We address the following questions on the 52 real-world ones:

- **RQ1 (published artifacts).** Are the published proofs valid, and do they contain the output of the claimed compiler?
- **RQ2 (performance).** Do proving time, proof size and verification time follow the reported trends when the protocol is rerun?
- **RQ3 (security).** Are the four tampering scenarios of the paper rejected?

**Excluded: csmith.** The 200 generated programs are not in the authors' repository, and the paper gives neither the csmith version nor the seeds. Generating other programs would be a new experiment, not a replication.

**Version replicated.** We replicate the arXiv version of February 2026 [1], the only one on arXiv in December 2026. The first author's thesis [2] lists the paper as under major revision at IEEE Transactions on Software Engineering, and summarizes a different evaluation: 200 csmith programs and 15 programs from GNU Coreutils, which are also linked and run. We have not seen the revised paper. Section 6 discusses the consequences.

## 2. Background

**Guest, image ID.** The *guest* is the program executed inside the virtual machine: here, the compiler. Its *image ID* is a hash of its initial memory. A verifier must know the expected image ID to know which compiler was run.

**Receipt, journal.** The *receipt* is the proof together with its public output, the *journal*. Here the journal contains the SHA-256 of the source, followed by the assembly.

**Segments.** RISC Zero cuts an execution into *segments* of bounded length and proves each one separately. A *composite* receipt is the list of these proofs, so its size and verification time grow with the execution. A *succinct* receipt merges them into a single proof. The published receipts are composite.

## 3. Method

### 3.1 Materials

| Item | Original study | This replication |
|---|---|---|
| Compiler (guest) | ChibiCC, adapted by the authors | RQ1: their February 2026 version (`1f718b3b`). RQ2, RQ3: their September 2026 version |
| RISC Zero | 3.0.0 stated, 2.0.0 found (finding 1) | RQ1: 2.0.0. RQ2, RQ3: 3.2.0 |
| Segment limit | 2^20 cycles | 2^19 cycles |
| Receipt type | composite | composite |
| CPU | Intel i9-10980XE | AMD Ryzen 9 8940HX |
| GPU | 2 × RTX 2080 Ti | RTX 5070 Laptop, 8 GB |
| System | | Ubuntu 24.04 under WSL2, CUDA 12.9.1 |

The authors' repository was taken at commit `35ce353`, [archived by Software Heritage](https://archive.softwareheritage.org/swh:1:rev:35ce3539e59d1e60cf034d0884f1efc239482653;origin=https://github.com/ASSERT-KTH/cosmic-turtle).

The September compiler is used for RQ2 and RQ3 because it fixes the handling of functions with more than six arguments (finding 3). The segment limit is halved for lack of GPU memory.

### 3.2 Procedure

**RQ1.** We built a verifier from the RISC Zero commit cited in the paper, `a84bb194` (`verif200/`). Each published receipt was verified against the image ID recorded in the receipts, then against a wrong image ID, another source and a modified journal. Separately, we re-executed the February compiler on the 52 sources and compared the assembly with the one in the receipts (`scripts/compare.py`).

**RQ2.** For each of the 33 libsodium and 23 OpenSSL files, we generated one proof on the GPU and verified it (`scripts/campaign.py`). Verification is timed on the `verify` call alone, as the median of 21 calls, excluding file reading and the computation of the image ID. Six files, chosen to span 1 to 64 segments, were proved again in five rounds to estimate variability.

**RQ3.** On each of our proofs, we replayed the four scenarios of the paper: different compiler (image ID), modified source, modified assembly, and proof of another file. The honest proof serves as a control.

## 4. Results

### 4.1 RQ1: published proofs

| Check | Result |
|---|---|
| Valid proofs, with the recorded image ID `fc606c6f…` | 52 of 52 |
| Wrong image ID, other source, or modified journal | all rejected |
| Assembly identical to that of the re-executed February compiler | 52 of 52 |
| Time of `verify` alone: min / median / max | 11 / 26 / 448 ms |

We could not establish that `fc606c6f…` is the image ID of the published ChibiCC sources. The image ID depends on the exact build: besides the Rust version, which is not stated, our builds show that the binary contains the paths of its source files and of the Cargo folder (section 6).

**Answer to RQ1.** The published proofs are valid, and they contain the output that the February compiler gives.

### 4.2 RQ2: performance

| | libsodium | OpenSSL |
|---|---|---|
| Programs proved | 31 of 33 | 21 of 23 |
| Failures, the same as the authors' | `chacha20_ref`, `scalarmult_ed25519_ref10` | `m_sigver`, `quic_trace` |
| Proving time, paper: min / median / max | 68 / 82 / 137 s | 60 / 81 / 105 s |
| Proving time, ours: min / median / max | 18 / 22 / 102 s | 18 / 22 / 44 s |
| Proof size, paper: min / median / max | 257 / 546 / 9,594 kB | 221 / 546 / 2,882 kB |
| Proof size, ours: min / median / max | 257 / 801 / 17,460 kB | 221 / 789 / 5,151 kB |

*Table 1. Proving time and proof size. The paper's values are recomputed from the authors' files.*

![Figure 4 of the paper, with the authors' measurements and ours](figures/figure4.svg)

*Figure 1. Figure 4 of the paper, redrawn with the authors' measurements (top) and ours (bottom). In column (c), the authors time the whole verification program and we time the proof alone. The complete Table I of the paper is redone in [figures/tables.md](figures/tables.md).*

On our 52 proofs, the number of segments *n* explains the measurements almost entirely (least squares, one proof per program):

| Quantity | Linear fit | R² |
|---|---|---|
| Proving time | 18.7 s + 1.31 s × *n* | 0.996 |
| Composite proof size | 273 kB × *n* − 15 kB | > 0.999 |
| Verification of the proof alone | 13.1 ms × *n* − 0.3 ms | > 0.999 |

*Table 2. Linear fits. One program, `codecs`, has 64 segments while all others have at most 19. Without it, the slopes change by less than 3 % and R² remains above 0.98.*

| File | Segments | Median | Min to max |
|---|---|---|---|
| cbc_enc | 1 | 20.3 s | 19.4 to 20.4 |
| crypto_auth | 2 | 22.4 s | 20.5 to 23.2 |
| stream_xsalsa20 | 4 | 24.5 s | 22.6 to 25.3 |
| crypto_box_easy | 8 | 30.2 s | 28.3 to 30.9 |
| ecx_s390x | 19 | 44.1 s | 42.3 to 44.9 |
| codecs | 64 | 103.5 s | 101.5 to 104.9 |

*Table 3. Variability of proving time, five rounds (`results/repeats.csv`).*

**Answer to RQ2.** The same programs succeed and fail, and proving is costly but feasible, as reported. Absolute times are not comparable, because hardware, RISC Zero version and segment size all differ. However, verification is not constant: the time needed for the proof grows with the program. The nearly constant time in the paper has another cause (finding 4).

### 4.3 RQ3: security

| Scenario | Outcome |
|---|---|
| Different compiler | 52 rejected of 52 |
| Modified source | 52 rejected of 52 |
| Modified assembly | 52 rejected of 52 |
| Proof of another file | 52 rejected of 52 |
| Honest proof (control) | 52 accepted of 52 |

*Table 4. Tampering scenarios of the paper, replayed on our proofs.*

**Answer to RQ3.** The four scenarios of the paper are rejected. A fifth one, which the paper does not test, is not: see finding 6.

## 5. Errors and limitations found in the original study

### 5.1 Affecting the interpretation of the results

1. **RISC Zero version.** The paper states 3.0.0. The commit it cites and the logs in the repository correspond to 2.0.0.
2. **Known vulnerability.** Version 2.0.0 is affected by CVE-2025-52484, public and fixed since June 2025, which lets a malicious prover forge proofs. The paper assumes that the proof system is sound. Nothing suggests that the published proofs are forged (section 4.1).
3. **Unusable assembly.** gcc rejects 5 of the 52 published assembly files (`box_curve25519xchacha20poly1305`, `codecs`, `crypto_box_easy`, `kdf_blake2b`, `ecp_nistputil`), because the compiler mishandled more than six arguments. The authors fixed this in September 2026. A proof shows that the compiler ran, not that the compiler is correct (see also [3]).
4. **Verification time.** The reported 48 to 51 s do not measure the proof. At each run, the verifier recomputes the image ID of the compiler, whose memory image is 202 MB (six copies of a 32 MiB arena). In our tool, this computation takes 17 s, against 11 to 832 ms for our proofs. With a modified source, the proof is never verified and yet the verifier takes as long (about 28 s for us, 50 s for the authors). The cause is demonstrated on our machine and very likely the same on theirs.
5. **"Succinct" proofs.** The published receipts are composite: they grow with the program, up to 120 MB according to the paper. The fixed cost of finding 4 hides the corresponding growth in verification time.
6. **Substituted compiler.** The verifier trusts the compiler present on disk. If it is replaced by another one, along with a proof made with it, the verifier accepts. We observed this with the authors' own February version. A TODO in their code hints at the issue, but the paper does not test it.

### 5.2 Affecting the reporting or the artifacts

7. **Output tampering test.** The paper describes a modified function name. In the repository, the 52 receipts have 6 bytes added without updating the lengths, so the 51 logged rejections come from the file format, not from the cryptographic binding. Redone in a valid format, the modification is indeed rejected (section 4.3).
8. **Swapped counts.** The introduction and the repository give 31 libsodium and 21 OpenSSL files. The abstract, Table I and section VII-D state the opposite.
9. **Development-mode receipts.** The 33 receipts in `processed-programs` and the one in `csmith-programs` were made in development mode and prove nothing. They do not appear to be used in the paper.
10. **Ignored headers.** The compiler does not read `#include`. Undefined constants become external variables (`lea NULL(%rip), %rax`), so the assembly is not necessarily usable as is. The paper does not mention this.

## 6. Threats to validity

**Internal validity.** The campaign produced a single proof per program; only six were repeated. All measurements come from one laptop, where temperature can affect times. The linear fits are descriptive and rest on single measurements.

**External validity.** Our conclusions cover 52 of the 252 programs of the paper. The Coreutils and Tigress experiments present in the repository were not redone.

**Revised evaluation.** In the summary given by the thesis [2], the 52 files we replicate no longer appear in the evaluation. Findings 3 and 8, which concern these files, may therefore no longer apply to the revised paper. Findings 4 and 5 seem to: the thesis still reports a median verification of about 50 s, and receipts that grow up to 114 MB. Finding 6 applies to the public code of September 2026, whose verifier still reads the compiler from disk.

**Construct validity.** RQ2 and RQ3 use the September compiler and a smaller segment limit, which gives about twice as many segments and larger proofs than in the paper. We did not test the behavior of the assembly, except for one function with eight arguments. The keyword `const` is absent from all 56 sources: they were probably modified, which we did not check. The authors state that they remove it in their Coreutils experiments because their ChibiCC does not support it.

**Reproducibility of the image ID.** On our machine, rebuilding our guests from source gives the same binaries, byte for byte (`scripts/build_guest.sh`). The binaries however contain the paths of the C files and of the Cargo folder, so the same sources are expected to give another image ID on another machine. The exact binaries are therefore included in this repository.

**Status.** This report has not been reviewed by the authors, who have not been contacted yet.

## 7. Related work

We started from the references of the paper, then followed the works that cite it and those that cite its closest neighbors (December 2026). We found no other replication, and no other work that runs a complete C or Rust compiler in a zero-knowledge virtual machine to prove provenance. This search relied mostly on abstracts and on one citation index, so it may have missed some. The figures below are those reported by the cited authors.

**Other ways to link a binary to its source.** Reproducible builds let anyone rebuild and compare, but many packages lack the information needed to do so [4]. Attested builds run the compiler in a hardware enclave: Hugenroth et al. [5] build projects as large as LLVM Clang, with 42 s of start-up and 14 % more build time, and Kettle [6] follows the same approach. They are far more practical than the approach replicated here, but require trust in the hardware manufacturer.

**Trust in the compiler.** Thompson [7] showed that a compiler can hide a backdoor absent from its source. A proof of compilation identifies the compiler, but does not show that it is sound; diverse double-compiling [8] addresses that separate question. Malka et al. [9] carry out a similar attack through `strip`, an ordinary build tool. Here the proof stops at the assembly: the assembler, the linker and such tools remain outside it.

**Trust in the virtual machine.** Arguzz [10] found soundness and completeness bugs in several zero-knowledge virtual machines, which gives context to finding 2. Tan et al. [3] show that a compiler bug can lead to a valid proof of the wrong program, on two machines other than RISC Zero. Finding 3 is a similar case, in which the faulty compiler is the proved program itself.

## 8. Conclusion

The central claim is confirmed on the 52 real-world programs: the proofs bind source, compiler and assembly, and the tampering scenarios of the paper are rejected. Two points need attention before relying on the reported figures or on the verifier. Verification time must be separated from the computation of the image ID, and the verifier must know the expected compiler instead of reading it from disk. Both are addressed in the [companion repository](https://github.com/ewenbrune/zk-compilation-improvements).

## References

[1] Ron and Monperrus, "Verifiable Provenance of Software Artifacts with Zero-Knowledge Compilation", [arXiv:2602.11887v1](https://arxiv.org/abs/2602.11887), 2026. Code: [ASSERT-KTH/cosmic-turtle](https://github.com/ASSERT-KTH/cosmic-turtle).

[2] Ron, "Verifiable Software Diversity", doctoral thesis, KTH, [PDF](https://kth.diva-portal.org/smash/get/diva2:2101983/FULLTEXT01.pdf), 2026.

[3] Tan, Chaliasos and Donaldson, "Proving the Wrong Program: Miscompilations as a Threat to zkVM Guarantees", [arXiv:2611.04701](https://arxiv.org/abs/2611.04701), 2026.

[4] Solarin, Kalu, Davis and Amusuo, "Reproducibility is Not Enough: Artifact Verifiability in Decentralized-Build Package Ecosystems", [arXiv:2608.18180](https://arxiv.org/abs/2608.18180), 2026.

[5] Hugenroth, Lins, Mayrhofer and Beresford, "Attestable Builds: Compiling Verifiable Binaries on Untrusted Systems using Trusted Execution Environments", CCS 2025, [arXiv:2505.02521](https://arxiv.org/abs/2505.02521).

[6] Asad and Arko, "Kettle: Attested builds for verifiable software provenance", [arXiv:2605.08363](https://arxiv.org/abs/2605.08363), 2026.

[7] Thompson, "Reflections on Trusting Trust", Communications of the ACM, [doi:10.1145/358198.358210](https://doi.org/10.1145/358198.358210), 1984.

[8] Wheeler, "Countering Trusting Trust through Diverse Double-Compiling", ACSAC 2005, [doi:10.1109/CSAC.2005.17](https://doi.org/10.1109/csac.2005.17).

[9] Malka, Sharma, Monperrus, Zacchiroli and Zimmermann, "Trusting-Trust Attack against an Entire Linux Distribution through Binary Manipulation", [arXiv:2607.24888](https://arxiv.org/abs/2607.24888), 2026.

[10] Hochrainer, Wüstholz and Christakis, "Arguzz: Testing zkVMs for Soundness and Completeness Bugs", [arXiv:2509.10819](https://arxiv.org/abs/2509.10819), 2025.
