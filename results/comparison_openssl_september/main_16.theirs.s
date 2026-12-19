.file 1 "/home/javier/main.c"
  .globl poly1305_init
  .text
poly1305_init:
  push %rbp
  mov %rsp, %rbp
  sub $32, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %rdx, -24(%rbp)
  .loc 1 33
  .loc 1 33
  .loc 1 33
  .loc 1 33
  .loc 1 33
  lea PPC_CRYPTO207(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 33
  .loc 1 33
  lea OPENSSL_ppccap_P(%rip), %rax
  movsxd (%rax), %rax
  pop %rdi
  and %rdi, %rax
  cmp $0, %rax
  je  .L.else.1
  .loc 1 34
  .loc 1 34
  .loc 1 34
  .loc 1 34
  .loc 1 34
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 34
  .loc 1 34
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rsi
  pop %rdi
  mov $0, %rax
  call poly1305_init_int
  .loc 1 35
  .loc 1 35
  .loc 1 35
  .loc 1 35
  .loc 1 35
  .loc 1 35
  .loc 1 35
  mov $8, %rax
  push %rax
  .loc 1 35
  .loc 1 35
  mov $0, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 35
  .loc 1 35
  lea -24(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 35
  .loc 1 35
  .loc 1 35
  .loc 1 35
  lea poly1305_blocks_vsx(%rip), %rax
  mov (%rax), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 36
  .loc 1 36
  .loc 1 36
  .loc 1 36
  .loc 1 36
  .loc 1 36
  .loc 1 36
  mov $8, %rax
  push %rax
  .loc 1 36
  .loc 1 36
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 36
  .loc 1 36
  lea -24(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 36
  .loc 1 36
  .loc 1 36
  .loc 1 36
  lea poly1305_emit(%rip), %rax
  mov (%rax), %rax
  pop %rdi
  mov %rax, (%rdi)
  jmp .L.end.1
.L.else.1:
  .loc 1 37
  .loc 1 37
  .loc 1 37
  .loc 1 37
  .loc 1 37
  mov $4, %rax
  push %rax
  .loc 1 37
  .loc 1 37
  mov $4, %rax
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.false.3
  .loc 1 37
  .loc 1 37
  .loc 1 37
  lea PPC_FPU(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 37
  .loc 1 37
  lea OPENSSL_ppccap_P(%rip), %rax
  movsxd (%rax), %rax
  pop %rdi
  and %rdi, %rax
  cmp $0, %rax
  je .L.false.3
  mov $1, %rax
  jmp .L.end.3
.L.false.3:
  mov $0, %rax
.L.end.3:
  cmp $0, %rax
  je  .L.else.2
  .loc 1 38
  .loc 1 38
  .loc 1 38
  .loc 1 38
  .loc 1 38
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 38
  .loc 1 38
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rsi
  pop %rdi
  mov $0, %rax
  call poly1305_init_fpu
  .loc 1 39
  .loc 1 39
  .loc 1 39
  .loc 1 39
  .loc 1 39
  .loc 1 39
  .loc 1 39
  mov $8, %rax
  push %rax
  .loc 1 39
  .loc 1 39
  mov $0, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 39
  .loc 1 39
  lea -24(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 39
  .loc 1 39
  .loc 1 39
  .loc 1 39
  lea poly1305_blocks_fpu(%rip), %rax
  mov (%rax), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 40
  .loc 1 40
  .loc 1 40
  .loc 1 40
  .loc 1 40
  .loc 1 40
  .loc 1 40
  mov $8, %rax
  push %rax
  .loc 1 40
  .loc 1 40
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 40
  .loc 1 40
  lea -24(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 40
  .loc 1 40
  .loc 1 40
  .loc 1 40
  lea poly1305_emit_fpu(%rip), %rax
  mov (%rax), %rax
  pop %rdi
  mov %rax, (%rdi)
  jmp .L.end.2
.L.else.2:
  .loc 1 42
  .loc 1 42
  .loc 1 42
  .loc 1 42
  .loc 1 42
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 42
  .loc 1 42
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rsi
  pop %rdi
  mov $0, %rax
  call poly1305_init_int
  .loc 1 43
  .loc 1 43
  .loc 1 43
  .loc 1 43
  .loc 1 43
  .loc 1 43
  .loc 1 43
  mov $8, %rax
  push %rax
  .loc 1 43
  .loc 1 43
  mov $0, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 43
  .loc 1 43
  lea -24(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 43
  .loc 1 43
  .loc 1 43
  .loc 1 43
  lea poly1305_blocks(%rip), %rax
  mov (%rax), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 44
  .loc 1 44
  .loc 1 44
  .loc 1 44
  .loc 1 44
  .loc 1 44
  .loc 1 44
  mov $8, %rax
  push %rax
  .loc 1 44
  .loc 1 44
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 44
  .loc 1 44
  lea -24(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 44
  .loc 1 44
  .loc 1 44
  .loc 1 44
  lea poly1305_emit(%rip), %rax
  mov (%rax), %rax
  pop %rdi
  mov %rax, (%rdi)
.L.end.2:
.L.end.1:
  .loc 1 46
  .loc 1 46
  .loc 1 46
  mov $1, %rax
  jmp .L.return.poly1305_init
.L.return.poly1305_init:
  mov %rbp, %rsp
  pop %rbp
  ret
