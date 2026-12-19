.file 1 "/home/javier/main.c"
  .globl ecp_nistz256_from_mont
  .text
ecp_nistz256_from_mont:
  push %rbp
  mov %rsp, %rbp
  sub $48, %rsp
  mov %rdi, -40(%rbp)
  mov %rsi, -48(%rbp)
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  mov $32, %rcx
  lea -32(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  mov $8, %rax
  push %rax
  .loc 1 31
  .loc 1 31
  mov $0, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 31
  .loc 1 31
  lea -32(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 31
  .loc 1 31
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  mov $8, %rax
  push %rax
  .loc 1 31
  .loc 1 31
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 31
  .loc 1 31
  lea -32(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 31
  .loc 1 31
  mov $0, %rax
  movsxd %eax, %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  mov $8, %rax
  push %rax
  .loc 1 31
  .loc 1 31
  mov $2, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 31
  .loc 1 31
  lea -32(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 31
  .loc 1 31
  mov $0, %rax
  movsxd %eax, %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  mov $8, %rax
  push %rax
  .loc 1 31
  .loc 1 31
  mov $3, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 31
  .loc 1 31
  lea -32(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 31
  .loc 1 31
  mov $0, %rax
  movsxd %eax, %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 33
  .loc 1 33
  .loc 1 33
  .loc 1 33
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 33
  .loc 1 33
  lea -48(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 33
  .loc 1 33
  lea -32(%rbp), %rax
  push %rax
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call ecp_nistz256_mul_mont
.L.return.ecp_nistz256_from_mont:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl ecp_nistz256_to_mont
  .text
ecp_nistz256_to_mont:
  push %rbp
  mov %rsp, %rbp
  sub $48, %rsp
  mov %rdi, -40(%rbp)
  mov %rsi, -48(%rbp)
  .loc 1 20
  .loc 1 23
  .loc 1 23
  .loc 1 20
  .loc 1 20
  mov $32, %rcx
  lea -32(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 20
  .loc 1 20
  .loc 1 20
  .loc 1 20
  .loc 1 20
  .loc 1 20
  .loc 1 20
  .loc 1 20
  .loc 1 20
  .loc 1 20
  .loc 1 20
  mov $8, %rax
  push %rax
  .loc 1 20
  .loc 1 20
  mov $0, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 20
  .loc 1 20
  lea -32(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 20
  .loc 1 20
  mov $3, %rax
  mov %eax, %eax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 20
  .loc 1 20
  .loc 1 20
  .loc 1 20
  .loc 1 20
  .loc 1 20
  mov $8, %rax
  push %rax
  .loc 1 20
  .loc 1 20
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 20
  .loc 1 20
  lea -32(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 21
  .loc 1 21
  mov $4294967295, %rax
  mov %eax, %eax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 20
  .loc 1 20
  .loc 1 20
  .loc 1 20
  .loc 1 20
  .loc 1 20
  mov $8, %rax
  push %rax
  .loc 1 20
  .loc 1 20
  mov $2, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 20
  .loc 1 20
  lea -32(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 22
  .loc 1 22
  mov $4294967295, %rax
  mov %eax, %eax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 20
  .loc 1 20
  .loc 1 20
  .loc 1 20
  .loc 1 20
  .loc 1 20
  mov $8, %rax
  push %rax
  .loc 1 20
  .loc 1 20
  mov $3, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 20
  .loc 1 20
  lea -32(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 23
  .loc 1 23
  mov $4294967295, %rax
  mov %eax, %eax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 25
  .loc 1 25
  .loc 1 25
  .loc 1 25
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 25
  .loc 1 25
  lea -48(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 25
  .loc 1 25
  lea -32(%rbp), %rax
  push %rax
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call ecp_nistz256_mul_mont
.L.return.ecp_nistz256_to_mont:
  mov %rbp, %rsp
  pop %rbp
  ret
