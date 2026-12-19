.file 1 "/home/javier/main.c"
  .globl OPENSSL_init
  .text
OPENSSL_init:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 20
  .loc 1 20
  jmp .L.return.OPENSSL_init
.L.return.OPENSSL_init:
  mov %rbp, %rsp
  pop %rbp
  ret
