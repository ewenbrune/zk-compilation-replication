.file 1 "/home/javier/main.c"
  .globl ossl_malloc_align
  .text
ossl_malloc_align:
  push %rbp
  mov %rsp, %rbp
  sub $48, %rsp
  mov %edi, -16(%rbp)
  mov %esi, -20(%rbp)
  mov %rdx, -32(%rbp)
  mov %rcx, -40(%rbp)
  mov %r8d, -44(%rbp)
  .loc 1 19
  .loc 1 19
  .loc 1 20
  .loc 1 22
  .loc 1 22
  .loc 1 22
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 22
  .loc 1 22
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 25
  .loc 1 26
  .loc 1 25
  .loc 1 25
  .loc 1 25
  .loc 1 25
  mov $0, %rax
  push %rax
  .loc 1 25
  .loc 1 25
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.3
  .loc 1 25
  .loc 1 25
  .loc 1 25
  mov $0, %rax
  push %rax
  .loc 1 25
  .loc 1 25
  .loc 1 25
  .loc 1 25
  .loc 1 25
  .loc 1 25
  mov $1, %rax
  push %rax
  .loc 1 25
  .loc 1 25
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  push %rax
  .loc 1 25
  .loc 1 25
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.3
  mov $0, %rax
  jmp .L.end.3
.L.true.3:
  mov $1, %rax
.L.end.3:
  cmp $0, %rax
  jne .L.true.2
  .loc 1 26
  .loc 1 26
  .loc 1 26
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 26
  .loc 1 26
  mov $65536, %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.2
  mov $0, %rax
  jmp .L.end.2
.L.true.2:
  mov $1, %rax
.L.end.2:
  cmp $0, %rax
  je  .L.else.1
  .loc 1 27
  .loc 1 27
  .loc 1 27
  .loc 1 27
  lea -44(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 27
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ossl_report_alloc_err_inv
  .loc 1 28
  .loc 1 28
  .loc 1 28
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  jmp .L.return.ossl_malloc_align
  jmp .L.end.1
.L.else.1:
.L.end.1:
  .loc 1 39
  .loc 1 39
  .loc 1 39
  .loc 1 39
  .loc 1 39
  lea -44(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 39
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 39
  lea -12(%rbp), %rax
  push %rax
  .loc 1 39
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 39
  lea -16(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  pop %rcx
  pop %r8
  mov $0, %rax
  call ossl_size_add
  cmp $0, %rax
  sete %al
  movzx %al, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call ossl_unlikely
  cmp $0, %rax
  je  .L.else.4
  .loc 1 40
  .loc 1 40
  .loc 1 40
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  jmp .L.return.ossl_malloc_align
  jmp .L.end.4
.L.else.4:
.L.end.4:
  .loc 1 46
  .loc 1 46
  .loc 1 46
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 46
  .loc 1 46
  sub $8, %rsp
  .loc 1 46
  lea -44(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 46
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 46
  lea -12(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call CRYPTO_malloc
  add $8, %rsp
  movsxd %eax, %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 47
  .loc 1 47
  .loc 1 47
  .loc 1 47
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 47
  .loc 1 47
  .loc 1 47
  lea -32(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.5
  .loc 1 48
  .loc 1 48
  .loc 1 48
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  jmp .L.return.ossl_malloc_align
  jmp .L.end.5
.L.else.5:
.L.end.5:
  .loc 1 55
  .loc 1 55
  lea -8(%rbp), %rax
  push %rax
  .loc 1 55
  .loc 1 55
  .loc 1 55
  .loc 1 55
  .loc 1 55
  .loc 1 55
  .loc 1 55
  mov $1, %rax
  push %rax
  .loc 1 55
  .loc 1 55
  .loc 1 55
  .loc 1 55
  mov $1, %rax
  push %rax
  .loc 1 55
  .loc 1 55
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 55
  .loc 1 55
  .loc 1 55
  .loc 1 55
  lea -32(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 65
  .loc 1 65
  lea -8(%rbp), %rax
  push %rax
  .loc 1 65
  .loc 1 65
  .loc 1 65
  .loc 1 65
  .loc 1 65
  .loc 1 65
  .loc 1 65
  .loc 1 65
  .loc 1 65
  mov $1, %rax
  push %rax
  .loc 1 65
  .loc 1 65
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  not %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 65
  .loc 1 65
  .loc 1 65
  lea -8(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 67
  .loc 1 67
  .loc 1 67
  lea -8(%rbp), %rax
  mov (%rax), %rax
  jmp .L.return.ossl_malloc_align
.L.return.ossl_malloc_align:
  mov %rbp, %rsp
  pop %rbp
  ret
