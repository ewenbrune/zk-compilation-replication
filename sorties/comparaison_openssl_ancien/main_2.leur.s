.file 1 "/home/javier/main.c"
  .globl UTF8_putc
  .text
UTF8_putc:
  push %rbp
  mov %rsp, %rbp
  sub $80, %rsp
  mov %rdi, -56(%rbp)
  mov %esi, -60(%rbp)
  mov %rdx, -72(%rbp)
  .loc 1 95
  .loc 1 95
  .loc 1 95
  .loc 1 95
  lea -56(%rbp), %rax
  mov (%rax), %rax
  cmp $0, %rax
  sete %al
  movzx %al, %rax
  cmp $0, %rax
  je  .L.else.1
  .loc 1 96
  .loc 1 96
  lea -60(%rbp), %rax
  push %rax
  .loc 1 96
  .loc 1 96
  mov $4, %rax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.end.1
.L.else.1:
  .loc 1 97
  .loc 1 97
  .loc 1 97
  .loc 1 97
  mov $0, %rax
  push %rax
  .loc 1 97
  .loc 1 97
  lea -60(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setle %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.2
  .loc 1 98
  .loc 1 98
  .loc 1 98
  .loc 1 98
  .loc 1 98
  mov $1, %rax
  neg %rax
  jmp .L.return.UTF8_putc
  jmp .L.end.2
.L.else.2:
.L.end.2:
.L.end.1:
  .loc 1 99
  .loc 1 99
  .loc 1 99
  .loc 1 99
  mov $128, %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 99
  .loc 1 99
  lea -72(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setb %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.3
  .loc 1 100
  .loc 1 100
  .loc 1 100
  lea -56(%rbp), %rax
  mov (%rax), %rax
  cmp $0, %rax
  je  .L.else.4
  .loc 1 101
  .loc 1 101
  .loc 1 101
  lea -56(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 101
  .loc 1 101
  .loc 1 101
  lea -72(%rbp), %rax
  mov (%rax), %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  jmp .L.end.4
.L.else.4:
.L.end.4:
  .loc 1 102
  .loc 1 102
  .loc 1 102
  mov $1, %rax
  jmp .L.return.UTF8_putc
  jmp .L.end.3
.L.else.3:
.L.end.3:
  .loc 1 104
  .loc 1 104
  .loc 1 104
  .loc 1 104
  mov $2048, %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 104
  .loc 1 104
  lea -72(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setb %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.5
  .loc 1 105
  .loc 1 105
  .loc 1 105
  .loc 1 105
  .loc 1 105
  mov $2, %rax
  push %rax
  .loc 1 105
  .loc 1 105
  lea -60(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.6
  .loc 1 106
  .loc 1 106
  .loc 1 106
  .loc 1 106
  .loc 1 106
  mov $1, %rax
  neg %rax
  jmp .L.return.UTF8_putc
  jmp .L.end.6
.L.else.6:
.L.end.6:
  .loc 1 107
  .loc 1 107
  lea -56(%rbp), %rax
  mov (%rax), %rax
  cmp $0, %rax
  je  .L.else.7
  .loc 1 108
  .loc 1 108
  .loc 1 108
  .loc 1 108
  .loc 1 108
  .loc 1 108
  .loc 1 108
  .loc 1 108
  .loc 1 108
  mov $1, %rax
  push %rax
  .loc 1 108
  .loc 1 108
  mov $-1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 108
  .loc 1 108
  .loc 1 108
  lea -48(%rbp), %rax
  push %rax
  .loc 1 108
  .loc 1 108
  lea -56(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 108
  .loc 1 108
  lea -48(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 108
  .loc 1 108
  .loc 1 108
  .loc 1 108
  .loc 1 108
  .loc 1 108
  mov $1, %rax
  push %rax
  .loc 1 108
  .loc 1 108
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 108
  .loc 1 108
  .loc 1 108
  lea -48(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 108
  .loc 1 108
  .loc 1 108
  .loc 1 108
  .loc 1 108
  mov $192, %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 108
  .loc 1 108
  .loc 1 108
  .loc 1 108
  mov $31, %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 108
  .loc 1 108
  .loc 1 108
  mov $6, %rax
  push %rax
  .loc 1 108
  lea -72(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  mov %rdi, %rcx
  shr %cl, %rax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  or %rdi, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 109
  .loc 1 109
  .loc 1 109
  lea -56(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 109
  .loc 1 109
  .loc 1 109
  .loc 1 109
  .loc 1 109
  mov $128, %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 109
  .loc 1 109
  .loc 1 109
  .loc 1 109
  mov $63, %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 109
  .loc 1 109
  lea -72(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  or %rdi, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  jmp .L.end.7
.L.else.7:
.L.end.7:
  .loc 1 111
  .loc 1 111
  .loc 1 111
  mov $2, %rax
  jmp .L.return.UTF8_putc
  jmp .L.end.5
.L.else.5:
.L.end.5:
  .loc 1 113
  .loc 1 113
  .loc 1 113
  .loc 1 113
  mov $65536, %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 113
  .loc 1 113
  lea -72(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setb %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.8
  .loc 1 114
  .loc 1 114
  .loc 1 114
  .loc 1 114
  lea -72(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call is_unicode_surrogate
  cmp $0, %rax
  je  .L.else.9
  .loc 1 115
  .loc 1 115
  .loc 1 115
  .loc 1 115
  .loc 1 115
  mov $2, %rax
  neg %rax
  jmp .L.return.UTF8_putc
  jmp .L.end.9
.L.else.9:
.L.end.9:
  .loc 1 116
  .loc 1 116
  .loc 1 116
  .loc 1 116
  mov $3, %rax
  push %rax
  .loc 1 116
  .loc 1 116
  lea -60(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.10
  .loc 1 117
  .loc 1 117
  .loc 1 117
  .loc 1 117
  .loc 1 117
  mov $1, %rax
  neg %rax
  jmp .L.return.UTF8_putc
  jmp .L.end.10
.L.else.10:
.L.end.10:
  .loc 1 118
  .loc 1 118
  lea -56(%rbp), %rax
  mov (%rax), %rax
  cmp $0, %rax
  je  .L.else.11
  .loc 1 119
  .loc 1 119
  .loc 1 119
  .loc 1 119
  .loc 1 119
  .loc 1 119
  .loc 1 119
  .loc 1 119
  .loc 1 119
  mov $1, %rax
  push %rax
  .loc 1 119
  .loc 1 119
  mov $-1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 119
  .loc 1 119
  .loc 1 119
  lea -40(%rbp), %rax
  push %rax
  .loc 1 119
  .loc 1 119
  lea -56(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 119
  .loc 1 119
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 119
  .loc 1 119
  .loc 1 119
  .loc 1 119
  .loc 1 119
  .loc 1 119
  mov $1, %rax
  push %rax
  .loc 1 119
  .loc 1 119
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 119
  .loc 1 119
  .loc 1 119
  lea -40(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 119
  .loc 1 119
  .loc 1 119
  .loc 1 119
  .loc 1 119
  mov $224, %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 119
  .loc 1 119
  .loc 1 119
  .loc 1 119
  mov $15, %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 119
  .loc 1 119
  .loc 1 119
  mov $12, %rax
  push %rax
  .loc 1 119
  lea -72(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  mov %rdi, %rcx
  shr %cl, %rax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  or %rdi, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 120
  .loc 1 120
  .loc 1 120
  .loc 1 120
  .loc 1 120
  .loc 1 120
  .loc 1 120
  .loc 1 120
  mov $1, %rax
  push %rax
  .loc 1 120
  .loc 1 120
  mov $-1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 120
  .loc 1 120
  .loc 1 120
  lea -32(%rbp), %rax
  push %rax
  .loc 1 120
  .loc 1 120
  lea -56(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 120
  .loc 1 120
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 120
  .loc 1 120
  .loc 1 120
  .loc 1 120
  .loc 1 120
  .loc 1 120
  mov $1, %rax
  push %rax
  .loc 1 120
  .loc 1 120
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 120
  .loc 1 120
  .loc 1 120
  lea -32(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 120
  .loc 1 120
  .loc 1 120
  .loc 1 120
  .loc 1 120
  mov $128, %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 120
  .loc 1 120
  .loc 1 120
  .loc 1 120
  mov $63, %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 120
  .loc 1 120
  .loc 1 120
  mov $6, %rax
  push %rax
  .loc 1 120
  lea -72(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  mov %rdi, %rcx
  shr %cl, %rax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  or %rdi, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 121
  .loc 1 121
  .loc 1 121
  lea -56(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 121
  .loc 1 121
  .loc 1 121
  .loc 1 121
  .loc 1 121
  mov $128, %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 121
  .loc 1 121
  .loc 1 121
  .loc 1 121
  mov $63, %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 121
  .loc 1 121
  lea -72(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  or %rdi, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  jmp .L.end.11
.L.else.11:
.L.end.11:
  .loc 1 123
  .loc 1 123
  .loc 1 123
  mov $3, %rax
  jmp .L.return.UTF8_putc
  jmp .L.end.8
.L.else.8:
.L.end.8:
  .loc 1 125
  .loc 1 125
  .loc 1 125
  .loc 1 125
  lea UNICODE_LIMIT(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 125
  .loc 1 125
  lea -72(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setb %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.12
  .loc 1 126
  .loc 1 126
  .loc 1 126
  .loc 1 126
  .loc 1 126
  mov $4, %rax
  push %rax
  .loc 1 126
  .loc 1 126
  lea -60(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.13
  .loc 1 127
  .loc 1 127
  .loc 1 127
  .loc 1 127
  .loc 1 127
  mov $1, %rax
  neg %rax
  jmp .L.return.UTF8_putc
  jmp .L.end.13
.L.else.13:
.L.end.13:
  .loc 1 128
  .loc 1 128
  lea -56(%rbp), %rax
  mov (%rax), %rax
  cmp $0, %rax
  je  .L.else.14
  .loc 1 129
  .loc 1 129
  .loc 1 129
  .loc 1 129
  .loc 1 129
  .loc 1 129
  .loc 1 129
  .loc 1 129
  .loc 1 129
  mov $1, %rax
  push %rax
  .loc 1 129
  .loc 1 129
  mov $-1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 129
  .loc 1 129
  .loc 1 129
  lea -24(%rbp), %rax
  push %rax
  .loc 1 129
  .loc 1 129
  lea -56(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 129
  .loc 1 129
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 129
  .loc 1 129
  .loc 1 129
  .loc 1 129
  .loc 1 129
  .loc 1 129
  mov $1, %rax
  push %rax
  .loc 1 129
  .loc 1 129
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 129
  .loc 1 129
  .loc 1 129
  lea -24(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 129
  .loc 1 129
  .loc 1 129
  .loc 1 129
  .loc 1 129
  mov $240, %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 129
  .loc 1 129
  .loc 1 129
  .loc 1 129
  mov $7, %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 129
  .loc 1 129
  .loc 1 129
  mov $18, %rax
  push %rax
  .loc 1 129
  lea -72(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  mov %rdi, %rcx
  shr %cl, %rax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  or %rdi, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 130
  .loc 1 130
  .loc 1 130
  .loc 1 130
  .loc 1 130
  .loc 1 130
  .loc 1 130
  .loc 1 130
  mov $1, %rax
  push %rax
  .loc 1 130
  .loc 1 130
  mov $-1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 130
  .loc 1 130
  .loc 1 130
  lea -16(%rbp), %rax
  push %rax
  .loc 1 130
  .loc 1 130
  lea -56(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 130
  .loc 1 130
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 130
  .loc 1 130
  .loc 1 130
  .loc 1 130
  .loc 1 130
  .loc 1 130
  mov $1, %rax
  push %rax
  .loc 1 130
  .loc 1 130
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 130
  .loc 1 130
  .loc 1 130
  lea -16(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 130
  .loc 1 130
  .loc 1 130
  .loc 1 130
  .loc 1 130
  mov $128, %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 130
  .loc 1 130
  .loc 1 130
  .loc 1 130
  mov $63, %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 130
  .loc 1 130
  .loc 1 130
  mov $12, %rax
  push %rax
  .loc 1 130
  lea -72(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  mov %rdi, %rcx
  shr %cl, %rax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  or %rdi, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 131
  .loc 1 131
  .loc 1 131
  .loc 1 131
  .loc 1 131
  .loc 1 131
  .loc 1 131
  .loc 1 131
  mov $1, %rax
  push %rax
  .loc 1 131
  .loc 1 131
  mov $-1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 131
  .loc 1 131
  .loc 1 131
  lea -8(%rbp), %rax
  push %rax
  .loc 1 131
  .loc 1 131
  lea -56(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 131
  .loc 1 131
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 131
  .loc 1 131
  .loc 1 131
  .loc 1 131
  .loc 1 131
  .loc 1 131
  mov $1, %rax
  push %rax
  .loc 1 131
  .loc 1 131
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 131
  .loc 1 131
  .loc 1 131
  lea -8(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 131
  .loc 1 131
  .loc 1 131
  .loc 1 131
  .loc 1 131
  mov $128, %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 131
  .loc 1 131
  .loc 1 131
  .loc 1 131
  mov $63, %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 131
  .loc 1 131
  .loc 1 131
  mov $6, %rax
  push %rax
  .loc 1 131
  lea -72(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  mov %rdi, %rcx
  shr %cl, %rax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  or %rdi, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 132
  .loc 1 132
  .loc 1 132
  lea -56(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 132
  .loc 1 132
  .loc 1 132
  .loc 1 132
  .loc 1 132
  mov $128, %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 132
  .loc 1 132
  .loc 1 132
  .loc 1 132
  mov $63, %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 132
  .loc 1 132
  lea -72(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  or %rdi, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  jmp .L.end.14
.L.else.14:
.L.end.14:
  .loc 1 134
  .loc 1 134
  .loc 1 134
  mov $4, %rax
  jmp .L.return.UTF8_putc
  jmp .L.end.12
.L.else.12:
.L.end.12:
  .loc 1 136
  .loc 1 136
  .loc 1 136
  .loc 1 136
  .loc 1 136
  mov $2, %rax
  neg %rax
  jmp .L.return.UTF8_putc
.L.return.UTF8_putc:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl UTF8_getc
  .text
UTF8_getc:
  push %rbp
  mov %rsp, %rbp
  sub $176, %rsp
  mov %rdi, -160(%rbp)
  mov %esi, -164(%rbp)
  mov %rdx, -176(%rbp)
  .loc 1 30
  .loc 1 30
  .loc 1 31
  .loc 1 32
  .loc 1 33
  .loc 1 33
  .loc 1 33
  .loc 1 33
  mov $0, %rax
  push %rax
  .loc 1 33
  .loc 1 33
  lea -164(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setle %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.15
  .loc 1 34
  .loc 1 34
  .loc 1 34
  mov $0, %rax
  jmp .L.return.UTF8_getc
  jmp .L.end.15
.L.else.15:
.L.end.15:
  .loc 1 35
  .loc 1 35
  lea -152(%rbp), %rax
  push %rax
  .loc 1 35
  .loc 1 35
  lea -160(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 38
  .loc 1 38
  .loc 1 38
  .loc 1 38
  mov $0, %rax
  push %rax
  .loc 1 38
  .loc 1 38
  .loc 1 38
  .loc 1 38
  mov $128, %rax
  push %rax
  .loc 1 38
  .loc 1 38
  .loc 1 38
  lea -152(%rbp), %rax
  mov (%rax), %rax
  movzbl (%rax), %eax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.16
  .loc 1 39
  .loc 1 39
  .loc 1 39
  lea -144(%rbp), %rax
  push %rax
  .loc 1 39
  .loc 1 39
  .loc 1 39
  .loc 1 39
  mov $127, %rax
  push %rax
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
  mov $-1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 39
  .loc 1 39
  .loc 1 39
  lea -128(%rbp), %rax
  push %rax
  .loc 1 39
  .loc 1 39
  lea -152(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 39
  .loc 1 39
  lea -128(%rbp), %rax
  mov (%rax), %rax
  push %rax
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
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 39
  .loc 1 39
  .loc 1 39
  lea -128(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  pop %rdi
  and %rdi, %rax
  movsxd %eax, %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 40
  .loc 1 40
  lea -132(%rbp), %rax
  push %rax
  .loc 1 40
  .loc 1 40
  mov $1, %rax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.end.16
.L.else.16:
  .loc 1 41
  .loc 1 41
  .loc 1 41
  .loc 1 41
  mov $192, %rax
  push %rax
  .loc 1 41
  .loc 1 41
  .loc 1 41
  .loc 1 41
  mov $224, %rax
  push %rax
  .loc 1 41
  .loc 1 41
  .loc 1 41
  lea -152(%rbp), %rax
  mov (%rax), %rax
  movzbl (%rax), %eax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.17
  .loc 1 42
  .loc 1 42
  .loc 1 42
  .loc 1 42
  .loc 1 42
  mov $2, %rax
  push %rax
  .loc 1 42
  .loc 1 42
  lea -164(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.18
  .loc 1 43
  .loc 1 43
  .loc 1 43
  .loc 1 43
  .loc 1 43
  mov $1, %rax
  neg %rax
  jmp .L.return.UTF8_getc
  jmp .L.end.18
.L.else.18:
.L.end.18:
  .loc 1 44
  .loc 1 44
  .loc 1 44
  .loc 1 44
  mov $128, %rax
  push %rax
  .loc 1 44
  .loc 1 44
  .loc 1 44
  .loc 1 44
  mov $192, %rax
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
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 44
  .loc 1 44
  lea -152(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.19
  .loc 1 45
  .loc 1 45
  .loc 1 45
  .loc 1 45
  .loc 1 45
  mov $3, %rax
  neg %rax
  jmp .L.return.UTF8_getc
  jmp .L.end.19
.L.else.19:
.L.end.19:
  .loc 1 46
  .loc 1 46
  lea -144(%rbp), %rax
  push %rax
  .loc 1 46
  .loc 1 46
  .loc 1 46
  mov $6, %rax
  push %rax
  .loc 1 46
  .loc 1 46
  .loc 1 46
  mov $31, %rax
  push %rax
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
  mov $-1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 46
  .loc 1 46
  .loc 1 46
  lea -120(%rbp), %rax
  push %rax
  .loc 1 46
  .loc 1 46
  lea -152(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 46
  .loc 1 46
  lea -120(%rbp), %rax
  mov (%rax), %rax
  push %rax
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
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 46
  .loc 1 46
  .loc 1 46
  lea -120(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  mov %rdi, %rcx
  shl %cl, %eax
  movsxd %eax, %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 47
  .loc 1 47
  .loc 1 47
  lea -104(%rbp), %rax
  push %rax
  .loc 1 47
  .loc 1 47
  lea -144(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 47
  .loc 1 47
  lea -104(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 47
  .loc 1 47
  .loc 1 47
  .loc 1 47
  .loc 1 47
  .loc 1 47
  mov $63, %rax
  push %rax
  .loc 1 47
  .loc 1 47
  .loc 1 47
  .loc 1 47
  .loc 1 47
  .loc 1 47
  .loc 1 47
  .loc 1 47
  mov $1, %rax
  push %rax
  .loc 1 47
  .loc 1 47
  mov $-1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 47
  .loc 1 47
  .loc 1 47
  lea -112(%rbp), %rax
  push %rax
  .loc 1 47
  .loc 1 47
  lea -152(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 47
  .loc 1 47
  lea -112(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 47
  .loc 1 47
  .loc 1 47
  .loc 1 47
  .loc 1 47
  .loc 1 47
  mov $1, %rax
  push %rax
  .loc 1 47
  .loc 1 47
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 47
  .loc 1 47
  .loc 1 47
  lea -112(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  pop %rdi
  and %rdi, %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 47
  .loc 1 47
  .loc 1 47
  lea -104(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  or %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 48
  .loc 1 48
  .loc 1 48
  .loc 1 48
  mov $128, %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 48
  .loc 1 48
  lea -144(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setb %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.20
  .loc 1 49
  .loc 1 49
  .loc 1 49
  .loc 1 49
  .loc 1 49
  mov $4, %rax
  neg %rax
  jmp .L.return.UTF8_getc
  jmp .L.end.20
.L.else.20:
.L.end.20:
  .loc 1 50
  .loc 1 50
  lea -132(%rbp), %rax
  push %rax
  .loc 1 50
  .loc 1 50
  mov $2, %rax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.end.17
.L.else.17:
  .loc 1 51
  .loc 1 51
  .loc 1 51
  .loc 1 51
  mov $224, %rax
  push %rax
  .loc 1 51
  .loc 1 51
  .loc 1 51
  .loc 1 51
  mov $240, %rax
  push %rax
  .loc 1 51
  .loc 1 51
  .loc 1 51
  lea -152(%rbp), %rax
  mov (%rax), %rax
  movzbl (%rax), %eax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.21
  .loc 1 52
  .loc 1 52
  .loc 1 52
  .loc 1 52
  .loc 1 52
  mov $3, %rax
  push %rax
  .loc 1 52
  .loc 1 52
  lea -164(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.22
  .loc 1 53
  .loc 1 53
  .loc 1 53
  .loc 1 53
  .loc 1 53
  mov $1, %rax
  neg %rax
  jmp .L.return.UTF8_getc
  jmp .L.end.22
.L.else.22:
.L.end.22:
  .loc 1 54
  .loc 1 55
  .loc 1 54
  .loc 1 54
  .loc 1 54
  mov $128, %rax
  push %rax
  .loc 1 54
  .loc 1 54
  .loc 1 54
  .loc 1 54
  mov $192, %rax
  push %rax
  .loc 1 54
  .loc 1 54
  .loc 1 54
  .loc 1 54
  .loc 1 54
  .loc 1 54
  .loc 1 54
  mov $1, %rax
  push %rax
  .loc 1 54
  .loc 1 54
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 54
  .loc 1 54
  lea -152(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.24
  .loc 1 55
  .loc 1 55
  .loc 1 55
  mov $128, %rax
  push %rax
  .loc 1 55
  .loc 1 55
  .loc 1 55
  .loc 1 55
  mov $192, %rax
  push %rax
  .loc 1 55
  .loc 1 55
  .loc 1 55
  .loc 1 55
  .loc 1 55
  .loc 1 55
  .loc 1 55
  mov $1, %rax
  push %rax
  .loc 1 55
  .loc 1 55
  mov $2, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 55
  .loc 1 55
  lea -152(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.24
  mov $0, %rax
  jmp .L.end.24
.L.true.24:
  mov $1, %rax
.L.end.24:
  cmp $0, %rax
  je  .L.else.23
  .loc 1 56
  .loc 1 56
  .loc 1 56
  .loc 1 56
  .loc 1 56
  mov $3, %rax
  neg %rax
  jmp .L.return.UTF8_getc
  jmp .L.end.23
.L.else.23:
.L.end.23:
  .loc 1 57
  .loc 1 57
  lea -144(%rbp), %rax
  push %rax
  .loc 1 57
  .loc 1 57
  .loc 1 57
  mov $12, %rax
  push %rax
  .loc 1 57
  .loc 1 57
  .loc 1 57
  mov $15, %rax
  push %rax
  .loc 1 57
  .loc 1 57
  .loc 1 57
  .loc 1 57
  .loc 1 57
  .loc 1 57
  .loc 1 57
  .loc 1 57
  mov $1, %rax
  push %rax
  .loc 1 57
  .loc 1 57
  mov $-1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 57
  .loc 1 57
  .loc 1 57
  lea -96(%rbp), %rax
  push %rax
  .loc 1 57
  .loc 1 57
  lea -152(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 57
  .loc 1 57
  lea -96(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 57
  .loc 1 57
  .loc 1 57
  .loc 1 57
  .loc 1 57
  .loc 1 57
  mov $1, %rax
  push %rax
  .loc 1 57
  .loc 1 57
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 57
  .loc 1 57
  .loc 1 57
  lea -96(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  mov %rdi, %rcx
  shl %cl, %eax
  movsxd %eax, %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 58
  .loc 1 58
  .loc 1 58
  lea -80(%rbp), %rax
  push %rax
  .loc 1 58
  .loc 1 58
  lea -144(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 58
  .loc 1 58
  lea -80(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 58
  .loc 1 58
  .loc 1 58
  .loc 1 58
  .loc 1 58
  mov $6, %rax
  push %rax
  .loc 1 58
  .loc 1 58
  .loc 1 58
  mov $63, %rax
  push %rax
  .loc 1 58
  .loc 1 58
  .loc 1 58
  .loc 1 58
  .loc 1 58
  .loc 1 58
  .loc 1 58
  .loc 1 58
  mov $1, %rax
  push %rax
  .loc 1 58
  .loc 1 58
  mov $-1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 58
  .loc 1 58
  .loc 1 58
  lea -88(%rbp), %rax
  push %rax
  .loc 1 58
  .loc 1 58
  lea -152(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 58
  .loc 1 58
  lea -88(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 58
  .loc 1 58
  .loc 1 58
  .loc 1 58
  .loc 1 58
  .loc 1 58
  mov $1, %rax
  push %rax
  .loc 1 58
  .loc 1 58
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 58
  .loc 1 58
  .loc 1 58
  lea -88(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  mov %rdi, %rcx
  shl %cl, %eax
  movsxd %eax, %rax
  push %rax
  .loc 1 58
  .loc 1 58
  .loc 1 58
  lea -80(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  or %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 59
  .loc 1 59
  .loc 1 59
  lea -64(%rbp), %rax
  push %rax
  .loc 1 59
  .loc 1 59
  lea -144(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 59
  .loc 1 59
  lea -64(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 59
  .loc 1 59
  .loc 1 59
  .loc 1 59
  .loc 1 59
  .loc 1 59
  mov $63, %rax
  push %rax
  .loc 1 59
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
  mov $-1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 59
  .loc 1 59
  .loc 1 59
  lea -72(%rbp), %rax
  push %rax
  .loc 1 59
  .loc 1 59
  lea -152(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 59
  .loc 1 59
  lea -72(%rbp), %rax
  mov (%rax), %rax
  push %rax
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
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 59
  .loc 1 59
  .loc 1 59
  lea -72(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  pop %rdi
  and %rdi, %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 59
  .loc 1 59
  .loc 1 59
  lea -64(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  or %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 60
  .loc 1 60
  .loc 1 60
  .loc 1 60
  mov $2048, %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 60
  .loc 1 60
  lea -144(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setb %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.25
  .loc 1 61
  .loc 1 61
  .loc 1 61
  .loc 1 61
  .loc 1 61
  mov $4, %rax
  neg %rax
  jmp .L.return.UTF8_getc
  jmp .L.end.25
.L.else.25:
.L.end.25:
  .loc 1 62
  .loc 1 62
  .loc 1 62
  lea -144(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call is_unicode_surrogate
  cmp $0, %rax
  je  .L.else.26
  .loc 1 63
  .loc 1 63
  .loc 1 63
  .loc 1 63
  .loc 1 63
  mov $2, %rax
  neg %rax
  jmp .L.return.UTF8_getc
  jmp .L.end.26
.L.else.26:
.L.end.26:
  .loc 1 64
  .loc 1 64
  lea -132(%rbp), %rax
  push %rax
  .loc 1 64
  .loc 1 64
  mov $3, %rax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.end.21
.L.else.21:
  .loc 1 65
  .loc 1 65
  .loc 1 65
  .loc 1 65
  mov $240, %rax
  push %rax
  .loc 1 65
  .loc 1 65
  .loc 1 65
  .loc 1 65
  mov $248, %rax
  push %rax
  .loc 1 65
  .loc 1 65
  .loc 1 65
  lea -152(%rbp), %rax
  mov (%rax), %rax
  movzbl (%rax), %eax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.27
  .loc 1 66
  .loc 1 66
  .loc 1 66
  .loc 1 66
  .loc 1 66
  mov $4, %rax
  push %rax
  .loc 1 66
  .loc 1 66
  lea -164(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.28
  .loc 1 67
  .loc 1 67
  .loc 1 67
  .loc 1 67
  .loc 1 67
  mov $1, %rax
  neg %rax
  jmp .L.return.UTF8_getc
  jmp .L.end.28
.L.else.28:
.L.end.28:
  .loc 1 68
  .loc 1 70
  .loc 1 69
  .loc 1 68
  .loc 1 68
  .loc 1 68
  mov $128, %rax
  push %rax
  .loc 1 68
  .loc 1 68
  .loc 1 68
  .loc 1 68
  mov $192, %rax
  push %rax
  .loc 1 68
  .loc 1 68
  .loc 1 68
  .loc 1 68
  .loc 1 68
  .loc 1 68
  .loc 1 68
  mov $1, %rax
  push %rax
  .loc 1 68
  .loc 1 68
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 68
  .loc 1 68
  lea -152(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.31
  .loc 1 69
  .loc 1 69
  .loc 1 69
  mov $128, %rax
  push %rax
  .loc 1 69
  .loc 1 69
  .loc 1 69
  .loc 1 69
  mov $192, %rax
  push %rax
  .loc 1 69
  .loc 1 69
  .loc 1 69
  .loc 1 69
  .loc 1 69
  .loc 1 69
  .loc 1 69
  mov $1, %rax
  push %rax
  .loc 1 69
  .loc 1 69
  mov $2, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 69
  .loc 1 69
  lea -152(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.31
  mov $0, %rax
  jmp .L.end.31
.L.true.31:
  mov $1, %rax
.L.end.31:
  cmp $0, %rax
  jne .L.true.30
  .loc 1 70
  .loc 1 70
  .loc 1 70
  mov $128, %rax
  push %rax
  .loc 1 70
  .loc 1 70
  .loc 1 70
  .loc 1 70
  mov $192, %rax
  push %rax
  .loc 1 70
  .loc 1 70
  .loc 1 70
  .loc 1 70
  .loc 1 70
  .loc 1 70
  .loc 1 70
  mov $1, %rax
  push %rax
  .loc 1 70
  .loc 1 70
  mov $3, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 70
  .loc 1 70
  lea -152(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.30
  mov $0, %rax
  jmp .L.end.30
.L.true.30:
  mov $1, %rax
.L.end.30:
  cmp $0, %rax
  je  .L.else.29
  .loc 1 71
  .loc 1 71
  .loc 1 71
  .loc 1 71
  .loc 1 71
  mov $3, %rax
  neg %rax
  jmp .L.return.UTF8_getc
  jmp .L.end.29
.L.else.29:
.L.end.29:
  .loc 1 72
  .loc 1 72
  lea -144(%rbp), %rax
  push %rax
  .loc 1 72
  .loc 1 72
  .loc 1 72
  mov $18, %rax
  push %rax
  .loc 1 72
  .loc 1 72
  .loc 1 72
  .loc 1 72
  mov $7, %rax
  push %rax
  .loc 1 72
  .loc 1 72
  .loc 1 72
  .loc 1 72
  .loc 1 72
  .loc 1 72
  .loc 1 72
  .loc 1 72
  mov $1, %rax
  push %rax
  .loc 1 72
  .loc 1 72
  mov $-1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 72
  .loc 1 72
  .loc 1 72
  lea -56(%rbp), %rax
  push %rax
  .loc 1 72
  .loc 1 72
  lea -152(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 72
  .loc 1 72
  lea -56(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 72
  .loc 1 72
  .loc 1 72
  .loc 1 72
  .loc 1 72
  .loc 1 72
  mov $1, %rax
  push %rax
  .loc 1 72
  .loc 1 72
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 72
  .loc 1 72
  .loc 1 72
  lea -56(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  pop %rdi
  and %rdi, %rax
  movsxd %eax, %rax
  pop %rdi
  mov %rdi, %rcx
  shl %cl, %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 73
  .loc 1 73
  .loc 1 73
  lea -40(%rbp), %rax
  push %rax
  .loc 1 73
  .loc 1 73
  lea -144(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 73
  .loc 1 73
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 73
  .loc 1 73
  .loc 1 73
  .loc 1 73
  .loc 1 73
  mov $12, %rax
  push %rax
  .loc 1 73
  .loc 1 73
  .loc 1 73
  mov $63, %rax
  push %rax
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
  mov $-1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 73
  .loc 1 73
  .loc 1 73
  lea -48(%rbp), %rax
  push %rax
  .loc 1 73
  .loc 1 73
  lea -152(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 73
  .loc 1 73
  lea -48(%rbp), %rax
  mov (%rax), %rax
  push %rax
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
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 73
  .loc 1 73
  .loc 1 73
  lea -48(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  mov %rdi, %rcx
  shl %cl, %eax
  movsxd %eax, %rax
  push %rax
  .loc 1 73
  .loc 1 73
  .loc 1 73
  lea -40(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  or %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 74
  .loc 1 74
  .loc 1 74
  lea -24(%rbp), %rax
  push %rax
  .loc 1 74
  .loc 1 74
  lea -144(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 74
  .loc 1 74
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 74
  .loc 1 74
  .loc 1 74
  .loc 1 74
  .loc 1 74
  mov $6, %rax
  push %rax
  .loc 1 74
  .loc 1 74
  .loc 1 74
  mov $63, %rax
  push %rax
  .loc 1 74
  .loc 1 74
  .loc 1 74
  .loc 1 74
  .loc 1 74
  .loc 1 74
  .loc 1 74
  .loc 1 74
  mov $1, %rax
  push %rax
  .loc 1 74
  .loc 1 74
  mov $-1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 74
  .loc 1 74
  .loc 1 74
  lea -32(%rbp), %rax
  push %rax
  .loc 1 74
  .loc 1 74
  lea -152(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 74
  .loc 1 74
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 74
  .loc 1 74
  .loc 1 74
  .loc 1 74
  .loc 1 74
  .loc 1 74
  mov $1, %rax
  push %rax
  .loc 1 74
  .loc 1 74
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 74
  .loc 1 74
  .loc 1 74
  lea -32(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  mov %rdi, %rcx
  shl %cl, %eax
  movsxd %eax, %rax
  push %rax
  .loc 1 74
  .loc 1 74
  .loc 1 74
  lea -24(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  or %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 75
  .loc 1 75
  .loc 1 75
  lea -8(%rbp), %rax
  push %rax
  .loc 1 75
  .loc 1 75
  lea -144(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 75
  .loc 1 75
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 75
  .loc 1 75
  .loc 1 75
  .loc 1 75
  .loc 1 75
  .loc 1 75
  mov $63, %rax
  push %rax
  .loc 1 75
  .loc 1 75
  .loc 1 75
  .loc 1 75
  .loc 1 75
  .loc 1 75
  .loc 1 75
  .loc 1 75
  mov $1, %rax
  push %rax
  .loc 1 75
  .loc 1 75
  mov $-1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 75
  .loc 1 75
  .loc 1 75
  lea -16(%rbp), %rax
  push %rax
  .loc 1 75
  .loc 1 75
  lea -152(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 75
  .loc 1 75
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 75
  .loc 1 75
  .loc 1 75
  .loc 1 75
  .loc 1 75
  .loc 1 75
  mov $1, %rax
  push %rax
  .loc 1 75
  .loc 1 75
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 75
  .loc 1 75
  .loc 1 75
  lea -16(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  pop %rdi
  and %rdi, %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 75
  .loc 1 75
  .loc 1 75
  lea -8(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  or %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 76
  .loc 1 76
  .loc 1 76
  .loc 1 76
  .loc 1 76
  mov $65536, %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 76
  .loc 1 76
  lea -144(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setb %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.33
  .loc 1 76
  .loc 1 76
  .loc 1 76
  lea -144(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 76
  .loc 1 76
  lea UNICODE_LIMIT(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  cmp %rdi, %rax
  setbe %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.33
  mov $0, %rax
  jmp .L.end.33
.L.true.33:
  mov $1, %rax
.L.end.33:
  cmp $0, %rax
  je  .L.else.32
  .loc 1 77
  .loc 1 77
  .loc 1 77
  .loc 1 77
  .loc 1 77
  mov $4, %rax
  neg %rax
  jmp .L.return.UTF8_getc
  jmp .L.end.32
.L.else.32:
.L.end.32:
  .loc 1 78
  .loc 1 78
  lea -132(%rbp), %rax
  push %rax
  .loc 1 78
  .loc 1 78
  mov $4, %rax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.end.27
.L.else.27:
  .loc 1 80
  .loc 1 80
  .loc 1 80
  .loc 1 80
  .loc 1 80
  mov $2, %rax
  neg %rax
  jmp .L.return.UTF8_getc
.L.end.27:
.L.end.21:
.L.end.17:
.L.end.16:
  .loc 1 81
  .loc 1 81
  .loc 1 81
  lea -176(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 81
  .loc 1 81
  lea -144(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 82
  .loc 1 82
  .loc 1 82
  lea -132(%rbp), %rax
  movsxd (%rax), %rax
  jmp .L.return.UTF8_getc
.L.return.UTF8_getc:
  mov %rbp, %rsp
  pop %rbp
  ret
