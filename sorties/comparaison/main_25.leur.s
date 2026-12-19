.file 1 "/home/javier/main.c"
  .globl crypto_secretbox_xsalsa20poly1305_keygen
  .text
crypto_secretbox_xsalsa20poly1305_keygen:
  push %rbp
  mov %rsp, %rbp
  sub $16, %rsp
  mov %rdi, -8(%rbp)
  .loc 1 90
  .loc 1 90
  .loc 1 90
  .loc 1 90
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 90
  lea crypto_secretbox_xsalsa20poly1305_KEYBYTES(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rsi
  pop %rdi
  mov $0, %rax
  call randombytes_buf
.L.return.crypto_secretbox_xsalsa20poly1305_keygen:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_secretbox_xsalsa20poly1305_messagebytes_max
  .text
crypto_secretbox_xsalsa20poly1305_messagebytes_max:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 84
  .loc 1 84
  .loc 1 84
  .loc 1 84
  lea crypto_secretbox_xsalsa20poly1305_MESSAGEBYTES_MAX(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_secretbox_xsalsa20poly1305_messagebytes_max
.L.return.crypto_secretbox_xsalsa20poly1305_messagebytes_max:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_secretbox_xsalsa20poly1305_macbytes
  .text
crypto_secretbox_xsalsa20poly1305_macbytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 78
  .loc 1 78
  .loc 1 78
  .loc 1 78
  lea crypto_secretbox_xsalsa20poly1305_MACBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_secretbox_xsalsa20poly1305_macbytes
.L.return.crypto_secretbox_xsalsa20poly1305_macbytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_secretbox_xsalsa20poly1305_boxzerobytes
  .text
crypto_secretbox_xsalsa20poly1305_boxzerobytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 72
  .loc 1 72
  .loc 1 72
  .loc 1 72
  lea crypto_secretbox_xsalsa20poly1305_BOXZEROBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_secretbox_xsalsa20poly1305_boxzerobytes
.L.return.crypto_secretbox_xsalsa20poly1305_boxzerobytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_secretbox_xsalsa20poly1305_zerobytes
  .text
crypto_secretbox_xsalsa20poly1305_zerobytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 66
  .loc 1 66
  .loc 1 66
  .loc 1 66
  lea crypto_secretbox_xsalsa20poly1305_ZEROBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_secretbox_xsalsa20poly1305_zerobytes
.L.return.crypto_secretbox_xsalsa20poly1305_zerobytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_secretbox_xsalsa20poly1305_noncebytes
  .text
crypto_secretbox_xsalsa20poly1305_noncebytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 60
  .loc 1 60
  .loc 1 60
  .loc 1 60
  lea crypto_secretbox_xsalsa20poly1305_NONCEBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_secretbox_xsalsa20poly1305_noncebytes
.L.return.crypto_secretbox_xsalsa20poly1305_noncebytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_secretbox_xsalsa20poly1305_keybytes
  .text
crypto_secretbox_xsalsa20poly1305_keybytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 54
  .loc 1 54
  .loc 1 54
  .loc 1 54
  lea crypto_secretbox_xsalsa20poly1305_KEYBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_secretbox_xsalsa20poly1305_keybytes
.L.return.crypto_secretbox_xsalsa20poly1305_keybytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_secretbox_xsalsa20poly1305_open
  .text
crypto_secretbox_xsalsa20poly1305_open:
  push %rbp
  mov %rsp, %rbp
  sub $96, %rsp
  mov %rdi, -56(%rbp)
  mov %rsi, -64(%rbp)
  mov %rdx, -72(%rbp)
  mov %rcx, -80(%rbp)
  mov %r8, -88(%rbp)
  .loc 1 32
  .loc 1 32
  .loc 1 33
  .loc 1 35
  .loc 1 35
  .loc 1 35
  .loc 1 35
  mov $32, %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 35
  .loc 1 35
  lea -72(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setb %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.1
  .loc 1 36
  .loc 1 36
  .loc 1 36
  .loc 1 36
  .loc 1 36
  .loc 1 36
  mov $1, %rax
  neg %rax
  jmp .L.return.crypto_secretbox_xsalsa20poly1305_open
  jmp .L.end.1
.L.else.1:
.L.end.1:
  .loc 1 38
  .loc 1 38
  .loc 1 38
  lea -44(%rbp), %rax
  push %rax
  .loc 1 38
  mov $32, %rax
  push %rax
  .loc 1 38
  lea -80(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 38
  lea -88(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rcx
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call crypto_stream_xsalsa20
  .loc 1 39
  .loc 1 40
  .loc 1 40
  .loc 1 40
  mov $0, %rax
  push %rax
  .loc 1 39
  .loc 1 39
  .loc 1 39
  .loc 1 39
  .loc 1 39
  .loc 1 39
  .loc 1 39
  mov $1, %rax
  push %rax
  .loc 1 39
  .loc 1 39
  mov $16, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 39
  .loc 1 39
  lea -64(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 39
  .loc 1 39
  .loc 1 39
  .loc 1 39
  .loc 1 39
  mov $1, %rax
  push %rax
  .loc 1 39
  .loc 1 39
  mov $32, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 39
  .loc 1 39
  lea -64(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 40
  .loc 1 40
  .loc 1 40
  mov $32, %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 40
  .loc 1 40
  lea -72(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  sub %rdi, %rax
  push %rax
  .loc 1 40
  lea -44(%rbp), %rax
  push %rax
  pop %rcx
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  sub $8, %rsp
  call crypto_onetimeauth_poly1305_verify
  add $8, %rsp
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.2
  .loc 1 41
  .loc 1 41
  .loc 1 41
  .loc 1 41
  .loc 1 41
  .loc 1 41
  mov $1, %rax
  neg %rax
  jmp .L.return.crypto_secretbox_xsalsa20poly1305_open
  jmp .L.end.2
.L.else.2:
.L.end.2:
  .loc 1 43
  .loc 1 43
  lea ACQUIRE_FENCE(%rip), %rax
  movsxd (%rax), %rax
  .loc 1 44
  .loc 1 44
  .loc 1 44
  lea -56(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 44
  lea -64(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 44
  lea -72(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 44
  lea -80(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 44
  lea -88(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %r8
  pop %rcx
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call crypto_stream_xsalsa20_xor
  .loc 1 45
  .loc 1 45
  .loc 1 45
  lea -12(%rbp), %rax
  push %rax
  .loc 1 45
  .loc 1 45
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
.L.begin.3:
  .loc 1 45
  .loc 1 45
  .loc 1 45
  mov $32, %rax
  push %rax
  .loc 1 45
  .loc 1 45
  lea -12(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..2
  .loc 1 46
  .loc 1 46
  .loc 1 46
  .loc 1 46
  .loc 1 46
  .loc 1 46
  .loc 1 46
  .loc 1 46
  mov $1, %rax
  push %rax
  .loc 1 46
  .loc 1 46
  lea -12(%rbp), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 46
  .loc 1 46
  lea -56(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 46
  .loc 1 46
  mov $0, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
.L..3:
  .loc 1 45
  .loc 1 45
  lea -8(%rbp), %rax
  push %rax
  .loc 1 45
  .loc 1 45
  lea -12(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 45
  .loc 1 45
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 45
  .loc 1 45
  .loc 1 45
  .loc 1 45
  mov $1, %rax
  push %rax
  .loc 1 45
  .loc 1 45
  .loc 1 45
  lea -8(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.begin.3
.L..2:
  .loc 1 48
  .loc 1 48
  .loc 1 48
  mov $0, %rax
  jmp .L.return.crypto_secretbox_xsalsa20poly1305_open
.L.return.crypto_secretbox_xsalsa20poly1305_open:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_secretbox_xsalsa20poly1305
  .text
crypto_secretbox_xsalsa20poly1305:
  push %rbp
  mov %rsp, %rbp
  sub $64, %rsp
  mov %rdi, -24(%rbp)
  mov %rsi, -32(%rbp)
  mov %rdx, -40(%rbp)
  mov %rcx, -48(%rbp)
  mov %r8, -56(%rbp)
  .loc 1 13
  .loc 1 13
  .loc 1 15
  .loc 1 15
  .loc 1 15
  .loc 1 15
  mov $32, %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 15
  .loc 1 15
  lea -40(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setb %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.4
  .loc 1 16
  .loc 1 16
  .loc 1 16
  .loc 1 16
  .loc 1 16
  .loc 1 16
  mov $1, %rax
  neg %rax
  jmp .L.return.crypto_secretbox_xsalsa20poly1305
  jmp .L.end.4
.L.else.4:
.L.end.4:
  .loc 1 18
  .loc 1 18
  .loc 1 18
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 18
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 18
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 18
  lea -48(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 18
  lea -56(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %r8
  pop %rcx
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call crypto_stream_xsalsa20_xor
  .loc 1 19
  .loc 1 19
  .loc 1 19
  .loc 1 19
  .loc 1 19
  .loc 1 19
  .loc 1 19
  mov $1, %rax
  push %rax
  .loc 1 19
  .loc 1 19
  mov $16, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 19
  .loc 1 19
  lea -24(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 19
  .loc 1 19
  .loc 1 19
  .loc 1 19
  .loc 1 19
  mov $1, %rax
  push %rax
  .loc 1 19
  .loc 1 19
  mov $32, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 19
  .loc 1 19
  lea -24(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 19
  .loc 1 19
  .loc 1 19
  mov $32, %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 19
  .loc 1 19
  lea -40(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  sub %rdi, %rax
  push %rax
  .loc 1 19
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rcx
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call crypto_onetimeauth_poly1305
  .loc 1 20
  .loc 1 20
  .loc 1 20
  lea -12(%rbp), %rax
  push %rax
  .loc 1 20
  .loc 1 20
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
.L.begin.5:
  .loc 1 20
  .loc 1 20
  .loc 1 20
  mov $16, %rax
  push %rax
  .loc 1 20
  .loc 1 20
  lea -12(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..0
  .loc 1 21
  .loc 1 21
  .loc 1 21
  .loc 1 21
  .loc 1 21
  .loc 1 21
  .loc 1 21
  .loc 1 21
  mov $1, %rax
  push %rax
  .loc 1 21
  .loc 1 21
  lea -12(%rbp), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 21
  .loc 1 21
  lea -24(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 21
  .loc 1 21
  mov $0, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
.L..1:
  .loc 1 20
  .loc 1 20
  lea -8(%rbp), %rax
  push %rax
  .loc 1 20
  .loc 1 20
  lea -12(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 20
  .loc 1 20
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 20
  .loc 1 20
  .loc 1 20
  .loc 1 20
  mov $1, %rax
  push %rax
  .loc 1 20
  .loc 1 20
  .loc 1 20
  lea -8(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.begin.5
.L..0:
  .loc 1 23
  .loc 1 23
  .loc 1 23
  mov $0, %rax
  jmp .L.return.crypto_secretbox_xsalsa20poly1305
.L.return.crypto_secretbox_xsalsa20poly1305:
  mov %rbp, %rsp
  pop %rbp
  ret
