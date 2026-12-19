.file 1 "/home/javier/main.c"
  .globl sha512_block_data_order
  .text
sha512_block_data_order:
  push %rbp
  mov %rsp, %rbp
  sub $32, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %edx, -20(%rbp)
  .loc 1 30
  .loc 1 30
  .loc 1 30
  .loc 1 30
  .loc 1 30
  .loc 1 30
  lea PPC_CRYPTO207(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 30
  .loc 1 30
  lea OPENSSL_ppccap_P(%rip), %rax
  movsxd (%rax), %rax
  pop %rdi
  and %rdi, %rax
  cmp $0, %rax
  je .L.else.1
  .loc 1 30
  .loc 1 30
  .loc 1 30
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 30
  .loc 1 30
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 30
  .loc 1 30
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call sha512_block_p8
  jmp .L.end.1
.L.else.1:
  .loc 1 30
  .loc 1 30
  .loc 1 30
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 30
  .loc 1 30
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 30
  .loc 1 30
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call sha512_block_ppc
.L.end.1:
.L.return.sha512_block_data_order:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl sha256_block_data_order
  .text
sha256_block_data_order:
  push %rbp
  mov %rsp, %rbp
  sub $32, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %edx, -20(%rbp)
  .loc 1 22
  .loc 1 22
  .loc 1 22
  .loc 1 22
  .loc 1 22
  .loc 1 22
  lea PPC_CRYPTO207(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 22
  .loc 1 22
  lea OPENSSL_ppccap_P(%rip), %rax
  movsxd (%rax), %rax
  pop %rdi
  and %rdi, %rax
  cmp $0, %rax
  je .L.else.2
  .loc 1 22
  .loc 1 22
  .loc 1 22
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 22
  .loc 1 22
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 22
  .loc 1 22
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call sha256_block_p8
  jmp .L.end.2
.L.else.2:
  .loc 1 22
  .loc 1 22
  .loc 1 22
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 22
  .loc 1 22
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 22
  .loc 1 22
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call sha256_block_ppc
.L.end.2:
.L.return.sha256_block_data_order:
  mov %rbp, %rsp
  pop %rbp
  ret
