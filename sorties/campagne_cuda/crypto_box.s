.file 1 "/home/javier/main.c"
  .globl crypto_box_open
  .text
crypto_box_open:
  push %rbp
  mov %rsp, %rbp
  sub $48, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %rdx, -24(%rbp)
  mov %rcx, -32(%rbp)
  mov %r8, -40(%rbp)
  mov %r9, -48(%rbp)
  .loc 1 113
  .loc 1 113
  .loc 1 113
  .loc 1 113
  .loc 1 113
  lea -48(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 113
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 113
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 113
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 113
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 113
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  pop %rcx
  pop %r8
  pop %r9
  mov $0, %rax
  call crypto_box_curve25519xsalsa20poly1305_open
  jmp .L.return.crypto_box_open
.L.return.crypto_box_open:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box
  .text
crypto_box:
  push %rbp
  mov %rsp, %rbp
  sub $48, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %rdx, -24(%rbp)
  mov %rcx, -32(%rbp)
  mov %r8, -40(%rbp)
  mov %r9, -48(%rbp)
  .loc 1 105
  .loc 1 105
  .loc 1 105
  .loc 1 105
  .loc 1 105
  lea -48(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 105
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 105
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 105
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 105
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 105
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  pop %rcx
  pop %r8
  pop %r9
  mov $0, %rax
  call crypto_box_curve25519xsalsa20poly1305
  jmp .L.return.crypto_box
.L.return.crypto_box:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_open_afternm
  .text
crypto_box_open_afternm:
  push %rbp
  mov %rsp, %rbp
  sub $48, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %rdx, -24(%rbp)
  mov %rcx, -32(%rbp)
  mov %r8, -40(%rbp)
  .loc 1 97
  .loc 1 97
  .loc 1 97
  .loc 1 97
  .loc 1 97
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 97
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 97
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 97
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 97
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  pop %rcx
  pop %r8
  mov $0, %rax
  call crypto_box_curve25519xsalsa20poly1305_open_afternm
  jmp .L.return.crypto_box_open_afternm
.L.return.crypto_box_open_afternm:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_afternm
  .text
crypto_box_afternm:
  push %rbp
  mov %rsp, %rbp
  sub $48, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %rdx, -24(%rbp)
  mov %rcx, -32(%rbp)
  mov %r8, -40(%rbp)
  .loc 1 89
  .loc 1 89
  .loc 1 89
  .loc 1 89
  .loc 1 89
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 89
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 89
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 89
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 89
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  pop %rcx
  pop %r8
  mov $0, %rax
  call crypto_box_curve25519xsalsa20poly1305_afternm
  jmp .L.return.crypto_box_afternm
.L.return.crypto_box_afternm:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_beforenm
  .text
crypto_box_beforenm:
  push %rbp
  mov %rsp, %rbp
  sub $32, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %rdx, -24(%rbp)
  .loc 1 81
  .loc 1 81
  .loc 1 81
  .loc 1 81
  .loc 1 81
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 81
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 81
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call crypto_box_curve25519xsalsa20poly1305_beforenm
  jmp .L.return.crypto_box_beforenm
.L.return.crypto_box_beforenm:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_keypair
  .text
crypto_box_keypair:
  push %rbp
  mov %rsp, %rbp
  sub $16, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  .loc 1 74
  .loc 1 74
  .loc 1 74
  .loc 1 74
  .loc 1 74
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 74
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call crypto_box_curve25519xsalsa20poly1305_keypair
  jmp .L.return.crypto_box_keypair
.L.return.crypto_box_keypair:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_seed_keypair
  .text
crypto_box_seed_keypair:
  push %rbp
  mov %rsp, %rbp
  sub $32, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %rdx, -24(%rbp)
  .loc 1 68
  .loc 1 68
  .loc 1 68
  .loc 1 68
  .loc 1 68
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 68
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 68
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call crypto_box_curve25519xsalsa20poly1305_seed_keypair
  jmp .L.return.crypto_box_seed_keypair
.L.return.crypto_box_seed_keypair:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_primitive
  .text
crypto_box_primitive:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 61
  .loc 1 61
  .loc 1 61
  .loc 1 61
  lea crypto_box_PRIMITIVE(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  jmp .L.return.crypto_box_primitive
.L.return.crypto_box_primitive:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_messagebytes_max
  .text
crypto_box_messagebytes_max:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 55
  .loc 1 55
  .loc 1 55
  .loc 1 55
  lea crypto_box_MESSAGEBYTES_MAX(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_box_messagebytes_max
.L.return.crypto_box_messagebytes_max:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_macbytes
  .text
crypto_box_macbytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 49
  .loc 1 49
  .loc 1 49
  .loc 1 49
  lea crypto_box_MACBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_box_macbytes
.L.return.crypto_box_macbytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_boxzerobytes
  .text
crypto_box_boxzerobytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 43
  .loc 1 43
  .loc 1 43
  .loc 1 43
  lea crypto_box_BOXZEROBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_box_boxzerobytes
.L.return.crypto_box_boxzerobytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_zerobytes
  .text
crypto_box_zerobytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 37
  .loc 1 37
  .loc 1 37
  .loc 1 37
  lea crypto_box_ZEROBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_box_zerobytes
.L.return.crypto_box_zerobytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_noncebytes
  .text
crypto_box_noncebytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  lea crypto_box_NONCEBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_box_noncebytes
.L.return.crypto_box_noncebytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_beforenmbytes
  .text
crypto_box_beforenmbytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 25
  .loc 1 25
  .loc 1 25
  .loc 1 25
  lea crypto_box_BEFORENMBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_box_beforenmbytes
.L.return.crypto_box_beforenmbytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_secretkeybytes
  .text
crypto_box_secretkeybytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 19
  .loc 1 19
  .loc 1 19
  .loc 1 19
  lea crypto_box_SECRETKEYBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_box_secretkeybytes
.L.return.crypto_box_secretkeybytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_publickeybytes
  .text
crypto_box_publickeybytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 13
  .loc 1 13
  .loc 1 13
  .loc 1 13
  lea crypto_box_PUBLICKEYBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_box_publickeybytes
.L.return.crypto_box_publickeybytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_seedbytes
  .text
crypto_box_seedbytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 7
  .loc 1 7
  .loc 1 7
  .loc 1 7
  lea crypto_box_SEEDBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_box_seedbytes
.L.return.crypto_box_seedbytes:
  mov %rbp, %rsp
  pop %rbp
  ret
