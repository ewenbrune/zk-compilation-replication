.file 1 "/home/javier/main.c"
  .globl ossl_sp800_185_bytepad
  .text
ossl_sp800_185_bytepad:
  push %rbp
  mov %rsp, %rbp
  sub $112, %rsp
  mov %rdi, -64(%rbp)
  mov %esi, -68(%rbp)
  mov %rdx, -80(%rbp)
  mov %rcx, -88(%rbp)
  mov %r8d, -92(%rbp)
  mov %r9, -104(%rbp)
  mov 16(%rbp), %rax
  mov %eax, -108(%rbp)
  mov 24(%rbp), %rax
  mov %eax, -112(%rbp)
  .loc 1 120
  .loc 1 120
  .loc 1 121
  .loc 1 121
  .loc 1 121
  .loc 1 121
  mov $8, %rcx
  lea -48(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 121
  lea -48(%rbp), %rax
  push %rax
  .loc 1 121
  .loc 1 121
  lea -64(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 122
  .loc 1 124
  .loc 1 124
  .loc 1 124
  .loc 1 124
  .loc 1 124
  .loc 1 124
  mov $255, %rax
  push %rax
  .loc 1 124
  .loc 1 124
  lea -112(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setle %al
  movzb %al, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call ossl_assert
  cmp $0, %rax
  sete %al
  movzx %al, %rax
  cmp $0, %rax
  je  .L.else.1
  .loc 1 125
  .loc 1 125
  .loc 1 125
  mov $0, %rax
  jmp .L.return.ossl_sp800_185_bytepad
  jmp .L.end.1
.L.else.1:
.L.end.1:
  .loc 1 126
  .loc 1 126
  lea -36(%rbp), %rax
  push %rax
  .loc 1 126
  .loc 1 126
  .loc 1 126
  .loc 1 126
  lea -112(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 126
  .loc 1 126
  .loc 1 126
  .loc 1 126
  lea -112(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 126
  .loc 1 126
  .loc 1 126
  .loc 1 126
  mov $1, %rax
  push %rax
  .loc 1 126
  .loc 1 126
  .loc 1 126
  .loc 1 126
  lea -112(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 126
  .loc 1 126
  .loc 1 126
  .loc 1 126
  .loc 1 126
  .loc 1 126
  .loc 1 126
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 126
  .loc 1 126
  lea -104(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.else.2
  .loc 1 126
  .loc 1 126
  lea -108(%rbp), %rax
  movsxd (%rax), %rax
  jmp .L.end.2
.L.else.2:
  .loc 1 126
  .loc 1 126
  mov $0, %rax
.L.end.2:
  push %rax
  .loc 1 126
  .loc 1 126
  .loc 1 126
  .loc 1 126
  lea -92(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 126
  .loc 1 126
  mov $2, %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  add %edi, %eax
  pop %rdi
  add %edi, %eax
  pop %rdi
  sub %edi, %eax
  pop %rdi
  cdq
  idiv %edi
  pop %rdi
  imul %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 127
  .loc 1 127
  .loc 1 127
  .loc 1 127
  .loc 1 127
  mov $0, %rax
  push %rax
  .loc 1 127
  .loc 1 127
  lea -68(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.false.4
  .loc 1 127
  .loc 1 127
  .loc 1 127
  lea -36(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 127
  .loc 1 127
  lea -68(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.false.4
  mov $1, %rax
  jmp .L.end.4
.L.false.4:
  mov $0, %rax
.L.end.4:
  cmp $0, %rax
  je  .L.else.3
  .loc 1 128
  .loc 1 128
  .loc 1 128
  mov $0, %rax
  jmp .L.return.ossl_sp800_185_bytepad
  jmp .L.end.3
.L.else.3:
.L.end.3:
  .loc 1 130
  .loc 1 130
  .loc 1 130
  .loc 1 130
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 130
  .loc 1 130
  lea -64(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.5
  .loc 1 131
  .loc 1 131
  .loc 1 131
  .loc 1 131
  .loc 1 131
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 131
  .loc 1 131
  lea -80(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.6
  .loc 1 132
  .loc 1 132
  .loc 1 132
  .loc 1 132
  lea ERR_R_PASSED_NULL_PARAMETER(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 132
  lea ERR_LIB_PROV(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ERR_raise
  .loc 1 133
  .loc 1 133
  .loc 1 133
  mov $0, %rax
  jmp .L.return.ossl_sp800_185_bytepad
  jmp .L.end.6
.L.else.6:
.L.end.6:
  .loc 1 135
  .loc 1 135
  .loc 1 135
  lea -80(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 135
  .loc 1 135
  lea -36(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 136
  .loc 1 136
  .loc 1 136
  mov $1, %rax
  jmp .L.return.ossl_sp800_185_bytepad
  jmp .L.end.5
.L.else.5:
.L.end.5:
  .loc 1 140
  .loc 1 140
  .loc 1 140
  .loc 1 140
  .loc 1 140
  .loc 1 140
  .loc 1 140
  .loc 1 140
  mov $1, %rax
  push %rax
  .loc 1 140
  .loc 1 140
  mov $-1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 140
  .loc 1 140
  .loc 1 140
  lea -32(%rbp), %rax
  push %rax
  .loc 1 140
  .loc 1 140
  lea -48(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 140
  .loc 1 140
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 140
  .loc 1 140
  .loc 1 140
  .loc 1 140
  .loc 1 140
  .loc 1 140
  mov $1, %rax
  push %rax
  .loc 1 140
  .loc 1 140
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 140
  .loc 1 140
  .loc 1 140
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
  .loc 1 140
  .loc 1 140
  mov $1, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 141
  .loc 1 141
  .loc 1 141
  .loc 1 141
  .loc 1 141
  .loc 1 141
  .loc 1 141
  .loc 1 141
  mov $1, %rax
  push %rax
  .loc 1 141
  .loc 1 141
  mov $-1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 141
  .loc 1 141
  .loc 1 141
  lea -24(%rbp), %rax
  push %rax
  .loc 1 141
  .loc 1 141
  lea -48(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 141
  .loc 1 141
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 141
  .loc 1 141
  .loc 1 141
  .loc 1 141
  .loc 1 141
  .loc 1 141
  mov $1, %rax
  push %rax
  .loc 1 141
  .loc 1 141
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 141
  .loc 1 141
  .loc 1 141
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
  .loc 1 141
  .loc 1 141
  .loc 1 141
  lea -112(%rbp), %rax
  movsxd (%rax), %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 143
  .loc 1 143
  .loc 1 143
  lea -92(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 143
  lea -88(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 143
  lea -48(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call memcpy
  .loc 1 144
  .loc 1 144
  .loc 1 144
  lea -16(%rbp), %rax
  push %rax
  .loc 1 144
  .loc 1 144
  lea -48(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 144
  .loc 1 144
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 144
  .loc 1 144
  .loc 1 144
  .loc 1 144
  .loc 1 144
  .loc 1 144
  mov $1, %rax
  push %rax
  .loc 1 144
  .loc 1 144
  lea -92(%rbp), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 144
  .loc 1 144
  .loc 1 144
  lea -16(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 146
  .loc 1 146
  .loc 1 146
  .loc 1 146
  .loc 1 146
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 146
  .loc 1 146
  lea -104(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.false.8
  .loc 1 146
  .loc 1 146
  .loc 1 146
  lea -108(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 146
  .loc 1 146
  mov $0, %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.false.8
  mov $1, %rax
  jmp .L.end.8
.L.false.8:
  mov $0, %rax
.L.end.8:
  cmp $0, %rax
  je  .L.else.7
  .loc 1 147
  .loc 1 147
  .loc 1 147
  .loc 1 147
  lea -108(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 147
  lea -104(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 147
  lea -48(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call memcpy
  .loc 1 148
  .loc 1 148
  .loc 1 148
  lea -8(%rbp), %rax
  push %rax
  .loc 1 148
  .loc 1 148
  lea -48(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 148
  .loc 1 148
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 148
  .loc 1 148
  .loc 1 148
  .loc 1 148
  .loc 1 148
  .loc 1 148
  mov $1, %rax
  push %rax
  .loc 1 148
  .loc 1 148
  lea -108(%rbp), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 148
  .loc 1 148
  .loc 1 148
  lea -8(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  jmp .L.end.7
.L.else.7:
.L.end.7:
  .loc 1 151
  .loc 1 151
  lea -52(%rbp), %rax
  push %rax
  .loc 1 151
  .loc 1 151
  .loc 1 151
  .loc 1 151
  mov $1, %rax
  push %rax
  .loc 1 151
  .loc 1 151
  .loc 1 151
  lea -64(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 151
  lea -48(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  sub %rdi, %rax
  pop %rdi
  cdq
  idiv %edi
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 153
  .loc 1 153
  .loc 1 153
  .loc 1 153
  lea -52(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 153
  .loc 1 153
  lea -36(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.9
  .loc 1 154
  .loc 1 154
  .loc 1 154
  .loc 1 154
  .loc 1 154
  lea -52(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 154
  .loc 1 154
  lea -36(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  push %rax
  .loc 1 154
  mov $0, %rax
  push %rax
  .loc 1 154
  lea -48(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call memset
  jmp .L.end.9
.L.else.9:
.L.end.9:
  .loc 1 155
  .loc 1 155
  .loc 1 155
  .loc 1 155
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 155
  .loc 1 155
  lea -80(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.10
  .loc 1 156
  .loc 1 156
  .loc 1 156
  lea -80(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 156
  .loc 1 156
  lea -36(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.end.10
.L.else.10:
.L.end.10:
  .loc 1 157
  .loc 1 157
  .loc 1 157
  mov $1, %rax
  jmp .L.return.ossl_sp800_185_bytepad
.L.return.ossl_sp800_185_bytepad:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl ossl_sp800_185_encode_string
  .text
ossl_sp800_185_encode_string:
  push %rbp
  mov %rsp, %rbp
  sub $80, %rsp
  mov %rdi, -40(%rbp)
  mov %esi, -44(%rbp)
  mov %rdx, -56(%rbp)
  mov %rcx, -64(%rbp)
  mov %r8d, -68(%rbp)
  .loc 1 82
  .loc 1 82
  .loc 1 82
  .loc 1 82
  .loc 1 82
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 82
  .loc 1 82
  lea -64(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.11
  .loc 1 83
  .loc 1 83
  .loc 1 83
  .loc 1 83
  lea -56(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 83
  .loc 1 83
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.end.11
.L.else.11:
  .loc 1 85
  .loc 1 85
  .loc 1 87
  .loc 1 87
  lea -28(%rbp), %rax
  push %rax
  .loc 1 87
  .loc 1 87
  .loc 1 87
  .loc 1 87
  lea -68(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 87
  .loc 1 87
  mov $8, %rax
  pop %rdi
  imul %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 88
  .loc 1 88
  lea -24(%rbp), %rax
  push %rax
  .loc 1 88
  .loc 1 88
  sub $8, %rsp
  .loc 1 88
  .loc 1 88
  lea -28(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call get_encode_size
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 89
  .loc 1 89
  lea -20(%rbp), %rax
  push %rax
  .loc 1 89
  .loc 1 89
  .loc 1 89
  .loc 1 89
  lea -68(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 89
  .loc 1 89
  .loc 1 89
  .loc 1 89
  lea -24(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 89
  .loc 1 89
  mov $1, %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 91
  .loc 1 91
  .loc 1 91
  .loc 1 91
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 91
  .loc 1 91
  lea -44(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.12
  .loc 1 92
  .loc 1 92
  .loc 1 92
  .loc 1 92
  lea PROV_R_LENGTH_TOO_LARGE(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 92
  lea ERR_LIB_PROV(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ERR_raise
  .loc 1 93
  .loc 1 93
  .loc 1 93
  mov $0, %rax
  jmp .L.return.ossl_sp800_185_encode_string
  jmp .L.end.12
.L.else.12:
.L.end.12:
  .loc 1 96
  .loc 1 96
  .loc 1 96
  .loc 1 96
  .loc 1 96
  .loc 1 96
  .loc 1 96
  mov $1, %rax
  push %rax
  .loc 1 96
  .loc 1 96
  mov $0, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 96
  .loc 1 96
  lea -40(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 96
  .loc 1 96
  .loc 1 96
  lea -24(%rbp), %rax
  movsxd (%rax), %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 97
  .loc 1 97
  .loc 1 97
  lea -32(%rbp), %rax
  push %rax
  .loc 1 97
  .loc 1 97
  lea -24(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %eax, (%rdi)
.L.begin.13:
  .loc 1 97
  .loc 1 97
  .loc 1 97
  lea -32(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 97
  .loc 1 97
  mov $0, %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..4
  .loc 1 98
  .loc 1 98
  .loc 1 98
  .loc 1 98
  .loc 1 98
  .loc 1 98
  .loc 1 98
  .loc 1 98
  mov $1, %rax
  push %rax
  .loc 1 98
  .loc 1 98
  lea -32(%rbp), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 98
  .loc 1 98
  lea -40(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 98
  .loc 1 98
  .loc 1 98
  .loc 1 98
  mov $255, %rax
  push %rax
  .loc 1 98
  .loc 1 98
  lea -28(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  and %rdi, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 99
  .loc 1 99
  .loc 1 99
  lea -8(%rbp), %rax
  push %rax
  .loc 1 99
  .loc 1 99
  lea -28(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 99
  .loc 1 99
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 99
  .loc 1 99
  .loc 1 99
  mov $8, %rax
  push %rax
  .loc 1 99
  .loc 1 99
  lea -8(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %rdi, %rcx
  sar %cl, %eax
  pop %rdi
  mov %eax, (%rdi)
.L..5:
  .loc 1 97
  .loc 1 97
  lea -16(%rbp), %rax
  push %rax
  .loc 1 97
  .loc 1 97
  lea -32(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 97
  .loc 1 97
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 97
  .loc 1 97
  .loc 1 97
  .loc 1 97
  mov $1, %rax
  push %rax
  .loc 1 97
  .loc 1 97
  .loc 1 97
  lea -16(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.begin.13
.L..4:
  .loc 1 101
  .loc 1 101
  .loc 1 101
  lea -68(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 101
  lea -64(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 101
  .loc 1 101
  .loc 1 101
  .loc 1 101
  .loc 1 101
  mov $1, %rax
  push %rax
  .loc 1 101
  .loc 1 101
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 101
  .loc 1 101
  .loc 1 101
  .loc 1 101
  .loc 1 101
  .loc 1 101
  mov $1, %rax
  push %rax
  .loc 1 101
  .loc 1 101
  lea -24(%rbp), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 101
  .loc 1 101
  lea -40(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call memcpy
  .loc 1 102
  .loc 1 102
  .loc 1 102
  lea -56(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 102
  .loc 1 102
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %eax, (%rdi)
.L.end.11:
  .loc 1 104
  .loc 1 104
  .loc 1 104
  mov $1, %rax
  jmp .L.return.ossl_sp800_185_encode_string
.L.return.ossl_sp800_185_encode_string:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl ossl_sp800_185_right_encode
  .text
ossl_sp800_185_right_encode:
  push %rbp
  mov %rsp, %rbp
  sub $64, %rsp
  mov %rdi, -32(%rbp)
  mov %esi, -36(%rbp)
  mov %rdx, -48(%rbp)
  mov %ecx, -52(%rbp)
  .loc 1 50
  .loc 1 50
  .loc 1 50
  .loc 1 50
  .loc 1 50
  mov $4, %rcx
  lea -24(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 50
  lea -24(%rbp), %rax
  push %rax
  .loc 1 50
  .loc 1 50
  sub $8, %rsp
  .loc 1 50
  .loc 1 50
  lea -52(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call get_encode_size
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 51
  .loc 1 53
  .loc 1 53
  .loc 1 53
  .loc 1 53
  lea -24(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 53
  .loc 1 53
  lea -36(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setbe %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.14
  .loc 1 54
  .loc 1 54
  .loc 1 54
  .loc 1 54
  lea PROV_R_LENGTH_TOO_LARGE(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 54
  lea ERR_LIB_PROV(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ERR_raise
  .loc 1 55
  .loc 1 55
  .loc 1 55
  mov $0, %rax
  jmp .L.return.ossl_sp800_185_right_encode
  jmp .L.end.14
.L.else.14:
.L.end.14:
  .loc 1 59
  .loc 1 59
  .loc 1 59
  lea -20(%rbp), %rax
  push %rax
  .loc 1 59
  .loc 1 59
  .loc 1 59
  .loc 1 59
  mov $1, %rax
  push %rax
  .loc 1 59
  .loc 1 59
  lea -24(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
.L.begin.15:
  .loc 1 59
  .loc 1 59
  .loc 1 59
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 59
  .loc 1 59
  mov $0, %rax
  pop %rdi
  cmp %edi, %eax
  setle %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..2
  .loc 1 60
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
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 60
  .loc 1 60
  lea -32(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 60
  .loc 1 60
  .loc 1 60
  .loc 1 60
  .loc 1 60
  mov $255, %rax
  push %rax
  .loc 1 60
  .loc 1 60
  lea -52(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  and %rdi, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 61
  .loc 1 61
  .loc 1 61
  lea -8(%rbp), %rax
  push %rax
  .loc 1 61
  .loc 1 61
  lea -52(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 61
  .loc 1 61
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 61
  .loc 1 61
  .loc 1 61
  mov $8, %rax
  push %rax
  .loc 1 61
  .loc 1 61
  lea -8(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %rdi, %rcx
  sar %cl, %eax
  pop %rdi
  mov %eax, (%rdi)
.L..3:
  .loc 1 59
  .loc 1 59
  lea -16(%rbp), %rax
  push %rax
  .loc 1 59
  .loc 1 59
  lea -20(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 59
  .loc 1 59
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 59
  .loc 1 59
  .loc 1 59
  .loc 1 59
  mov $1, %rax
  push %rax
  .loc 1 59
  .loc 1 59
  .loc 1 59
  lea -16(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.begin.15
.L..2:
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
  lea -24(%rbp), %rax
  movsxd (%rax), %rax
  mov %eax, %eax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 64
  .loc 1 64
  lea -32(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 64
  .loc 1 64
  .loc 1 64
  lea -24(%rbp), %rax
  movsxd (%rax), %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 67
  .loc 1 67
  .loc 1 67
  lea -48(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 67
  .loc 1 67
  .loc 1 67
  .loc 1 67
  mov $1, %rax
  push %rax
  .loc 1 67
  .loc 1 67
  lea -24(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 68
  .loc 1 68
  .loc 1 68
  mov $1, %rax
  jmp .L.return.ossl_sp800_185_right_encode
.L.return.ossl_sp800_185_right_encode:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl get_encode_size
  .text
get_encode_size:
  push %rbp
  mov %rsp, %rbp
  sub $32, %rsp
  mov %edi, -28(%rbp)
  .loc 1 27
  .loc 1 27
  .loc 1 27
  .loc 1 27
  .loc 1 27
  mov $4, %rcx
  lea -24(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 27
  lea -24(%rbp), %rax
  push %rax
  .loc 1 27
  .loc 1 27
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 27
  .loc 1 27
  .loc 1 27
  mov $4, %rcx
  lea -20(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 27
  lea -20(%rbp), %rax
  push %rax
  .loc 1 27
  .loc 1 27
  mov $4, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 29
.L.begin.16:
  .loc 1 29
  .loc 1 29
  lea -28(%rbp), %rax
  movsxd (%rax), %rax
  cmp $0, %rax
  je .L.false.17
  .loc 1 29
  .loc 1 29
  .loc 1 29
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 29
  .loc 1 29
  lea -24(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setb %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.false.17
  mov $1, %rax
  jmp .L.end.17
.L.false.17:
  mov $0, %rax
.L.end.17:
  cmp $0, %rax
  je .L..0
  .loc 1 30
  .loc 1 30
  .loc 1 30
  .loc 1 30
  lea -16(%rbp), %rax
  push %rax
  .loc 1 30
  .loc 1 30
  lea -24(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 30
  .loc 1 30
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 30
  .loc 1 30
  .loc 1 30
  .loc 1 30
  mov $1, %rax
  push %rax
  .loc 1 30
  .loc 1 30
  .loc 1 30
  lea -16(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 31
  .loc 1 31
  .loc 1 31
  lea -8(%rbp), %rax
  push %rax
  .loc 1 31
  .loc 1 31
  lea -28(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 31
  .loc 1 31
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 31
  .loc 1 31
  .loc 1 31
  mov $8, %rax
  push %rax
  .loc 1 31
  .loc 1 31
  lea -8(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %rdi, %rcx
  sar %cl, %eax
  pop %rdi
  mov %eax, (%rdi)
.L..1:
  jmp .L.begin.16
.L..0:
  .loc 1 34
  .loc 1 34
  .loc 1 34
  .loc 1 34
  mov $0, %rax
  push %rax
  .loc 1 34
  .loc 1 34
  lea -24(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.18
  .loc 1 35
  .loc 1 35
  lea -24(%rbp), %rax
  push %rax
  .loc 1 35
  .loc 1 35
  mov $1, %rax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.end.18
.L.else.18:
.L.end.18:
  .loc 1 36
  .loc 1 36
  .loc 1 36
  lea -24(%rbp), %rax
  movsxd (%rax), %rax
  jmp .L.return.get_encode_size
.L.return.get_encode_size:
  mov %rbp, %rsp
  pop %rbp
  ret
