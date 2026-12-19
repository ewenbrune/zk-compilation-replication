.file 1 "/home/javier/main.c"
  .globl crypto_stream_salsa208_keygen
  .text
crypto_stream_salsa208_keygen:
  push %rbp
  mov %rsp, %rbp
  sub $16, %rsp
  mov %rdi, -8(%rbp)
  .loc 1 25
  .loc 1 25
  .loc 1 25
  .loc 1 25
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 25
  lea crypto_stream_salsa208_KEYBYTES(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rsi
  pop %rdi
  mov $0, %rax
  call randombytes_buf
.L.return.crypto_stream_salsa208_keygen:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_stream_salsa208_messagebytes_max
  .text
crypto_stream_salsa208_messagebytes_max:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 19
  .loc 1 19
  .loc 1 19
  .loc 1 19
  lea crypto_stream_salsa208_MESSAGEBYTES_MAX(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_stream_salsa208_messagebytes_max
.L.return.crypto_stream_salsa208_messagebytes_max:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_stream_salsa208_noncebytes
  .text
crypto_stream_salsa208_noncebytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 13
  .loc 1 13
  .loc 1 13
  .loc 1 13
  lea crypto_stream_salsa208_NONCEBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_stream_salsa208_noncebytes
.L.return.crypto_stream_salsa208_noncebytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_stream_salsa208_keybytes
  .text
crypto_stream_salsa208_keybytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 7
  .loc 1 7
  .loc 1 7
  .loc 1 7
  lea crypto_stream_salsa208_KEYBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_stream_salsa208_keybytes
.L.return.crypto_stream_salsa208_keybytes:
  mov %rbp, %rsp
  pop %rbp
  ret
