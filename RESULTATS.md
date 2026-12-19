# Résultats de la réplication

Article : Ron et Monperrus, « Verifiable Provenance of Software Artifacts with Zero-Knowledge Compilation », [arXiv 2602.11887v1](https://arxiv.org/abs/2602.11887). Code des auteurs : commit `35ce353`, [archivé par Software Heritage](https://archive.softwareheritage.org/swh:1:rev:35ce3539e59d1e60cf034d0884f1efc239482653;origin=https://github.com/ASSERT-KTH/cosmic-turtle).

**En bref.** Les résultats principaux tiennent : les 52 preuves publiées sont valides, leur contenu est retrouvé à l'identique et les falsifications sont rejetées. Nous relevons aussi des erreurs et des limites que l'article ne mentionne pas.

## 1. Vérification indépendante des preuves publiées

Vérificateur compilé depuis RISC Zero 2.0.0, commit `a84bb194` (`verif200/`).

| Contrôle | Résultat |
|---|---|
| Preuves valides, avec l'empreinte de compilateur `fc606c6f…` inscrite dans les reçus | 52 sur 52 |
| Autre empreinte, autre source ou journal modifié | tous refusés |
| Assembleur retrouvé en réexécutant leur compilateur de février (commit `1f718b3b`) | 52 identiques sur 52 |
| Temps de `verify` seul : min, médiane, max | 11 ms, 26 ms, 448 ms |

Non établi : que `fc606c6f…` est l'empreinte de leur ChibiCC. Il faudrait leur version exacte de Rust, qui n'est pas indiquée.

## 2. Réplication du protocole

Compilateur des auteurs de septembre 2026 (qui gère plus de 6 arguments), RISC Zero 3.2.0, preuves brutes comme dans l'article, RTX 5070 Laptop (8 Go), morceaux de 2^19 cycles au plus.

| | libsodium | OpenSSL |
|---|---|---|
| Programmes prouvés | 31 sur 33 | 21 sur 23 |
| Échecs, les mêmes que chez les auteurs | `chacha20_ref`, `scalarmult_ed25519_ref10` | `m_sigver`, `quic_trace` |
| Preuve, article : min / médiane / max | 68 / 82 / 137 s | 60 / 81 / 105 s |
| Preuve, nous : min / médiane / max | 18 / 22 / 102 s | 18 / 22 / 44 s |
| Taille, article | 257 / 546 / 9 594 ko | 221 / 546 / 2 882 ko |
| Taille, nous | 257 / 801 / 17 460 ko | 221 / 789 / 5 151 ko |

![Figure 4 refaite avec les mesures des auteurs et les nôtres](figures/figure4.svg)

Figure 4 et tableau I de l'article refaits : `figures/`, par `scripts/figures.py`. La vérification n'y a pas le même sens : programme entier chez les auteurs, preuve seule chez nous (voir partie 4, point 4).

Falsifications de l'article (compilateur, source, sortie, rejeu) : 52 refus sur 52 pour chacune ; le témoin honnête est accepté 52 fois sur 52.

Temps de preuve répétés, 5 tours (`sorties/repetitions.csv`) :

| Fichier | Morceaux | Médiane | Min à max |
|---|---|---|---|
| cbc_enc | 1 | 20,3 s | 19,4 à 20,4 |
| crypto_auth | 2 | 22,4 s | 20,5 à 23,2 |
| stream_xsalsa20 | 4 | 24,5 s | 22,6 à 25,3 |
| crypto_box_easy | 8 | 30,2 s | 28,3 à 30,9 |
| ecx_s390x | 19 | 44,1 s | 42,3 à 44,9 |
| codecs | 64 | 103,5 s | 101,5 à 104,9 |

Les temps ne se comparent pas directement à ceux de l'article : matériel, version de RISC Zero et taille des morceaux diffèrent.

## 3. Pourquoi csmith n'est pas répliqué

Les 200 programmes générés par csmith ne sont pas dans le dépôt des auteurs, et l'article ne donne ni la version de csmith ni les graines. Cette partie ne peut donc pas être refaite avec les mêmes entrées. En générer d'autres serait une nouvelle expérience, pas une réplication. Elle représente 200 des 252 programmes de l'article : nos conclusions ne portent que sur les 52 autres.

## 4. Erreurs et limites relevées

1. **Version de RISC Zero.** L'article indique 3.0.0. Le commit qu'il cite et les journaux du dépôt correspondent à la 2.0.0.
2. **Faille critique connue.** La 2.0.0 est touchée par CVE-2025-52484, publique et corrigée depuis juin 2025 : un prouveur malveillant peut fabriquer de fausses preuves. L'article suppose la solidité du système de preuve. Rien n'indique que les preuves publiées soient fausses (voir partie 1).
3. **Assembleurs inutilisables.** gcc refuse 5 des 52 assembleurs publiés (`box_curve25519xchacha20poly1305`, `codecs`, `crypto_box_easy`, `kdf_blake2b`, `ecp_nistputil`) : le compilateur gérait mal plus de 6 arguments. Corrigé par les auteurs en septembre 2026. La preuve montre que le compilateur a tourné, pas qu'il est correct.
4. **Temps de vérification.** Les 48 à 51 s publiées ne mesurent pas la preuve. Le vérificateur recalcule à chaque lancement l'empreinte du compilateur, dont l'image mémoire fait 202 Mo (six copies d'une réserve de 32 Mo). Chez nous, ce calcul prend 17 s, contre 11 à 832 ms pour nos preuves. Même avec une source falsifiée, où la preuve n'est jamais vérifiée, la durée est la même (environ 28 s chez nous, 50 s chez eux). Cause démontrée sur notre machine, très probable sur la leur.
5. **« Preuve succincte ».** Les reçus publiés sont bruts (composites) et grossissent avec le programme, jusqu'à 120 Mo selon l'article. Le coût fixe masque la croissance du temps de vérification.
6. **Compilateur remplacé.** Le vérificateur fait confiance au compilateur présent sur le disque. Si on y met leur version de février, avec une preuve faite avec elle, il l'accepte. L'article ne teste pas ce cas ; un TODO du code l'évoque.
7. **Falsification de la sortie.** L'article dit avoir changé un nom de fonction. Dans le dépôt, les 52 reçus ont 6 octets ajoutés, sans correction des longueurs : les 51 refus journalisés viennent du format, pas du lien cryptographique. Refaite dans un format valide, la falsification est bien refusée.
8. **Effectifs intervertis.** L'introduction et le dépôt donnent 31 libsodium et 21 OpenSSL ; le résumé, le tableau I et la partie VII-D disent l'inverse.
9. **Reçus factices.** Les 33 reçus de `processed-programs` et celui de `csmith-programs` viennent du mode développement et ne prouvent rien. Ils ne semblent pas utilisés dans l'article.
10. **En-têtes ignorés.** Le compilateur ne lit pas les `#include` : les constantes non définies deviennent des variables externes (`lea NULL(%rip), %rax`). L'assembleur n'est donc pas forcément utilisable tel quel. L'article n'en parle pas.

## 5. Limites de notre réplication

- Nos preuves utilisent le compilateur de septembre, pas celui de février.
- Morceaux de 2^19 cycles au lieu de 2^20, faute de mémoire sur la carte : environ deux fois plus de morceaux, et des preuves plus grosses.
- Campagne complète : une seule preuve par fichier ; seuls six fichiers ont été répétés.
- Le comportement de l'assembleur n'a pas été testé, sauf sur une fonction à 8 arguments.
- Groth16 est désactivé (inutile ici).
- Le mot `const` est absent des 56 sources : elles ont sans doute été modifiées, ce que nous n'avons pas vérifié. Les auteurs disent le retirer pour leurs essais Coreutils, car leur ChibiCC ne le gère pas.
- Le dépôt des auteurs contient aussi des essais sur Coreutils et Tigress, que nous n'avons pas refaits.
- Les auteurs n'ont pas encore été contactés.
