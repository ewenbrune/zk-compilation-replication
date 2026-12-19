# zk-compilation-replication

Réplication indépendante de « Verifiable Provenance of Software Artifacts with Zero-Knowledge Compilation » ([arXiv 2602.11887](https://arxiv.org/abs/2602.11887)) : vérification des preuves publiées, puis reprise du protocole. Travail en cours, non relu par les auteurs.

**Lire [RESULTATS.md](RESULTATS.md)** : résultats, erreurs relevées, limites. Les améliorations proposées sont à part, dans [zk-compilation-improvements](https://github.com/ewenbrune/zk-compilation-improvements).

| Dossier | Contenu |
|---|---|
| `guest/`, `guest_ancien/` | ChibiCC des auteurs, de septembre et de février 2026, avec les binaires exacts |
| `verifieur_auteurs/` | Vérificateur des auteurs, sans ses 3 lignes de journalisation |
| `verif200/` | Vérificateur RISC Zero 2.0.0, **version vulnérable** : seulement pour relire les preuves publiées |
| `outil/` | Notre outil : exécuter, prouver, vérifier, falsifier |
| `platform/` | Couche entre le C et RISC Zero |
| `scripts/` | Campagnes et comparaisons ; `historique/` garde les scripts ponctuels tels quels |
| `figures/` | Figure 4 et tableaux de l'article refaits (SVG, PDF, PNG, Markdown, LaTeX) |
| `sorties/` | Mesures et assembleurs, sans les preuves, trop lourdes pour Git |

Les fichiers `resultats.csv` contiennent aussi des colonnes sur la compression (`compression_s`, `court_*`) : elles viennent des mêmes passages et ne servent pas à la réplication.

## Environnement

- Linux x86-64, `rzup` avec cargo-risczero 3.2.0, r0vm 3.2.0 et Rust 1.97.0 ; bibliothèques figées par `Cargo.lock`.
- [cosmic-turtle](https://github.com/ASSERT-KTH/cosmic-turtle), commit `35ce353`, à côté de ce dépôt (ou variable `COSMIC`).
- Pour recompiler les guests : [compilateur C de RISC Zero](https://github.com/risc0/toolchain/releases/download/2024.01.05/riscv32im-linux-x86_64.tar.xz), sha256 `cc19497db5fd1ccd92fa3d315a33cacd4ba480f8d21b3c84dfb5493cfd68da0d`.
- Pour la carte NVIDIA : CUDA 12.9.1 et `scripts/batir_cuda.sh`.

`guest*/`, `platform/` et `verifieur_auteurs/` viennent de cosmic-turtle, licence MIT ([LICENSE-cosmic-turtle](LICENSE-cosmic-turtle)).
