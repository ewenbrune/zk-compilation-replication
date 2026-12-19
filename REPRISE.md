# Réplique de « Zero-Knowledge Compilation » : reprendre le travail

Sauvegarde du 19 décembre 2026. Résultats complets : `replique/RESULTATS.md`.

## Contenu de l'archive

- `replique/` : notre outil, les 3 guests avec leurs binaires exacts (septembre `f16122dd`, février `0cef8773`, réserve partagée `5a9aeaab`), les scripts, les preuves et les mesures.
- `replique/scripts/historique/` : scripts ponctuels (compilation, mesure des 49 s, vérificateur 2.0.0).
- `verif200/` : vérificateur RISC Zero 2.0.0 (commit a84bb194). Failles connues : seulement pour relire les reçus des auteurs.
- `cosmic-turtle/` : dépôt des auteurs, commit 35ce353 (licence MIT).

## À retélécharger (non inclus)

- Compilateur C : https://github.com/risc0/toolchain/releases/download/2024.01.05/riscv32im-linux-x86_64.tar.xz, 304 Mo, sha256 `cc19497db5fd1ccd92fa3d315a33cacd4ba480f8d21b3c84dfb5493cfd68da0d`, dans `~/zk-chibicc/gcc`.
- CUDA 12.9.1 : `scripts/historique/cuda.py` avec `r_12.9.1.json` (empreintes incluses), dans `~/zk-chibicc/cuda`. Licence NVIDIA.
- Outils Rust : `rzup` avec cargo-risczero 3.2.0, r0vm 3.2.0 et Rust 1.97.0 ; bibliothèques figées par `Cargo.lock`.

## Restaurer, sous WSL

    mkdir -p ~/zk-chibicc && tar --zstd -xf zk-chibicc.tar.zst -C ~/zk-chibicc

Attention : cela écrase les fichiers de même nom. Les scripts attendent ce chemin.

## Reste à faire

1. Répéter 5 fois preuve et compression sur 5 ou 6 fichiers, et donner la médiane.
2. csmith : absent du dépôt des auteurs ; générer nos programmes ou l'exclure en l'expliquant.
3. Tester le comportement de l'assembleur (fichiers passés au préprocesseur, comparaison à gcc).
4. Comparer leurs sources aux originaux (`const` retiré ?).
5. Contacter les auteurs avant de publier : version de RISC Zero, failles, 5 reçus inutilisables, effectifs intervertis.
6. Étape 3 : lien avec le tag Git signé de `preuve-tests`, à discuter d'abord.

Rien n'a été commité ni poussé.
