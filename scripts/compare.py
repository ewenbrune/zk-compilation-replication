"""Compares the assembly of our executions (without proof) with that of the published receipts."""
import hashlib, os, pathlib, re, subprocess
from concurrent.futures import ThreadPoolExecutor
R = pathlib.Path(__file__).resolve().parents[1]; S = pathlib.Path(os.environ.get("COSMIC", R.parent / "cosmic-turtle"))
D = R / "results" / os.environ.get("OUT", "comparison")
O = os.environ["TOOL"]
LIB = os.environ.get("LIB", "libsodium")
D.mkdir(parents=True, exist_ok=True)
def tool(*a):
    r = subprocess.run([O, *map(str, a)], cwd=R, capture_output=True, text=True)
    return r.stdout.strip() if r.returncode == 0 else "FAILED " + r.stderr.strip()[-200:]
sources = {hashlib.sha256(p.read_bytes()).hexdigest(): p for p in (S / f"{LIB}-programs").glob("*.c")}
def process(receipt):
    name = receipt.name.split(".")[0]
    theirs = tool("read", receipt, D / f"{name}.theirs.s")
    if theirs.startswith("FAILED"): return name, theirs
    c = dict(x.split("=", 1) for x in theirs.split())
    src = sources.get(c["source"])
    if not src: return name, "source not found " + c["source"]
    ours = tool("execute", src, 19, D / f"{name}.ours.s")
    if ours.startswith("FAILED"): return name, f"{src.name} {ours}"
    same = (D / f"{name}.theirs.s").read_bytes() == (D / f"{name}.ours.s").read_bytes()
    cyc = re.search(r"cycles=(\d+)", ours)[1]
    return name, f"{'IDENTICAL' if same else 'DIFFERENT'} src={src.stat().st_size} their_segments={c['segments']} their_bytes={c['bytes']} cycles={cyc} our_segments19={len(ours.split('po2=')[1].split(','))} {src.name} image={c['image'][:8]}"
receipts = sorted((S / f"{LIB}-processed-programs").glob("*.receipt.bin"), key=lambda p: p.stat().st_size)
with ThreadPoolExecutor(int(os.environ.get('JOBS', 6))) as ex:
    for name, r in ex.map(process, receipts): print(name, r, flush=True)
