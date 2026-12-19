.file 1 "/home/javier/main.c"
  .globl crypto_hash_sha512_statebytes
  .text
crypto_hash_sha512_statebytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 12
  .loc 1 12
  .loc 1 12
  .loc 1 12
  mov $4, %rax
  jmp .L.return.crypto_hash_sha512_statebytes
.L.return.crypto_hash_sha512_statebytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_hash_sha512_bytes
  .text
crypto_hash_sha512_bytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 6
  .loc 1 6
  .loc 1 6
  .loc 1 6
  lea crypto_hash_sha512_BYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_hash_sha512_bytes
.L.return.crypto_hash_sha512_bytes:
  mov %rbp, %rsp
  pop %rbp
  ret
