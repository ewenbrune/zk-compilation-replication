.file 1 "/home/javier/main.c"
  .globl RSA_padding_check_none
  .text
RSA_padding_check_none:
  push %rbp
  mov %rsp, %rbp
  sub $32, %rsp
  mov %rdi, -8(%rbp)
  mov %esi, -12(%rbp)
  mov %rdx, -24(%rbp)
  mov %ecx, -28(%rbp)
  mov %r8d, -32(%rbp)
  .loc 1 41
  .loc 1 41
  .loc 1 41
  .loc 1 41
  .loc 1 41
  lea -28(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 41
  .loc 1 41
  lea -12(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.1
  .loc 1 42
  .loc 1 42
  .loc 1 42
  .loc 1 42
  lea RSA_R_DATA_TOO_LARGE(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 42
  lea ERR_LIB_RSA(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ERR_raise
  .loc 1 43
  .loc 1 43
  .loc 1 43
  .loc 1 43
  .loc 1 43
  mov $1, %rax
  neg %rax
  jmp .L.return.RSA_padding_check_none
  jmp .L.end.1
.L.else.1:
.L.end.1:
  .loc 1 46
  .loc 1 46
  .loc 1 46
  .loc 1 46
  .loc 1 46
  lea -28(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 46
  .loc 1 46
  lea -12(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  push %rax
  .loc 1 46
  mov $0, %rax
  push %rax
  .loc 1 46
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call memset
  .loc 1 47
  .loc 1 47
  .loc 1 47
  lea -28(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 47
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 47
  .loc 1 47
  .loc 1 47
  .loc 1 47
  mov $1, %rax
  push %rax
  .loc 1 47
  .loc 1 47
  lea -28(%rbp), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 47
  .loc 1 47
  .loc 1 47
  .loc 1 47
  .loc 1 47
  mov $1, %rax
  push %rax
  .loc 1 47
  .loc 1 47
  lea -12(%rbp), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 47
  .loc 1 47
  lea -8(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  sub %rdi, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call memcpy
  .loc 1 48
  .loc 1 48
  .loc 1 48
  lea -12(%rbp), %rax
  movsxd (%rax), %rax
  jmp .L.return.RSA_padding_check_none
.L.return.RSA_padding_check_none:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl RSA_padding_add_none
  .text
RSA_padding_add_none:
  push %rbp
  mov %rsp, %rbp
  sub $32, %rsp
  mov %rdi, -8(%rbp)
  mov %esi, -12(%rbp)
  mov %rdx, -24(%rbp)
  mov %ecx, -28(%rbp)
  .loc 1 23
  .loc 1 23
  .loc 1 23
  .loc 1 23
  .loc 1 23
  lea -28(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 23
  .loc 1 23
  lea -12(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.2
  .loc 1 24
  .loc 1 24
  .loc 1 24
  .loc 1 24
  lea RSA_R_DATA_TOO_LARGE_FOR_KEY_SIZE(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 24
  lea ERR_LIB_RSA(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ERR_raise
  .loc 1 25
  .loc 1 25
  .loc 1 25
  mov $0, %rax
  jmp .L.return.RSA_padding_add_none
  jmp .L.end.2
.L.else.2:
.L.end.2:
  .loc 1 28
  .loc 1 28
  .loc 1 28
  .loc 1 28
  lea -12(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 28
  .loc 1 28
  lea -28(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.3
  .loc 1 29
  .loc 1 29
  .loc 1 29
  .loc 1 29
  lea RSA_R_DATA_TOO_SMALL_FOR_KEY_SIZE(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 29
  lea ERR_LIB_RSA(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ERR_raise
  .loc 1 30
  .loc 1 30
  .loc 1 30
  mov $0, %rax
  jmp .L.return.RSA_padding_add_none
  jmp .L.end.3
.L.else.3:
.L.end.3:
  .loc 1 33
  .loc 1 33
  .loc 1 33
  .loc 1 33
  lea -28(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 33
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 33
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call memcpy
  .loc 1 34
  .loc 1 34
  .loc 1 34
  mov $1, %rax
  jmp .L.return.RSA_padding_add_none
.L.return.RSA_padding_add_none:
  mov %rbp, %rsp
  pop %rbp
  ret
