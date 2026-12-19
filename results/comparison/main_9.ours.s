.file 1 "/home/javier/main.c"
  .globl crypto_box_open_easy
  .text
crypto_box_open_easy:
  push %rbp
  mov %rsp, %rbp
  sub $48, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %rdx, -24(%rbp)
  mov %rcx, -32(%rbp)
  mov %r8, -40(%rbp)
  mov %r9, -48(%rbp)
  .loc 1 109
  .loc 1 109
  .loc 1 109
  .loc 1 109
  .loc 1 109
  lea crypto_box_MACBYTES(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 109
  .loc 1 109
  lea -24(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setb %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.1
  .loc 1 110
  .loc 1 110
  .loc 1 110
  .loc 1 110
  .loc 1 110
  .loc 1 110
  mov $1, %rax
  neg %rax
  jmp .L.return.crypto_box_open_easy
  jmp .L.end.1
.L.else.1:
.L.end.1:
  .loc 1 112
  .loc 1 112
  .loc 1 112
  sub $8, %rsp
  .loc 1 114
  .loc 1 114
  lea -48(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 114
  .loc 1 114
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 114
  .loc 1 114
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 113
  .loc 1 113
  .loc 1 113
  .loc 1 113
  lea crypto_box_MACBYTES(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 113
  .loc 1 113
  lea -24(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  sub %rdi, %rax
  push %rax
  .loc 1 112
  .loc 1 112
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 112
  .loc 1 112
  .loc 1 112
  .loc 1 112
  .loc 1 112
  .loc 1 112
  mov $1, %rax
  push %rax
  .loc 1 112
  .loc 1 112
  lea crypto_box_MACBYTES(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 112
  .loc 1 112
  lea -16(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 112
  .loc 1 112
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
  call crypto_box_open_detached
  add $16, %rsp
  jmp .L.return.crypto_box_open_easy
.L.return.crypto_box_open_easy:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_open_easy_afternm
  .text
crypto_box_open_easy_afternm:
  push %rbp
  mov %rsp, %rbp
  sub $48, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %rdx, -24(%rbp)
  mov %rcx, -32(%rbp)
  mov %r8, -40(%rbp)
  .loc 1 96
  .loc 1 96
  .loc 1 96
  .loc 1 96
  .loc 1 96
  lea crypto_box_MACBYTES(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 96
  .loc 1 96
  lea -24(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setb %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.2
  .loc 1 97
  .loc 1 97
  .loc 1 97
  .loc 1 97
  .loc 1 97
  .loc 1 97
  mov $1, %rax
  neg %rax
  jmp .L.return.crypto_box_open_easy_afternm
  jmp .L.end.2
.L.else.2:
.L.end.2:
  .loc 1 99
  .loc 1 99
  .loc 1 99
  .loc 1 101
  .loc 1 101
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 101
  .loc 1 101
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 100
  .loc 1 100
  .loc 1 100
  .loc 1 100
  lea crypto_box_MACBYTES(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 100
  .loc 1 100
  lea -24(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  sub %rdi, %rax
  push %rax
  .loc 1 99
  .loc 1 99
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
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
  lea crypto_box_MACBYTES(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 99
  .loc 1 99
  lea -16(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 99
  .loc 1 99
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
  call crypto_box_open_detached_afternm
  jmp .L.return.crypto_box_open_easy_afternm
.L.return.crypto_box_open_easy_afternm:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_open_detached
  .text
crypto_box_open_detached:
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
  .loc 1 79
  .loc 1 79
  .loc 1 80
  .loc 1 82
  .loc 1 82
  .loc 1 82
  .loc 1 82
  mov $0, %rax
  push %rax
  .loc 1 82
  .loc 1 82
  sub $8, %rsp
  .loc 1 82
  lea -104(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 82
  lea -96(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 82
  lea -46(%rbp), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call crypto_box_beforenm
  add $8, %rsp
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.3
  .loc 1 83
  .loc 1 83
  .loc 1 83
  .loc 1 83
  .loc 1 83
  .loc 1 83
  mov $1, %rax
  neg %rax
  jmp .L.return.crypto_box_open_detached
  jmp .L.end.3
.L.else.3:
.L.end.3:
  .loc 1 85
  .loc 1 85
  lea -4(%rbp), %rax
  push %rax
  .loc 1 85
  .loc 1 85
  sub $8, %rsp
  .loc 1 85
  .loc 1 85
  lea -46(%rbp), %rax
  push %rax
  .loc 1 85
  .loc 1 85
  lea -88(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 85
  .loc 1 85
  lea -80(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 85
  .loc 1 85
  lea -72(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 85
  .loc 1 85
  lea -64(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 85
  .loc 1 85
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
  call crypto_box_open_detached_afternm
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 86
  .loc 1 86
  .loc 1 86
  mov $42, %rax
  push %rax
  .loc 1 86
  lea -46(%rbp), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call sodium_memzero
  .loc 1 88
  .loc 1 88
  .loc 1 88
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_box_open_detached
.L.return.crypto_box_open_detached:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_open_detached_afternm
  .text
crypto_box_open_detached_afternm:
  push %rbp
  mov %rsp, %rbp
  sub $48, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %rdx, -24(%rbp)
  mov %rcx, -32(%rbp)
  mov %r8, -40(%rbp)
  mov %r9, -48(%rbp)
  .loc 1 70
  .loc 1 70
  .loc 1 70
  .loc 1 70
  .loc 1 70
  lea -48(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 70
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 70
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 70
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 70
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 70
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
  call crypto_secretbox_open_detached
  jmp .L.return.crypto_box_open_detached_afternm
.L.return.crypto_box_open_detached_afternm:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_easy
  .text
crypto_box_easy:
  push %rbp
  mov %rsp, %rbp
  sub $48, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %rdx, -24(%rbp)
  mov %rcx, -32(%rbp)
  mov %r8, -40(%rbp)
  mov %r9, -48(%rbp)
  .loc 1 56
  .loc 1 56
  .loc 1 56
  .loc 1 56
  .loc 1 56
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 56
  .loc 1 56
  lea crypto_box_MESSAGEBYTES_MAX(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  cmp %rdi, %rax
  setb %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.4
  .loc 1 57
  .loc 1 57
  .loc 1 57
  mov $0, %rax
  call sodium_misuse
  jmp .L.end.4
.L.else.4:
.L.end.4:
  .loc 1 59
  .loc 1 59
  .loc 1 59
  sub $8, %rsp
  .loc 1 60
  .loc 1 60
  lea -48(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 60
  .loc 1 60
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 59
  .loc 1 59
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 59
  .loc 1 59
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 59
  .loc 1 59
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 59
  .loc 1 59
  lea -8(%rbp), %rax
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
  lea crypto_box_MACBYTES(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 59
  .loc 1 59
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
  call crypto_box_detached
  add $16, %rsp
  jmp .L.return.crypto_box_easy
.L.return.crypto_box_easy:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_easy_afternm
  .text
crypto_box_easy_afternm:
  push %rbp
  mov %rsp, %rbp
  sub $48, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %rdx, -24(%rbp)
  mov %rcx, -32(%rbp)
  mov %r8, -40(%rbp)
  .loc 1 44
  .loc 1 44
  .loc 1 44
  .loc 1 44
  .loc 1 44
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 44
  .loc 1 44
  lea crypto_box_MESSAGEBYTES_MAX(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  cmp %rdi, %rax
  setb %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.5
  .loc 1 45
  .loc 1 45
  .loc 1 45
  mov $0, %rax
  call sodium_misuse
  jmp .L.end.5
.L.else.5:
.L.end.5:
  .loc 1 47
  .loc 1 47
  .loc 1 47
  .loc 1 48
  .loc 1 48
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 47
  .loc 1 47
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 47
  .loc 1 47
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 47
  .loc 1 47
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 47
  .loc 1 47
  lea -8(%rbp), %rax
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
  lea crypto_box_MACBYTES(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 47
  .loc 1 47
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
  call crypto_box_detached_afternm
  jmp .L.return.crypto_box_easy_afternm
.L.return.crypto_box_easy_afternm:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_detached
  .text
crypto_box_detached:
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
  .loc 1 26
  .loc 1 26
  .loc 1 27
  .loc 1 29
  .loc 1 29
  .loc 1 29
  .loc 1 29
  .loc 1 29
  lea crypto_box_BEFORENMBYTES(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 29
  .loc 1 29
  lea crypto_secretbox_KEYBYTES(%rip), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setle %al
  movzb %al, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call COMPILER_ASSERT
  .loc 1 30
  .loc 1 30
  .loc 1 30
  .loc 1 30
  mov $0, %rax
  push %rax
  .loc 1 30
  .loc 1 30
  sub $8, %rsp
  .loc 1 30
  lea -104(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 30
  lea -96(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 30
  lea -46(%rbp), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call crypto_box_beforenm
  add $8, %rsp
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.6
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  mov $1, %rax
  neg %rax
  jmp .L.return.crypto_box_detached
  jmp .L.end.6
.L.else.6:
.L.end.6:
  .loc 1 33
  .loc 1 33
  lea -4(%rbp), %rax
  push %rax
  .loc 1 33
  .loc 1 33
  sub $8, %rsp
  .loc 1 33
  .loc 1 33
  lea -46(%rbp), %rax
  push %rax
  .loc 1 33
  .loc 1 33
  lea -88(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 33
  .loc 1 33
  lea -80(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 33
  .loc 1 33
  lea -72(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 33
  .loc 1 33
  lea -64(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 33
  .loc 1 33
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
  call crypto_box_detached_afternm
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 34
  .loc 1 34
  .loc 1 34
  mov $42, %rax
  push %rax
  .loc 1 34
  lea -46(%rbp), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call sodium_memzero
  .loc 1 36
  .loc 1 36
  .loc 1 36
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_box_detached
.L.return.crypto_box_detached:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_box_detached_afternm
  .text
crypto_box_detached_afternm:
  push %rbp
  mov %rsp, %rbp
  sub $48, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %rdx, -24(%rbp)
  mov %rcx, -32(%rbp)
  mov %r8, -40(%rbp)
  mov %r9, -48(%rbp)
  .loc 1 17
  .loc 1 17
  .loc 1 17
  .loc 1 17
  .loc 1 17
  lea -48(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 17
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 17
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 17
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 17
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 17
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
  call crypto_secretbox_detached
  jmp .L.return.crypto_box_detached_afternm
.L.return.crypto_box_detached_afternm:
  mov %rbp, %rsp
  pop %rbp
  ret
