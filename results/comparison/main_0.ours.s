.file 1 "/home/javier/main.c"
  .globl crypto_box_curve25519xchacha20poly1305_messagebytes_max
  .text
crypto_box_curve25519xchacha20poly1305_messagebytes_max:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 203
  .loc 1 203
  .loc 1 203
  .loc 1 203
  lea crypto_box_curve25519xchacha20poly1305_MESSAGEBYTES_MAX(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_box_curve25519xchacha20poly1305_messagebytes_max
.L.return.crypto_box_curve25519xchacha20poly1305_messagebytes_max:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_curve25519xchacha20poly1305_macbytes
  .text
crypto_box_curve25519xchacha20poly1305_macbytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 197
  .loc 1 197
  .loc 1 197
  .loc 1 197
  lea crypto_box_curve25519xchacha20poly1305_MACBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_box_curve25519xchacha20poly1305_macbytes
.L.return.crypto_box_curve25519xchacha20poly1305_macbytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_curve25519xchacha20poly1305_noncebytes
  .text
crypto_box_curve25519xchacha20poly1305_noncebytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 191
  .loc 1 191
  .loc 1 191
  .loc 1 191
  lea crypto_box_curve25519xchacha20poly1305_NONCEBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_box_curve25519xchacha20poly1305_noncebytes
.L.return.crypto_box_curve25519xchacha20poly1305_noncebytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_curve25519xchacha20poly1305_beforenmbytes
  .text
crypto_box_curve25519xchacha20poly1305_beforenmbytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 185
  .loc 1 185
  .loc 1 185
  .loc 1 185
  lea crypto_box_curve25519xchacha20poly1305_BEFORENMBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_box_curve25519xchacha20poly1305_beforenmbytes
.L.return.crypto_box_curve25519xchacha20poly1305_beforenmbytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_curve25519xchacha20poly1305_secretkeybytes
  .text
crypto_box_curve25519xchacha20poly1305_secretkeybytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 179
  .loc 1 179
  .loc 1 179
  .loc 1 179
  lea crypto_box_curve25519xchacha20poly1305_SECRETKEYBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_box_curve25519xchacha20poly1305_secretkeybytes
.L.return.crypto_box_curve25519xchacha20poly1305_secretkeybytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_curve25519xchacha20poly1305_publickeybytes
  .text
crypto_box_curve25519xchacha20poly1305_publickeybytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 173
  .loc 1 173
  .loc 1 173
  .loc 1 173
  lea crypto_box_curve25519xchacha20poly1305_PUBLICKEYBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_box_curve25519xchacha20poly1305_publickeybytes
.L.return.crypto_box_curve25519xchacha20poly1305_publickeybytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_curve25519xchacha20poly1305_seedbytes
  .text
crypto_box_curve25519xchacha20poly1305_seedbytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 167
  .loc 1 167
  .loc 1 167
  .loc 1 167
  lea crypto_box_curve25519xchacha20poly1305_SEEDBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_box_curve25519xchacha20poly1305_seedbytes
.L.return.crypto_box_curve25519xchacha20poly1305_seedbytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_curve25519xchacha20poly1305_open_easy
  .text
crypto_box_curve25519xchacha20poly1305_open_easy:
  push %rbp
  mov %rsp, %rbp
  sub $48, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %rdx, -24(%rbp)
  mov %rcx, -32(%rbp)
  mov %r8, -40(%rbp)
  mov %r9, -48(%rbp)
  .loc 1 156
  .loc 1 156
  .loc 1 156
  .loc 1 156
  .loc 1 156
  lea crypto_box_curve25519xchacha20poly1305_MACBYTES(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 156
  .loc 1 156
  lea -24(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setb %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.1
  .loc 1 157
  .loc 1 157
  .loc 1 157
  .loc 1 157
  .loc 1 157
  .loc 1 157
  mov $1, %rax
  neg %rax
  jmp .L.return.crypto_box_curve25519xchacha20poly1305_open_easy
  jmp .L.end.1
.L.else.1:
.L.end.1:
  .loc 1 159
  .loc 1 159
  .loc 1 159
  sub $8, %rsp
  .loc 1 161
  .loc 1 161
  lea -48(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 161
  .loc 1 161
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 161
  .loc 1 161
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 161
  .loc 1 161
  .loc 1 161
  .loc 1 161
  lea crypto_box_curve25519xchacha20poly1305_MACBYTES(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 161
  .loc 1 161
  lea -24(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  sub %rdi, %rax
  push %rax
  .loc 1 160
  .loc 1 160
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 160
  .loc 1 160
  .loc 1 160
  .loc 1 160
  .loc 1 160
  .loc 1 160
  mov $1, %rax
  push %rax
  .loc 1 160
  .loc 1 160
  lea crypto_box_curve25519xchacha20poly1305_MACBYTES(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 160
  .loc 1 160
  lea -16(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 160
  .loc 1 160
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
  call crypto_box_curve25519xchacha20poly1305_open_detached
  add $16, %rsp
  jmp .L.return.crypto_box_curve25519xchacha20poly1305_open_easy
.L.return.crypto_box_curve25519xchacha20poly1305_open_easy:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_curve25519xchacha20poly1305_open_easy_afternm
  .text
crypto_box_curve25519xchacha20poly1305_open_easy_afternm:
  push %rbp
  mov %rsp, %rbp
  sub $48, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %rdx, -24(%rbp)
  mov %rcx, -32(%rbp)
  mov %r8, -40(%rbp)
  .loc 1 143
  .loc 1 143
  .loc 1 143
  .loc 1 143
  .loc 1 143
  lea crypto_box_curve25519xchacha20poly1305_MACBYTES(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 143
  .loc 1 143
  lea -24(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setb %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.2
  .loc 1 144
  .loc 1 144
  .loc 1 144
  .loc 1 144
  .loc 1 144
  .loc 1 144
  mov $1, %rax
  neg %rax
  jmp .L.return.crypto_box_curve25519xchacha20poly1305_open_easy_afternm
  jmp .L.end.2
.L.else.2:
.L.end.2:
  .loc 1 146
  .loc 1 146
  .loc 1 146
  .loc 1 148
  .loc 1 148
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 148
  .loc 1 148
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 148
  .loc 1 148
  .loc 1 148
  .loc 1 148
  lea crypto_box_curve25519xchacha20poly1305_MACBYTES(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 148
  .loc 1 148
  lea -24(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  sub %rdi, %rax
  push %rax
  .loc 1 147
  .loc 1 147
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 147
  .loc 1 147
  .loc 1 147
  .loc 1 147
  .loc 1 147
  .loc 1 147
  mov $1, %rax
  push %rax
  .loc 1 147
  .loc 1 147
  lea crypto_box_curve25519xchacha20poly1305_MACBYTES(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 147
  .loc 1 147
  lea -16(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 147
  .loc 1 147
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
  call crypto_box_curve25519xchacha20poly1305_open_detached_afternm
  jmp .L.return.crypto_box_curve25519xchacha20poly1305_open_easy_afternm
.L.return.crypto_box_curve25519xchacha20poly1305_open_easy_afternm:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_curve25519xchacha20poly1305_open_detached
  .text
crypto_box_curve25519xchacha20poly1305_open_detached:
  push %rbp
  mov %rsp, %rbp
  sub $112, %rsp
  mov %rdi, -56(%rbp)
  mov %rsi, -64(%rbp)
  mov %rdx, -72(%rbp)
  mov %rcx, -80(%rbp)
  mov %r8, -88(%rbp)
  mov %r9, -96(%rbp)
  mov 16(%rbp), %rax
  mov %rax, -104(%rbp)
  .loc 1 125
  .loc 1 125
  .loc 1 126
  .loc 1 128
  .loc 1 128
  .loc 1 128
  .loc 1 128
  mov $0, %rax
  push %rax
  .loc 1 128
  .loc 1 128
  sub $8, %rsp
  .loc 1 128
  .loc 1 128
  lea -104(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 128
  .loc 1 128
  lea -96(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 128
  .loc 1 128
  lea -46(%rbp), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call crypto_box_curve25519xchacha20poly1305_beforenm
  add $8, %rsp
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.3
  .loc 1 129
  .loc 1 129
  .loc 1 129
  .loc 1 129
  .loc 1 129
  .loc 1 129
  mov $1, %rax
  neg %rax
  jmp .L.return.crypto_box_curve25519xchacha20poly1305_open_detached
  jmp .L.end.3
.L.else.3:
.L.end.3:
  .loc 1 131
  .loc 1 131
  lea -4(%rbp), %rax
  push %rax
  .loc 1 131
  .loc 1 131
  sub $8, %rsp
  .loc 1 132
  .loc 1 132
  lea -46(%rbp), %rax
  push %rax
  .loc 1 132
  .loc 1 132
  lea -88(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 132
  .loc 1 132
  lea -80(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 132
  .loc 1 132
  lea -72(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 132
  .loc 1 132
  lea -64(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 132
  .loc 1 132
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
  call crypto_box_curve25519xchacha20poly1305_open_detached_afternm
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 133
  .loc 1 133
  .loc 1 133
  mov $42, %rax
  push %rax
  .loc 1 133
  lea -46(%rbp), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call sodium_memzero
  .loc 1 135
  .loc 1 135
  .loc 1 135
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_box_curve25519xchacha20poly1305_open_detached
.L.return.crypto_box_curve25519xchacha20poly1305_open_detached:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_curve25519xchacha20poly1305_open_detached_afternm
  .text
crypto_box_curve25519xchacha20poly1305_open_detached_afternm:
  push %rbp
  mov %rsp, %rbp
  sub $48, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %rdx, -24(%rbp)
  mov %rcx, -32(%rbp)
  mov %r8, -40(%rbp)
  mov %r9, -48(%rbp)
  .loc 1 115
  .loc 1 115
  .loc 1 115
  .loc 1 115
  .loc 1 116
  lea -48(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 115
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 115
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 115
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 115
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 115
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
  call crypto_secretbox_xchacha20poly1305_open_detached
  jmp .L.return.crypto_box_curve25519xchacha20poly1305_open_detached_afternm
.L.return.crypto_box_curve25519xchacha20poly1305_open_detached_afternm:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_curve25519xchacha20poly1305_easy
  .text
crypto_box_curve25519xchacha20poly1305_easy:
  push %rbp
  mov %rsp, %rbp
  sub $48, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %rdx, -24(%rbp)
  mov %rcx, -32(%rbp)
  mov %r8, -40(%rbp)
  mov %r9, -48(%rbp)
  .loc 1 102
  .loc 1 102
  .loc 1 102
  .loc 1 102
  .loc 1 102
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 102
  .loc 1 102
  lea crypto_box_curve25519xchacha20poly1305_MESSAGEBYTES_MAX(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  cmp %rdi, %rax
  setb %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.4
  .loc 1 103
  .loc 1 103
  .loc 1 103
  mov $0, %rax
  call sodium_misuse
  jmp .L.end.4
.L.else.4:
.L.end.4:
  .loc 1 105
  .loc 1 105
  .loc 1 105
  sub $8, %rsp
  .loc 1 107
  .loc 1 107
  lea -48(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 106
  .loc 1 106
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 106
  .loc 1 106
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 106
  .loc 1 106
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 106
  .loc 1 106
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 106
  .loc 1 106
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 106
  .loc 1 106
  .loc 1 106
  .loc 1 106
  .loc 1 106
  .loc 1 106
  mov $1, %rax
  push %rax
  .loc 1 106
  .loc 1 106
  lea crypto_box_curve25519xchacha20poly1305_MACBYTES(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 106
  .loc 1 106
  lea -8(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  pop %rcx
  pop %r8
  pop %r9
  mov $0, %rax
  call crypto_box_curve25519xchacha20poly1305_detached
  add $16, %rsp
  jmp .L.return.crypto_box_curve25519xchacha20poly1305_easy
.L.return.crypto_box_curve25519xchacha20poly1305_easy:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_curve25519xchacha20poly1305_easy_afternm
  .text
crypto_box_curve25519xchacha20poly1305_easy_afternm:
  push %rbp
  mov %rsp, %rbp
  sub $48, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %rdx, -24(%rbp)
  mov %rcx, -32(%rbp)
  mov %r8, -40(%rbp)
  .loc 1 90
  .loc 1 90
  .loc 1 90
  .loc 1 90
  .loc 1 90
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 90
  .loc 1 90
  lea crypto_box_curve25519xchacha20poly1305_MESSAGEBYTES_MAX(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  cmp %rdi, %rax
  setb %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.5
  .loc 1 91
  .loc 1 91
  .loc 1 91
  mov $0, %rax
  call sodium_misuse
  jmp .L.end.5
.L.else.5:
.L.end.5:
  .loc 1 93
  .loc 1 93
  .loc 1 93
  .loc 1 94
  .loc 1 94
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 94
  .loc 1 94
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 94
  .loc 1 94
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 94
  .loc 1 94
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 94
  .loc 1 94
  lea -8(%rbp), %rax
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
  lea crypto_box_curve25519xchacha20poly1305_MACBYTES(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 94
  .loc 1 94
  lea -8(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  pop %rcx
  pop %r8
  pop %r9
  mov $0, %rax
  call crypto_box_curve25519xchacha20poly1305_detached_afternm
  jmp .L.return.crypto_box_curve25519xchacha20poly1305_easy_afternm
.L.return.crypto_box_curve25519xchacha20poly1305_easy_afternm:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_curve25519xchacha20poly1305_detached
  .text
crypto_box_curve25519xchacha20poly1305_detached:
  push %rbp
  mov %rsp, %rbp
  sub $112, %rsp
  mov %rdi, -56(%rbp)
  mov %rsi, -64(%rbp)
  mov %rdx, -72(%rbp)
  mov %rcx, -80(%rbp)
  mov %r8, -88(%rbp)
  mov %r9, -96(%rbp)
  mov 16(%rbp), %rax
  mov %rax, -104(%rbp)
  .loc 1 68
  .loc 1 68
  .loc 1 69
  .loc 1 71
  .loc 1 71
  .loc 1 71
  .loc 1 71
  .loc 1 71
  lea crypto_box_curve25519xchacha20poly1305_BEFORENMBYTES(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 72
  .loc 1 72
  lea crypto_secretbox_xchacha20poly1305_KEYBYTES(%rip), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setle %al
  movzb %al, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call COMPILER_ASSERT
  .loc 1 73
  .loc 1 73
  .loc 1 73
  .loc 1 73
  mov $0, %rax
  push %rax
  .loc 1 73
  .loc 1 73
  sub $8, %rsp
  .loc 1 73
  .loc 1 73
  lea -104(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 73
  .loc 1 73
  lea -96(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 73
  .loc 1 73
  lea -46(%rbp), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call crypto_box_curve25519xchacha20poly1305_beforenm
  add $8, %rsp
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.6
  .loc 1 74
  .loc 1 74
  .loc 1 74
  .loc 1 74
  .loc 1 74
  .loc 1 74
  mov $1, %rax
  neg %rax
  jmp .L.return.crypto_box_curve25519xchacha20poly1305_detached
  jmp .L.end.6
.L.else.6:
.L.end.6:
  .loc 1 76
  .loc 1 76
  lea -4(%rbp), %rax
  push %rax
  .loc 1 76
  .loc 1 76
  sub $8, %rsp
  .loc 1 77
  .loc 1 77
  lea -46(%rbp), %rax
  push %rax
  .loc 1 77
  .loc 1 77
  lea -88(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 77
  .loc 1 77
  lea -80(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 76
  .loc 1 76
  lea -72(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 76
  .loc 1 76
  lea -64(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 76
  .loc 1 76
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
  call crypto_box_curve25519xchacha20poly1305_detached_afternm
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 78
  .loc 1 78
  .loc 1 78
  mov $42, %rax
  push %rax
  .loc 1 78
  lea -46(%rbp), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call sodium_memzero
  .loc 1 80
  .loc 1 80
  .loc 1 80
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_box_curve25519xchacha20poly1305_detached
.L.return.crypto_box_curve25519xchacha20poly1305_detached:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_curve25519xchacha20poly1305_detached_afternm
  .text
crypto_box_curve25519xchacha20poly1305_detached_afternm:
  push %rbp
  mov %rsp, %rbp
  sub $48, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %rdx, -24(%rbp)
  mov %rcx, -32(%rbp)
  mov %r8, -40(%rbp)
  mov %r9, -48(%rbp)
  .loc 1 59
  .loc 1 59
  .loc 1 59
  .loc 1 59
  .loc 1 59
  lea -48(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 59
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 59
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 59
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 59
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 59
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
  call crypto_secretbox_xchacha20poly1305_detached
  jmp .L.return.crypto_box_curve25519xchacha20poly1305_detached_afternm
.L.return.crypto_box_curve25519xchacha20poly1305_detached_afternm:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_curve25519xchacha20poly1305_beforenm
  .text
crypto_box_curve25519xchacha20poly1305_beforenm:
  push %rbp
  mov %rsp, %rbp
  sub $80, %rsp
  mov %rdi, -56(%rbp)
  mov %rsi, -64(%rbp)
  mov %rdx, -72(%rbp)
  .loc 1 45
  .loc 1 45
  .loc 1 45
  .loc 1 45
  .loc 1 45
  mov $16, %rcx
  lea -48(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 45
  .loc 1 45
  .loc 1 45
  .loc 1 45
  .loc 1 45
  .loc 1 45
  .loc 1 45
  .loc 1 45
  .loc 1 45
  .loc 1 45
  .loc 1 45
  .loc 1 45
  .loc 1 45
  .loc 1 45
  .loc 1 45
  .loc 1 45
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
  mov $0, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 45
  .loc 1 45
  lea -48(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 45
  .loc 1 45
  mov $0, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 45
  .loc 1 45
  .loc 1 45
  .loc 1 45
  .loc 1 45
  .loc 1 45
  .loc 1 45
  .loc 1 45
  .loc 1 45
  .loc 1 45
  .loc 1 45
  .loc 1 45
  .loc 1 45
  .loc 1 45
  .loc 1 45
  .loc 1 46
  .loc 1 48
  .loc 1 48
  .loc 1 48
  .loc 1 48
  mov $0, %rax
  push %rax
  .loc 1 48
  .loc 1 48
  sub $8, %rsp
  .loc 1 48
  lea -64(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 48
  lea -72(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 48
  lea -32(%rbp), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call crypto_scalarmult_curve25519
  add $8, %rsp
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.7
  .loc 1 49
  .loc 1 49
  .loc 1 49
  .loc 1 49
  .loc 1 49
  .loc 1 49
  mov $1, %rax
  neg %rax
  jmp .L.return.crypto_box_curve25519xchacha20poly1305_beforenm
  jmp .L.end.7
.L.else.7:
.L.end.7:
  .loc 1 51
  .loc 1 51
  .loc 1 51
  .loc 1 51
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 51
  lea -32(%rbp), %rax
  push %rax
  .loc 1 51
  lea -48(%rbp), %rax
  push %rax
  .loc 1 51
  lea -56(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  pop %rcx
  mov $0, %rax
  call crypto_core_hchacha20
  jmp .L.return.crypto_box_curve25519xchacha20poly1305_beforenm
.L.return.crypto_box_curve25519xchacha20poly1305_beforenm:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_curve25519xchacha20poly1305_keypair
  .text
crypto_box_curve25519xchacha20poly1305_keypair:
  push %rbp
  mov %rsp, %rbp
  sub $16, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  .loc 1 35
  .loc 1 35
  .loc 1 35
  .loc 1 35
  mov $32, %rax
  push %rax
  .loc 1 35
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call randombytes_buf
  .loc 1 37
  .loc 1 37
  .loc 1 37
  .loc 1 37
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 37
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call crypto_scalarmult_curve25519_base
  jmp .L.return.crypto_box_curve25519xchacha20poly1305_keypair
.L.return.crypto_box_curve25519xchacha20poly1305_keypair:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_curve25519xchacha20poly1305_seed_keypair
  .text
crypto_box_curve25519xchacha20poly1305_seed_keypair:
  push %rbp
  mov %rsp, %rbp
  sub $96, %rsp
  mov %rdi, -72(%rbp)
  mov %rsi, -80(%rbp)
  mov %rdx, -88(%rbp)
  .loc 1 22
  .loc 1 22
  .loc 1 24
  .loc 1 24
  .loc 1 24
  mov $32, %rax
  push %rax
  .loc 1 24
  lea -88(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 24
  lea -64(%rbp), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call crypto_hash_sha512
  .loc 1 25
  .loc 1 25
  .loc 1 25
  mov $32, %rax
  push %rax
  .loc 1 25
  lea -64(%rbp), %rax
  push %rax
  .loc 1 25
  lea -80(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call memcpy
  .loc 1 26
  .loc 1 26
  .loc 1 26
  mov $64, %rax
  push %rax
  .loc 1 26
  lea -64(%rbp), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call sodium_memzero
  .loc 1 28
  .loc 1 28
  .loc 1 28
  .loc 1 28
  lea -80(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 28
  lea -72(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call crypto_scalarmult_curve25519_base
  jmp .L.return.crypto_box_curve25519xchacha20poly1305_seed_keypair
.L.return.crypto_box_curve25519xchacha20poly1305_seed_keypair:
  mov %rbp, %rsp
  pop %rbp
  ret
