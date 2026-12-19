. ~/.cargo/env; cd ~/zk-chibicc/verif200/risc0; export RUSTUP_TOOLCHAIN=stable CARGO_TARGET_DIR=~/.cache/zk-chibicc-v200
cargo build --release -p verif > /tmp/bv.txt 2>&1; echo "code $?"; grep -E "^error" -A8 /tmp/bv.txt | head -40; tail -2 /tmp/bv.txt
echo "telecharge : $(find ~/.cargo/registry/cache -name '*.crate' -mmin -5 -print0 | du -c --files0-from=- | tail -1 | cut -f1) ko"
V=$CARGO_TARGET_DIR/release/verif; [ -x $V ] || exit 1
cd ~/zk-chibicc/cosmic-turtle; ID=fc606c6f39a09242d2e29ee13ad7a165c2c6c2c093f0353702a0bc418a584996
for l in libsodium openssl; do sha256sum $l-programs/*.c > /tmp/h.txt; for r in $l-processed-programs/*.receipt.bin; do
 h=$(~/.cache/zk-chibicc/release/outil lire $r /dev/null 2>/dev/null | grep -oE "source=[0-9a-f]+" | cut -d= -f2); s=$(grep "^$h" /tmp/h.txt | head -1 | awk '{print $2}'); a=$(grep -v "^$h" /tmp/h.txt | head -1 | awk '{print $2}')
 echo "$(basename $s) $(stat -c %s $r) $($V $ID $s $a $r 2>&1 | head -c 300)"; done; done > ~/zk-chibicc/replique/sorties/leurs_recus_v200.txt
F=~/zk-chibicc/replique/sorties/leurs_recus_v200.txt; wc -l < $F; grep -oE "valide=.*" $F | sed 's/verif_ms=[0-9.]* //' | sort | uniq -c; grep -v valide $F | head -3
grep -oE "verif_ms=[0-9.]+" $F | cut -d= -f2 | sort -n | awk '{a[NR]=$1} END{print "verif ms min",a[1],"mediane",a[int((NR+1)/2)],"max",a[NR]}'; sort -k2 -n $F | tail -1
