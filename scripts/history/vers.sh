cd ~/zk-chibicc/cosmic-turtle
cat libsodium-*/*.make.out libsodium-verify-results*/*.log openssl-*/*.make.out openssl-verify-results*/*.log processed-programs/*.make.out 2>/dev/null | sed -E 's/\x1b\[[0-9;]*m//g' > /tmp/j.txt
grep -oE "(Fresh|Compiling|Dirty) (risc0|rzup|zkvm-platform|verifier|c-guest)[a-z0-9-]* v[0-9][^ ]*( \([^)]*\))?" /tmp/j.txt | sed -E 's/^[A-Za-z]+ //' | sort | uniq -c
grep -oE "(rustc|Rust toolchain version|toolchains/)[^ ]{0,60}[0-9]+\.[0-9]+\.[0-9]+[^ ]{0,40}" /tmp/j.txt | sort | uniq -c | sort -rn | head
grep -oE "Fresh [a-z0-9_-]+ v[0-9.]+" /tmp/j.txt | sort -u | wc -l
grep -rhE "params|parameters digest" /tmp/j.txt | sed -E "s/.*(parameters digest.*)/\1/" | sort | uniq -c | head -4 | cut -c1-220
grep -oE "rustc [0-9.]+|RISC0_[A-Z_]+=[^ ]+|risc0/[a-z0-9/_.-]*(tag|rev|branch)[^ ]*" /tmp/j.txt | sort | uniq -c | head
