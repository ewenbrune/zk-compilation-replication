.file 1 "/home/javier/main.c"
  .globl s390x_ed448_mul
  .text
s390x_ed448_mul:
  push %rbp
  mov %rsp, %rbp
  sub $4144, %rsp
  mov %rdi, -4112(%rbp)
  mov %rsi, -4120(%rbp)
  mov %rdx, -4128(%rbp)
  mov %rcx, -4136(%rbp)
  mov %r8, -4144(%rbp)
  .loc 1 186
  .loc 1 195
  .loc 1 196
  .loc 1 198
  .loc 1 198
  .loc 1 198
  mov $4096, %rax
  push %rax
  .loc 1 198
  mov $0, %rax
  push %rax
  .loc 1 198
  lea -4104(%rbp), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call memset
  .loc 1 200
  .loc 1 200
  .loc 1 200
  mov $57, %rax
  push %rax
  .loc 1 200
  lea -4128(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 200
  lea -4104(%rbp), %rax
  add $0, %rax
  add $128, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call memcpy
  .loc 1 201
  .loc 1 201
  .loc 1 201
  mov $57, %rax
  push %rax
  .loc 1 201
  lea -4136(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 201
  lea -4104(%rbp), %rax
  add $0, %rax
  add $192, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call memcpy
  .loc 1 202
  .loc 1 202
  .loc 1 202
  mov $57, %rax
  push %rax
  .loc 1 202
  lea -4144(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 202
  lea -4104(%rbp), %rax
  add $0, %rax
  add $256, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call memcpy
  .loc 1 203
  .loc 1 203
  .loc 1 203
  lea -4104(%rbp), %rax
  add $0, %rax
  add $128, %rax
  push %rax
  .loc 1 203
  lea -4104(%rbp), %rax
  add $0, %rax
  add $128, %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call s390x_flip_endian64
  .loc 1 204
  .loc 1 204
  .loc 1 204
  lea -4104(%rbp), %rax
  add $0, %rax
  add $192, %rax
  push %rax
  .loc 1 204
  lea -4104(%rbp), %rax
  add $0, %rax
  add $192, %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call s390x_flip_endian64
  .loc 1 205
  .loc 1 205
  .loc 1 205
  lea -4104(%rbp), %rax
  add $0, %rax
  add $256, %rax
  push %rax
  .loc 1 205
  lea -4104(%rbp), %rax
  add $0, %rax
  add $256, %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call s390x_flip_endian64
  .loc 1 207
  .loc 1 207
  lea -4(%rbp), %rax
  push %rax
  .loc 1 207
  .loc 1 207
  .loc 1 207
  sub $8, %rsp
  .loc 1 207
  lea -4104(%rbp), %rax
  add $0, %rax
  push %rax
  .loc 1 207
  lea S390X_SCALAR_MULTIPLY_ED448(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call s390x_pcc
  add $8, %rsp
  cmp $0, %rax
  je .L.else.1
  .loc 1 207
  .loc 1 207
  mov $0, %rax
  jmp .L.end.1
.L.else.1:
  .loc 1 207
  .loc 1 207
  mov $1, %rax
.L.end.1:
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 208
  .loc 1 208
  .loc 1 208
  .loc 1 208
  mov $1, %rax
  push %rax
  .loc 1 208
  .loc 1 208
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.2
  .loc 1 209
  .loc 1 209
  .loc 1 209
  .loc 1 209
  lea -4104(%rbp), %rax
  add $0, %rax
  add $0, %rax
  push %rax
  .loc 1 209
  lea -4104(%rbp), %rax
  add $0, %rax
  add $0, %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call s390x_flip_endian64
  .loc 1 210
  .loc 1 210
  .loc 1 210
  lea -4104(%rbp), %rax
  add $0, %rax
  add $64, %rax
  push %rax
  .loc 1 210
  lea -4104(%rbp), %rax
  add $0, %rax
  add $64, %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call s390x_flip_endian64
  .loc 1 211
  .loc 1 211
  .loc 1 211
  mov $57, %rax
  push %rax
  .loc 1 211
  lea -4104(%rbp), %rax
  add $0, %rax
  add $0, %rax
  push %rax
  .loc 1 211
  lea -4112(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call memcpy
  .loc 1 212
  .loc 1 212
  .loc 1 212
  mov $57, %rax
  push %rax
  .loc 1 212
  lea -4104(%rbp), %rax
  add $0, %rax
  add $64, %rax
  push %rax
  .loc 1 212
  lea -4120(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call memcpy
  jmp .L.end.2
.L.else.2:
.L.end.2:
  .loc 1 215
  .loc 1 215
  .loc 1 215
  mov $64, %rax
  push %rax
  .loc 1 215
  lea -4104(%rbp), %rax
  add $0, %rax
  add $256, %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call OPENSSL_cleanse
  .loc 1 216
  .loc 1 216
  .loc 1 216
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  jmp .L.return.s390x_ed448_mul
.L.return.s390x_ed448_mul:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl s390x_ed25519_mul
  .text
s390x_ed25519_mul:
  push %rbp
  mov %rsp, %rbp
  sub $4144, %rsp
  mov %rdi, -4112(%rbp)
  mov %rsi, -4120(%rbp)
  mov %rdx, -4128(%rbp)
  mov %rcx, -4136(%rbp)
  mov %r8, -4144(%rbp)
  .loc 1 152
  .loc 1 161
  .loc 1 162
  .loc 1 164
  .loc 1 164
  .loc 1 164
  mov $4096, %rax
  push %rax
  .loc 1 164
  mov $0, %rax
  push %rax
  .loc 1 164
  lea -4104(%rbp), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call memset
  .loc 1 166
  .loc 1 166
  .loc 1 166
  lea -4128(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 166
  lea -4104(%rbp), %rax
  add $0, %rax
  add $64, %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call s390x_flip_endian32
  .loc 1 167
  .loc 1 167
  .loc 1 167
  lea -4136(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 167
  lea -4104(%rbp), %rax
  add $0, %rax
  add $96, %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call s390x_flip_endian32
  .loc 1 168
  .loc 1 168
  .loc 1 168
  lea -4144(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 168
  lea -4104(%rbp), %rax
  add $0, %rax
  add $128, %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call s390x_flip_endian32
  .loc 1 170
  .loc 1 170
  lea -4(%rbp), %rax
  push %rax
  .loc 1 170
  .loc 1 170
  .loc 1 170
  sub $8, %rsp
  .loc 1 170
  lea -4104(%rbp), %rax
  add $0, %rax
  push %rax
  .loc 1 170
  lea S390X_SCALAR_MULTIPLY_ED25519(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call s390x_pcc
  add $8, %rsp
  cmp $0, %rax
  je .L.else.3
  .loc 1 170
  .loc 1 170
  mov $0, %rax
  jmp .L.end.3
.L.else.3:
  .loc 1 170
  .loc 1 170
  mov $1, %rax
.L.end.3:
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 171
  .loc 1 171
  .loc 1 171
  .loc 1 171
  mov $1, %rax
  push %rax
  .loc 1 171
  .loc 1 171
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.4
  .loc 1 172
  .loc 1 172
  .loc 1 172
  .loc 1 172
  lea -4104(%rbp), %rax
  add $0, %rax
  add $0, %rax
  push %rax
  .loc 1 172
  lea -4112(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call s390x_flip_endian32
  .loc 1 173
  .loc 1 173
  .loc 1 173
  lea -4104(%rbp), %rax
  add $0, %rax
  add $32, %rax
  push %rax
  .loc 1 173
  lea -4120(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call s390x_flip_endian32
  jmp .L.end.4
.L.else.4:
.L.end.4:
  .loc 1 176
  .loc 1 176
  .loc 1 176
  mov $32, %rax
  push %rax
  .loc 1 176
  lea -4104(%rbp), %rax
  add $0, %rax
  add $128, %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call OPENSSL_cleanse
  .loc 1 177
  .loc 1 177
  .loc 1 177
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  jmp .L.return.s390x_ed25519_mul
.L.return.s390x_ed25519_mul:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl s390x_x448_mul
  .text
s390x_x448_mul:
  push %rbp
  mov %rsp, %rbp
  sub $4144, %rsp
  mov %rdi, -4128(%rbp)
  mov %rsi, -4136(%rbp)
  mov %rdx, -4144(%rbp)
  .loc 1 114
  .loc 1 121
  .loc 1 122
  .loc 1 124
  .loc 1 124
  .loc 1 124
  mov $4096, %rax
  push %rax
  .loc 1 124
  mov $0, %rax
  push %rax
  .loc 1 124
  lea -4120(%rbp), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call memset
  .loc 1 126
  .loc 1 126
  .loc 1 126
  mov $56, %rax
  push %rax
  .loc 1 126
  lea -4136(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 126
  lea -4120(%rbp), %rax
  add $0, %rax
  add $64, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call memcpy
  .loc 1 127
  .loc 1 127
  .loc 1 127
  mov $56, %rax
  push %rax
  .loc 1 127
  lea -4144(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 127
  lea -4120(%rbp), %rax
  add $0, %rax
  add $128, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call memcpy
  .loc 1 129
  .loc 1 129
  .loc 1 129
  lea -4120(%rbp), %rax
  add $0, %rax
  add $64, %rax
  push %rax
  .loc 1 129
  lea -4120(%rbp), %rax
  add $0, %rax
  add $64, %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call s390x_flip_endian64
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
  mov $8, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 130
  .loc 1 130
  lea -4120(%rbp), %rax
  add $0, %rax
  add $64, %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call s390x_x448_mod_p
  .loc 1 132
  .loc 1 132
  .loc 1 132
  lea -4120(%rbp), %rax
  add $0, %rax
  add $128, %rax
  push %rax
  .loc 1 132
  lea -4120(%rbp), %rax
  add $0, %rax
  add $128, %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call s390x_flip_endian64
  .loc 1 133
  .loc 1 133
  .loc 1 133
  lea -16(%rbp), %rax
  push %rax
  .loc 1 133
  .loc 1 133
  .loc 1 133
  .loc 1 133
  .loc 1 133
  .loc 1 133
  .loc 1 133
  mov $1, %rax
  push %rax
  .loc 1 133
  .loc 1 133
  mov $63, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 133
  .loc 1 133
  lea -4120(%rbp), %rax
  add $0, %rax
  add $128, %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 133
  .loc 1 133
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 133
  .loc 1 133
  .loc 1 133
  .loc 1 133
  mov $252, %rax
  push %rax
  .loc 1 133
  .loc 1 133
  .loc 1 133
  lea -16(%rbp), %rax
  mov (%rax), %rax
  movzbl (%rax), %eax
  pop %rdi
  and %rdi, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 134
  .loc 1 134
  .loc 1 134
  lea -8(%rbp), %rax
  push %rax
  .loc 1 134
  .loc 1 134
  .loc 1 134
  .loc 1 134
  .loc 1 134
  .loc 1 134
  .loc 1 134
  mov $1, %rax
  push %rax
  .loc 1 134
  .loc 1 134
  mov $8, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 134
  .loc 1 134
  lea -4120(%rbp), %rax
  add $0, %rax
  add $128, %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 134
  .loc 1 134
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 134
  .loc 1 134
  .loc 1 134
  .loc 1 134
  mov $128, %rax
  push %rax
  .loc 1 134
  .loc 1 134
  .loc 1 134
  lea -8(%rbp), %rax
  mov (%rax), %rax
  movzbl (%rax), %eax
  pop %rdi
  or %rdi, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 136
  .loc 1 136
  lea -20(%rbp), %rax
  push %rax
  .loc 1 136
  .loc 1 136
  .loc 1 136
  sub $8, %rsp
  .loc 1 136
  lea -4120(%rbp), %rax
  add $0, %rax
  push %rax
  .loc 1 136
  lea S390X_SCALAR_MULTIPLY_X448(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call s390x_pcc
  add $8, %rsp
  cmp $0, %rax
  je .L.else.5
  .loc 1 136
  .loc 1 136
  mov $0, %rax
  jmp .L.end.5
.L.else.5:
  .loc 1 136
  .loc 1 136
  mov $1, %rax
.L.end.5:
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 137
  .loc 1 137
  .loc 1 137
  .loc 1 137
  mov $1, %rax
  push %rax
  .loc 1 137
  .loc 1 137
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.6
  .loc 1 138
  .loc 1 138
  .loc 1 138
  .loc 1 138
  lea -4120(%rbp), %rax
  add $0, %rax
  add $0, %rax
  push %rax
  .loc 1 138
  lea -4120(%rbp), %rax
  add $0, %rax
  add $0, %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call s390x_flip_endian64
  .loc 1 139
  .loc 1 139
  .loc 1 139
  mov $56, %rax
  push %rax
  .loc 1 139
  lea -4120(%rbp), %rax
  add $0, %rax
  add $0, %rax
  push %rax
  .loc 1 139
  lea -4128(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call memcpy
  jmp .L.end.6
.L.else.6:
.L.end.6:
  .loc 1 142
  .loc 1 142
  .loc 1 142
  mov $64, %rax
  push %rax
  .loc 1 142
  lea -4120(%rbp), %rax
  add $0, %rax
  add $128, %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call OPENSSL_cleanse
  .loc 1 143
  .loc 1 143
  .loc 1 143
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  jmp .L.return.s390x_x448_mul
.L.return.s390x_x448_mul:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl s390x_x25519_mul
  .text
s390x_x25519_mul:
  push %rbp
  mov %rsp, %rbp
  sub $4160, %rsp
  mov %rdi, -4144(%rbp)
  mov %rsi, -4152(%rbp)
  mov %rdx, -4160(%rbp)
  .loc 1 81
  .loc 1 88
  .loc 1 89
  .loc 1 91
  .loc 1 91
  .loc 1 91
  mov $4096, %rax
  push %rax
  .loc 1 91
  mov $0, %rax
  push %rax
  .loc 1 91
  lea -4136(%rbp), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call memset
  .loc 1 93
  .loc 1 93
  .loc 1 93
  lea -4152(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 93
  lea -4136(%rbp), %rax
  add $0, %rax
  add $32, %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call s390x_flip_endian32
  .loc 1 94
  .loc 1 94
  .loc 1 94
  lea -32(%rbp), %rax
  push %rax
  .loc 1 94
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
  mov $0, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 94
  .loc 1 94
  lea -4136(%rbp), %rax
  add $0, %rax
  add $32, %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 94
  .loc 1 94
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 94
  .loc 1 94
  .loc 1 94
  .loc 1 94
  mov $127, %rax
  push %rax
  .loc 1 94
  .loc 1 94
  .loc 1 94
  lea -32(%rbp), %rax
  mov (%rax), %rax
  movzbl (%rax), %eax
  pop %rdi
  and %rdi, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 95
  .loc 1 95
  .loc 1 95
  .loc 1 95
  lea -4136(%rbp), %rax
  add $0, %rax
  add $32, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call s390x_x25519_mod_p
  .loc 1 97
  .loc 1 97
  .loc 1 97
  lea -4160(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 97
  lea -4136(%rbp), %rax
  add $0, %rax
  add $64, %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call s390x_flip_endian32
  .loc 1 98
  .loc 1 98
  .loc 1 98
  lea -24(%rbp), %rax
  push %rax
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
  mov $31, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 98
  .loc 1 98
  lea -4136(%rbp), %rax
  add $0, %rax
  add $64, %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 98
  .loc 1 98
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 98
  .loc 1 98
  .loc 1 98
  .loc 1 98
  mov $248, %rax
  push %rax
  .loc 1 98
  .loc 1 98
  .loc 1 98
  lea -24(%rbp), %rax
  mov (%rax), %rax
  movzbl (%rax), %eax
  pop %rdi
  and %rdi, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 99
  .loc 1 99
  .loc 1 99
  lea -16(%rbp), %rax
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
  mov $0, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 99
  .loc 1 99
  lea -4136(%rbp), %rax
  add $0, %rax
  add $64, %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 99
  .loc 1 99
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 99
  .loc 1 99
  .loc 1 99
  .loc 1 99
  mov $127, %rax
  push %rax
  .loc 1 99
  .loc 1 99
  .loc 1 99
  lea -16(%rbp), %rax
  mov (%rax), %rax
  movzbl (%rax), %eax
  pop %rdi
  and %rdi, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 100
  .loc 1 100
  .loc 1 100
  lea -8(%rbp), %rax
  push %rax
  .loc 1 100
  .loc 1 100
  .loc 1 100
  .loc 1 100
  .loc 1 100
  .loc 1 100
  .loc 1 100
  mov $1, %rax
  push %rax
  .loc 1 100
  .loc 1 100
  mov $0, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 100
  .loc 1 100
  lea -4136(%rbp), %rax
  add $0, %rax
  add $64, %rax
  pop %rdi
  add %rdi, %rax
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
  mov $64, %rax
  push %rax
  .loc 1 100
  .loc 1 100
  .loc 1 100
  lea -8(%rbp), %rax
  mov (%rax), %rax
  movzbl (%rax), %eax
  pop %rdi
  or %rdi, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 102
  .loc 1 102
  lea -36(%rbp), %rax
  push %rax
  .loc 1 102
  .loc 1 102
  .loc 1 102
  sub $8, %rsp
  .loc 1 102
  lea -4136(%rbp), %rax
  add $0, %rax
  push %rax
  .loc 1 102
  lea S390X_SCALAR_MULTIPLY_X25519(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call s390x_pcc
  add $8, %rsp
  cmp $0, %rax
  je .L.else.7
  .loc 1 102
  .loc 1 102
  mov $0, %rax
  jmp .L.end.7
.L.else.7:
  .loc 1 102
  .loc 1 102
  mov $1, %rax
.L.end.7:
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 103
  .loc 1 103
  .loc 1 103
  .loc 1 103
  mov $1, %rax
  push %rax
  .loc 1 103
  .loc 1 103
  lea -36(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.8
  .loc 1 104
  .loc 1 104
  .loc 1 104
  lea -4136(%rbp), %rax
  add $0, %rax
  add $0, %rax
  push %rax
  .loc 1 104
  lea -4144(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call s390x_flip_endian32
  jmp .L.end.8
.L.else.8:
.L.end.8:
  .loc 1 106
  .loc 1 106
  .loc 1 106
  mov $32, %rax
  push %rax
  .loc 1 106
  lea -4136(%rbp), %rax
  add $0, %rax
  add $64, %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call OPENSSL_cleanse
  .loc 1 107
  .loc 1 107
  .loc 1 107
  lea -36(%rbp), %rax
  movsxd (%rax), %rax
  jmp .L.return.s390x_x25519_mul
.L.return.s390x_x25519_mul:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl s390x_x448_mod_p
  .text
s390x_x448_mod_p:
  push %rbp
  mov %rsp, %rbp
  sub $160, %rsp
  mov %rdi, -152(%rbp)
  .loc 1 47
  .loc 1 47
  .loc 1 48
  .loc 1 48
  .loc 1 48
  .loc 1 48
  mov $4, %rcx
  lea -88(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 48
  lea -88(%rbp), %rax
  push %rax
  .loc 1 48
  .loc 1 48
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 49
  .loc 1 51
  .loc 1 51
  .loc 1 51
  mov $56, %rax
  push %rax
  .loc 1 51
  lea -152(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 51
  lea -144(%rbp), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call memcpy
  .loc 1 53
  .loc 1 53
  .loc 1 53
  lea -80(%rbp), %rax
  push %rax
  .loc 1 53
  .loc 1 53
  lea -88(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 53
  .loc 1 53
  lea -80(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 53
  .loc 1 53
  .loc 1 53
  .loc 1 53
  .loc 1 53
  .loc 1 53
  mov $1, %rax
  push %rax
  .loc 1 53
  .loc 1 53
  .loc 1 53
  .loc 1 53
  .loc 1 53
  .loc 1 53
  .loc 1 53
  .loc 1 53
  mov $1, %rax
  push %rax
  .loc 1 53
  .loc 1 53
  mov $55, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 53
  .loc 1 53
  lea -144(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  pop %rdi
  add %edi, %eax
  push %rax
  .loc 1 53
  .loc 1 53
  .loc 1 53
  lea -80(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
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
  mov $55, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 54
  .loc 1 54
  lea -144(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 54
  .loc 1 54
  .loc 1 54
  lea -88(%rbp), %rax
  movsxd (%rax), %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 55
  .loc 1 55
  .loc 1 55
  lea -72(%rbp), %rax
  push %rax
  .loc 1 55
  .loc 1 55
  lea -88(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 55
  .loc 1 55
  lea -72(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 55
  .loc 1 55
  .loc 1 55
  mov $8, %rax
  push %rax
  .loc 1 55
  .loc 1 55
  lea -72(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %rdi, %rcx
  shr %cl, %eax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 57
  .loc 1 57
  .loc 1 57
  lea -84(%rbp), %rax
  push %rax
  .loc 1 57
  .loc 1 57
  mov $54, %rax
  pop %rdi
  mov %eax, (%rdi)
.L.begin.9:
  .loc 1 57
  .loc 1 57
  .loc 1 57
  lea -84(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 57
  .loc 1 57
  mov $28, %rax
  pop %rdi
  cmp %edi, %eax
  setle %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..2
  .loc 1 58
  .loc 1 58
  .loc 1 58
  .loc 1 58
  lea -56(%rbp), %rax
  push %rax
  .loc 1 58
  .loc 1 58
  lea -88(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 58
  .loc 1 58
  lea -56(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 58
  .loc 1 58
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
  lea -84(%rbp), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 58
  .loc 1 58
  lea -144(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  push %rax
  .loc 1 58
  .loc 1 58
  .loc 1 58
  lea -56(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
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
  lea -84(%rbp), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 59
  .loc 1 59
  lea -144(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 59
  .loc 1 59
  .loc 1 59
  lea -88(%rbp), %rax
  movsxd (%rax), %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 60
  .loc 1 60
  .loc 1 60
  lea -48(%rbp), %rax
  push %rax
  .loc 1 60
  .loc 1 60
  lea -88(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 60
  .loc 1 60
  lea -48(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 60
  .loc 1 60
  .loc 1 60
  mov $8, %rax
  push %rax
  .loc 1 60
  .loc 1 60
  lea -48(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %rdi, %rcx
  shr %cl, %eax
  pop %rdi
  mov %eax, (%rdi)
.L..3:
  .loc 1 57
  .loc 1 57
  .loc 1 57
  .loc 1 57
  mov $1, %rax
  push %rax
  .loc 1 57
  .loc 1 57
  .loc 1 57
  lea -64(%rbp), %rax
  push %rax
  .loc 1 57
  .loc 1 57
  lea -84(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 57
  .loc 1 57
  lea -64(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 57
  .loc 1 57
  .loc 1 57
  .loc 1 57
  mov $-1, %rax
  push %rax
  .loc 1 57
  .loc 1 57
  .loc 1 57
  lea -64(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  pop %rdi
  add %edi, %eax
  jmp .L.begin.9
.L..2:
  .loc 1 63
  .loc 1 63
  .loc 1 63
  lea -40(%rbp), %rax
  push %rax
  .loc 1 63
  .loc 1 63
  lea -88(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 63
  .loc 1 63
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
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
  mov $27, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 63
  .loc 1 63
  lea -144(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  pop %rdi
  add %edi, %eax
  push %rax
  .loc 1 63
  .loc 1 63
  .loc 1 63
  lea -40(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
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
  mov $27, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 64
  .loc 1 64
  lea -144(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 64
  .loc 1 64
  .loc 1 64
  lea -88(%rbp), %rax
  movsxd (%rax), %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 65
  .loc 1 65
  .loc 1 65
  lea -32(%rbp), %rax
  push %rax
  .loc 1 65
  .loc 1 65
  lea -88(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 65
  .loc 1 65
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 65
  .loc 1 65
  .loc 1 65
  mov $8, %rax
  push %rax
  .loc 1 65
  .loc 1 65
  lea -32(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %rdi, %rcx
  shr %cl, %eax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 67
  .loc 1 67
  .loc 1 67
  lea -84(%rbp), %rax
  push %rax
  .loc 1 67
  .loc 1 67
  mov $26, %rax
  pop %rdi
  mov %eax, (%rdi)
.L.begin.10:
  .loc 1 67
  .loc 1 67
  .loc 1 67
  lea -84(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 67
  .loc 1 67
  mov $0, %rax
  pop %rdi
  cmp %edi, %eax
  setle %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..4
  .loc 1 68
  .loc 1 68
  .loc 1 68
  .loc 1 68
  lea -16(%rbp), %rax
  push %rax
  .loc 1 68
  .loc 1 68
  lea -88(%rbp), %rax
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
  lea -84(%rbp), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 68
  .loc 1 68
  lea -144(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  push %rax
  .loc 1 68
  .loc 1 68
  .loc 1 68
  lea -16(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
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
  lea -84(%rbp), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 69
  .loc 1 69
  lea -144(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 69
  .loc 1 69
  .loc 1 69
  lea -88(%rbp), %rax
  movsxd (%rax), %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 70
  .loc 1 70
  .loc 1 70
  lea -8(%rbp), %rax
  push %rax
  .loc 1 70
  .loc 1 70
  lea -88(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 70
  .loc 1 70
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 70
  .loc 1 70
  .loc 1 70
  mov $8, %rax
  push %rax
  .loc 1 70
  .loc 1 70
  lea -8(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %rdi, %rcx
  shr %cl, %eax
  pop %rdi
  mov %eax, (%rdi)
.L..5:
  .loc 1 67
  .loc 1 67
  .loc 1 67
  .loc 1 67
  mov $1, %rax
  push %rax
  .loc 1 67
  .loc 1 67
  .loc 1 67
  lea -24(%rbp), %rax
  push %rax
  .loc 1 67
  .loc 1 67
  lea -84(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 67
  .loc 1 67
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 67
  .loc 1 67
  .loc 1 67
  .loc 1 67
  mov $-1, %rax
  push %rax
  .loc 1 67
  .loc 1 67
  .loc 1 67
  lea -24(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  pop %rdi
  add %edi, %eax
  jmp .L.begin.10
.L..4:
  .loc 1 73
  .loc 1 73
  .loc 1 74
  mov $56, %rax
  push %rax
  .loc 1 74
  lea -144(%rbp), %rax
  push %rax
  .loc 1 74
  lea -152(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 73
  .loc 1 73
  .loc 1 73
  .loc 1 73
  lea -88(%rbp), %rax
  movsxd (%rax), %rax
  movzbl %al, %eax
  push %rax
  .loc 1 73
  .loc 1 73
  mov $0, %rax
  pop %rdi
  sub %edi, %eax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  pop %rcx
  mov $0, %rax
  call constant_time_cond_swap_buff
.L.return.s390x_x448_mod_p:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl s390x_x25519_mod_p
  .text
s390x_x25519_mod_p:
  push %rbp
  mov %rsp, %rbp
  sub $96, %rsp
  mov %rdi, -96(%rbp)
  .loc 1 23
  .loc 1 23
  .loc 1 24
  .loc 1 24
  .loc 1 24
  .loc 1 24
  mov $4, %rcx
  lea -56(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 24
  lea -56(%rbp), %rax
  push %rax
  .loc 1 24
  .loc 1 24
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 25
  .loc 1 27
  .loc 1 27
  .loc 1 27
  mov $32, %rax
  push %rax
  .loc 1 27
  lea -96(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 27
  lea -88(%rbp), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call memcpy
  .loc 1 29
  .loc 1 29
  .loc 1 29
  lea -48(%rbp), %rax
  push %rax
  .loc 1 29
  .loc 1 29
  lea -56(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 29
  .loc 1 29
  lea -48(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 29
  .loc 1 29
  .loc 1 29
  .loc 1 29
  .loc 1 29
  .loc 1 29
  mov $19, %rax
  push %rax
  .loc 1 29
  .loc 1 29
  .loc 1 29
  .loc 1 29
  .loc 1 29
  .loc 1 29
  .loc 1 29
  .loc 1 29
  mov $1, %rax
  push %rax
  .loc 1 29
  .loc 1 29
  mov $31, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 29
  .loc 1 29
  lea -88(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  pop %rdi
  add %edi, %eax
  push %rax
  .loc 1 29
  .loc 1 29
  .loc 1 29
  lea -48(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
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
  mov $31, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 30
  .loc 1 30
  lea -88(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 30
  .loc 1 30
  .loc 1 30
  lea -56(%rbp), %rax
  movsxd (%rax), %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 31
  .loc 1 31
  .loc 1 31
  lea -40(%rbp), %rax
  push %rax
  .loc 1 31
  .loc 1 31
  lea -56(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 31
  .loc 1 31
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 31
  .loc 1 31
  .loc 1 31
  mov $8, %rax
  push %rax
  .loc 1 31
  .loc 1 31
  lea -40(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %rdi, %rcx
  shr %cl, %eax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 33
  .loc 1 33
  .loc 1 33
  lea -52(%rbp), %rax
  push %rax
  .loc 1 33
  .loc 1 33
  mov $30, %rax
  pop %rdi
  mov %eax, (%rdi)
.L.begin.11:
  .loc 1 33
  .loc 1 33
  .loc 1 33
  lea -52(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 33
  .loc 1 33
  mov $0, %rax
  pop %rdi
  cmp %edi, %eax
  setle %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..0
  .loc 1 34
  .loc 1 34
  .loc 1 34
  .loc 1 34
  lea -24(%rbp), %rax
  push %rax
  .loc 1 34
  .loc 1 34
  lea -56(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 34
  .loc 1 34
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 34
  .loc 1 34
  .loc 1 34
  .loc 1 34
  .loc 1 34
  .loc 1 34
  .loc 1 34
  .loc 1 34
  .loc 1 34
  .loc 1 34
  mov $1, %rax
  push %rax
  .loc 1 34
  .loc 1 34
  lea -52(%rbp), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 34
  .loc 1 34
  lea -88(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  push %rax
  .loc 1 34
  .loc 1 34
  .loc 1 34
  lea -24(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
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
  lea -52(%rbp), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 35
  .loc 1 35
  lea -88(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 35
  .loc 1 35
  .loc 1 35
  lea -56(%rbp), %rax
  movsxd (%rax), %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 36
  .loc 1 36
  .loc 1 36
  lea -16(%rbp), %rax
  push %rax
  .loc 1 36
  .loc 1 36
  lea -56(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 36
  .loc 1 36
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 36
  .loc 1 36
  .loc 1 36
  mov $8, %rax
  push %rax
  .loc 1 36
  .loc 1 36
  lea -16(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %rdi, %rcx
  shr %cl, %eax
  pop %rdi
  mov %eax, (%rdi)
.L..1:
  .loc 1 33
  .loc 1 33
  .loc 1 33
  .loc 1 33
  mov $1, %rax
  push %rax
  .loc 1 33
  .loc 1 33
  .loc 1 33
  lea -32(%rbp), %rax
  push %rax
  .loc 1 33
  .loc 1 33
  lea -52(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 33
  .loc 1 33
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 33
  .loc 1 33
  .loc 1 33
  .loc 1 33
  mov $-1, %rax
  push %rax
  .loc 1 33
  .loc 1 33
  .loc 1 33
  lea -32(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  pop %rdi
  add %edi, %eax
  jmp .L.begin.11
.L..0:
  .loc 1 39
  .loc 1 39
  lea -56(%rbp), %rax
  push %rax
  .loc 1 39
  .loc 1 39
  .loc 1 39
  mov $7, %rax
  push %rax
  .loc 1 39
  .loc 1 39
  .loc 1 39
  mov $128, %rax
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
  mov $0, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 39
  .loc 1 39
  lea -88(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  mov %rdi, %rcx
  sar %cl, %eax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 40
  .loc 1 40
  .loc 1 40
  lea -8(%rbp), %rax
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
  mov $0, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 40
  .loc 1 40
  lea -88(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 40
  .loc 1 40
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 40
  .loc 1 40
  .loc 1 40
  .loc 1 40
  mov $127, %rax
  push %rax
  .loc 1 40
  .loc 1 40
  .loc 1 40
  lea -8(%rbp), %rax
  mov (%rax), %rax
  movzbl (%rax), %eax
  pop %rdi
  and %rdi, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 41
  .loc 1 41
  .loc 1 42
  mov $32, %rax
  push %rax
  .loc 1 42
  lea -88(%rbp), %rax
  push %rax
  .loc 1 42
  lea -96(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 41
  .loc 1 41
  .loc 1 41
  .loc 1 41
  lea -56(%rbp), %rax
  movsxd (%rax), %rax
  movzbl %al, %eax
  push %rax
  .loc 1 41
  .loc 1 41
  mov $0, %rax
  pop %rdi
  sub %edi, %eax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  pop %rcx
  mov $0, %rax
  call constant_time_cond_swap_buff
.L.return.s390x_x25519_mod_p:
  mov %rbp, %rsp
  pop %rbp
  ret
