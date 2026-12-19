"""Protocole de l'article sur les fichiers d'une bibliothèque : preuve, compression, vérification, quatre falsifications."""
import csv, os, pathlib, re, subprocess, sys
R = pathlib.Path(__file__).resolve().parents[1]; S = pathlib.Path(os.environ.get("COSMIC", R.parent / "cosmic-turtle"))
O = os.environ["OUTIL"]; LIB = os.environ.get("LIB", "libsodium"); po2 = sys.argv[1]; D = R / "sorties" / sys.argv[2]; D.mkdir(parents=True, exist_ok=True)
noms = sys.argv[3:] or [p.stem for p in sorted((S / f"{LIB}-programs").glob("*.c"), key=lambda p: p.stat().st_size)]
def outil(*a):
    r = subprocess.run([O, *map(str, a)], cwd=R, capture_output=True, text=True)
    if r.returncode: return {"erreur": " ".join((r.stderr or str(r.returncode)).split())[:300]}
    return dict(re.findall(r"(\w+)=(\S+)", r.stdout))
autres = sorted(p.stem for p in (S / f"{LIB}-programs").glob("*.c"))  # pour l'essai de rejeu
champs = "nom octets_c morceaux utiles preuve_s compression_s brut_o court_o verif_brut_ms verif_court_ms gcc temoin compilateur source sortie rejeu court_rejets erreur".split()
fichier = D / "resultats.csv"; neuf = not fichier.exists()
with fichier.open("a", newline="") as f:
    w = csv.DictWriter(f, champs, restval=""); neuf and w.writeheader()
    for i, nom in enumerate(noms):
        src = S / f"{LIB}-programs" / f"{nom}.c"; alt = S / f"{LIB}-programs-input-tamper" / f"{nom}.c"
        autre = S / f"{LIB}-programs" / f"{autres[0] if nom != autres[0] else autres[1]}.c"
        brut, court, asm = D / f"{nom}.brut", D / f"{nom}.court", D / f"{nom}.s"
        l = {"nom": nom, "octets_c": src.stat().st_size}
        p = outil("prouver", src, po2, brut)
        if "erreur" in p: l["erreur"] = p["erreur"]
        else:
            l |= {k: p[k] for k in ("morceaux", "utiles", "preuve_s")}; outil("lire", brut, asm)
            l["gcc"] = subprocess.run(["gcc", "-c", "-x", "assembler", asm, "-o", "/dev/null"], capture_output=True).returncode == 0
            id2 = R / "guest_ancien/out/main.id"
            v = outil("verifier", src, brut, 21); l |= {"brut_o": v.get("octets"), "verif_brut_ms": v.get("mediane")}
            a = outil("falsifier", src, alt, autre, brut, id2); l |= {k: a.get(k) for k in ("temoin", "compilateur", "source", "sortie", "rejeu")}
            c = outil("compresser", brut, court)
            if "erreur" in c: l["erreur"] = c["erreur"]
            else:
                v = outil("verifier", src, court, 21); a = outil("falsifier", src, alt, autre, court, id2)
                l |= {"compression_s": c["compression_s"], "court_o": v.get("octets"), "verif_court_ms": v.get("mediane"), "court_rejets": a.get("temoin") == "true" and [a.get(k) for k in ("compilateur", "source", "sortie", "rejeu")].count("false")}
        w.writerow(l); f.flush(); print(i + 1, {k: v for k, v in l.items() if v != ""}, flush=True)
