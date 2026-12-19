. ~/.cargo/env; cd ~/zk-chibicc/cosmic-turtle
echo "== nature de leur falsification de sortie"
python3 - <<'P'
import pathlib, collections
for lib in ("libsodium","openssl"):
    c=collections.Counter()
    for a in pathlib.Path(f"{lib}-processed-programs").glob("*.receipt.bin"):
        b=pathlib.Path(f"{lib}-processed-programs-output-tamper")/a.name
        if not b.exists(): c["absent"]+=1; continue
        x,y=a.read_bytes(),b.read_bytes()
        if x==y: c["identique"]+=1; continue
        i=next((k for k in range(min(len(x),len(y))) if x[k]!=y[k]),-1); d=len(y)-len(x)
        j=0
        while x[-1-j]==y[-1-j]: j+=1
        c[(d, y[i:len(y)-j][:30])]+=1
    print(lib,dict(c))
P
echo "== messages de rejet, essai sortie"; for l in libsodium openssl; do grep -hE "^Error" $l-verify-results-output-tamper/verify_*.log | sed -E "s/[0-9a-f]{20,}/H/g" | sort | uniq -c; done
echo "== const dans leurs sources (hors commentaires, approx.)"; grep -lE "\bconst\b" libsodium-programs/*.c openssl-programs/*.c | wc -l; grep -hE "\bconst\b" libsodium-programs/*.c openssl-programs/*.c | head -4
echo "== leurs preuves, empreinte annoncee dans le recu"
mkdir -p /tmp/leur; echo fc606c6f39a09242d2e29ee13ad7a165c2c6c2c093f0353702a0bc418a584996 > /tmp/leur/main.id
ok=0; n=0; for l in libsodium openssl; do for r in $l-processed-programs/*.receipt.bin; do
 h=$(~/.cache/zk-chibicc/release/outil lire $r /dev/null 2>/dev/null | grep -oE "source=[0-9a-f]+" | cut -d= -f2); s=$(sha256sum $l-programs/*.c | grep "^$h" | head -1 | awk '{print $2}'); n=$((n+1))
 if GUEST=/tmp/leur/main ~/.cache/zk-chibicc/release/outil verifier $s $r 3 >/tmp/v.txt 2>&1; then ok=$((ok+1)); else head -c 300 /tmp/v.txt; fi; done; done; echo "leurs recus acceptes : $ok sur $n"
echo "== arena"; sed -n 300,335p guest/chibicc.h; grep -n "__arena\|bump" guest/*.c | head; grep -rn "opt-level" . --include=*.toml | head
