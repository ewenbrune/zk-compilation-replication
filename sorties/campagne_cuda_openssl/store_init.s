.file 1 "/home/javier/main.c"
  .globl ossl_store_cleanup_int
  .text
ossl_store_cleanup_int:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 15
  .loc 1 15
  .loc 1 15
  mov $0, %rax
  call ossl_store_destroy_loaders_int
.L.return.ossl_store_cleanup_int:
  mov %rbp, %rsp
  pop %rbp
  ret
