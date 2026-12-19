.file 1 "/home/javier/main.c"
  .globl crypto_core_hchacha20_constbytes
  .text
crypto_core_hchacha20_constbytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 92
  .loc 1 92
  .loc 1 92
  .loc 1 92
  lea crypto_core_hchacha20_CONSTBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_core_hchacha20_constbytes
.L.return.crypto_core_hchacha20_constbytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_core_hchacha20_keybytes
  .text
crypto_core_hchacha20_keybytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 86
  .loc 1 86
  .loc 1 86
  .loc 1 86
  lea crypto_core_hchacha20_KEYBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_core_hchacha20_keybytes
.L.return.crypto_core_hchacha20_keybytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_core_hchacha20_inputbytes
  .text
crypto_core_hchacha20_inputbytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 80
  .loc 1 80
  .loc 1 80
  .loc 1 80
  lea crypto_core_hchacha20_INPUTBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_core_hchacha20_inputbytes
.L.return.crypto_core_hchacha20_inputbytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_core_hchacha20_outputbytes
  .text
crypto_core_hchacha20_outputbytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 74
  .loc 1 74
  .loc 1 74
  .loc 1 74
  lea crypto_core_hchacha20_OUTPUTBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_core_hchacha20_outputbytes
.L.return.crypto_core_hchacha20_outputbytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_core_hchacha20
  .text
crypto_core_hchacha20:
  push %rbp
  mov %rsp, %rbp
  sub $112, %rsp
  mov %rdi, -88(%rbp)
  mov %rsi, -96(%rbp)
  mov %rdx, -104(%rbp)
  mov %rcx, -112(%rbp)
  .loc 1 20
  .loc 1 20
  .loc 1 21
  .loc 1 22
  .loc 1 24
  .loc 1 24
  .loc 1 24
  .loc 1 24
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 24
  .loc 1 24
  lea -112(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.1
  .loc 1 25
  .loc 1 25
  .loc 1 25
  lea -72(%rbp), %rax
  push %rax
  .loc 1 25
  .loc 1 25
  mov $1634760805, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 26
  .loc 1 26
  lea -68(%rbp), %rax
  push %rax
  .loc 1 26
  .loc 1 26
  mov $857760878, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 27
  .loc 1 27
  lea -64(%rbp), %rax
  push %rax
  .loc 1 27
  .loc 1 27
  mov $2036477234, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 28
  .loc 1 28
  lea -60(%rbp), %rax
  push %rax
  .loc 1 28
  .loc 1 28
  mov $1797285236, %rax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.end.1
.L.else.1:
  .loc 1 30
  .loc 1 30
  .loc 1 30
  lea -72(%rbp), %rax
  push %rax
  .loc 1 30
  .loc 1 30
  .loc 1 30
  .loc 1 30
  .loc 1 30
  .loc 1 30
  .loc 1 30
  mov $1, %rax
  push %rax
  .loc 1 30
  .loc 1 30
  mov $0, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 30
  .loc 1 30
  lea -112(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  sub $8, %rsp
  call LOAD32_LE
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 31
  .loc 1 31
  lea -68(%rbp), %rax
  push %rax
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  mov $1, %rax
  push %rax
  .loc 1 31
  .loc 1 31
  mov $4, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 31
  .loc 1 31
  lea -112(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  sub $8, %rsp
  call LOAD32_LE
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 32
  .loc 1 32
  lea -64(%rbp), %rax
  push %rax
  .loc 1 32
  .loc 1 32
  .loc 1 32
  .loc 1 32
  .loc 1 32
  .loc 1 32
  .loc 1 32
  mov $1, %rax
  push %rax
  .loc 1 32
  .loc 1 32
  mov $8, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 32
  .loc 1 32
  lea -112(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  sub $8, %rsp
  call LOAD32_LE
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 33
  .loc 1 33
  lea -60(%rbp), %rax
  push %rax
  .loc 1 33
  .loc 1 33
  .loc 1 33
  .loc 1 33
  .loc 1 33
  .loc 1 33
  .loc 1 33
  mov $1, %rax
  push %rax
  .loc 1 33
  .loc 1 33
  mov $12, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 33
  .loc 1 33
  lea -112(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  sub $8, %rsp
  call LOAD32_LE
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
.L.end.1:
  .loc 1 35
  .loc 1 35
  lea -56(%rbp), %rax
  push %rax
  .loc 1 35
  .loc 1 35
  .loc 1 35
  .loc 1 35
  .loc 1 35
  .loc 1 35
  .loc 1 35
  mov $1, %rax
  push %rax
  .loc 1 35
  .loc 1 35
  mov $0, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 35
  .loc 1 35
  lea -104(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  sub $8, %rsp
  call LOAD32_LE
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 36
  .loc 1 36
  lea -52(%rbp), %rax
  push %rax
  .loc 1 36
  .loc 1 36
  .loc 1 36
  .loc 1 36
  .loc 1 36
  .loc 1 36
  .loc 1 36
  mov $1, %rax
  push %rax
  .loc 1 36
  .loc 1 36
  mov $4, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 36
  .loc 1 36
  lea -104(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  sub $8, %rsp
  call LOAD32_LE
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 37
  .loc 1 37
  lea -48(%rbp), %rax
  push %rax
  .loc 1 37
  .loc 1 37
  .loc 1 37
  .loc 1 37
  .loc 1 37
  .loc 1 37
  .loc 1 37
  mov $1, %rax
  push %rax
  .loc 1 37
  .loc 1 37
  mov $8, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 37
  .loc 1 37
  lea -104(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  sub $8, %rsp
  call LOAD32_LE
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 38
  .loc 1 38
  lea -44(%rbp), %rax
  push %rax
  .loc 1 38
  .loc 1 38
  .loc 1 38
  .loc 1 38
  .loc 1 38
  .loc 1 38
  .loc 1 38
  mov $1, %rax
  push %rax
  .loc 1 38
  .loc 1 38
  mov $12, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 38
  .loc 1 38
  lea -104(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  sub $8, %rsp
  call LOAD32_LE
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 39
  .loc 1 39
  lea -40(%rbp), %rax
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
  lea -104(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  sub $8, %rsp
  call LOAD32_LE
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 40
  .loc 1 40
  lea -36(%rbp), %rax
  push %rax
  .loc 1 40
  .loc 1 40
  .loc 1 40
  .loc 1 40
  .loc 1 40
  .loc 1 40
  .loc 1 40
  mov $1, %rax
  push %rax
  .loc 1 40
  .loc 1 40
  mov $20, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 40
  .loc 1 40
  lea -104(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  sub $8, %rsp
  call LOAD32_LE
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 41
  .loc 1 41
  lea -32(%rbp), %rax
  push %rax
  .loc 1 41
  .loc 1 41
  .loc 1 41
  .loc 1 41
  .loc 1 41
  .loc 1 41
  .loc 1 41
  mov $1, %rax
  push %rax
  .loc 1 41
  .loc 1 41
  mov $24, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 41
  .loc 1 41
  lea -104(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  sub $8, %rsp
  call LOAD32_LE
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 42
  .loc 1 42
  lea -28(%rbp), %rax
  push %rax
  .loc 1 42
  .loc 1 42
  .loc 1 42
  .loc 1 42
  .loc 1 42
  .loc 1 42
  .loc 1 42
  mov $1, %rax
  push %rax
  .loc 1 42
  .loc 1 42
  mov $28, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 42
  .loc 1 42
  lea -104(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  sub $8, %rsp
  call LOAD32_LE
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 43
  .loc 1 43
  lea -24(%rbp), %rax
  push %rax
  .loc 1 43
  .loc 1 43
  .loc 1 43
  .loc 1 43
  .loc 1 43
  .loc 1 43
  .loc 1 43
  mov $1, %rax
  push %rax
  .loc 1 43
  .loc 1 43
  mov $0, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 43
  .loc 1 43
  lea -96(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  sub $8, %rsp
  call LOAD32_LE
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 44
  .loc 1 44
  lea -20(%rbp), %rax
  push %rax
  .loc 1 44
  .loc 1 44
  .loc 1 44
  .loc 1 44
  .loc 1 44
  .loc 1 44
  .loc 1 44
  mov $1, %rax
  push %rax
  .loc 1 44
  .loc 1 44
  mov $4, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 44
  .loc 1 44
  lea -96(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  sub $8, %rsp
  call LOAD32_LE
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 45
  .loc 1 45
  lea -16(%rbp), %rax
  push %rax
  .loc 1 45
  .loc 1 45
  .loc 1 45
  .loc 1 45
  .loc 1 45
  .loc 1 45
  .loc 1 45
  mov $1, %rax
  push %rax
  .loc 1 45
  .loc 1 45
  mov $8, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 45
  .loc 1 45
  lea -96(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  sub $8, %rsp
  call LOAD32_LE
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 46
  .loc 1 46
  lea -12(%rbp), %rax
  push %rax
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
  mov $12, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 46
  .loc 1 46
  lea -96(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  sub $8, %rsp
  call LOAD32_LE
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 48
  .loc 1 48
  .loc 1 48
  lea -76(%rbp), %rax
  push %rax
  .loc 1 48
  .loc 1 48
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
.L.begin.2:
  .loc 1 48
  .loc 1 48
  .loc 1 48
  mov $10, %rax
  push %rax
  .loc 1 48
  .loc 1 48
  lea -76(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..0
  .loc 1 49
  .loc 1 49
  .loc 1 49
  .loc 1 49
  lea -72(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 49
  lea -56(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 49
  lea -40(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 49
  lea -24(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rcx
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call QUARTERROUND
  .loc 1 50
  .loc 1 50
  .loc 1 50
  lea -68(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 50
  lea -52(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 50
  lea -36(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 50
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rcx
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call QUARTERROUND
  .loc 1 51
  .loc 1 51
  .loc 1 51
  lea -64(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 51
  lea -48(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 51
  lea -32(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 51
  lea -16(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rcx
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call QUARTERROUND
  .loc 1 52
  .loc 1 52
  .loc 1 52
  lea -60(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 52
  lea -44(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 52
  lea -28(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 52
  lea -12(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rcx
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call QUARTERROUND
  .loc 1 53
  .loc 1 53
  .loc 1 53
  lea -72(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 53
  lea -52(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 53
  lea -32(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 53
  lea -12(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rcx
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call QUARTERROUND
  .loc 1 54
  .loc 1 54
  .loc 1 54
  lea -68(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 54
  lea -48(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 54
  lea -28(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 54
  lea -24(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rcx
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call QUARTERROUND
  .loc 1 55
  .loc 1 55
  .loc 1 55
  lea -64(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 55
  lea -44(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 55
  lea -40(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 55
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rcx
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call QUARTERROUND
  .loc 1 56
  .loc 1 56
  .loc 1 56
  lea -60(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 56
  lea -56(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 56
  lea -36(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 56
  lea -16(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rcx
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call QUARTERROUND
.L..1:
  .loc 1 48
  .loc 1 48
  .loc 1 48
  .loc 1 48
  mov $-1, %rax
  push %rax
  .loc 1 48
  .loc 1 48
  .loc 1 48
  lea -8(%rbp), %rax
  push %rax
  .loc 1 48
  .loc 1 48
  lea -76(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 48
  .loc 1 48
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 48
  .loc 1 48
  .loc 1 48
  .loc 1 48
  mov $1, %rax
  push %rax
  .loc 1 48
  .loc 1 48
  .loc 1 48
  lea -8(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  pop %rdi
  add %edi, %eax
  jmp .L.begin.2
.L..0:
  .loc 1 59
  .loc 1 59
  .loc 1 59
  .loc 1 59
  .loc 1 59
  .loc 1 59
  .loc 1 59
  mov $1, %rax
  push %rax
  .loc 1 59
  .loc 1 59
  mov $0, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 59
  .loc 1 59
  lea -88(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 59
  lea -72(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rsi
  pop %rdi
  mov $0, %rax
  call STORE32_LE
  .loc 1 60
  .loc 1 60
  .loc 1 60
  .loc 1 60
  .loc 1 60
  .loc 1 60
  .loc 1 60
  mov $1, %rax
  push %rax
  .loc 1 60
  .loc 1 60
  mov $4, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 60
  .loc 1 60
  lea -88(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 60
  lea -68(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rsi
  pop %rdi
  mov $0, %rax
  call STORE32_LE
  .loc 1 61
  .loc 1 61
  .loc 1 61
  .loc 1 61
  .loc 1 61
  .loc 1 61
  .loc 1 61
  mov $1, %rax
  push %rax
  .loc 1 61
  .loc 1 61
  mov $8, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 61
  .loc 1 61
  lea -88(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 61
  lea -64(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rsi
  pop %rdi
  mov $0, %rax
  call STORE32_LE
  .loc 1 62
  .loc 1 62
  .loc 1 62
  .loc 1 62
  .loc 1 62
  .loc 1 62
  .loc 1 62
  mov $1, %rax
  push %rax
  .loc 1 62
  .loc 1 62
  mov $12, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 62
  .loc 1 62
  lea -88(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 62
  lea -60(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rsi
  pop %rdi
  mov $0, %rax
  call STORE32_LE
  .loc 1 63
  .loc 1 63
  .loc 1 63
  .loc 1 63
  .loc 1 63
  .loc 1 63
  .loc 1 63
  mov $1, %rax
  push %rax
  .loc 1 63
  .loc 1 63
  mov $16, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 63
  .loc 1 63
  lea -88(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 63
  lea -24(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rsi
  pop %rdi
  mov $0, %rax
  call STORE32_LE
  .loc 1 64
  .loc 1 64
  .loc 1 64
  .loc 1 64
  .loc 1 64
  .loc 1 64
  .loc 1 64
  mov $1, %rax
  push %rax
  .loc 1 64
  .loc 1 64
  mov $20, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 64
  .loc 1 64
  lea -88(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 64
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rsi
  pop %rdi
  mov $0, %rax
  call STORE32_LE
  .loc 1 65
  .loc 1 65
  .loc 1 65
  .loc 1 65
  .loc 1 65
  .loc 1 65
  .loc 1 65
  mov $1, %rax
  push %rax
  .loc 1 65
  .loc 1 65
  mov $24, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 65
  .loc 1 65
  lea -88(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 65
  lea -16(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rsi
  pop %rdi
  mov $0, %rax
  call STORE32_LE
  .loc 1 66
  .loc 1 66
  .loc 1 66
  .loc 1 66
  .loc 1 66
  .loc 1 66
  .loc 1 66
  mov $1, %rax
  push %rax
  .loc 1 66
  .loc 1 66
  mov $28, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 66
  .loc 1 66
  lea -88(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 66
  lea -12(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rsi
  pop %rdi
  mov $0, %rax
  call STORE32_LE
  .loc 1 68
  .loc 1 68
  .loc 1 68
  mov $0, %rax
  jmp .L.return.crypto_core_hchacha20
.L.return.crypto_core_hchacha20:
  mov %rbp, %rsp
  pop %rbp
  ret
