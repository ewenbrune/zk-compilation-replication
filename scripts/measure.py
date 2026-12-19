"""Proves, compresses and verifies files one by one: each proof has the whole machine to itself."""
import os, pathlib, subprocess, sys, time
R = pathlib.Path(__file__).resolve().parents[1]; S = pathlib.Path(os.environ.get("COSMIC", R.parent / "cosmic-turtle"))
O = os.environ["TOOL"]
D = R / "results/proofs"; D.mkdir(parents=True, exist_ok=True)
def tool(name, *a):
    start = time.monotonic()
    r = subprocess.run([O, *map(str, a)], cwd=R, capture_output=True, text=True)
    line = f"{name} {a[0]} total_s={time.monotonic()-start:.1f} " + (r.stdout.strip() if r.returncode == 0 else f"FAILED {r.returncode} {r.stderr[-600:]}")
    print(line, flush=True)
    with open(R / "results/measurements.txt", "a") as f: f.write(line + "\n")
    return r.returncode == 0
po2 = sys.argv[1]
for name in sys.argv[2:]:
    src = S / "libsodium-programs" / f"{name}.c"
    composite, succinct = D / f"{name}.composite", D / f"{name}.succinct"
    if tool(name, "prove", src, po2, composite) and tool(name, "compress", composite, succinct):
        tool(name, "verify", src, composite, 21); tool(name, "verify", src, succinct, 21)
