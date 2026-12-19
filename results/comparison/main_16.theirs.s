.file 1 "/home/javier/main.c"
  .globl crypto_stream_keygen
  .text
crypto_stream_keygen:
  push %rbp
  mov %rsp, %rbp
  sub $16, %rsp
  mov %rdi, -8(%rbp)
  .loc 1 48
  .loc 1 48
  .loc 1 48
  .loc 1 48
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 48
  lea crypto_stream_KEYBYTES(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rsi
  pop %rdi
  mov $0, %rax
  call randombytes_buf
.L.return.crypto_stream_keygen:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_stream_xor
  .text
crypto_stream_xor:
  push %rbp
  mov %rsp, %rbp
  sub $48, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %rdx, -24(%rbp)
  mov %rcx, -32(%rbp)
  mov %r8, -40(%rbp)
  .loc 1 42
  .loc 1 42
  .loc 1 42
  .loc 1 42
  .loc 1 42
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 42
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 42
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 42
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 42
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %r8
  pop %rcx
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call crypto_stream_xsalsa20_xor
  jmp .L.return.crypto_stream_xor
.L.return.crypto_stream_xor:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_stream
  .text
crypto_stream:
  push %rbp
  mov %rsp, %rbp
  sub $32, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %rdx, -24(%rbp)
  mov %rcx, -32(%rbp)
  .loc 1 33
  .loc 1 33
  .loc 1 33
  .loc 1 33
  .loc 1 33
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 33
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 33
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 33
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rcx
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call crypto_stream_xsalsa20
  jmp .L.return.crypto_stream
.L.return.crypto_stream:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_stream_primitive
  .text
crypto_stream_primitive:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 26
  .loc 1 26
  .loc 1 26
  .loc 1 26
  lea crypto_stream_PRIMITIVE(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  jmp .L.return.crypto_stream_primitive
.L.return.crypto_stream_primitive:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_stream_messagebytes_max
  .text
crypto_stream_messagebytes_max:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 20
  .loc 1 20
  .loc 1 20
  .loc 1 20
  lea crypto_stream_MESSAGEBYTES_MAX(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_stream_messagebytes_max
.L.return.crypto_stream_messagebytes_max:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_stream_noncebytes
  .text
crypto_stream_noncebytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 14
  .loc 1 14
  .loc 1 14
  .loc 1 14
  lea crypto_stream_NONCEBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_stream_noncebytes
.L.return.crypto_stream_noncebytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_stream_keybytes
  .text
crypto_stream_keybytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 8
  .loc 1 8
  .loc 1 8
  .loc 1 8
  lea crypto_stream_KEYBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_stream_keybytes
.L.return.crypto_stream_keybytes:
  mov %rbp, %rsp
  pop %rbp
  ret
