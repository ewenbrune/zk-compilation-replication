.file 1 "/home/javier/main.c"
  .globl crypto_stream_xsalsa20_keygen
  .text
crypto_stream_xsalsa20_keygen:
  push %rbp
  mov %rsp, %rbp
  sub $16, %rsp
  mov %rdi, -8(%rbp)
  .loc 1 65
  .loc 1 65
  .loc 1 65
  .loc 1 65
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 65
  lea crypto_stream_xsalsa20_KEYBYTES(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rsi
  pop %rdi
  mov $0, %rax
  call randombytes_buf
.L.return.crypto_stream_xsalsa20_keygen:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_stream_xsalsa20_messagebytes_max
  .text
crypto_stream_xsalsa20_messagebytes_max:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 59
  .loc 1 59
  .loc 1 59
  .loc 1 59
  lea crypto_stream_xsalsa20_MESSAGEBYTES_MAX(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_stream_xsalsa20_messagebytes_max
.L.return.crypto_stream_xsalsa20_messagebytes_max:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_stream_xsalsa20_noncebytes
  .text
crypto_stream_xsalsa20_noncebytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 53
  .loc 1 53
  .loc 1 53
  .loc 1 53
  lea crypto_stream_xsalsa20_NONCEBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_stream_xsalsa20_noncebytes
.L.return.crypto_stream_xsalsa20_noncebytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_stream_xsalsa20_keybytes
  .text
crypto_stream_xsalsa20_keybytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 47
  .loc 1 47
  .loc 1 47
  .loc 1 47
  lea crypto_stream_xsalsa20_KEYBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_stream_xsalsa20_keybytes
.L.return.crypto_stream_xsalsa20_keybytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_stream_xsalsa20_xor
  .text
crypto_stream_xsalsa20_xor:
  push %rbp
  mov %rsp, %rbp
  sub $48, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %rdx, -24(%rbp)
  mov %rcx, -32(%rbp)
  mov %r8, -40(%rbp)
  .loc 1 41
  .loc 1 41
  .loc 1 41
  .loc 1 41
  .loc 1 41
  .loc 1 41
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 41
  .loc 1 41
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 41
  .loc 1 41
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 41
  .loc 1 41
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 41
  .loc 1 41
  mov $0, %rax
  push %rax
  .loc 1 41
  .loc 1 41
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %r9
  pop %r8
  pop %rcx
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call crypto_stream_xsalsa20_xor_ic
  jmp .L.return.crypto_stream_xsalsa20_xor
.L.return.crypto_stream_xsalsa20_xor:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_stream_xsalsa20_xor_ic
  .text
crypto_stream_xsalsa20_xor_ic:
  push %rbp
  mov %rsp, %rbp
  sub $96, %rsp
  mov %rdi, -48(%rbp)
  mov %rsi, -56(%rbp)
  mov %rdx, -64(%rbp)
  mov %rcx, -72(%rbp)
  mov %r8, -80(%rbp)
  mov %r9, -88(%rbp)
  .loc 1 26
  .loc 1 26
  .loc 1 27
  .loc 1 29
  .loc 1 29
  .loc 1 29
  lea -36(%rbp), %rax
  push %rax
  .loc 1 29
  lea -72(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 29
  lea -88(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 29
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rcx
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call crypto_core_hsalsa20
  .loc 1 30
  .loc 1 30
  lea -4(%rbp), %rax
  push %rax
  .loc 1 30
  .loc 1 30
  .loc 1 30
  lea -48(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 30
  lea -56(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 30
  lea -64(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 30
  .loc 1 30
  .loc 1 30
  .loc 1 30
  .loc 1 30
  mov $1, %rax
  push %rax
  .loc 1 30
  .loc 1 30
  mov $16, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 30
  .loc 1 30
  lea -72(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 30
  lea -80(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 30
  lea -36(%rbp), %rax
  push %rax
  pop %r9
  pop %r8
  pop %rcx
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  sub $8, %rsp
  call crypto_stream_salsa20_xor_ic
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 31
  .loc 1 31
  .loc 1 31
  lea -36(%rbp), %rax
  push %rax
  .loc 1 31
  mov $32, %rax
  push %rax
  pop %rsi
  pop %rdi
  mov $0, %rax
  call sodium_memzero
  .loc 1 33
  .loc 1 33
  .loc 1 33
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_stream_xsalsa20_xor_ic
.L.return.crypto_stream_xsalsa20_xor_ic:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_stream_xsalsa20
  .text
crypto_stream_xsalsa20:
  push %rbp
  mov %rsp, %rbp
  sub $80, %rsp
  mov %rdi, -48(%rbp)
  mov %rsi, -56(%rbp)
  mov %rdx, -64(%rbp)
  mov %rcx, -72(%rbp)
  .loc 1 11
  .loc 1 11
  .loc 1 12
  .loc 1 14
  .loc 1 14
  .loc 1 14
  lea -36(%rbp), %rax
  push %rax
  .loc 1 14
  lea -64(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 14
  lea -72(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 14
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rcx
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call crypto_core_hsalsa20
  .loc 1 15
  .loc 1 15
  lea -4(%rbp), %rax
  push %rax
  .loc 1 15
  .loc 1 15
  .loc 1 15
  lea -48(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 15
  lea -56(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 15
  .loc 1 15
  .loc 1 15
  .loc 1 15
  .loc 1 15
  mov $1, %rax
  push %rax
  .loc 1 15
  .loc 1 15
  mov $16, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 15
  .loc 1 15
  lea -64(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 15
  lea -36(%rbp), %rax
  push %rax
  pop %rcx
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  sub $8, %rsp
  call crypto_stream_salsa20
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 16
  .loc 1 16
  .loc 1 16
  lea -36(%rbp), %rax
  push %rax
  .loc 1 16
  mov $32, %rax
  push %rax
  pop %rsi
  pop %rdi
  mov $0, %rax
  call sodium_memzero
  .loc 1 18
  .loc 1 18
  .loc 1 18
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_stream_xsalsa20
.L.return.crypto_stream_xsalsa20:
  mov %rbp, %rsp
  pop %rbp
  ret
