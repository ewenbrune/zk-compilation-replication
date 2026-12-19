# Réplique de « Zero-Knowledge Compilation » : résultats (19 décembre 2026)

Tout est dans WSL, `~/zk-chibicc/` : `cosmic-turtle` (commit 35ce353), `gcc`, `replique`. Rien n'est commité ni poussé.

## Étape 1 : réplique

- Guest compilé hors ligne sous RISC Zero 3.2.0. Adaptations : versions crates.io, sans CUDA ni cbindgen, option `passes=lower-atomic`.
- Les 31 reçus libsodium publiés se lisent. Avec le compilateur de février (commit 1f718b3b), l'assembleur est identique octet pour octet pour 31 sur 31 (exécution sans preuve). Avec celui de septembre : 5 sur 31, car l'ordre des arguments a changé.
- Quatre fichiers prouvés et vérifiés, avec le compilateur de septembre.

## Étape 2 : brut et compressé

Processeur Ryzen 9 8940HX, morceaux de 2^19 cycles au plus. Deux passages par fichier (un seul pour le dernier). Vérification : médiane de 21 essais, dernier passage.

| Fichier (taille C) | Morceaux | Cycles utiles | Preuve | Compression | Taille brute | Taille compressée | Vérif. brute | Vérif. compressée |
|---|---|---|---|---|---|---|---|---|
| core_hsalsa20 (396 o) | 1 | 0,24 M | 44 à 57 s | 5,6 à 8,2 s | 271 ko | 226 ko | 14,1 ms | 11,6 ms |
| crypto_auth (733 o) | 2 | 0,70 M | 73 à 103 s | 18 à 27 s | 542 ko | 229 ko | 27,4 ms | 11,6 ms |
| stream_xsalsa20 (1 645 o) | 4 | 1,53 M | 135 à 154 s | 51 à 52 s | 1 073 ko | 236 ko | 53,5 ms | 11,6 ms |
| box_curve25519xsalsa20poly1305 (4 434 o) | 8 | 3,31 M | 394 s | 104 s | 2 162 ko | 252 ko | 104,4 ms | 10,9 ms |

La taille compressée augmente un peu car le reçu contient l'assembleur.

## Constats

- `compute_image_id` : 16 s, contre 11 à 104 ms pour `verify`. `__arena_buffer` (32 Mo, `static` dans `chibicc.h:309`) est copié dans 6 fichiers C, d'où 202 Mo de mémoire nulle à hacher. Explication probable des 49 s de l'article, non vérifiée sur leur machine. Une exécution sans preuve coûte aussi 15 s, pour la même raison sans doute.
- gcc refuse l'assembleur de 4 reçus publiés (main_0, main_3, main_9, main_21) : le compilateur de février gérait mal plus de 6 arguments (registre vide : `pop `, `mov , -136(%rbp)`). Corrigé en septembre. La preuve dit que le compilateur a bien tourné, pas qu'il est correct.

## Écarts avec l'article et limites

- Processeur au lieu de CUDA ; morceaux de 2^19 au lieu de 2^20 (mémoire), donc environ deux fois plus de morceaux et de taille brute que chez eux.
- Autre version de RISC Zero et de Rust : l'empreinte du programme diffère (f16122dd contre fc606c6f). Nous ne vérifions donc pas cryptographiquement leurs reçus, nous comparons leur contenu.
- Temps de preuve variables d'un passage à l'autre (jusqu'à 40 %) ; un ou deux passages seulement. Le premier passage de box_curve a été coupé par la veille et jeté.
- Pas mesuré : reçus au-delà de 8 morceaux, OpenSSL, csmith, essais de falsification.
- Prouvé : la production d'assembleur seulement. Pas le préprocesseur, l'assemblage ni l'édition de liens.
- Dans `sorties/mesures.txt`, `total_s` n'est pas fiable pour les lignes du 18 décembre.

## Suite

Étape 3 (tag Git signé de preuve-tests) : à discuter avec l'utilisateur avant de commencer.

# Campagne complète sur CUDA (19 décembre 2026)

Protocole de l'article, 33 sources libsodium du dépôt (l'article en annonce 21), compilateur corrigé de septembre, RTX 5070 Laptop 8 Go, morceaux de 2^19 au plus. Une preuve par fichier, vérification : médiane de 21 essais. Détail par fichier : `replique/sorties/campagne_cuda/resultats.csv`, résumé : `replique/scripts/bilan.py`.

| | Eux, brut (31 reçus du dépôt) | Nous, brut | Nous, compressé |
|---|---|---|---|
| Preuve : min / médiane / max | 68,3 / 82,3 / 137,2 s | 18,2 / 22,3 / 102,2 s | + 1,7 / 3,8 / 72,4 s |
| Taille : min / médiane / max | 257 / 546 / 9 594 ko | 257 / 801 / 17 460 ko | 225 / 232 / 536 ko |
| Vérification : min / médiane / max | 48,2 / 48,8 / 51,4 s (tout compris) | 12,5 / 38,0 / 832 ms | 11,0 / 11,1 / 11,8 ms |

- Temps de preuve : environ 19 s fixes + 1,3 s par morceau. Les 19 s sont surtout l'empreinte du programme (16 à 17 s à part).
- Compression : environ 1,1 s par morceau.
- Nos vérifications ne comptent pas l'empreinte du programme ; celles des auteurs l'incluent sans doute.
- 31 réussites sur 33. `scalarmult_ed25519_ref10` et `chacha20_ref` échouent comme chez eux : ChibiCC refuse leur syntaxe (vu pour chacha20_ref : « expected ',' », macro non développée), et le guest s'arrête sans reçu valide.
- gcc assemble les 31 sorties (27 sur 31 avec la version de février). Une fonction à 8 arguments donne le même résultat que gcc.
- Falsifications (compilateur, source, sortie, rejeu) : 31 rejets sur 31 pour chacune, en brut et en compressé ; le témoin est accepté 31 fois sur 31.
- Leur essai « sortie » ajoute des octets sans corriger les longueurs : le rejet vient du fichier décalé (« parameters digest »), pas du journal. Le nôtre modifie le journal dans un format valide.
- 2^20 cycles par morceau : 86 s contre 22 s en 2^19 pour crypto_secretbox, car la carte manque de mémoire (7,9 Go utilisés).
- Compilation CUDA : CUDA 12.9.1 dans `~/zk-chibicc/cuda` ; `circom-witnesscalc` remplacé par une coquille (Groth16 désactivé, il exigeait protoc). Script : `replique/scripts/batir_cuda.sh`.
- Non refait : csmith (200 programmes) et OpenSSL (31).

# Campagne OpenSSL sur CUDA (19 décembre 2026)

Même protocole, 23 sources OpenSSL du dépôt. Détail : `replique/sorties/campagne_cuda_openssl/resultats.csv`.

| | Eux, brut (21 reçus) | Nous, brut | Nous, compressé |
|---|---|---|---|
| Preuve : min / médiane / max | 59,7 / 80,6 / 104,8 s | 18,2 / 22,4 / 44,0 s | + 1,7 / 3,8 / 23,5 s |
| Taille : min / médiane / max | 221 / 546 / 2 882 ko | 221 / 789 / 5 151 ko | 223 / 231 / 300 ko |
| Vérification : min / médiane / max | 48,1 / 48,6 / 50,6 s (tout compris) | 11,2 / 38,2 / 252 ms | 11,1 / 11,4 / 11,7 ms |

- 21 réussites sur 23 ; `m_sigver` et `quic_trace` échouent, comme chez eux.
- Assembleur identique aux reçus publiés avec la version de février : 21 sur 21. Avec celle de septembre : 8 sur 21.
- gcc assemble les 21 sorties corrigées ; un reçu publié est refusé (main_6, `ecp_nistputil.c`, plus de 6 arguments).
- Falsifications : 21 rejets sur 21 pour chacune des quatre, en brut et en compressé ; témoin accepté 21 fois sur 21.
- Très petit fichier (`cbc_enc`) : la preuve compressée est légèrement plus grosse (223 ko contre 221).
- Effectifs : le dépôt a 31 reçus libsodium et 21 OpenSSL ; notre relevé de l'article donne l'inverse (21 et 31), alors que les temps correspondent bien à chaque bibliothèque. Sans doute deux nombres intervertis.

Total des deux bibliothèques : 52 programmes sur 56 ; 5 des 52 reçus publiés contiennent un assembleur que gcc refuse.

# Version archivée du dépôt des auteurs

- Commit utilisé : https://archive.softwareheritage.org/swh:1:rev:35ce3539e59d1e60cf034d0884f1efc239482653;origin=https://github.com/ASSERT-KTH/cosmic-turtle
- Dépôt entier : https://archive.softwareheritage.org/swh:1:snp:736fd3ed03941fd4ad0d265e49a3e0580a8c8e24;origin=https://github.com/ASSERT-KTH/cosmic-turtle

# Relecture de l'article et cause des 49 s (19 décembre 2026)

## Cause du temps de vérification

Leur vérificateur (code inchangé, sauf 3 lignes de journalisation retirées ; profil `dev` optimisé), temps complet, 3 essais :

| Guest | crypto_auth (2 morceaux) | codecs (64 ou 63 morceaux) | Source altérée (arrêt avant `verify`, 1 essai) |
|---|---|---|---|
| Septembre, 6 réserves de 32 Mo | 27,5 à 29,0 s | 29,9 à 30,3 s | 28,1 s |
| Réserve partagée, 1 fois 32 Mo | 5,3 s | 5,0 à 7,0 s | 5,3 s |

- `compute_image_id` seul (profil `release`) : 16,8 s, puis 3,1 s.
- Même profil que dans leurs journaux : environ 50 s, même quand la source est altérée. Cause démontrée sur notre machine, très probable sur la leur.
- Preuve de crypto_auth sur la carte (3 essais) : 24,0 s, puis 7,6 s. Codecs : 111 s contre 102 s lors de la campagne, un seul essai : gain non visible, variations d'un passage à l'autre.
- Assembleur identique pour les 52 fichiers avec la réserve partagée (`replique/guest_partage`).

## Article contre dépôt

- Effectifs : 31 libsodium et 21 OpenSSL dans l'introduction et le dépôt ; l'inverse dans le résumé, le tableau I et la section VII-D.
- « Succinct » : annoncé plusieurs fois, mais les reçus publiés sont composites et vont jusqu'à 120 Mo (114,41 Mio). Le coût fixe masque la croissance de la vérification.
- Falsification de sortie : « nom de fonction changé » dans l'article ; 6 octets ajoutés dans les 52 reçus du dépôt, 51 journaux montrent un rejet dû au format (« parameters digest »).
- Pas de section sur les limites ; rien sur les `#include` ignorés, les fonctions à plus de 6 arguments, ni un test de l'assembleur.
- `const` absent des 56 sources : sans doute retiré, à comparer aux originaux.
- Leurs reçus (RISC Zero 3.0.0) sont refusés par notre version 3.2.0 (« invalid receipt format ») : à vérifier avec leur version.

# Vérification de leurs 52 preuves (19 décembre 2026)

- Version réelle : RISC Zero **2.0.0** (commit a84bb194 cité par l'article, et journaux du dépôt), pas 3.0.0 comme écrit dans l'article.
- Vérificateur 2.0.0 compilé depuis ce commit, isolé dans `~/zk-chibicc/verif200` (parties inutiles remplacées par des coquilles vides : preuve, CUDA). Ne pas s'en servir pour autre chose : failles connues.
- **52 reçus sur 52 valides**, avec l'empreinte `fc606c6f…` inscrite dans les reçus. Falsifications (compilateur, rejeu, journal modifié) : toutes rejetées. Détail : `replique/sorties/leurs_recus_v200.txt`.
- Temps de `verify` seul : min 11,3 ms, médiane 26,1 ms, max 448 ms (`codecs`, 9,6 Mo), contre environ 49 s publiées. La vérification brute grandit donc bien avec la taille.
- Non établi : que `fc606c6f…` est bien l'empreinte de leur ChibiCC. Indice fort : leur compilateur de février redonne le même assembleur pour les 52 fichiers.

## Failles de la version 2.0.0

- CVE-2025-52484 (GHSA-g3qg-6746-3mg9), critique, publiée le 18 juin 2025, corrigée en 2.1.0 : un prouveur malveillant peut tromper le circuit.
- CVE-2025-54873 (division), moyenne, corrigée en 2.2.0.
- GHSA-2hwm-f3w3-mqh4, critique, publiée le 15 décembre 2026 : fausses preuves possibles de 2.0.0 à 3.1.0, corrigée en 3.2.0 (notre version).
- Les versions 2.0.x sont retirées de crates.io. L'article suppose la solidité du système de preuve, mais la version utilisée avait déjà une faille publique à sa parution (février 2026).

## Reçus factices et csmith

- Les 33 reçus de `processed-programs` et celui de `csmith-programs` viennent du mode développement (`RISC0_DEV_MODE=true`, variante « fake ») : ils ne prouvent rien. Ce sont des essais sur des fichiers libsodium, pas les programmes csmith.
- Les 200 programmes csmith et leurs reçus ne sont pas dans le dépôt : cette partie n'est pas réplicable avec les mêmes entrées. (Correction : nous avions écrit que le dépôt en publiait 33 reçus.)

# Leur TODO appliqué : empreinte fixée à la compilation (19 décembre 2026)

`verifieur_constante/` est leur vérificateur, où `build.rs` calcule l'empreinte une fois et en fait une constante. Les auteurs prévoyaient ce changement pour la sécurité (TODO dans `host` et `verifier`), sans parler du temps. Temps complet du programme, 5 essais sauf mention ; mesures : `sorties/todo/mesures.txt`.

| Preuve | Avant (médiane) | Après (médiane) | Gain |
|---|---|---|---|
| crypto_auth, brute (2 morceaux) | 32,0 s | 0,058 s | environ 550 fois |
| codecs, brute (64 morceaux) | 33,7 s | 1,80 s | environ 19 fois |
| crypto_auth, compressée | 31,7 s (1 essai) | 0,026 s | environ 1 200 fois |
| codecs, compressée | 31,8 s (1 essai) | 0,028 s | environ 1 100 fois |

Une fois le coût fixe retiré, la taille de la preuve brute redevient visible (0,06 s contre 1,8 s), et la compression l'efface (0,03 s dans les deux cas).

## Remplacement du compilateur

`guest_piege/` : compilateur piégé de démonstration, qui fait toujours réussir `crypto_auth_verify`. Source intacte, preuve valide.

| Cas | Avant | Après |
|---|---|---|
| Tout est honnête | accepté | accepté |
| Source altérée | refusé | refusé |
| Compilateur remplacé sur le disque du vérificateur, avec une preuve faite avec lui | **accepté, assembleur piégé écrit** | refusé |
| Preuve du compilateur piégé, disque intact | refusé | refusé |

Limite : la confiance se déplace vers le binaire du vérificateur et vers le compilateur présent quand on le construit. L'empreinte attendue doit être publiée par un canal sûr.

Chronologie à respecter dans un article : la cause du temps de vérification a été trouvée par la mesure, avant d'appliquer ce TODO.
