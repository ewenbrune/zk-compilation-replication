.file 1 "/home/javier/main.c"
  .globl OPENSSL_loongarch_hwcap_P
  .align 4
  .data
OPENSSL_loongarch_hwcap_P:
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .globl OPENSSL_cpuid_setup
  .text
OPENSSL_cpuid_setup:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 16
  .loc 1 16
  .loc 1 16
  lea OPENSSL_loongarch_hwcap_P(%rip), %rax
  push %rax
  .loc 1 16
  .loc 1 16
  .loc 1 16
  lea AT_HWCAP(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  sub $8, %rsp
  call getauxval
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
.L.return.OPENSSL_cpuid_setup:
  mov %rbp, %rsp
  pop %rbp
  ret
