.file 1 "/home/javier/main.c"
  .globl crypto_scalarmult_scalarbytes
  .text
crypto_scalarmult_scalarbytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 32
  .loc 1 32
  .loc 1 32
  .loc 1 32
  lea crypto_scalarmult_SCALARBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_scalarmult_scalarbytes
.L.return.crypto_scalarmult_scalarbytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_scalarmult_bytes
  .text
crypto_scalarmult_bytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 26
  .loc 1 26
  .loc 1 26
  .loc 1 26
  lea crypto_scalarmult_BYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_scalarmult_bytes
.L.return.crypto_scalarmult_bytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_scalarmult
  .text
crypto_scalarmult:
  push %rbp
  mov %rsp, %rbp
  sub $32, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %rdx, -24(%rbp)
  .loc 1 20
  .loc 1 20
  .loc 1 20
  .loc 1 20
  .loc 1 20
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 20
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 20
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call crypto_scalarmult_curve25519
  jmp .L.return.crypto_scalarmult
.L.return.crypto_scalarmult:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_scalarmult_base
  .text
crypto_scalarmult_base:
  push %rbp
  mov %rsp, %rbp
  sub $16, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  .loc 1 13
  .loc 1 13
  .loc 1 13
  .loc 1 13
  .loc 1 13
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 13
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call crypto_scalarmult_curve25519_base
  jmp .L.return.crypto_scalarmult_base
.L.return.crypto_scalarmult_base:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_scalarmult_primitive
  .text
crypto_scalarmult_primitive:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 7
  .loc 1 7
  .loc 1 7
  .loc 1 7
  lea crypto_scalarmult_PRIMITIVE(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  jmp .L.return.crypto_scalarmult_primitive
.L.return.crypto_scalarmult_primitive:
  mov %rbp, %rsp
  pop %rbp
  ret
