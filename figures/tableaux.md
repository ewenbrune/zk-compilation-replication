Tableau I refait. L'article intervertit les effectifs : il annonce 31 fichiers OpenSSL et 21 libsodium. Les deux vérifications ne mesurent pas la même chose : celle de l'article comprend le calcul de l'empreinte du compilateur.

| Mesure | Source | libsodium (31) min | libsodium (31) médiane | libsodium (31) max | OpenSSL (21) min | OpenSSL (21) médiane | OpenSSL (21) max |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Taille du fichier C (Ko) | Article et réplication | 0,19 | 1,21 | 19,91 | 0,43 | 1,85 | 8,57 |
| Taille de la preuve (Mo) | Article | 0,25 | 0,52 | 9,15 | 0,21 | 0,52 | 2,75 |
| Taille de la preuve (Mo) | Réplication | 0,25 | 0,76 | 16,65 | 0,21 | 0,75 | 4,91 |
| Temps de preuve (s) | Article | 68,25 | 82,28 | 137,21 | 59,71 | 80,55 | 104,83 |
| Temps de preuve (s) | Réplication | 18,15 | 22,32 | 102,22 | 18,15 | 22,39 | 44,03 |
| Compilation ordinaire (s) | Article | 0,0008 | 0,0018 | 0,0125 | 0,0012 | 0,0018 | 0,0047 |
| Vérification, programme entier (s) | Article | 48,17 | 48,81 | 51,43 | 48,12 | 48,64 | 50,64 |
| Vérification, preuve seule (s) | Réplication | 0,012 | 0,038 | 0,832 | 0,011 | 0,038 | 0,252 |

Les lignes « Article » sont recalculées depuis les fichiers publiés par les auteurs. Elles redonnent le tableau imprimé au dernier chiffre près, sauf la vérification maximale de libsodium (51,43 s dans les fichiers, 51,34 imprimé) et les médianes de compilation ordinaire (0,0018 et 0,0018 s, contre 0,0023 et 0,0021 imprimées).

Falsifications de l'article, refaites sur nos preuves.

| Essai | libsodium | OpenSSL |
| --- | --- | --- |
| Autre compilateur | 31 refus sur 31 | 21 refus sur 21 |
| Source modifiée | 31 refus sur 31 | 21 refus sur 21 |
| Assembleur modifié | 31 refus sur 31 | 21 refus sur 21 |
| Preuve d'un autre fichier | 31 refus sur 31 | 21 refus sur 21 |
| Preuve honnête (témoin) | 31 acceptées sur 31 | 21 acceptées sur 21 |
