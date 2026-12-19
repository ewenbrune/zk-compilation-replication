.file 1 "/home/javier/main.c"
  .globl crypto_secretbox_keygen
  .text
crypto_secretbox_keygen:
  push %rbp
  mov %rsp, %rbp
  sub $16, %rsp
  mov %rdi, -8(%rbp)
  .loc 1 66
  .loc 1 66
  .loc 1 66
  .loc 1 66
  lea crypto_secretbox_KEYBYTES(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 66
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call randombytes_buf
.L.return.crypto_secretbox_keygen:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_secretbox_open
  .text
crypto_secretbox_open:
  push %rbp
  mov %rsp, %rbp
  sub $48, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %rdx, -24(%rbp)
  mov %rcx, -32(%rbp)
  mov %r8, -40(%rbp)
  .loc 1 60
  .loc 1 60
  .loc 1 60
  .loc 1 60
  .loc 1 60
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 60
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 60
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 60
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 60
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  pop %rcx
  pop %r8
  mov $0, %rax
  call crypto_secretbox_xsalsa20poly1305_open
  jmp .L.return.crypto_secretbox_open
.L.return.crypto_secretbox_open:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_secretbox
  .text
crypto_secretbox:
  push %rbp
  mov %rsp, %rbp
  sub $48, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %rdx, -24(%rbp)
  mov %rcx, -32(%rbp)
  mov %r8, -40(%rbp)
  .loc 1 52
  .loc 1 52
  .loc 1 52
  .loc 1 52
  .loc 1 52
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 52
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 52
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 52
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 52
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  pop %rcx
  pop %r8
  mov $0, %rax
  call crypto_secretbox_xsalsa20poly1305
  jmp .L.return.crypto_secretbox
.L.return.crypto_secretbox:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_secretbox_primitive
  .text
crypto_secretbox_primitive:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 44
  .loc 1 44
  .loc 1 44
  .loc 1 44
  lea crypto_secretbox_PRIMITIVE(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  jmp .L.return.crypto_secretbox_primitive
.L.return.crypto_secretbox_primitive:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_secretbox_messagebytes_max
  .text
crypto_secretbox_messagebytes_max:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 38
  .loc 1 38
  .loc 1 38
  .loc 1 38
  lea crypto_secretbox_MESSAGEBYTES_MAX(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_secretbox_messagebytes_max
.L.return.crypto_secretbox_messagebytes_max:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_secretbox_macbytes
  .text
crypto_secretbox_macbytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 32
  .loc 1 32
  .loc 1 32
  .loc 1 32
  lea crypto_secretbox_MACBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_secretbox_macbytes
.L.return.crypto_secretbox_macbytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_secretbox_boxzerobytes
  .text
crypto_secretbox_boxzerobytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 26
  .loc 1 26
  .loc 1 26
  .loc 1 26
  lea crypto_secretbox_BOXZEROBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_secretbox_boxzerobytes
.L.return.crypto_secretbox_boxzerobytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_secretbox_zerobytes
  .text
crypto_secretbox_zerobytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 20
  .loc 1 20
  .loc 1 20
  .loc 1 20
  lea crypto_secretbox_ZEROBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_secretbox_zerobytes
.L.return.crypto_secretbox_zerobytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_secretbox_noncebytes
  .text
crypto_secretbox_noncebytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 14
  .loc 1 14
  .loc 1 14
  .loc 1 14
  lea crypto_secretbox_NONCEBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_secretbox_noncebytes
.L.return.crypto_secretbox_noncebytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_secretbox_keybytes
  .text
crypto_secretbox_keybytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 8
  .loc 1 8
  .loc 1 8
  .loc 1 8
  lea crypto_secretbox_KEYBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_secretbox_keybytes
.L.return.crypto_secretbox_keybytes:
  mov %rbp, %rsp
  pop %rbp
  ret
