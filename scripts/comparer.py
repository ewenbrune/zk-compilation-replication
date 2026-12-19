"""Compare l'assembleur de nos exécutions (sans preuve) à celui des reçus publiés."""
import hashlib, os, pathlib, re, subprocess
from concurrent.futures import ThreadPoolExecutor
B = pathlib.Path.home() / "zk-chibicc"; S = B / "cosmic-turtle"; D = B / "replique/sorties" / os.environ.get("SORTIE", "comparaison")
O = pathlib.Path.home() / ".cache/zk-chibicc/release/outil"
LIB = os.environ.get("LIB", "libsodium")
D.mkdir(parents=True, exist_ok=True)
def outil(*a):
    r = subprocess.run([O, *map(str, a)], cwd=B / "replique", capture_output=True, text=True)
    return r.stdout.strip() if r.returncode == 0 else "ECHEC " + r.stderr.strip()[-200:]
sources = {hashlib.sha256(p.read_bytes()).hexdigest(): p for p in (S / f"{LIB}-programs").glob("*.c")}
def traiter(recu):
    nom = recu.name.split(".")[0]
    leur = outil("lire", recu, D / f"{nom}.leur.s")
    if leur.startswith("ECHEC"): return nom, leur
    c = dict(x.split("=", 1) for x in leur.split())
    src = sources.get(c["source"])
    if not src: return nom, "source introuvable " + c["source"]
    notre = outil("executer", src, 19, D / f"{nom}.notre.s")
    if notre.startswith("ECHEC"): return nom, f"{src.name} {notre}"
    egal = (D / f"{nom}.leur.s").read_bytes() == (D / f"{nom}.notre.s").read_bytes()
    cyc = re.search(r"cycles=(\d+)", notre)[1]
    return nom, f"{'IDENTIQUE' if egal else 'DIFFERENT'} src={src.stat().st_size} leurs_morceaux={c['morceaux']} leur_taille={c['octets']} cycles={cyc} nos_morceaux19={len(notre.split('po2=')[1].split(','))} {src.name} image={c['image'][:8]}"
recus = sorted((S / f"{LIB}-processed-programs").glob("*.receipt.bin"), key=lambda p: p.stat().st_size)
with ThreadPoolExecutor(int(os.environ.get('ENSEMBLE', 6))) as ex:
    for nom, r in ex.map(traiter, recus): print(nom, r, flush=True)
