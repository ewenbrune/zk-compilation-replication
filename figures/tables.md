Table I redone. The paper swaps the counts: it states 31 OpenSSL and 21 libsodium files. The two verification times do not measure the same thing: the paper's includes computing the compiler's image ID.

| Measure | Source | libsodium (31) min | libsodium (31) median | libsodium (31) max | OpenSSL (21) min | OpenSSL (21) median | OpenSSL (21) max |
| --- | --- | --- | --- | --- | --- | --- | --- |
| C file size (KB) | Paper and replication | 0.19 | 1.21 | 19.91 | 0.43 | 1.85 | 8.57 |
| Proof size (MB) | Paper | 0.25 | 0.52 | 9.15 | 0.21 | 0.52 | 2.75 |
| Proof size (MB) | Replication | 0.25 | 0.76 | 16.65 | 0.21 | 0.75 | 4.91 |
| Proving time (s) | Paper | 68.25 | 82.28 | 137.21 | 59.71 | 80.55 | 104.83 |
| Proving time (s) | Replication | 18.15 | 22.32 | 102.22 | 18.15 | 22.39 | 44.03 |
| Ordinary compilation (s) | Paper | 0.0008 | 0.0018 | 0.0125 | 0.0012 | 0.0018 | 0.0047 |
| Verification, whole program (s) | Paper | 48.17 | 48.81 | 51.43 | 48.12 | 48.64 | 50.64 |
| Verification, proof only (s) | Replication | 0.012 | 0.038 | 0.832 | 0.011 | 0.038 | 0.252 |

The Paper rows are recomputed from the files published by the authors. They match the printed table to the last digit, except the maximum libsodium verification time (51.43 s in the files, 51.34 printed) and the median ordinary compilation times (0.0018 and 0.0018 s, against 0.0023 and 0.0021 printed).

The paper's tampering tests, redone on our proofs.

| Test | libsodium | OpenSSL |
| --- | --- | --- |
| Different compiler | 31 rejected of 31 | 21 rejected of 21 |
| Modified source | 31 rejected of 31 | 21 rejected of 21 |
| Modified assembly | 31 rejected of 31 | 21 rejected of 21 |
| Proof of another file | 31 rejected of 31 | 21 rejected of 21 |
| Honest proof (control) | 31 accepted of 31 | 21 accepted of 21 |
