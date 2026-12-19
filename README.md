# Réplication de « Verifiable Provenance of Software Artifacts with Zero-Knowledge Compilation »

Réplication indépendante de l'article de Ron et Monperrus ([arXiv 2602.11887](https://arxiv.org/abs/2602.11887)), avec RISC Zero 3.2.0, plus une mesure de ce qu'apporte la compression des preuves. Travail en cours, non relu par les auteurs.

- [RESULTATS.md](RESULTATS.md) : mesures, écarts avec l'article, limites.
- [REPRISE.md](REPRISE.md) : restaurer l'environnement, reste à faire.

| Dossier | Contenu |
|---|---|
| `outil/` | Prouver, compresser, vérifier et falsifier |
| `guest/`, `guest_ancien/`, `guest_partage/` | ChibiCC de septembre, de février, et avec réserve mémoire partagée |
| `guest_piege/` | Compilateur **piégé**, pour démontrer l’attaque : ne pas utiliser |
| `verifieur_auteurs/`, `verifieur_constante/` | Vérificateur des auteurs, avant et après leur TODO |
| `platform/` | Couche entre le C et RISC Zero |
| `scripts/` | Campagnes, comparaison, bilan |
| `sorties/` | Mesures et assembleurs (preuves dans l'archive à part) |
| `verif200/` | Vérificateur RISC Zero 2.0.0, **version vulnérable** : seulement pour relire les reçus des auteurs |

`guest*/`, `platform/` et `verifieur_auteurs/` viennent de [cosmic-turtle](https://archive.softwareheritage.org/swh:1:rev:35ce3539e59d1e60cf034d0884f1efc239482653;origin=https://github.com/ASSERT-KTH/cosmic-turtle) (licence MIT, voir [LICENSE-cosmic-turtle](LICENSE-cosmic-turtle)), parfois modifiés.
