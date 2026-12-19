set -e
cd ~/zk-chibicc/replique; A=guest_ancien; mkdir -p $A/out/platform $A/out/obj
for f in $(cd guest; ls *.c *.h *.ld); do curl -sfL -o $A/$f https://raw.githubusercontent.com/ASSERT-KTH/cosmic-turtle/1f718b3b/guest/$f & done; wait
ls -l $A; du -cb $A/*.* | tail -1
cp guest/out/platform/platform.h $A/out/platform/
G=~/zk-chibicc/gcc/riscv32im-linux-x86_64/bin/riscv32-unknown-elf-gcc
for f in $A/*.c; do $G -nostartfiles -c $f -o $A/out/obj/$(basename $f .c).o -I$A -D DEFINE_ZKVM 2>/dev/null & done; wait
$G -nostartfiles $A/out/obj/*.o -o $A/out/main -Lguest/out/platform/riscv32im-risc0-zkvm-elf/release -lzkvm_platform -T $A/riscv32im-risc0-zkvm-elf.ld 2>&1 | grep -v RWX || true
ls -l $A/out/main
diff -r guest $A -x out | head -150
