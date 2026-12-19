.file 1 "/home/javier/main.c"
  .globl crypto_hash_primitive
  .text
crypto_hash_primitive:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 19
  .loc 1 19
  .loc 1 19
  .loc 1 19
  lea crypto_hash_PRIMITIVE(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  jmp .L.return.crypto_hash_primitive
.L.return.crypto_hash_primitive:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_hash
  .text
crypto_hash:
  push %rbp
  mov %rsp, %rbp
  sub $32, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %rdx, -24(%rbp)
  .loc 1 14
  .loc 1 14
  .loc 1 14
  .loc 1 14
  .loc 1 14
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 14
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 14
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call crypto_hash_sha512
  jmp .L.return.crypto_hash
.L.return.crypto_hash:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_hash_bytes
  .text
crypto_hash_bytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 7
  .loc 1 7
  .loc 1 7
  .loc 1 7
  lea crypto_hash_BYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_hash_bytes
.L.return.crypto_hash_bytes:
  mov %rbp, %rsp
  pop %rbp
  ret
