.file 1 "/home/javier/main.c"
  .globl crypto_stream_xchacha20_keygen
  .text
crypto_stream_xchacha20_keygen:
  push %rbp
  mov %rsp, %rbp
  sub $16, %rsp
  mov %rdi, -8(%rbp)
  .loc 1 68
  .loc 1 68
  .loc 1 68
  .loc 1 68
  lea crypto_stream_xchacha20_KEYBYTES(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 68
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call randombytes_buf
.L.return.crypto_stream_xchacha20_keygen:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_stream_xchacha20_xor
  .text
crypto_stream_xchacha20_xor:
  push %rbp
  mov %rsp, %rbp
  sub $48, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %rdx, -24(%rbp)
  mov %rcx, -32(%rbp)
  mov %r8, -40(%rbp)
  .loc 1 61
  .loc 1 61
  .loc 1 61
  .loc 1 61
  .loc 1 61
  .loc 1 61
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 61
  .loc 1 61
  mov $0, %rax
  mov %eax, %eax
  push %rax
  .loc 1 61
  .loc 1 61
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 61
  .loc 1 61
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 61
  .loc 1 61
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 61
  .loc 1 61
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
  call crypto_stream_xchacha20_xor_ic
  jmp .L.return.crypto_stream_xchacha20_xor
.L.return.crypto_stream_xchacha20_xor:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_stream_xchacha20_xor_ic
  .text
crypto_stream_xchacha20_xor_ic:
  push %rbp
  mov %rsp, %rbp
  sub $96, %rsp
  mov %rdi, -56(%rbp)
  mov %rsi, -64(%rbp)
  mov %rdx, -72(%rbp)
  mov %rcx, -80(%rbp)
  mov %r8, -88(%rbp)
  mov %r9, -96(%rbp)
  .loc 1 49
  .loc 1 49
  .loc 1 51
  .loc 1 51
  .loc 1 51
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 51
  lea -96(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 51
  lea -80(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 51
  lea -42(%rbp), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  pop %rcx
  mov $0, %rax
  call crypto_core_hchacha20
  .loc 1 52
  .loc 1 52
  .loc 1 52
  .loc 1 53
  lea -42(%rbp), %rax
  push %rax
  .loc 1 53
  lea -88(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 53
  .loc 1 53
  .loc 1 53
  .loc 1 53
  .loc 1 53
  mov $1, %rax
  push %rax
  .loc 1 53
  .loc 1 53
  lea crypto_core_hchacha20_INPUTBYTES(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 53
  .loc 1 53
  lea -80(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 53
  lea -72(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 53
  lea -64(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 53
  lea -56(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  pop %rcx
  pop %r8
  pop %r9
  mov $0, %rax
  call crypto_stream_chacha20_xor_ic
  jmp .L.return.crypto_stream_xchacha20_xor_ic
.L.return.crypto_stream_xchacha20_xor_ic:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_stream_xchacha20
  .text
crypto_stream_xchacha20:
  push %rbp
  mov %rsp, %rbp
  sub $80, %rsp
  mov %rdi, -56(%rbp)
  mov %rsi, -64(%rbp)
  mov %rdx, -72(%rbp)
  mov %rcx, -80(%rbp)
  .loc 1 32
  .loc 1 32
  .loc 1 34
  .loc 1 34
  .loc 1 34
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 34
  lea -80(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 34
  lea -72(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 34
  lea -42(%rbp), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  pop %rcx
  mov $0, %rax
  call crypto_core_hchacha20
  .loc 1 35
  .loc 1 35
  .loc 1 35
  .loc 1 35
  .loc 1 35
  mov $42, %rax
  push %rax
  .loc 1 35
  .loc 1 35
  lea crypto_stream_chacha20_KEYBYTES(%rip), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setle %al
  movzb %al, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call COMPILER_ASSERT
  .loc 1 36
  .loc 1 36
  .loc 1 36
  .loc 1 37
  .loc 1 37
  .loc 1 38
  .loc 1 38
  lea crypto_core_hchacha20_INPUTBYTES(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 37
  .loc 1 37
  lea crypto_stream_xchacha20_NONCEBYTES(%rip), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  push %rax
  .loc 1 36
  .loc 1 36
  lea crypto_stream_chacha20_NONCEBYTES(%rip), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call COMPILER_ASSERT
  .loc 1 40
  .loc 1 40
  .loc 1 40
  .loc 1 41
  lea -42(%rbp), %rax
  push %rax
  .loc 1 40
  .loc 1 40
  .loc 1 40
  .loc 1 40
  .loc 1 40
  mov $1, %rax
  push %rax
  .loc 1 40
  .loc 1 40
  lea crypto_core_hchacha20_INPUTBYTES(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 40
  .loc 1 40
  lea -72(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 40
  lea -64(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 40
  lea -56(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  pop %rcx
  mov $0, %rax
  call crypto_stream_chacha20
  jmp .L.return.crypto_stream_xchacha20
.L.return.crypto_stream_xchacha20:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_stream_xchacha20_messagebytes_max
  .text
crypto_stream_xchacha20_messagebytes_max:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 25
  .loc 1 25
  .loc 1 25
  .loc 1 25
  lea crypto_stream_xchacha20_MESSAGEBYTES_MAX(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_stream_xchacha20_messagebytes_max
.L.return.crypto_stream_xchacha20_messagebytes_max:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_stream_xchacha20_noncebytes
  .text
crypto_stream_xchacha20_noncebytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 19
  .loc 1 19
  .loc 1 19
  .loc 1 19
  lea crypto_stream_xchacha20_NONCEBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_stream_xchacha20_noncebytes
.L.return.crypto_stream_xchacha20_noncebytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_stream_xchacha20_keybytes
  .text
crypto_stream_xchacha20_keybytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 13
  .loc 1 13
  .loc 1 13
  .loc 1 13
  lea crypto_stream_xchacha20_KEYBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_stream_xchacha20_keybytes
.L.return.crypto_stream_xchacha20_keybytes:
  mov %rbp, %rsp
  pop %rbp
  ret
