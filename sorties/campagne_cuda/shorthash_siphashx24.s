.file 1 "/home/javier/main.c"
  .globl crypto_shorthash_siphashx24_keybytes
  .text
crypto_shorthash_siphashx24_keybytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 10
  .loc 1 10
  .loc 1 10
  .loc 1 10
  lea crypto_shorthash_siphashx24_KEYBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_shorthash_siphashx24_keybytes
.L.return.crypto_shorthash_siphashx24_keybytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_shorthash_siphashx24_bytes
  .text
crypto_shorthash_siphashx24_bytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 5
  .loc 1 5
  .loc 1 5
  .loc 1 5
  lea crypto_shorthash_siphashx24_BYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_shorthash_siphashx24_bytes
.L.return.crypto_shorthash_siphashx24_bytes:
  mov %rbp, %rsp
  pop %rbp
  ret
