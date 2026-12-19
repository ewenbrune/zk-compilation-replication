"""Redoes the paper's Figure 4 and Table I, with the authors' published measurements and ours. No dependency."""
import csv, os, pathlib, statistics as st
R = pathlib.Path(__file__).resolve().parents[1]; S = pathlib.Path(os.environ.get("COSMIC", R.parent / "cosmic-turtle"))
F = R / "figures"; F.mkdir(exist_ok=True)
LIBS = {"libsodium": ("#257de0", "campaign_cuda"), "OpenSSL": ("#f47230", "campaign_cuda_openssl")}
INK, GREY, GRID = "#191919", "#666666", "#e7e7e7"; KB, MB = 1024, 1024 ** 2

def load(p): return list(csv.DictReader(open(p, newline="")))
def authors(b):
    return [dict(c=int(l["c_file_size_bytes"]) / KB, receipt=int(l["receipt_size_bytes"]) / MB, preuve=float(l["compile_time_seconds"]), verif=float(l["verify_time_seconds"]))
            for l in load(S / f"{b.lower()}-processed-programs/measurements.csv")]
def us(b):
    return [dict(c=int(l["c_bytes"]) / KB, receipt=int(l["composite_bytes"]) / MB, preuve=float(l["proving_s"]), verif=float(l["composite_verify_ms"]), **{k: l[k] for k in ("control", "compiler", "source", "output", "replay")})
            for l in load(R / "results" / LIBS[b][1] / "results.csv") if l["proving_s"]]
D = {"Paper": {b: authors(b) for b in LIBS}, "Replication": {b: us(b) for b in LIBS}}
for b in LIBS: assert sorted(x["c"] for x in D["Paper"][b]) == sorted(x["c"] for x in D["Replication"][b]), "the programs differ"

# --- Figure 4: three scatter plots, one row per source of measurements, same axes as the original.
def num(v): return f"{v:g}"
def mark(b, x, y):
    c = LIBS[b][0]; a = f'fill="{c}" fill-opacity="0.8" stroke="#fff" stroke-width="1"'
    return f'<rect x="{x-4:.1f}" y="{y-4:.1f}" width="8" height="8" {a}/>' if b == "libsodium" else f'<path d="M{x:.1f} {y-5:.1f}l5 9h-10z" {a}/>'
def panel(x0, y0, l, h, d, kx, ky, gx, gy, tx, ty, title):
    o = [f'<text x="{x0}" y="{y0-12}" font-size="13" font-weight="600" fill="{INK}">{title}</text>']
    px = lambda v: x0 + l * v / gx[-1]; py = lambda v: y0 + h - h * v / gy[-1]
    for v in gx: o.append(f'<path d="M{px(v):.1f} {y0}v{h}" stroke="{GRID}"/><text x="{px(v):.1f}" y="{y0+h+16}" text-anchor="middle">{num(v)}</text>')
    for v in gy: o.append(f'<path d="M{x0} {py(v):.1f}h{l}" stroke="{GRID}"/><text x="{x0-7}" y="{py(v)+4:.1f}" text-anchor="end">{num(v)}</text>')
    o.append(f'<text x="{x0+l/2}" y="{y0+h+34}" text-anchor="middle">{tx}</text><text transform="translate({x0-36} {y0+h/2}) rotate(-90)" text-anchor="middle">{ty}</text>')
    for b in LIBS:
        for p in d[b]:
            assert p[kx] <= gx[-1] and p[ky] <= gy[-1], (title, p)
            o.append(mark(b, px(p[kx]), py(p[ky])))
    return "".join(o)
L, H = 990, 650; o = [f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {L} {H}" width="{L}" height="{H}" font-family="Arial, Helvetica, sans-serif" font-size="11.5" fill="{GREY}"><rect width="{L}" height="{H}" fill="#fff"/>']
x = 55
for b in LIBS: o.append(mark(b, x + 4, 20) + f'<text x="{x+15}" y="24" font-size="12.5" fill="{INK}">{b} ({len(D["Paper"][b])} programs)</text>'); x += 175
times, tc = [0, 50, 100, 150], [0, 5, 10, 15, 20, 25]
for i, (s, subtitle) in enumerate((("Paper", "Measurements published by the authors"), ("Replication", "Our measurements"))):
    y = 96 + i * 310; d = D[s]
    o.append(f'<text x="55" y="{y-36}" font-size="15" font-weight="700" fill="{INK}">{subtitle}</text>')
    o.append(panel(55, y, 250, 190, d, "preuve", "c", times, tc, "Proving time (s)", "C file size (KB)", "(a) Proving time vs program size"))
    o.append(panel(385, y, 250, 190, d, "receipt", "c", [0, 5, 10, 15, 20], tc, "Proof size (MB)", "C file size (KB)", "(b) Proof size vs program size"))
    v = ([0, 10, 20, 30, 40, 50, 60], "Verification, whole program (s)") if s == "Paper" else ([0, 200, 400, 600, 800, 1000], "Verification, proof only (ms)")
    o.append(panel(715, y, 250, 190, d, "preuve", "verif", times, v[0], "Proving time (s)", v[1], "(c) Proving vs verification time"))
(F / "figure4.svg").write_text("\n".join(o) + "</svg>\n")

# --- Table I: minimum, median, maximum.
def mmm(v, f): return [f(min(v)), f(st.median(v)), f(max(v))]
def dec(n): return lambda v: f"{v:.{n}f}"
def native(b): return [float(l["compile_time_seconds"]) for l in load(S / f"{b.lower()}-std/measurements.csv") if l["success"] == "True"]
rows = [("C file size (KB)", "c", dec(2)), ("Proof size (MB)", "receipt", dec(2)), ("Proving time (s)", "preuve", dec(2))]
T = []
for name, k, f in rows:
    for s in (("Paper and replication",) if k == "c" else ("Paper", "Replication")):
        T.append([name, s] + [c for b in LIBS for c in mmm([p[k] for p in D["Paper" if k == "c" else s][b]], f)])
T.append(["Ordinary compilation (s)", "Paper"] + [c for b in LIBS for c in mmm(native(b), dec(4))])
T.append(["Verification, whole program (s)", "Paper"] + [c for b in LIBS for c in mmm([p["verif"] for p in D["Paper"][b]], dec(2))])
T.append(["Verification, proof only (s)", "Replication"] + [c for b in LIBS for c in mmm([p["verif"] / 1000 for p in D["Replication"][b]], dec(3))])
# Check against the values printed in the paper (Table I), to the last digit: it truncates, we round.
paper_values = {1: "0.25 0.52 9.15 0.21 0.52 2.74", 3: "68.25 82.28 137.21 59.71 80.55 104.83", 6: "48.17 48.81 51.34 48.12 48.64 50.64", 5: "0.0007 0.0023 0.0124 0.0012 0.0021 0.0046", 0: "0.19 1.21 19.91 0.42 1.85 8.57"}
for i, v in paper_values.items():
    for computed, printed in zip(T[i][2:], v.split()):
        if abs(int(computed.replace(".", "")) - int(printed.replace(".", ""))) > 1: print("DIFFERS from the paper:", T[i][0], computed, "instead of", printed)
runs = [("Different compiler", "compiler"), ("Modified source", "source"), ("Modified assembly", "output"), ("Proof of another file", "replay")]
R_ = D["Replication"]
A = [[n] + [f'{sum(p[k] == "false" for p in R_[b])} rejected of {len(R_[b])}' for b in LIBS] for n, k in runs] + [["Honest proof (control)"] + [f'{sum(p["control"] == "true" for p in R_[b])} accepted of {len(R_[b])}' for b in LIBS]]
def md(heads, l): return "\n".join("| " + " | ".join(x) + " |" for x in [heads, ["---"] * len(heads)] + l) + "\n"
n = {b: len(D["Paper"][b]) for b in LIBS}
heads = ["Measure", "Source"] + [f"{b} ({n[b]}) {m}" for b in LIBS for m in ("min", "median", "max")]
leg1 = "Table I redone. The paper swaps the counts: it states 31 OpenSSL and 21 libsodium files. The two verification times do not measure the same thing: the paper's includes computing the compiler's image ID."
note = "The Paper rows are recomputed from the files published by the authors. They match the printed table to the last digit, except the maximum libsodium verification time (51.43 s in the files, 51.34 printed) and the median ordinary compilation times (0.0018 and 0.0018 s, against 0.0023 and 0.0021 printed)."
leg2 = "The paper's tampering tests, redone on our proofs."
(F / "tables.md").write_text(f"{leg1}\n\n{md(heads, T)}\n{note}\n\n{leg2}\n\n{md(['Test'] + list(LIBS), A)}")
def tex(l): return " & ".join(x.replace(",", "{,}") if x[:1].isdigit() and "rejected" not in x else x for x in l) + r" \\"
(F / "tables.tex").write_text("% \\usepackage{booktabs, graphicx}\n" + "\n".join([r"\begin{table*}", r"\centering", rf"\caption{{{leg1}}}", r"\begin{tabular}{llrrrrrr}", r"\toprule",
    " & ".join(["", ""] + [rf"\multicolumn{{3}}{{c}}{{{b} ({n[b]})}}" for b in LIBS]) + r" \\", r"Measure & Source & Min & Median & Max & Min & Median & Max \\", r"\midrule"] + [tex(l) for l in T] + [r"\bottomrule", r"\end{tabular}", "", rf"\smallskip\footnotesize {note}", r"\end{table*}", "",
    r"\begin{table}", r"\centering", rf"\caption{{{leg2}}}", r"\begin{tabular}{lrr}", r"\toprule", "Test & " + " & ".join(LIBS) + r" \\", r"\midrule"] + [" & ".join(l) + r" \\" for l in A] + [r"\bottomrule", r"\end{tabular}", r"\end{table}"]) + "\n")
print((F / "tables.md").read_text())
