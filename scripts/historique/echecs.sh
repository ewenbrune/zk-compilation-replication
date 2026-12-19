cd ~/zk-chibicc/replique; P=../cosmic-turtle/libsodium-programs; L=../cosmic-turtle/chibicc-loose
for f in scalarmult_ed25519_ref10 chacha20_ref; do ( ~/.cache/zk-chibicc/release/outil executer $P/$f.c 19 /tmp/e_$f.s > /tmp/e_$f.txt 2>&1; echo "== $f"; head -c 900 /tmp/e_$f.txt; echo; tail -c 250 /tmp/e_$f.s 2>/dev/null ) & done; wait
mkdir -p /tmp/cl && cp $L/*.c $L/*.h /tmp/cl/ && (cd /tmp/cl && gcc -w -std=gnu11 -fno-common *.c -o chibicc 2>&1 | tail -3; for f in scalarmult_ed25519_ref10 chacha20_ref; do ./chibicc ~/zk-chibicc/cosmic-turtle/libsodium-programs/$f.c 2>&1 >/dev/null | tail -4; done)
grep -hE "rror|panick|exit" ../cosmic-turtle/libsodium-processed-programs/main_{2,17,24}.make.out | cut -c1-250 | sort | uniq -c | head
