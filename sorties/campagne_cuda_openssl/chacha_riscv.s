.file 1 "/home/javier/main.c"
  .globl ChaCha20_ctr32
  .text
ChaCha20_ctr32:
  push %rbp
  mov %rsp, %rbp
  sub $48, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %edx, -20(%rbp)
  mov %rcx, -32(%rbp)
  mov %r8, -40(%rbp)
  .loc 1 54
  .loc 1 54
  .loc 1 56
  .loc 1 55
  .loc 1 54
  .loc 1 54
  .loc 1 54
  .loc 1 54
  .loc 1 54
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 54
  .loc 1 54
  lea CHACHA_BLK_SIZE(%rip), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.false.5
  .loc 1 54
  mov $0, %rax
  call RISCV_HAS_ZBB
  cmp $0, %rax
  je .L.false.5
  mov $1, %rax
  jmp .L.end.5
.L.false.5:
  mov $0, %rax
.L.end.5:
  cmp $0, %rax
  je .L.false.4
  .loc 1 54
  .loc 1 54
  .loc 1 54
  mov $0, %rax
  call riscv_vlen
  push %rax
  .loc 1 54
  .loc 1 54
  mov $128, %rax
  pop %rdi
  cmp %edi, %eax
  setle %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.false.4
  mov $1, %rax
  jmp .L.end.4
.L.false.4:
  mov $0, %rax
.L.end.4:
  cmp $0, %rax
  je .L.false.3
  .loc 1 55
  .loc 1 55
  .loc 1 55
  mov $0, %rax
  push %rax
  .loc 1 55
  .loc 1 55
  .loc 1 55
  .loc 1 55
  mov $4, %rax
  push %rax
  .loc 1 55
  .loc 1 55
  .loc 1 55
  lea -8(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cdq
  idiv %edi
  mov %rdx, %rax
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.false.3
  mov $1, %rax
  jmp .L.end.3
.L.false.3:
  mov $0, %rax
.L.end.3:
  cmp $0, %rax
  je .L.false.2
  .loc 1 56
  .loc 1 56
  .loc 1 56
  mov $0, %rax
  push %rax
  .loc 1 56
  .loc 1 56
  .loc 1 56
  .loc 1 56
  mov $4, %rax
  push %rax
  .loc 1 56
  .loc 1 56
  .loc 1 56
  lea -16(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cdq
  idiv %edi
  mov %rdx, %rax
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.false.2
  mov $1, %rax
  jmp .L.end.2
.L.false.2:
  mov $0, %rax
.L.end.2:
  cmp $0, %rax
  je  .L.else.1
  .loc 1 57
  .loc 1 57
  .loc 1 57
  mov $0, %rax
  call RISCV_HAS_ZVKB
  cmp $0, %rax
  je  .L.else.6
  .loc 1 58
  .loc 1 58
  .loc 1 58
  .loc 1 58
  .loc 1 58
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 58
  .loc 1 58
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 58
  .loc 1 58
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 58
  .loc 1 58
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 58
  .loc 1 58
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  pop %rcx
  pop %r8
  mov $0, %rax
  call ChaCha20_ctr32_v_zbb_zvkb
  jmp .L.end.6
.L.else.6:
  .loc 1 60
  .loc 1 60
  .loc 1 60
  .loc 1 60
  .loc 1 60
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 60
  .loc 1 60
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 60
  .loc 1 60
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 60
  .loc 1 60
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 60
  .loc 1 60
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  pop %rcx
  pop %r8
  mov $0, %rax
  call ChaCha20_ctr32_v_zbb
.L.end.6:
  jmp .L.end.1
.L.else.1:
  .loc 1 63
  .loc 1 63
  .loc 1 63
  .loc 1 63
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 63
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 63
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 63
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 63
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  pop %rcx
  pop %r8
  mov $0, %rax
  call ChaCha20_ctr32_c
.L.end.1:
.L.return.ChaCha20_ctr32:
  mov %rbp, %rsp
  pop %rbp
  ret
