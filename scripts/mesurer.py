"""Prouve, compresse et vérifie des fichiers, un par un : chaque preuve a toute la machine pour elle."""
import os, pathlib, subprocess, sys, time
R = pathlib.Path(__file__).resolve().parents[1]; S = pathlib.Path(os.environ.get("COSMIC", R.parent / "cosmic-turtle"))
O = os.environ["OUTIL"]
D = R / "sorties/preuves"; D.mkdir(parents=True, exist_ok=True)
def outil(nom, *a):
    debut = time.monotonic()
    r = subprocess.run([O, *map(str, a)], cwd=R, capture_output=True, text=True)
    ligne = f"{nom} {a[0]} total_s={time.monotonic()-debut:.1f} " + (r.stdout.strip() if r.returncode == 0 else f"ECHEC {r.returncode} {r.stderr[-600:]}")
    print(ligne, flush=True)
    with open(R / "sorties/mesures.txt", "a") as f: f.write(ligne + "\n")
    return r.returncode == 0
po2 = sys.argv[1]
for nom in sys.argv[2:]:
    src = S / "libsodium-programs" / f"{nom}.c"
    brut, court = D / f"{nom}.brut", D / f"{nom}.court"
    if outil(nom, "prouver", src, po2, brut) and outil(nom, "compresser", brut, court):
        outil(nom, "verifier", src, brut, 21); outil(nom, "verifier", src, court, 21)
