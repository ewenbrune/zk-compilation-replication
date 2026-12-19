"""Summarizes the campaign and compares it with the published measurements."""
import csv, hashlib, os, pathlib, statistics as st
LIB = os.environ.get("LIB", "libsodium"); CAMPAIGN = os.environ.get("CAMPAIGN", "campaign_cuda"); COMPARISON = os.environ.get("OUT", "comparison")
R = pathlib.Path(__file__).resolve().parents[1]; D = R / "results" / CAMPAIGN
S = pathlib.Path(os.environ.get("COSMIC", R.parent / "cosmic-turtle")) / f"{LIB}-processed-programs"
l = list(csv.DictReader(open(D / "results.csv")))
for x in l: print(" ".join(x[k] or "-" for k in list(x)[:11]), x["error"][:200])
ok = [x for x in l if x["succinct_bytes"]]
print("rows", len(l), "succeeded", len(ok))
for k in "control compiler source output replay gcc succinct_rejections".split(): print(k, {v: sum(x[k] == v for x in ok) for v in {x[k] for x in ok}})
def r(name, v): v = list(map(float, v)); print(f"{name}: min {min(v):.2f} median {st.median(v):.2f} max {max(v):.2f} total {sum(v):.1f}")
for k in "segments proving_s compression_s composite_bytes succinct_bytes composite_verify_ms succinct_verify_ms".split(): r(k, [x[k] for x in ok])
theirs = list(csv.DictReader(open(S / "measurements.csv")))
for k in ("compile_time_seconds", "verify_time_seconds", "receipt_size_bytes"): r("theirs " + k, [x[k] for x in theirs])
# Fixed cost and cost per segment, by least squares.
for k in ("proving_s", "compression_s"):
    a, b = st.linear_regression([int(x["segments"]) for x in ok], [float(x[k]) for x in ok]); print(k, f"{b:.1f} s + {a:.2f} s per segment")
expected = {hashlib.sha256(p.read_bytes()).hexdigest() for p in (R / "results" / COMPARISON).glob("*.ours.s")}
print("proved assembly = executed:", sum(hashlib.sha256((D / f"{x['name']}.s").read_bytes()).hexdigest() in expected for x in ok))
