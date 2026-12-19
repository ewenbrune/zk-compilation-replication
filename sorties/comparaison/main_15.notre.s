.file 1 "/home/javier/main.c"
  .globl crypto_shorthash_keygen
  .text
crypto_shorthash_keygen:
  push %rbp
  mov %rsp, %rbp
  sub $16, %rsp
  mov %rdi, -8(%rbp)
  .loc 1 33
  .loc 1 33
  .loc 1 33
  .loc 1 33
  lea crypto_shorthash_KEYBYTES(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 33
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call randombytes_buf
.L.return.crypto_shorthash_keygen:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_shorthash
  .text
crypto_shorthash:
  push %rbp
  mov %rsp, %rbp
  sub $32, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %rdx, -24(%rbp)
  mov %rcx, -32(%rbp)
  .loc 1 27
  .loc 1 27
  .loc 1 27
  .loc 1 27
  .loc 1 27
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 27
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 27
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 27
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  pop %rcx
  mov $0, %rax
  call crypto_shorthash_siphash24
  jmp .L.return.crypto_shorthash
.L.return.crypto_shorthash:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_shorthash_primitive
  .text
crypto_shorthash_primitive:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 20
  .loc 1 20
  .loc 1 20
  .loc 1 20
  lea crypto_shorthash_PRIMITIVE(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  jmp .L.return.crypto_shorthash_primitive
.L.return.crypto_shorthash_primitive:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_shorthash_keybytes
  .text
crypto_shorthash_keybytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 14
  .loc 1 14
  .loc 1 14
  .loc 1 14
  lea crypto_shorthash_KEYBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_shorthash_keybytes
.L.return.crypto_shorthash_keybytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_shorthash_bytes
  .text
crypto_shorthash_bytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 8
  .loc 1 8
  .loc 1 8
  .loc 1 8
  lea crypto_shorthash_BYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_shorthash_bytes
.L.return.crypto_shorthash_bytes:
  mov %rbp, %rsp
  pop %rbp
  ret
