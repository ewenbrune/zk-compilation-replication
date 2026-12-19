.file 1 "/home/javier/main.c"
  .globl crypto_stream_salsa2012_xor
  .text
crypto_stream_salsa2012_xor:
  push %rbp
  mov %rsp, %rbp
  sub $256, %rsp
  mov %rdi, -216(%rbp)
  mov %rsi, -224(%rbp)
  mov %rdx, -232(%rbp)
  mov %rcx, -240(%rbp)
  mov %r8, -248(%rbp)
  .loc 1 63
  .loc 1 63
  .loc 1 64
  .loc 1 65
  .loc 1 66
  .loc 1 67
  .loc 1 69
  .loc 1 69
  .loc 1 69
  lea -232(%rbp), %rax
  mov (%rax), %rax
  cmp $0, %rax
  sete %al
  movzx %al, %rax
  cmp $0, %rax
  je  .L.else.1
  .loc 1 70
  .loc 1 70
  .loc 1 70
  .loc 1 70
  mov $0, %rax
  jmp .L.return.crypto_stream_salsa2012_xor
  jmp .L.end.1
.L.else.1:
.L.end.1:
  .loc 1 72
  .loc 1 72
  .loc 1 72
  lea -96(%rbp), %rax
  push %rax
  .loc 1 72
  .loc 1 72
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
.L.begin.2:
  .loc 1 72
  .loc 1 72
  .loc 1 72
  mov $32, %rax
  push %rax
  .loc 1 72
  .loc 1 72
  lea -96(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setb %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..12
  .loc 1 73
  .loc 1 73
  .loc 1 73
  .loc 1 73
  .loc 1 73
  .loc 1 73
  .loc 1 73
  .loc 1 73
  mov $1, %rax
  push %rax
  .loc 1 73
  .loc 1 73
  lea -96(%rbp), %rax
  movsxd (%rax), %rax
  mov %eax, %eax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 73
  .loc 1 73
  lea -128(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 73
  .loc 1 73
  .loc 1 73
  .loc 1 73
  .loc 1 73
  .loc 1 73
  .loc 1 73
  mov $1, %rax
  push %rax
  .loc 1 73
  .loc 1 73
  lea -96(%rbp), %rax
  movsxd (%rax), %rax
  mov %eax, %eax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 73
  .loc 1 73
  lea -248(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  pop %rdi
  mov %al, (%rdi)
.L..13:
  .loc 1 72
  .loc 1 72
  lea -88(%rbp), %rax
  push %rax
  .loc 1 72
  .loc 1 72
  lea -96(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 72
  .loc 1 72
  lea -88(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 72
  .loc 1 72
  .loc 1 72
  .loc 1 72
  mov $1, %rax
  push %rax
  .loc 1 72
  .loc 1 72
  .loc 1 72
  lea -88(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.begin.2
.L..12:
  .loc 1 75
  .loc 1 75
  .loc 1 75
  lea -96(%rbp), %rax
  push %rax
  .loc 1 75
  .loc 1 75
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
.L.begin.3:
  .loc 1 75
  .loc 1 75
  .loc 1 75
  mov $8, %rax
  push %rax
  .loc 1 75
  .loc 1 75
  lea -96(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setb %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..14
  .loc 1 76
  .loc 1 76
  .loc 1 76
  .loc 1 76
  .loc 1 76
  .loc 1 76
  .loc 1 76
  .loc 1 76
  mov $1, %rax
  push %rax
  .loc 1 76
  .loc 1 76
  lea -96(%rbp), %rax
  movsxd (%rax), %rax
  mov %eax, %eax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 76
  .loc 1 76
  lea -208(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 76
  .loc 1 76
  .loc 1 76
  .loc 1 76
  .loc 1 76
  .loc 1 76
  .loc 1 76
  mov $1, %rax
  push %rax
  .loc 1 76
  .loc 1 76
  lea -96(%rbp), %rax
  movsxd (%rax), %rax
  mov %eax, %eax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 76
  .loc 1 76
  lea -240(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  pop %rdi
  mov %al, (%rdi)
.L..15:
  .loc 1 75
  .loc 1 75
  lea -80(%rbp), %rax
  push %rax
  .loc 1 75
  .loc 1 75
  lea -96(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 75
  .loc 1 75
  lea -80(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 75
  .loc 1 75
  .loc 1 75
  .loc 1 75
  mov $1, %rax
  push %rax
  .loc 1 75
  .loc 1 75
  .loc 1 75
  lea -80(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.begin.3
.L..14:
  .loc 1 78
  .loc 1 78
  .loc 1 78
  lea -96(%rbp), %rax
  push %rax
  .loc 1 78
  .loc 1 78
  mov $8, %rax
  pop %rdi
  mov %eax, (%rdi)
.L.begin.4:
  .loc 1 78
  .loc 1 78
  .loc 1 78
  mov $16, %rax
  push %rax
  .loc 1 78
  .loc 1 78
  lea -96(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setb %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..16
  .loc 1 79
  .loc 1 79
  .loc 1 79
  .loc 1 79
  .loc 1 79
  .loc 1 79
  .loc 1 79
  .loc 1 79
  mov $1, %rax
  push %rax
  .loc 1 79
  .loc 1 79
  lea -96(%rbp), %rax
  movsxd (%rax), %rax
  mov %eax, %eax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 79
  .loc 1 79
  lea -208(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 79
  .loc 1 79
  mov $0, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
.L..17:
  .loc 1 78
  .loc 1 78
  lea -72(%rbp), %rax
  push %rax
  .loc 1 78
  .loc 1 78
  lea -96(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 78
  .loc 1 78
  lea -72(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 78
  .loc 1 78
  .loc 1 78
  .loc 1 78
  mov $1, %rax
  push %rax
  .loc 1 78
  .loc 1 78
  .loc 1 78
  lea -72(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.begin.4
.L..16:
  .loc 1 81
.L.begin.5:
  .loc 1 81
  .loc 1 81
  .loc 1 81
  lea -232(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 81
  .loc 1 81
  mov $64, %rax
  movsxd %eax, %rax
  pop %rdi
  cmp %rdi, %rax
  setbe %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..18
  .loc 1 82
  .loc 1 82
  .loc 1 82
  .loc 1 82
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 82
  lea -128(%rbp), %rax
  push %rax
  .loc 1 82
  lea -208(%rbp), %rax
  push %rax
  .loc 1 82
  lea -192(%rbp), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  pop %rcx
  mov $0, %rax
  call crypto_core_salsa2012
  .loc 1 83
  .loc 1 83
  .loc 1 83
  lea -96(%rbp), %rax
  push %rax
  .loc 1 83
  .loc 1 83
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
.L.begin.6:
  .loc 1 83
  .loc 1 83
  .loc 1 83
  mov $64, %rax
  push %rax
  .loc 1 83
  .loc 1 83
  lea -96(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setb %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..20
  .loc 1 84
  .loc 1 84
  .loc 1 84
  .loc 1 84
  .loc 1 84
  .loc 1 84
  .loc 1 84
  .loc 1 84
  mov $1, %rax
  push %rax
  .loc 1 84
  .loc 1 84
  lea -96(%rbp), %rax
  movsxd (%rax), %rax
  mov %eax, %eax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 84
  .loc 1 84
  lea -216(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 84
  .loc 1 84
  .loc 1 84
  .loc 1 84
  .loc 1 84
  .loc 1 84
  .loc 1 84
  .loc 1 84
  .loc 1 84
  mov $1, %rax
  push %rax
  .loc 1 84
  .loc 1 84
  lea -96(%rbp), %rax
  movsxd (%rax), %rax
  mov %eax, %eax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 84
  .loc 1 84
  lea -192(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  push %rax
  .loc 1 84
  .loc 1 84
  .loc 1 84
  .loc 1 84
  .loc 1 84
  .loc 1 84
  .loc 1 84
  mov $1, %rax
  push %rax
  .loc 1 84
  .loc 1 84
  lea -96(%rbp), %rax
  movsxd (%rax), %rax
  mov %eax, %eax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 84
  .loc 1 84
  lea -224(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  pop %rdi
  xor %rdi, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
.L..21:
  .loc 1 83
  .loc 1 83
  lea -64(%rbp), %rax
  push %rax
  .loc 1 83
  .loc 1 83
  lea -96(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 83
  .loc 1 83
  lea -64(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 83
  .loc 1 83
  .loc 1 83
  .loc 1 83
  mov $1, %rax
  push %rax
  .loc 1 83
  .loc 1 83
  .loc 1 83
  lea -64(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.begin.6
.L..20:
  .loc 1 86
  .loc 1 86
  lea -92(%rbp), %rax
  push %rax
  .loc 1 86
  .loc 1 86
  mov $1, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 87
  .loc 1 87
  .loc 1 87
  lea -96(%rbp), %rax
  push %rax
  .loc 1 87
  .loc 1 87
  mov $8, %rax
  pop %rdi
  mov %eax, (%rdi)
.L.begin.7:
  .loc 1 87
  .loc 1 87
  .loc 1 87
  mov $16, %rax
  push %rax
  .loc 1 87
  .loc 1 87
  lea -96(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setb %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..22
  .loc 1 88
  .loc 1 88
  .loc 1 88
  .loc 1 88
  lea -48(%rbp), %rax
  push %rax
  .loc 1 88
  .loc 1 88
  lea -92(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 88
  .loc 1 88
  lea -48(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 88
  .loc 1 88
  .loc 1 88
  .loc 1 88
  .loc 1 88
  .loc 1 88
  .loc 1 88
  .loc 1 88
  .loc 1 88
  .loc 1 88
  mov $1, %rax
  push %rax
  .loc 1 88
  .loc 1 88
  lea -96(%rbp), %rax
  movsxd (%rax), %rax
  mov %eax, %eax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 88
  .loc 1 88
  lea -208(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  push %rax
  .loc 1 88
  .loc 1 88
  .loc 1 88
  lea -48(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 89
  .loc 1 89
  .loc 1 89
  .loc 1 89
  .loc 1 89
  .loc 1 89
  .loc 1 89
  mov $1, %rax
  push %rax
  .loc 1 89
  .loc 1 89
  lea -96(%rbp), %rax
  movsxd (%rax), %rax
  mov %eax, %eax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 89
  .loc 1 89
  lea -208(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 89
  .loc 1 89
  lea -92(%rbp), %rax
  movsxd (%rax), %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 90
  .loc 1 90
  .loc 1 90
  lea -40(%rbp), %rax
  push %rax
  .loc 1 90
  .loc 1 90
  lea -92(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 90
  .loc 1 90
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 90
  .loc 1 90
  .loc 1 90
  mov $8, %rax
  push %rax
  .loc 1 90
  .loc 1 90
  lea -40(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %rdi, %rcx
  shr %cl, %eax
  pop %rdi
  mov %eax, (%rdi)
.L..23:
  .loc 1 87
  .loc 1 87
  lea -56(%rbp), %rax
  push %rax
  .loc 1 87
  .loc 1 87
  lea -96(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 87
  .loc 1 87
  lea -56(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 87
  .loc 1 87
  .loc 1 87
  .loc 1 87
  mov $1, %rax
  push %rax
  .loc 1 87
  .loc 1 87
  .loc 1 87
  lea -56(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.begin.7
.L..22:
  .loc 1 92
  .loc 1 92
  .loc 1 92
  lea -32(%rbp), %rax
  push %rax
  .loc 1 92
  .loc 1 92
  lea -232(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 92
  .loc 1 92
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 92
  .loc 1 92
  .loc 1 92
  .loc 1 92
  mov $64, %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 92
  .loc 1 92
  .loc 1 92
  lea -32(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  sub %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 93
  .loc 1 93
  .loc 1 93
  lea -24(%rbp), %rax
  push %rax
  .loc 1 93
  .loc 1 93
  lea -216(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 93
  .loc 1 93
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 93
  .loc 1 93
  .loc 1 93
  .loc 1 93
  .loc 1 93
  .loc 1 93
  mov $1, %rax
  push %rax
  .loc 1 93
  .loc 1 93
  mov $64, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 93
  .loc 1 93
  .loc 1 93
  lea -24(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 94
  .loc 1 94
  .loc 1 94
  lea -16(%rbp), %rax
  push %rax
  .loc 1 94
  .loc 1 94
  lea -224(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 94
  .loc 1 94
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 94
  .loc 1 94
  .loc 1 94
  .loc 1 94
  .loc 1 94
  .loc 1 94
  mov $1, %rax
  push %rax
  .loc 1 94
  .loc 1 94
  mov $64, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 94
  .loc 1 94
  .loc 1 94
  lea -16(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
.L..19:
  jmp .L.begin.5
.L..18:
  .loc 1 96
  .loc 1 96
  lea -232(%rbp), %rax
  mov (%rax), %rax
  cmp $0, %rax
  je  .L.else.8
  .loc 1 97
  .loc 1 97
  .loc 1 97
  .loc 1 97
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 97
  lea -128(%rbp), %rax
  push %rax
  .loc 1 97
  lea -208(%rbp), %rax
  push %rax
  .loc 1 97
  lea -192(%rbp), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  pop %rcx
  mov $0, %rax
  call crypto_core_salsa2012
  .loc 1 98
  .loc 1 98
  .loc 1 98
  lea -96(%rbp), %rax
  push %rax
  .loc 1 98
  .loc 1 98
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
.L.begin.9:
  .loc 1 98
  .loc 1 98
  .loc 1 98
  .loc 1 98
  lea -232(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 98
  .loc 1 98
  lea -96(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setb %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..24
  .loc 1 99
  .loc 1 99
  .loc 1 99
  .loc 1 99
  .loc 1 99
  .loc 1 99
  .loc 1 99
  .loc 1 99
  mov $1, %rax
  push %rax
  .loc 1 99
  .loc 1 99
  lea -96(%rbp), %rax
  movsxd (%rax), %rax
  mov %eax, %eax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 99
  .loc 1 99
  lea -216(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 99
  .loc 1 99
  .loc 1 99
  .loc 1 99
  .loc 1 99
  .loc 1 99
  .loc 1 99
  .loc 1 99
  .loc 1 99
  mov $1, %rax
  push %rax
  .loc 1 99
  .loc 1 99
  lea -96(%rbp), %rax
  movsxd (%rax), %rax
  mov %eax, %eax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 99
  .loc 1 99
  lea -192(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  push %rax
  .loc 1 99
  .loc 1 99
  .loc 1 99
  .loc 1 99
  .loc 1 99
  .loc 1 99
  .loc 1 99
  mov $1, %rax
  push %rax
  .loc 1 99
  .loc 1 99
  lea -96(%rbp), %rax
  movsxd (%rax), %rax
  mov %eax, %eax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 99
  .loc 1 99
  lea -224(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  pop %rdi
  xor %rdi, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
.L..25:
  .loc 1 98
  .loc 1 98
  lea -8(%rbp), %rax
  push %rax
  .loc 1 98
  .loc 1 98
  lea -96(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 98
  .loc 1 98
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 98
  .loc 1 98
  .loc 1 98
  .loc 1 98
  mov $1, %rax
  push %rax
  .loc 1 98
  .loc 1 98
  .loc 1 98
  lea -8(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.begin.9
.L..24:
  jmp .L.end.8
.L.else.8:
.L.end.8:
  .loc 1 102
  .loc 1 102
  .loc 1 102
  mov $64, %rax
  push %rax
  .loc 1 102
  lea -192(%rbp), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call sodium_memzero
  .loc 1 103
  .loc 1 103
  .loc 1 103
  mov $32, %rax
  push %rax
  .loc 1 103
  lea -128(%rbp), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call sodium_memzero
  .loc 1 105
  .loc 1 105
  .loc 1 105
  mov $0, %rax
  jmp .L.return.crypto_stream_salsa2012_xor
.L.return.crypto_stream_salsa2012_xor:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_stream_salsa2012
  .text
crypto_stream_salsa2012:
  push %rbp
  mov %rsp, %rbp
  sub $224, %rsp
  mov %rdi, -200(%rbp)
  mov %rsi, -208(%rbp)
  mov %rdx, -216(%rbp)
  mov %rcx, -224(%rbp)
  .loc 1 17
  .loc 1 17
  .loc 1 18
  .loc 1 19
  .loc 1 20
  .loc 1 21
  .loc 1 23
  .loc 1 23
  .loc 1 23
  lea -208(%rbp), %rax
  mov (%rax), %rax
  cmp $0, %rax
  sete %al
  movzx %al, %rax
  cmp $0, %rax
  je  .L.else.10
  .loc 1 24
  .loc 1 24
  .loc 1 24
  .loc 1 24
  mov $0, %rax
  jmp .L.return.crypto_stream_salsa2012
  jmp .L.end.10
.L.else.10:
.L.end.10:
  .loc 1 26
  .loc 1 26
  .loc 1 26
  lea -80(%rbp), %rax
  push %rax
  .loc 1 26
  .loc 1 26
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
.L.begin.11:
  .loc 1 26
  .loc 1 26
  .loc 1 26
  mov $32, %rax
  push %rax
  .loc 1 26
  .loc 1 26
  lea -80(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setb %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..0
  .loc 1 27
  .loc 1 27
  .loc 1 27
  .loc 1 27
  .loc 1 27
  .loc 1 27
  .loc 1 27
  .loc 1 27
  mov $1, %rax
  push %rax
  .loc 1 27
  .loc 1 27
  lea -80(%rbp), %rax
  movsxd (%rax), %rax
  mov %eax, %eax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 27
  .loc 1 27
  lea -112(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 27
  .loc 1 27
  .loc 1 27
  .loc 1 27
  .loc 1 27
  .loc 1 27
  .loc 1 27
  mov $1, %rax
  push %rax
  .loc 1 27
  .loc 1 27
  lea -80(%rbp), %rax
  movsxd (%rax), %rax
  mov %eax, %eax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 27
  .loc 1 27
  lea -224(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  pop %rdi
  mov %al, (%rdi)
.L..1:
  .loc 1 26
  .loc 1 26
  lea -72(%rbp), %rax
  push %rax
  .loc 1 26
  .loc 1 26
  lea -80(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 26
  .loc 1 26
  lea -72(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 26
  .loc 1 26
  .loc 1 26
  .loc 1 26
  mov $1, %rax
  push %rax
  .loc 1 26
  .loc 1 26
  .loc 1 26
  lea -72(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.begin.11
.L..0:
  .loc 1 29
  .loc 1 29
  .loc 1 29
  lea -80(%rbp), %rax
  push %rax
  .loc 1 29
  .loc 1 29
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
.L.begin.12:
  .loc 1 29
  .loc 1 29
  .loc 1 29
  mov $8, %rax
  push %rax
  .loc 1 29
  .loc 1 29
  lea -80(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setb %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..2
  .loc 1 30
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
  lea -80(%rbp), %rax
  movsxd (%rax), %rax
  mov %eax, %eax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 30
  .loc 1 30
  lea -192(%rbp), %rax
  pop %rdi
  add %rdi, %rax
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
  lea -80(%rbp), %rax
  movsxd (%rax), %rax
  mov %eax, %eax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 30
  .loc 1 30
  lea -216(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  pop %rdi
  mov %al, (%rdi)
.L..3:
  .loc 1 29
  .loc 1 29
  lea -64(%rbp), %rax
  push %rax
  .loc 1 29
  .loc 1 29
  lea -80(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 29
  .loc 1 29
  lea -64(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 29
  .loc 1 29
  .loc 1 29
  .loc 1 29
  mov $1, %rax
  push %rax
  .loc 1 29
  .loc 1 29
  .loc 1 29
  lea -64(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.begin.12
.L..2:
  .loc 1 32
  .loc 1 32
  .loc 1 32
  lea -80(%rbp), %rax
  push %rax
  .loc 1 32
  .loc 1 32
  mov $8, %rax
  pop %rdi
  mov %eax, (%rdi)
.L.begin.13:
  .loc 1 32
  .loc 1 32
  .loc 1 32
  mov $16, %rax
  push %rax
  .loc 1 32
  .loc 1 32
  lea -80(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setb %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..4
  .loc 1 33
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
  lea -80(%rbp), %rax
  movsxd (%rax), %rax
  mov %eax, %eax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 33
  .loc 1 33
  lea -192(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 33
  .loc 1 33
  mov $0, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
.L..5:
  .loc 1 32
  .loc 1 32
  lea -56(%rbp), %rax
  push %rax
  .loc 1 32
  .loc 1 32
  lea -80(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 32
  .loc 1 32
  lea -56(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 32
  .loc 1 32
  .loc 1 32
  .loc 1 32
  mov $1, %rax
  push %rax
  .loc 1 32
  .loc 1 32
  .loc 1 32
  lea -56(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.begin.13
.L..4:
  .loc 1 35
.L.begin.14:
  .loc 1 35
  .loc 1 35
  .loc 1 35
  lea -208(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 35
  .loc 1 35
  mov $64, %rax
  movsxd %eax, %rax
  pop %rdi
  cmp %rdi, %rax
  setbe %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..6
  .loc 1 36
  .loc 1 36
  .loc 1 36
  .loc 1 36
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 36
  lea -112(%rbp), %rax
  push %rax
  .loc 1 36
  lea -192(%rbp), %rax
  push %rax
  .loc 1 36
  lea -200(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  pop %rcx
  mov $0, %rax
  call crypto_core_salsa2012
  .loc 1 37
  .loc 1 37
  lea -76(%rbp), %rax
  push %rax
  .loc 1 37
  .loc 1 37
  mov $1, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 38
  .loc 1 38
  .loc 1 38
  lea -80(%rbp), %rax
  push %rax
  .loc 1 38
  .loc 1 38
  mov $8, %rax
  pop %rdi
  mov %eax, (%rdi)
.L.begin.15:
  .loc 1 38
  .loc 1 38
  .loc 1 38
  mov $16, %rax
  push %rax
  .loc 1 38
  .loc 1 38
  lea -80(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setb %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..8
  .loc 1 39
  .loc 1 39
  .loc 1 39
  .loc 1 39
  lea -40(%rbp), %rax
  push %rax
  .loc 1 39
  .loc 1 39
  lea -76(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 39
  .loc 1 39
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 39
  .loc 1 39
  .loc 1 39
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
  lea -80(%rbp), %rax
  movsxd (%rax), %rax
  mov %eax, %eax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 39
  .loc 1 39
  lea -192(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  push %rax
  .loc 1 39
  .loc 1 39
  .loc 1 39
  lea -40(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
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
  lea -80(%rbp), %rax
  movsxd (%rax), %rax
  mov %eax, %eax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 40
  .loc 1 40
  lea -192(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 40
  .loc 1 40
  lea -76(%rbp), %rax
  movsxd (%rax), %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 41
  .loc 1 41
  .loc 1 41
  lea -32(%rbp), %rax
  push %rax
  .loc 1 41
  .loc 1 41
  lea -76(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 41
  .loc 1 41
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 41
  .loc 1 41
  .loc 1 41
  mov $8, %rax
  push %rax
  .loc 1 41
  .loc 1 41
  lea -32(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %rdi, %rcx
  shr %cl, %eax
  pop %rdi
  mov %eax, (%rdi)
.L..9:
  .loc 1 38
  .loc 1 38
  lea -48(%rbp), %rax
  push %rax
  .loc 1 38
  .loc 1 38
  lea -80(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 38
  .loc 1 38
  lea -48(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 38
  .loc 1 38
  .loc 1 38
  .loc 1 38
  mov $1, %rax
  push %rax
  .loc 1 38
  .loc 1 38
  .loc 1 38
  lea -48(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.begin.15
.L..8:
  .loc 1 43
  .loc 1 43
  .loc 1 43
  lea -24(%rbp), %rax
  push %rax
  .loc 1 43
  .loc 1 43
  lea -208(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 43
  .loc 1 43
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 43
  .loc 1 43
  .loc 1 43
  .loc 1 43
  mov $64, %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 43
  .loc 1 43
  .loc 1 43
  lea -24(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  sub %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 44
  .loc 1 44
  .loc 1 44
  lea -16(%rbp), %rax
  push %rax
  .loc 1 44
  .loc 1 44
  lea -200(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 44
  .loc 1 44
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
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
  mov $64, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 44
  .loc 1 44
  .loc 1 44
  lea -16(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
.L..7:
  jmp .L.begin.14
.L..6:
  .loc 1 46
  .loc 1 46
  lea -208(%rbp), %rax
  mov (%rax), %rax
  cmp $0, %rax
  je  .L.else.16
  .loc 1 47
  .loc 1 47
  .loc 1 47
  .loc 1 47
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 47
  lea -112(%rbp), %rax
  push %rax
  .loc 1 47
  lea -192(%rbp), %rax
  push %rax
  .loc 1 47
  lea -176(%rbp), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  pop %rcx
  mov $0, %rax
  call crypto_core_salsa2012
  .loc 1 48
  .loc 1 48
  .loc 1 48
  lea -80(%rbp), %rax
  push %rax
  .loc 1 48
  .loc 1 48
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
.L.begin.17:
  .loc 1 48
  .loc 1 48
  .loc 1 48
  .loc 1 48
  lea -208(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 48
  .loc 1 48
  lea -80(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setb %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..10
  .loc 1 49
  .loc 1 49
  .loc 1 49
  .loc 1 49
  .loc 1 49
  .loc 1 49
  .loc 1 49
  .loc 1 49
  mov $1, %rax
  push %rax
  .loc 1 49
  .loc 1 49
  lea -80(%rbp), %rax
  movsxd (%rax), %rax
  mov %eax, %eax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 49
  .loc 1 49
  lea -200(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 49
  .loc 1 49
  .loc 1 49
  .loc 1 49
  .loc 1 49
  .loc 1 49
  .loc 1 49
  mov $1, %rax
  push %rax
  .loc 1 49
  .loc 1 49
  lea -80(%rbp), %rax
  movsxd (%rax), %rax
  mov %eax, %eax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 49
  .loc 1 49
  lea -176(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  pop %rdi
  mov %al, (%rdi)
.L..11:
  .loc 1 48
  .loc 1 48
  lea -8(%rbp), %rax
  push %rax
  .loc 1 48
  .loc 1 48
  lea -80(%rbp), %rax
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
  jmp .L.begin.17
.L..10:
  jmp .L.end.16
.L.else.16:
.L.end.16:
  .loc 1 52
  .loc 1 52
  .loc 1 52
  mov $64, %rax
  push %rax
  .loc 1 52
  lea -176(%rbp), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call sodium_memzero
  .loc 1 53
  .loc 1 53
  .loc 1 53
  mov $32, %rax
  push %rax
  .loc 1 53
  lea -112(%rbp), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call sodium_memzero
  .loc 1 55
  .loc 1 55
  .loc 1 55
  mov $0, %rax
  jmp .L.return.crypto_stream_salsa2012
.L.return.crypto_stream_salsa2012:
  mov %rbp, %rsp
  pop %rbp
  ret
