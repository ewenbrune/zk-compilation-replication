"""Refait la figure 4 et le tableau I de l'article, avec les mesures publiées par les auteurs et les nôtres. Sans dépendance."""
import csv, os, pathlib, statistics as st
R = pathlib.Path(__file__).resolve().parents[1]; S = pathlib.Path(os.environ.get("COSMIC", R.parent / "cosmic-turtle"))
F = R / "figures"; F.mkdir(exist_ok=True)
BIB = {"libsodium": ("#257de0", "campagne_cuda"), "OpenSSL": ("#f47230", "campagne_cuda_openssl")}
ENCRE, GRIS, GRILLE = "#191919", "#666666", "#e7e7e7"; Ko, Mo = 1024, 1024 ** 2

def lire(p): return list(csv.DictReader(open(p, newline="")))
def auteurs(b):
    return [dict(c=int(l["c_file_size_bytes"]) / Ko, recu=int(l["receipt_size_bytes"]) / Mo, preuve=float(l["compile_time_seconds"]), verif=float(l["verify_time_seconds"]))
            for l in lire(S / f"{b.lower()}-processed-programs/measurements.csv")]
def nous(b):
    return [dict(c=int(l["octets_c"]) / Ko, recu=int(l["brut_o"]) / Mo, preuve=float(l["preuve_s"]), verif=float(l["verif_brut_ms"]), **{k: l[k] for k in ("temoin", "compilateur", "source", "sortie", "rejeu")})
            for l in lire(R / "sorties" / BIB[b][1] / "resultats.csv") if l["preuve_s"]]
D = {"Article": {b: auteurs(b) for b in BIB}, "Réplication": {b: nous(b) for b in BIB}}
for b in BIB: assert sorted(x["c"] for x in D["Article"][b]) == sorted(x["c"] for x in D["Réplication"][b]), "les programmes diffèrent"

# --- Figure 4 : trois nuages de points, une ligne par source de mesures, mêmes axes qu'à l'origine.
def nb(v): return f"{v:g}".replace(".", ",")
def marque(b, x, y):
    c = BIB[b][0]; a = f'fill="{c}" fill-opacity="0.8" stroke="#fff" stroke-width="1"'
    return f'<rect x="{x-4:.1f}" y="{y-4:.1f}" width="8" height="8" {a}/>' if b == "libsodium" else f'<path d="M{x:.1f} {y-5:.1f}l5 9h-10z" {a}/>'
def panneau(x0, y0, l, h, d, kx, ky, gx, gy, tx, ty, titre):
    o = [f'<text x="{x0}" y="{y0-12}" font-size="13" font-weight="600" fill="{ENCRE}">{titre}</text>']
    px = lambda v: x0 + l * v / gx[-1]; py = lambda v: y0 + h - h * v / gy[-1]
    for v in gx: o.append(f'<path d="M{px(v):.1f} {y0}v{h}" stroke="{GRILLE}"/><text x="{px(v):.1f}" y="{y0+h+16}" text-anchor="middle">{nb(v)}</text>')
    for v in gy: o.append(f'<path d="M{x0} {py(v):.1f}h{l}" stroke="{GRILLE}"/><text x="{x0-7}" y="{py(v)+4:.1f}" text-anchor="end">{nb(v)}</text>')
    o.append(f'<text x="{x0+l/2}" y="{y0+h+34}" text-anchor="middle">{tx}</text><text transform="translate({x0-36} {y0+h/2}) rotate(-90)" text-anchor="middle">{ty}</text>')
    for b in BIB:
        for p in d[b]:
            assert p[kx] <= gx[-1] and p[ky] <= gy[-1], (titre, p)
            o.append(marque(b, px(p[kx]), py(p[ky])))
    return "".join(o)
L, H = 990, 650; o = [f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {L} {H}" width="{L}" height="{H}" font-family="Arial, Helvetica, sans-serif" font-size="11.5" fill="{GRIS}"><rect width="{L}" height="{H}" fill="#fff"/>']
x = 55
for b in BIB: o.append(marque(b, x + 4, 20) + f'<text x="{x+15}" y="24" font-size="12.5" fill="{ENCRE}">{b} ({len(D["Article"][b])} programmes)</text>'); x += 175
temps, tc = [0, 50, 100, 150], [0, 5, 10, 15, 20, 25]
for i, (s, sous) in enumerate((("Article", "Mesures publiées par les auteurs"), ("Réplication", "Nos mesures"))):
    y = 96 + i * 310; d = D[s]
    o.append(f'<text x="55" y="{y-36}" font-size="15" font-weight="700" fill="{ENCRE}">{sous}</text>')
    o.append(panneau(55, y, 250, 190, d, "preuve", "c", temps, tc, "Temps de preuve (s)", "Taille du fichier C (Ko)", "(a) Temps et taille du programme"))
    o.append(panneau(385, y, 250, 190, d, "recu", "c", [0, 5, 10, 15, 20], tc, "Taille de la preuve (Mo)", "Taille du fichier C (Ko)", "(b) Preuve et taille du programme"))
    v = ([0, 10, 20, 30, 40, 50, 60], "Vérification, programme entier (s)") if s == "Article" else ([0, 200, 400, 600, 800, 1000], "Vérification, preuve seule (ms)")
    o.append(panneau(715, y, 250, 190, d, "preuve", "verif", temps, v[0], "Temps de preuve (s)", v[1], "(c) Temps de preuve et vérification"))
(F / "figure4.svg").write_text("\n".join(o) + "</svg>\n")

# --- Tableau I : minimum, médiane, maximum.
def mmm(v, f): return [f(min(v)), f(st.median(v)), f(max(v))]
def dec(n): return lambda v: f"{v:.{n}f}".replace(".", ",")
def natif(b): return [float(l["compile_time_seconds"]) for l in lire(S / f"{b.lower()}-std/measurements.csv") if l["success"] == "True"]
lignes = [("Taille du fichier C (Ko)", "c", dec(2)), ("Taille de la preuve (Mo)", "recu", dec(2)), ("Temps de preuve (s)", "preuve", dec(2))]
T = []
for nom, k, f in lignes:
    for s in (("Article et réplication",) if k == "c" else ("Article", "Réplication")):
        T.append([nom, s] + [c for b in BIB for c in mmm([p[k] for p in D["Article" if k == "c" else s][b]], f)])
T.append(["Compilation ordinaire (s)", "Article"] + [c for b in BIB for c in mmm(natif(b), dec(4))])
T.append(["Vérification, programme entier (s)", "Article"] + [c for b in BIB for c in mmm([p["verif"] for p in D["Article"][b]], dec(2))])
T.append(["Vérification, preuve seule (s)", "Réplication"] + [c for b in BIB for c in mmm([p["verif"] / 1000 for p in D["Réplication"][b]], dec(3))])
# Contrôle avec les valeurs imprimées dans l'article (tableau I), au dernier chiffre près : il tronque, nous arrondissons.
imprime = {1: "0,25 0,52 9,15 0,21 0,52 2,74", 3: "68,25 82,28 137,21 59,71 80,55 104,83", 6: "48,17 48,81 51,34 48,12 48,64 50,64", 5: "0,0007 0,0023 0,0124 0,0012 0,0021 0,0046", 0: "0,19 1,21 19,91 0,42 1,85 8,57"}
for i, v in imprime.items():
    for calcule, lu in zip(T[i][2:], v.split()):
        if abs(int(calcule.replace(",", "")) - int(lu.replace(",", ""))) > 1: print("ECART avec l'article :", T[i][0], calcule, "au lieu de", lu)
essais = [("Autre compilateur", "compilateur"), ("Source modifiée", "source"), ("Assembleur modifié", "sortie"), ("Preuve d'un autre fichier", "rejeu")]
R_ = D["Réplication"]
A = [[n] + [f'{sum(p[k] == "false" for p in R_[b])} refus sur {len(R_[b])}' for b in BIB] for n, k in essais] + [["Preuve honnête (témoin)"] + [f'{sum(p["temoin"] == "true" for p in R_[b])} acceptées sur {len(R_[b])}' for b in BIB]]
def md(tetes, l): return "\n".join("| " + " | ".join(x) + " |" for x in [tetes, ["---"] * len(tetes)] + l) + "\n"
n = {b: len(D["Article"][b]) for b in BIB}
tetes = ["Mesure", "Source"] + [f"{b} ({n[b]}) {m}" for b in BIB for m in ("min", "médiane", "max")]
leg1 = "Tableau I refait. L'article intervertit les effectifs : il annonce 31 fichiers OpenSSL et 21 libsodium. Les deux vérifications ne mesurent pas la même chose : celle de l'article comprend le calcul de l'empreinte du compilateur."
note = "Les lignes « Article » sont recalculées depuis les fichiers publiés par les auteurs. Elles redonnent le tableau imprimé au dernier chiffre près, sauf la vérification maximale de libsodium (51,43 s dans les fichiers, 51,34 imprimé) et les médianes de compilation ordinaire (0,0018 et 0,0018 s, contre 0,0023 et 0,0021 imprimées)."
leg2 = "Falsifications de l'article, refaites sur nos preuves."
(F / "tableaux.md").write_text(f"{leg1}\n\n{md(tetes, T)}\n{note}\n\n{leg2}\n\n{md(['Essai'] + list(BIB), A)}")
def tex(l): return " & ".join(x.replace(",", "{,}") if x[:1].isdigit() and "refus" not in x else x for x in l) + r" \\"
(F / "tableaux.tex").write_text("% \\usepackage{booktabs, graphicx}\n" + "\n".join([r"\begin{table*}", r"\centering", rf"\caption{{{leg1}}}", r"\begin{tabular}{llrrrrrr}", r"\toprule",
    " & ".join(["", ""] + [rf"\multicolumn{{3}}{{c}}{{{b} ({n[b]})}}" for b in BIB]) + r" \\", r"Mesure & Source & Min & Médiane & Max & Min & Médiane & Max \\", r"\midrule"] + [tex(l) for l in T] + [r"\bottomrule", r"\end{tabular}", "", rf"\smallskip\footnotesize {note}", r"\end{table*}", "",
    r"\begin{table}", r"\centering", rf"\caption{{{leg2}}}", r"\begin{tabular}{lrr}", r"\toprule", "Essai & " + " & ".join(BIB) + r" \\", r"\midrule"] + [" & ".join(l) + r" \\" for l in A] + [r"\bottomrule", r"\end{tabular}", r"\end{table}"]) + "\n")
print((F / "tableaux.md").read_text())
