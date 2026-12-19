.file 1 "/home/javier/main.c"
  .globl FMT_istext
  .text
FMT_istext:
  push %rbp
  mov %rsp, %rbp
  sub $16, %rsp
  mov %edi, -4(%rbp)
  .loc 1 14
  .loc 1 14
  .loc 1 14
  .loc 1 14
  .loc 1 14
  .loc 1 14
  lea B_FORMAT_TEXT(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 14
  .loc 1 14
  .loc 1 14
  .loc 1 14
  lea B_FORMAT_TEXT(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 14
  .loc 1 14
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  jmp .L.return.FMT_istext
.L.return.FMT_istext:
  mov %rbp, %rsp
  pop %rbp
  ret
