"""Résume la campagne et la compare aux mesures publiées."""
import csv, hashlib, os, pathlib, statistics as st
LIB = os.environ.get("LIB", "libsodium"); CAMPAGNE = os.environ.get("CAMPAGNE", "campagne_cuda"); COMPARAISON = os.environ.get("SORTIE", "comparaison")
R = pathlib.Path(__file__).resolve().parents[1]; D = R / "sorties" / CAMPAGNE
S = pathlib.Path(os.environ.get("COSMIC", R.parent / "cosmic-turtle")) / f"{LIB}-processed-programs"
l = list(csv.DictReader(open(D / "resultats.csv")))
for x in l: print(" ".join(x[k] or "-" for k in list(x)[:11]), x["erreur"][:200])
ok = [x for x in l if x["court_o"]]
print("lignes", len(l), "reussis", len(ok))
for k in "temoin compilateur source sortie rejeu gcc court_rejets".split(): print(k, {v: sum(x[k] == v for x in ok) for v in {x[k] for x in ok}})
def r(nom, v): v = list(map(float, v)); print(f"{nom}: min {min(v):.2f} mediane {st.median(v):.2f} max {max(v):.2f} total {sum(v):.1f}")
for k in "morceaux preuve_s compression_s brut_o court_o verif_brut_ms verif_court_ms".split(): r(k, [x[k] for x in ok])
leurs = list(csv.DictReader(open(S / "measurements.csv")))
for k in ("compile_time_seconds", "verify_time_seconds", "receipt_size_bytes"): r("eux " + k, [x[k] for x in leurs])
# Coût fixe et coût par morceau, par moindres carrés.
for k in ("preuve_s", "compression_s"):
    a, b = st.linear_regression([int(x["morceaux"]) for x in ok], [float(x[k]) for x in ok]); print(k, f"{b:.1f} s + {a:.2f} s par morceau")
attendus = {hashlib.sha256(p.read_bytes()).hexdigest() for p in (R / "sorties" / COMPARAISON).glob("*.notre.s")}
print("assembleur prouve = execute :", sum(hashlib.sha256((D / f"{x['nom']}.s").read_bytes()).hexdigest() in attendus for x in ok))
