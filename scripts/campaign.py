"""The paper's protocol on the files of one library: proof, compression, verification, four tampering tests."""
import csv, os, pathlib, re, subprocess, sys
R = pathlib.Path(__file__).resolve().parents[1]; S = pathlib.Path(os.environ.get("COSMIC", R.parent / "cosmic-turtle"))
O = os.environ["TOOL"]; LIB = os.environ.get("LIB", "libsodium"); po2 = sys.argv[1]; D = R / "results" / sys.argv[2]; D.mkdir(parents=True, exist_ok=True)
names = sys.argv[3:] or [p.stem for p in sorted((S / f"{LIB}-programs").glob("*.c"), key=lambda p: p.stat().st_size)]
def tool(*a):
    r = subprocess.run([O, *map(str, a)], cwd=R, capture_output=True, text=True)
    if r.returncode: return {"error": " ".join((r.stderr or str(r.returncode)).split())[:300]}
    return dict(re.findall(r"(\w+)=(\S+)", r.stdout))
others = sorted(p.stem for p in (S / f"{LIB}-programs").glob("*.c"))  # for the replay test
fields = "name c_bytes segments user_cycles proving_s compression_s composite_bytes succinct_bytes composite_verify_ms succinct_verify_ms gcc control compiler source output replay succinct_rejections error".split()
file = D / "results.csv"; new = not file.exists()
with file.open("a", newline="") as f:
    w = csv.DictWriter(f, fields, restval=""); new and w.writeheader()
    for i, name in enumerate(names):
        src = S / f"{LIB}-programs" / f"{name}.c"; alt = S / f"{LIB}-programs-input-tamper" / f"{name}.c"
        other = S / f"{LIB}-programs" / f"{others[0] if name != others[0] else others[1]}.c"
        composite, succinct, asm = D / f"{name}.composite", D / f"{name}.succinct", D / f"{name}.s"
        l = {"name": name, "c_bytes": src.stat().st_size}
        p = tool("prove", src, po2, composite)
        if "error" in p: l["error"] = p["error"]
        else:
            l |= {k: p[k] for k in ("segments", "user_cycles", "proving_s")}; tool("read", composite, asm)
            l["gcc"] = subprocess.run(["gcc", "-c", "-x", "assembler", asm, "-o", "/dev/null"], capture_output=True).returncode == 0
            id2 = R / "guest_february/out/main.id"
            v = tool("verify", src, composite, 21); l |= {"composite_bytes": v.get("bytes"), "composite_verify_ms": v.get("median")}
            a = tool("tamper", src, alt, other, composite, id2); l |= {k: a.get(k) for k in ("control", "compiler", "source", "output", "replay")}
            c = tool("compress", composite, succinct)
            if "error" in c: l["error"] = c["error"]
            else:
                v = tool("verify", src, succinct, 21); a = tool("tamper", src, alt, other, succinct, id2)
                l |= {"compression_s": c["compression_s"], "succinct_bytes": v.get("bytes"), "succinct_verify_ms": v.get("median"), "succinct_rejections": a.get("control") == "true" and [a.get(k) for k in ("compiler", "source", "output", "replay")].count("false")}
        w.writerow(l); f.flush(); print(i + 1, {k: v for k, v in l.items() if v != ""}, flush=True)
