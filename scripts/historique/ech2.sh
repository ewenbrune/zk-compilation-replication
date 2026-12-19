cd ~/zk-chibicc/cosmic-turtle
for d in guest chibicc-loose; do for f in codegen parse tokenize type; do cmp -s guest/$f.c chibicc-loose/$f.c && echo "$f identique" ; done; break; done
for f in openssl-programs/m_sigver openssl-programs/quic_trace libsodium-programs/scalarmult_ed25519_ref10 libsodium-programs/chacha20_ref; do
 echo "=== $f"; timeout 20 /tmp/cl/chibicc $f.c 2>&1 >/dev/null | tail -3; echo "code ${PIPESTATUS[0]}"
done
grep -nE "^#|switch|goto|\bconst\b" openssl-programs/m_sigver.c | head -12; echo; sed -n 1,40p openssl-programs/quic_trace.c
