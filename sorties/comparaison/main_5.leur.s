.file 1 "/home/javier/main.c"
  .globl crypto_core_hsalsa20_constbytes
  .text
crypto_core_hsalsa20_constbytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 20
  .loc 1 20
  .loc 1 20
  .loc 1 20
  lea crypto_core_hsalsa20_CONSTBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_core_hsalsa20_constbytes
.L.return.crypto_core_hsalsa20_constbytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_core_hsalsa20_keybytes
  .text
crypto_core_hsalsa20_keybytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 15
  .loc 1 15
  .loc 1 15
  .loc 1 15
  lea crypto_core_hsalsa20_KEYBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_core_hsalsa20_keybytes
.L.return.crypto_core_hsalsa20_keybytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_core_hsalsa20_inputbytes
  .text
crypto_core_hsalsa20_inputbytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 10
  .loc 1 10
  .loc 1 10
  .loc 1 10
  lea crypto_core_hsalsa20_INPUTBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_core_hsalsa20_inputbytes
.L.return.crypto_core_hsalsa20_inputbytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_core_hsalsa20_outputbytes
  .text
crypto_core_hsalsa20_outputbytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 5
  .loc 1 5
  .loc 1 5
  .loc 1 5
  lea crypto_core_hsalsa20_OUTPUTBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_core_hsalsa20_outputbytes
.L.return.crypto_core_hsalsa20_outputbytes:
  mov %rbp, %rsp
  pop %rbp
  ret
