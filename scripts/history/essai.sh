cd ~/zk-chibicc/replique; export LD_LIBRARY_PATH=/usr/lib/wsl/lib; O=~/.cache/zk-chibicc-cuda/release/outil
[ -x $O ] || exit 1
GUEST=guest/out/main $O image & A=$!; GUEST=guest_ancien/out/main $O image & wait $A $!
S=../cosmic-turtle/libsodium-programs/crypto_secretbox.c
for p in 19 20; do
 : > /tmp/smi.txt; timeout 150 /usr/lib/wsl/lib/nvidia-smi --query-gpu=memory.used,utilization.gpu --format=csv,noheader,nounits -lms 200 > /tmp/smi.txt & P=$!
 timeout 120 $O prouver $S $p /tmp/b$p 2>&1 | sed "s/image=.*//" | tail -4
 kill $P; echo "pic carte po2=$p : $(sort -n /tmp/smi.txt | tail -1) (Mo, %)"
done
timeout 100 $O compresser /tmp/b19 /tmp/c19 2>&1 | sed "s/image=.*//" | tail -3
