.file 1 "/home/javier/main.c"
  .globl ossl_ec_GFp_nistp_recode_scalar_bits
  .text
ossl_ec_GFp_nistp_recode_scalar_bits:
  push %rbp
  mov %rsp, %rbp
  sub $32, %rsp
  mov %rdi, -16(%rbp)
  mov %rsi, -24(%rbp)
  mov %dl, -25(%rbp)
  .loc 1 214
  .loc 1 214
  .loc 1 216
  .loc 1 216
  lea -2(%rbp), %rax
  push %rax
  .loc 1 216
  .loc 1 216
  .loc 1 216
  .loc 1 216
  .loc 1 216
  mov $1, %rax
  push %rax
  .loc 1 216
  .loc 1 216
  .loc 1 216
  mov $5, %rax
  push %rax
  .loc 1 216
  lea -25(%rbp), %rax
  movzbl (%rax), %eax
  pop %rdi
  mov %rdi, %rcx
  shr %cl, %eax
  pop %rdi
  sub %edi, %eax
  not %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 218
  .loc 1 218
  lea -1(%rbp), %rax
  push %rax
  .loc 1 218
  .loc 1 218
  .loc 1 218
  .loc 1 218
  mov $1, %rax
  push %rax
  .loc 1 218
  .loc 1 218
  .loc 1 218
  .loc 1 218
  lea -25(%rbp), %rax
  movzbl (%rax), %eax
  push %rax
  .loc 1 218
  .loc 1 218
  .loc 1 218
  mov $6, %rax
  push %rax
  .loc 1 218
  mov $1, %rax
  pop %rdi
  mov %rdi, %rcx
  shl %cl, %eax
  pop %rdi
  sub %edi, %eax
  pop %rdi
  sub %edi, %eax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 219
  .loc 1 219
  lea -1(%rbp), %rax
  push %rax
  .loc 1 219
  .loc 1 219
  .loc 1 219
  .loc 1 219
  .loc 1 219
  .loc 1 219
  .loc 1 219
  lea -2(%rbp), %rax
  movzbl (%rax), %eax
  not %rax
  push %rax
  .loc 1 219
  .loc 1 219
  lea -25(%rbp), %rax
  movzbl (%rax), %eax
  pop %rdi
  and %rdi, %rax
  push %rax
  .loc 1 219
  .loc 1 219
  .loc 1 219
  .loc 1 219
  lea -2(%rbp), %rax
  movzbl (%rax), %eax
  push %rax
  .loc 1 219
  .loc 1 219
  lea -1(%rbp), %rax
  movzbl (%rax), %eax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  or %rdi, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 220
  .loc 1 220
  lea -1(%rbp), %rax
  push %rax
  .loc 1 220
  .loc 1 220
  .loc 1 220
  .loc 1 220
  .loc 1 220
  .loc 1 220
  mov $1, %rax
  push %rax
  .loc 1 220
  .loc 1 220
  lea -1(%rbp), %rax
  movzbl (%rax), %eax
  pop %rdi
  and %rdi, %rax
  push %rax
  .loc 1 220
  .loc 1 220
  .loc 1 220
  mov $1, %rax
  push %rax
  .loc 1 220
  lea -1(%rbp), %rax
  movzbl (%rax), %eax
  pop %rdi
  mov %rdi, %rcx
  shr %cl, %eax
  pop %rdi
  add %edi, %eax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 222
  .loc 1 222
  .loc 1 222
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 222
  .loc 1 222
  .loc 1 222
  .loc 1 222
  mov $1, %rax
  push %rax
  .loc 1 222
  .loc 1 222
  lea -2(%rbp), %rax
  movzbl (%rax), %eax
  pop %rdi
  and %rdi, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 223
  .loc 1 223
  .loc 1 223
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 223
  .loc 1 223
  lea -1(%rbp), %rax
  movzbl (%rax), %eax
  pop %rdi
  mov %al, (%rdi)
.L.return.ossl_ec_GFp_nistp_recode_scalar_bits:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl ossl_ec_GFp_nistp_points_make_affine_internal
  .text
ossl_ec_GFp_nistp_points_make_affine_internal:
  push %rbp
  mov %rsp, %rbp
  sub $112, %rsp
  mov %edi, -24(%rbp)
  mov %rsi, -32(%rbp)
  mov %edx, -36(%rbp)
  mov %rcx, -48(%rbp)
  mov %r8, -56(%rbp)
  mov %r9, -64(%rbp)
  mov 16(%rbp), %rax
  mov %rax, -72(%rbp)
  mov 24(%rbp), %rax
  mov %rax, -80(%rbp)
  mov 32(%rbp), %rax
  mov %rax, -88(%rbp)
  mov 40(%rbp), %rax
  mov %rax, -96(%rbp)
  mov 48(%rbp), %rax
  mov %rax, -104(%rbp)
  .loc 1 77
  .loc 1 77
  .loc 1 77
  .loc 1 77
  .loc 1 77
  mov $4, %rcx
  lea -20(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 77
  lea -20(%rbp), %rax
  push %rax
  .loc 1 77
  .loc 1 77
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 84
  .loc 1 84
  .loc 1 84
  .loc 1 84
  .loc 1 84
  mov $0, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call Z
  push %rax
  pop %rdi
  mov $0, %rax
  call felem_is_zero
  cmp $0, %rax
  sete %al
  movzx %al, %rax
  cmp $0, %rax
  je  .L.else.1
  .loc 1 85
  .loc 1 85
  .loc 1 85
  .loc 1 85
  mov $0, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call Z
  push %rax
  .loc 1 85
  sub $8, %rsp
  .loc 1 85
  mov $0, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call tmp_felem
  add $8, %rsp
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call felem_assign
  jmp .L.end.1
.L.else.1:
  .loc 1 87
  .loc 1 87
  .loc 1 87
  .loc 1 87
  mov $0, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call tmp_felem
  push %rax
  pop %rdi
  mov $0, %rax
  call felem_one
.L.end.1:
  .loc 1 88
  .loc 1 88
  .loc 1 88
  lea -20(%rbp), %rax
  push %rax
  .loc 1 88
  .loc 1 88
  mov $1, %rax
  pop %rdi
  mov %eax, (%rdi)
.L.begin.2:
  .loc 1 88
  .loc 1 88
  .loc 1 88
  .loc 1 88
  lea -24(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 88
  .loc 1 88
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..0
  .loc 1 89
  .loc 1 89
  .loc 1 89
  .loc 1 89
  .loc 1 89
  .loc 1 89
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call Z
  push %rax
  pop %rdi
  mov $0, %rax
  call felem_is_zero
  cmp $0, %rax
  sete %al
  movzx %al, %rax
  cmp $0, %rax
  je  .L.else.3
  .loc 1 90
  .loc 1 90
  .loc 1 90
  .loc 1 90
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call Z
  push %rax
  .loc 1 90
  sub $8, %rsp
  .loc 1 90
  .loc 1 90
  .loc 1 90
  mov $1, %rax
  push %rax
  .loc 1 90
  .loc 1 90
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  push %rax
  pop %rdi
  mov $0, %rax
  call tmp_felem
  add $8, %rsp
  push %rax
  .loc 1 90
  .loc 1 90
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call tmp_felem
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call felem_mul
  jmp .L.end.3
.L.else.3:
  .loc 1 92
  .loc 1 92
  .loc 1 92
  .loc 1 92
  .loc 1 92
  .loc 1 92
  mov $1, %rax
  push %rax
  .loc 1 92
  .loc 1 92
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  push %rax
  pop %rdi
  mov $0, %rax
  call tmp_felem
  push %rax
  .loc 1 92
  sub $8, %rsp
  .loc 1 92
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call tmp_felem
  add $8, %rsp
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call felem_assign
.L.end.3:
.L..1:
  .loc 1 88
  .loc 1 88
  .loc 1 88
  .loc 1 88
  mov $-1, %rax
  push %rax
  .loc 1 88
  .loc 1 88
  .loc 1 88
  lea -16(%rbp), %rax
  push %rax
  .loc 1 88
  .loc 1 88
  lea -20(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 88
  .loc 1 88
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 88
  .loc 1 88
  .loc 1 88
  .loc 1 88
  mov $1, %rax
  push %rax
  .loc 1 88
  .loc 1 88
  .loc 1 88
  lea -16(%rbp), %rax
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
  lea -24(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  push %rax
  pop %rdi
  mov $0, %rax
  call tmp_felem
  push %rax
  .loc 1 99
  sub $8, %rsp
  .loc 1 99
  .loc 1 99
  .loc 1 99
  mov $1, %rax
  push %rax
  .loc 1 99
  .loc 1 99
  lea -24(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  push %rax
  pop %rdi
  mov $0, %rax
  call tmp_felem
  add $8, %rsp
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call felem_inv
  .loc 1 100
  .loc 1 100
  .loc 1 100
  lea -20(%rbp), %rax
  push %rax
  .loc 1 100
  .loc 1 100
  .loc 1 100
  .loc 1 100
  mov $1, %rax
  push %rax
  .loc 1 100
  .loc 1 100
  lea -24(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
.L.begin.4:
  .loc 1 100
  .loc 1 100
  .loc 1 100
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 100
  .loc 1 100
  mov $0, %rax
  pop %rdi
  cmp %edi, %eax
  setle %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..2
  .loc 1 101
  .loc 1 101
  .loc 1 101
  .loc 1 101
  .loc 1 101
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 101
  .loc 1 101
  mov $0, %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.5
  .loc 1 107
  .loc 1 107
  .loc 1 107
  .loc 1 107
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call tmp_felem
  push %rax
  .loc 1 107
  sub $8, %rsp
  .loc 1 107
  .loc 1 107
  .loc 1 107
  mov $1, %rax
  push %rax
  .loc 1 107
  .loc 1 107
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  push %rax
  pop %rdi
  mov $0, %rax
  call tmp_felem
  add $8, %rsp
  push %rax
  .loc 1 107
  .loc 1 107
  lea -24(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call tmp_felem
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call felem_mul
  jmp .L.end.5
.L.else.5:
  .loc 1 109
  .loc 1 109
  .loc 1 109
  .loc 1 109
  mov $0, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call tmp_felem
  push %rax
  .loc 1 109
  sub $8, %rsp
  .loc 1 109
  lea -24(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call tmp_felem
  add $8, %rsp
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call felem_assign
.L.end.5:
  .loc 1 111
  .loc 1 111
  .loc 1 111
  .loc 1 111
  .loc 1 111
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call Z
  push %rax
  pop %rdi
  mov $0, %rax
  call felem_is_zero
  cmp $0, %rax
  sete %al
  movzx %al, %rax
  cmp $0, %rax
  je  .L.else.6
  .loc 1 112
  .loc 1 112
  .loc 1 112
  .loc 1 112
  .loc 1 112
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 112
  .loc 1 112
  mov $0, %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.7
  .loc 1 116
  .loc 1 116
  .loc 1 116
  .loc 1 116
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call Z
  push %rax
  .loc 1 116
  sub $8, %rsp
  .loc 1 116
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call tmp_felem
  add $8, %rsp
  push %rax
  .loc 1 116
  .loc 1 116
  .loc 1 116
  .loc 1 116
  mov $1, %rax
  push %rax
  .loc 1 116
  .loc 1 116
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  push %rax
  pop %rdi
  mov $0, %rax
  call tmp_felem
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call felem_mul
  jmp .L.end.7
.L.else.7:
.L.end.7:
  .loc 1 121
  .loc 1 121
  .loc 1 121
  .loc 1 121
  lea -24(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call tmp_felem
  push %rax
  .loc 1 121
  sub $8, %rsp
  .loc 1 121
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call Z
  add $8, %rsp
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call felem_square
  .loc 1 122
  .loc 1 122
  .loc 1 122
  .loc 1 122
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call Z
  push %rax
  .loc 1 122
  sub $8, %rsp
  .loc 1 122
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call X
  add $8, %rsp
  push %rax
  .loc 1 122
  .loc 1 122
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call X
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call felem_mul
  .loc 1 123
  .loc 1 123
  .loc 1 123
  .loc 1 123
  lea -24(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call tmp_felem
  push %rax
  .loc 1 123
  sub $8, %rsp
  .loc 1 123
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call Z
  add $8, %rsp
  push %rax
  .loc 1 123
  .loc 1 123
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call Z
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call felem_mul
  .loc 1 124
  .loc 1 124
  .loc 1 124
  .loc 1 124
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call Z
  push %rax
  .loc 1 124
  sub $8, %rsp
  .loc 1 124
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call Y
  add $8, %rsp
  push %rax
  .loc 1 124
  .loc 1 124
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call Y
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call felem_mul
  .loc 1 125
  .loc 1 125
  .loc 1 125
  .loc 1 125
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call X
  push %rax
  .loc 1 125
  sub $8, %rsp
  .loc 1 125
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call X
  add $8, %rsp
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call felem_contract
  .loc 1 126
  .loc 1 126
  .loc 1 126
  .loc 1 126
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call Y
  push %rax
  .loc 1 126
  sub $8, %rsp
  .loc 1 126
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call Y
  add $8, %rsp
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call felem_contract
  .loc 1 127
  .loc 1 127
  .loc 1 127
  .loc 1 127
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call Z
  push %rax
  pop %rdi
  mov $0, %rax
  call felem_one
  jmp .L.end.6
.L.else.6:
  .loc 1 129
  .loc 1 129
  .loc 1 129
  .loc 1 129
  .loc 1 129
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 129
  .loc 1 129
  mov $0, %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.8
  .loc 1 133
  .loc 1 133
  .loc 1 133
  .loc 1 133
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call tmp_felem
  push %rax
  .loc 1 133
  sub $8, %rsp
  .loc 1 133
  .loc 1 133
  .loc 1 133
  mov $1, %rax
  push %rax
  .loc 1 133
  .loc 1 133
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  push %rax
  pop %rdi
  mov $0, %rax
  call tmp_felem
  add $8, %rsp
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call felem_assign
  jmp .L.end.8
.L.else.8:
.L.end.8:
.L.end.6:
.L..3:
  .loc 1 100
  .loc 1 100
  .loc 1 100
  .loc 1 100
  mov $1, %rax
  push %rax
  .loc 1 100
  .loc 1 100
  .loc 1 100
  lea -8(%rbp), %rax
  push %rax
  .loc 1 100
  .loc 1 100
  lea -20(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 100
  .loc 1 100
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 100
  .loc 1 100
  .loc 1 100
  .loc 1 100
  mov $-1, %rax
  push %rax
  .loc 1 100
  .loc 1 100
  .loc 1 100
  lea -8(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  pop %rdi
  add %edi, %eax
  jmp .L.begin.4
.L..2:
.L.return.ossl_ec_GFp_nistp_points_make_affine_internal:
  mov %rbp, %rsp
  pop %rbp
  ret
