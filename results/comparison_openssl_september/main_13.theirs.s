.file 1 "/home/javier/main.c"
  .globl ossl_ml_dsa_key_compress_use_hint
  .text
ossl_ml_dsa_key_compress_use_hint:
  push %rbp
  mov %rsp, %rbp
  sub $32, %rsp
  mov %edi, -12(%rbp)
  mov %esi, -16(%rbp)
  mov %edx, -20(%rbp)
  .loc 1 157
  .loc 1 157
  .loc 1 158
  .loc 1 160
  .loc 1 160
  .loc 1 160
  .loc 1 160
  lea -16(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 160
  .loc 1 160
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 160
  .loc 1 160
  lea -8(%rbp), %rax
  push %rax
  .loc 1 160
  .loc 1 160
  lea -4(%rbp), %rax
  push %rax
  pop %rcx
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call ossl_ml_dsa_key_compress_decompose
  .loc 1 162
  .loc 1 162
  .loc 1 162
  .loc 1 162
  mov $0, %rax
  push %rax
  .loc 1 162
  .loc 1 162
  lea -12(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.1
  .loc 1 163
  .loc 1 163
  .loc 1 163
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  jmp .L.return.ossl_ml_dsa_key_compress_use_hint
  jmp .L.end.1
.L.else.1:
.L.end.1:
  .loc 1 165
  .loc 1 165
  .loc 1 165
  .loc 1 165
  .loc 1 165
  .loc 1 165
  mov $32, %rax
  push %rax
  .loc 1 165
  .loc 1 165
  .loc 1 165
  .loc 1 165
  mov $1, %rax
  push %rax
  .loc 1 165
  .loc 1 165
  lea ML_DSA_Q(%rip), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  pop %rdi
  cdq
  idiv %edi
  push %rax
  .loc 1 165
  .loc 1 165
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.2
  .loc 1 167
  .loc 1 167
  .loc 1 167
  .loc 1 167
  .loc 1 167
  .loc 1 167
  .loc 1 167
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 167
  .loc 1 167
  mov $0, %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.else.3
  .loc 1 167
  .loc 1 167
  .loc 1 167
  .loc 1 167
  mov $15, %rax
  push %rax
  .loc 1 167
  .loc 1 167
  .loc 1 167
  .loc 1 167
  mov $1, %rax
  push %rax
  .loc 1 167
  .loc 1 167
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  and %rdi, %rax
  jmp .L.end.3
.L.else.3:
  .loc 1 167
  .loc 1 167
  .loc 1 167
  .loc 1 167
  mov $15, %rax
  push %rax
  .loc 1 167
  .loc 1 167
  .loc 1 167
  .loc 1 167
  mov $1, %rax
  push %rax
  .loc 1 167
  .loc 1 167
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  pop %rdi
  and %rdi, %rax
.L.end.3:
  jmp .L.return.ossl_ml_dsa_key_compress_use_hint
  jmp .L.end.2
.L.else.2:
  .loc 1 170
  .loc 1 170
  .loc 1 170
  .loc 1 170
  .loc 1 170
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 170
  .loc 1 170
  mov $0, %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.4
  .loc 1 171
  .loc 1 171
  .loc 1 171
  .loc 1 171
  .loc 1 171
  .loc 1 171
  mov $43, %rax
  push %rax
  .loc 1 171
  .loc 1 171
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.else.5
  .loc 1 171
  .loc 1 171
  mov $0, %rax
  jmp .L.end.5
.L.else.5:
  .loc 1 171
  .loc 1 171
  .loc 1 171
  .loc 1 171
  mov $1, %rax
  push %rax
  .loc 1 171
  .loc 1 171
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
.L.end.5:
  jmp .L.return.ossl_ml_dsa_key_compress_use_hint
  jmp .L.end.4
.L.else.4:
  .loc 1 173
  .loc 1 173
  .loc 1 173
  .loc 1 173
  .loc 1 173
  .loc 1 173
  mov $0, %rax
  push %rax
  .loc 1 173
  .loc 1 173
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.else.6
  .loc 1 173
  .loc 1 173
  mov $43, %rax
  jmp .L.end.6
.L.else.6:
  .loc 1 173
  .loc 1 173
  .loc 1 173
  .loc 1 173
  mov $1, %rax
  push %rax
  .loc 1 173
  .loc 1 173
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
.L.end.6:
  jmp .L.return.ossl_ml_dsa_key_compress_use_hint
.L.end.4:
.L.end.2:
.L.return.ossl_ml_dsa_key_compress_use_hint:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl ossl_ml_dsa_key_compress_make_hint
  .text
ossl_ml_dsa_key_compress_make_hint:
  push %rbp
  mov %rsp, %rbp
  sub $32, %rsp
  mov %edi, -12(%rbp)
  mov %esi, -16(%rbp)
  mov %edx, -20(%rbp)
  mov %ecx, -24(%rbp)
  .loc 1 136
  .loc 1 136
  .loc 1 136
  .loc 1 136
  .loc 1 136
  mov $4, %rcx
  lea -8(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 136
  lea -8(%rbp), %rax
  push %rax
  .loc 1 136
  .loc 1 136
  .loc 1 136
  lea -24(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 136
  lea -16(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rsi
  pop %rdi
  mov $0, %rax
  sub $8, %rsp
  call mod_sub
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 137
  .loc 1 137
  .loc 1 137
  .loc 1 137
  mov $4, %rcx
  lea -4(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 137
  lea -4(%rbp), %rax
  push %rax
  .loc 1 137
  .loc 1 137
  .loc 1 137
  .loc 1 137
  .loc 1 137
  lea -12(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 137
  .loc 1 137
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  pop %rdi
  mov $0, %rax
  sub $8, %rsp
  call reduce_once
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 139
  .loc 1 140
  .loc 1 140
  .loc 1 140
  .loc 1 140
  .loc 1 140
  .loc 1 140
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 140
  .loc 1 140
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rsi
  pop %rdi
  mov $0, %rax
  call ossl_ml_dsa_key_compress_high_bits
  push %rax
  .loc 1 139
  .loc 1 139
  .loc 1 139
  .loc 1 139
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 139
  .loc 1 139
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rsi
  pop %rdi
  mov $0, %rax
  sub $8, %rsp
  call ossl_ml_dsa_key_compress_high_bits
  add $8, %rsp
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  jmp .L.return.ossl_ml_dsa_key_compress_make_hint
.L.return.ossl_ml_dsa_key_compress_make_hint:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl ossl_ml_dsa_key_compress_low_bits
  .text
ossl_ml_dsa_key_compress_low_bits:
  push %rbp
  mov %rsp, %rbp
  sub $16, %rsp
  mov %edi, -12(%rbp)
  mov %esi, -16(%rbp)
  .loc 1 106
  .loc 1 106
  .loc 1 107
  .loc 1 109
  .loc 1 109
  .loc 1 109
  .loc 1 109
  lea -12(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 109
  .loc 1 109
  lea -16(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 109
  .loc 1 109
  lea -8(%rbp), %rax
  push %rax
  .loc 1 109
  .loc 1 109
  lea -4(%rbp), %rax
  push %rax
  pop %rcx
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call ossl_ml_dsa_key_compress_decompose
  .loc 1 110
  .loc 1 110
  .loc 1 110
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  jmp .L.return.ossl_ml_dsa_key_compress_low_bits
.L.return.ossl_ml_dsa_key_compress_low_bits:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl ossl_ml_dsa_key_compress_decompose
  .text
ossl_ml_dsa_key_compress_decompose:
  push %rbp
  mov %rsp, %rbp
  sub $32, %rsp
  mov %edi, -12(%rbp)
  mov %esi, -16(%rbp)
  mov %rdx, -24(%rbp)
  mov %rcx, -32(%rbp)
  .loc 1 89
  .loc 1 89
  .loc 1 89
  .loc 1 89
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 89
  .loc 1 89
  .loc 1 89
  .loc 1 89
  lea -12(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 89
  .loc 1 89
  lea -16(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rsi
  pop %rdi
  mov $0, %rax
  sub $8, %rsp
  call ossl_ml_dsa_key_compress_high_bits
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 91
  .loc 1 91
  .loc 1 91
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 91
  .loc 1 91
  .loc 1 91
  .loc 1 91
  .loc 1 91
  .loc 1 91
  .loc 1 91
  lea -16(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 91
  .loc 1 91
  .loc 1 91
  .loc 1 91
  mov $2, %rax
  push %rax
  .loc 1 91
  .loc 1 91
  .loc 1 91
  lea -24(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  imul %edi, %eax
  pop %rdi
  imul %edi, %eax
  push %rax
  .loc 1 91
  .loc 1 91
  lea -12(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 92
  .loc 1 92
  .loc 1 92
  lea -8(%rbp), %rax
  push %rax
  .loc 1 92
  .loc 1 92
  .loc 1 92
  lea -32(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 92
  .loc 1 92
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 92
  .loc 1 92
  .loc 1 92
  .loc 1 92
  .loc 1 92
  .loc 1 92
  .loc 1 92
  lea ML_DSA_Q(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 92
  .loc 1 92
  .loc 1 92
  mov $31, %rax
  push %rax
  .loc 1 92
  .loc 1 92
  .loc 1 92
  .loc 1 92
  lea -32(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 92
  .loc 1 92
  .loc 1 92
  lea ML_DSA_Q_MINUS1_DIV2(%rip), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  pop %rdi
  mov %rdi, %rcx
  sar %cl, %eax
  pop %rdi
  and %rdi, %rax
  push %rax
  .loc 1 92
  .loc 1 92
  .loc 1 92
  lea -8(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
.L.return.ossl_ml_dsa_key_compress_decompose:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl ossl_ml_dsa_key_compress_high_bits
  .text
ossl_ml_dsa_key_compress_high_bits:
  push %rbp
  mov %rsp, %rbp
  sub $32, %rsp
  mov %edi, -24(%rbp)
  mov %esi, -28(%rbp)
  .loc 1 64
  .loc 1 64
  .loc 1 64
  .loc 1 64
  .loc 1 64
  mov $4, %rcx
  lea -20(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 64
  lea -20(%rbp), %rax
  push %rax
  .loc 1 64
  .loc 1 64
  .loc 1 64
  mov $7, %rax
  push %rax
  .loc 1 64
  .loc 1 64
  .loc 1 64
  mov $127, %rax
  push %rax
  .loc 1 64
  .loc 1 64
  lea -24(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %rdi, %rcx
  shr %cl, %eax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 66
  .loc 1 66
  .loc 1 66
  .loc 1 66
  lea ML_DSA_GAMMA2_Q_MINUS1_DIV32(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 66
  .loc 1 66
  lea -28(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.7
  .loc 1 67
  .loc 1 67
  .loc 1 67
  lea -20(%rbp), %rax
  push %rax
  .loc 1 67
  .loc 1 67
  .loc 1 67
  mov $22, %rax
  push %rax
  .loc 1 67
  .loc 1 67
  .loc 1 67
  .loc 1 67
  mov $21, %rax
  push %rax
  .loc 1 67
  mov $1, %rax
  pop %rdi
  mov %rdi, %rcx
  shl %cl, %eax
  push %rax
  .loc 1 67
  .loc 1 67
  .loc 1 67
  .loc 1 67
  mov $1025, %rax
  push %rax
  .loc 1 67
  .loc 1 67
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  imul %edi, %eax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %rdi, %rcx
  sar %cl, %eax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 68
  .loc 1 68
  .loc 1 68
  lea -16(%rbp), %rax
  push %rax
  .loc 1 68
  .loc 1 68
  lea -20(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 68
  .loc 1 68
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 68
  .loc 1 68
  .loc 1 68
  .loc 1 68
  mov $15, %rax
  push %rax
  .loc 1 68
  .loc 1 68
  .loc 1 68
  lea -16(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 69
  .loc 1 69
  .loc 1 69
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  jmp .L.return.ossl_ml_dsa_key_compress_high_bits
  jmp .L.end.7
.L.else.7:
  .loc 1 71
  .loc 1 71
  .loc 1 71
  lea -20(%rbp), %rax
  push %rax
  .loc 1 71
  .loc 1 71
  .loc 1 71
  mov $24, %rax
  push %rax
  .loc 1 71
  .loc 1 71
  .loc 1 71
  .loc 1 71
  mov $23, %rax
  push %rax
  .loc 1 71
  mov $1, %rax
  pop %rdi
  mov %rdi, %rcx
  shl %cl, %eax
  push %rax
  .loc 1 71
  .loc 1 71
  .loc 1 71
  .loc 1 71
  mov $11275, %rax
  push %rax
  .loc 1 71
  .loc 1 71
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  imul %edi, %eax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %rdi, %rcx
  sar %cl, %eax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 72
  .loc 1 72
  .loc 1 72
  lea -8(%rbp), %rax
  push %rax
  .loc 1 72
  .loc 1 72
  lea -20(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 72
  .loc 1 72
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 72
  .loc 1 72
  .loc 1 72
  .loc 1 72
  .loc 1 72
  .loc 1 72
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 72
  .loc 1 72
  .loc 1 72
  mov $31, %rax
  push %rax
  .loc 1 72
  .loc 1 72
  .loc 1 72
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 72
  .loc 1 72
  mov $43, %rax
  pop %rdi
  sub %edi, %eax
  pop %rdi
  mov %rdi, %rcx
  sar %cl, %eax
  pop %rdi
  and %rdi, %rax
  push %rax
  .loc 1 72
  .loc 1 72
  .loc 1 72
  lea -8(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  xor %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 73
  .loc 1 73
  .loc 1 73
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  jmp .L.return.ossl_ml_dsa_key_compress_high_bits
.L.end.7:
.L.return.ossl_ml_dsa_key_compress_high_bits:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl ossl_ml_dsa_key_compress_power2_round
  .text
ossl_ml_dsa_key_compress_power2_round:
  push %rbp
  mov %rsp, %rbp
  sub $32, %rsp
  mov %edi, -16(%rbp)
  mov %rsi, -24(%rbp)
  mov %rdx, -32(%rbp)
  .loc 1 36
  .loc 1 36
  .loc 1 37
  .loc 1 39
  .loc 1 39
  .loc 1 39
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 39
  .loc 1 39
  .loc 1 39
  lea ML_DSA_D_BITS(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 39
  lea -16(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %rdi, %rcx
  shr %cl, %eax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 40
  .loc 1 40
  .loc 1 40
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 40
  .loc 1 40
  .loc 1 40
  .loc 1 40
  .loc 1 40
  lea ML_DSA_D_BITS(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 40
  .loc 1 40
  lea -24(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %rdi, %rcx
  shl %cl, %eax
  push %rax
  .loc 1 40
  .loc 1 40
  lea -16(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 42
  .loc 1 42
  lea -8(%rbp), %rax
  push %rax
  .loc 1 42
  .loc 1 42
  .loc 1 42
  .loc 1 42
  lea -32(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 42
  .loc 1 42
  lea ML_DSA_D_BITS(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 42
  mov $1, %rax
  pop %rdi
  mov %rdi, %rcx
  shl %cl, %eax
  push %rax
  pop %rsi
  pop %rdi
  mov $0, %rax
  sub $8, %rsp
  call mod_sub
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 43
  .loc 1 43
  lea -4(%rbp), %rax
  push %rax
  .loc 1 43
  .loc 1 43
  .loc 1 43
  .loc 1 43
  mov $1, %rax
  push %rax
  .loc 1 43
  .loc 1 43
  .loc 1 43
  lea -24(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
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
  lea ML_DSA_D_BITS(%rip), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  push %rax
  .loc 1 46
  mov $1, %rax
  pop %rdi
  mov %rdi, %rcx
  shl %cl, %eax
  push %rax
  .loc 1 46
  .loc 1 46
  lea -32(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rsi
  pop %rdi
  mov $0, %rax
  sub $8, %rsp
  call constant_time_lt
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 48
  .loc 1 48
  .loc 1 48
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 48
  .loc 1 48
  .loc 1 48
  lea -12(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 48
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 48
  .loc 1 48
  lea -32(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  sub $8, %rsp
  call constant_time_select_int
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 50
  .loc 1 50
  .loc 1 50
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 50
  .loc 1 50
  .loc 1 50
  lea -12(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 50
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 50
  .loc 1 50
  lea -24(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  sub $8, %rsp
  call constant_time_select_int
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
.L.return.ossl_ml_dsa_key_compress_power2_round:
  mov %rbp, %rsp
  pop %rbp
  ret
