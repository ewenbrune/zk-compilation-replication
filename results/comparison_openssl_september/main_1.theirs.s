.file 1 "/home/javier/main.c"
  .globl CRYPTO_secure_calloc
  .text
CRYPTO_secure_calloc:
  push %rbp
  mov %rsp, %rbp
  sub $32, %rsp
  mov %edi, -8(%rbp)
  mov %esi, -12(%rbp)
  mov %rdx, -24(%rbp)
  mov %ecx, -28(%rbp)
  .loc 1 88
  .loc 1 88
  .loc 1 90
  .loc 1 90
  .loc 1 90
  .loc 1 90
  .loc 1 90
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 90
  lea -12(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 90
  lea -4(%rbp), %rax
  push %rax
  .loc 1 90
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 90
  lea -28(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %r8
  pop %rcx
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call ossl_size_mul
  cmp $0, %rax
  sete %al
  movzx %al, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call ossl_unlikely
  cmp $0, %rax
  je  .L.else.1
  .loc 1 91
  .loc 1 91
  .loc 1 91
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  jmp .L.return.CRYPTO_secure_calloc
  jmp .L.end.1
.L.else.1:
.L.end.1:
  .loc 1 93
  .loc 1 93
  .loc 1 93
  .loc 1 93
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 93
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 93
  lea -28(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call CRYPTO_secure_zalloc
  movsxd %eax, %rax
  jmp .L.return.CRYPTO_secure_calloc
.L.return.CRYPTO_secure_calloc:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl CRYPTO_secure_malloc_array
  .text
CRYPTO_secure_malloc_array:
  push %rbp
  mov %rsp, %rbp
  sub $32, %rsp
  mov %edi, -8(%rbp)
  mov %esi, -12(%rbp)
  mov %rdx, -24(%rbp)
  mov %ecx, -28(%rbp)
  .loc 1 78
  .loc 1 78
  .loc 1 80
  .loc 1 80
  .loc 1 80
  .loc 1 80
  .loc 1 80
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 80
  lea -12(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 80
  lea -4(%rbp), %rax
  push %rax
  .loc 1 80
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 80
  lea -28(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %r8
  pop %rcx
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call ossl_size_mul
  cmp $0, %rax
  sete %al
  movzx %al, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call ossl_unlikely
  cmp $0, %rax
  je  .L.else.2
  .loc 1 81
  .loc 1 81
  .loc 1 81
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  jmp .L.return.CRYPTO_secure_malloc_array
  jmp .L.end.2
.L.else.2:
.L.end.2:
  .loc 1 83
  .loc 1 83
  .loc 1 83
  .loc 1 83
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 83
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 83
  lea -28(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call CRYPTO_secure_malloc
  movsxd %eax, %rax
  jmp .L.return.CRYPTO_secure_malloc_array
.L.return.CRYPTO_secure_malloc_array:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl CRYPTO_clear_realloc_array
  .text
CRYPTO_clear_realloc_array:
  push %rbp
  mov %rsp, %rbp
  sub $48, %rsp
  mov %rdi, -16(%rbp)
  mov %esi, -20(%rbp)
  mov %edx, -24(%rbp)
  mov %ecx, -28(%rbp)
  mov %r8, -40(%rbp)
  mov %r9d, -44(%rbp)
  .loc 1 66
  .loc 1 66
  .loc 1 66
  .loc 1 66
  .loc 1 66
  mov $4, %rcx
  lea -4(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 66
  lea -4(%rbp), %rax
  push %rax
  .loc 1 66
  .loc 1 66
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 68
  .loc 1 68
  .loc 1 69
  .loc 1 68
  .loc 1 68
  .loc 1 68
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 68
  lea -28(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 68
  lea -8(%rbp), %rax
  push %rax
  .loc 1 68
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 68
  lea -44(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %r8
  pop %rcx
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call ossl_size_mul
  cmp $0, %rax
  sete %al
  movzx %al, %rax
  cmp $0, %rax
  jne .L.true.4
  .loc 1 69
  .loc 1 69
  .loc 1 69
  lea -24(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 69
  lea -28(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 69
  lea -4(%rbp), %rax
  push %rax
  .loc 1 69
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 69
  lea -44(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %r8
  pop %rcx
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call ossl_size_mul
  cmp $0, %rax
  sete %al
  movzx %al, %rax
  cmp $0, %rax
  jne .L.true.4
  mov $0, %rax
  jmp .L.end.4
.L.true.4:
  mov $1, %rax
.L.end.4:
  push %rax
  pop %rdi
  mov $0, %rax
  call ossl_unlikely
  cmp $0, %rax
  je  .L.else.3
  .loc 1 70
  .loc 1 70
  .loc 1 70
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  jmp .L.return.CRYPTO_clear_realloc_array
  jmp .L.end.3
.L.else.3:
.L.end.3:
  .loc 1 72
  .loc 1 72
  .loc 1 72
  .loc 1 72
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 72
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 72
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 72
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 72
  lea -44(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %r8
  pop %rcx
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call CRYPTO_clear_realloc
  movsxd %eax, %rax
  jmp .L.return.CRYPTO_clear_realloc_array
.L.return.CRYPTO_clear_realloc_array:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl CRYPTO_realloc_array
  .text
CRYPTO_realloc_array:
  push %rbp
  mov %rsp, %rbp
  sub $48, %rsp
  mov %rdi, -16(%rbp)
  mov %esi, -20(%rbp)
  mov %edx, -24(%rbp)
  mov %rcx, -32(%rbp)
  mov %r8d, -36(%rbp)
  .loc 1 55
  .loc 1 55
  .loc 1 57
  .loc 1 57
  .loc 1 57
  .loc 1 57
  .loc 1 57
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 57
  lea -24(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 57
  lea -4(%rbp), %rax
  push %rax
  .loc 1 57
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 57
  lea -36(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %r8
  pop %rcx
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call ossl_size_mul
  cmp $0, %rax
  sete %al
  movzx %al, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call ossl_unlikely
  cmp $0, %rax
  je  .L.else.5
  .loc 1 58
  .loc 1 58
  .loc 1 58
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  jmp .L.return.CRYPTO_realloc_array
  jmp .L.end.5
.L.else.5:
.L.end.5:
  .loc 1 60
  .loc 1 60
  .loc 1 60
  .loc 1 60
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 60
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 60
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 60
  lea -36(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rcx
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call CRYPTO_realloc
  movsxd %eax, %rax
  jmp .L.return.CRYPTO_realloc_array
.L.return.CRYPTO_realloc_array:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl CRYPTO_aligned_alloc_array
  .text
CRYPTO_aligned_alloc_array:
  push %rbp
  mov %rsp, %rbp
  sub $48, %rsp
  mov %edi, -8(%rbp)
  mov %esi, -12(%rbp)
  mov %edx, -16(%rbp)
  mov %rcx, -24(%rbp)
  mov %r8, -32(%rbp)
  mov %r9d, -36(%rbp)
  .loc 1 41
  .loc 1 41
  .loc 1 43
  .loc 1 43
  .loc 1 43
  .loc 1 43
  .loc 1 43
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 43
  lea -12(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 43
  lea -4(%rbp), %rax
  push %rax
  .loc 1 43
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 43
  lea -36(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %r8
  pop %rcx
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call ossl_size_mul
  cmp $0, %rax
  sete %al
  movzx %al, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call ossl_unlikely
  cmp $0, %rax
  je  .L.else.6
  .loc 1 44
  .loc 1 44
  .loc 1 44
  .loc 1 44
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 44
  .loc 1 44
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 46
  .loc 1 46
  .loc 1 46
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  jmp .L.return.CRYPTO_aligned_alloc_array
  jmp .L.end.6
.L.else.6:
.L.end.6:
  .loc 1 49
  .loc 1 49
  .loc 1 49
  .loc 1 49
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 49
  lea -16(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 49
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 49
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 49
  lea -36(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %r8
  pop %rcx
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call CRYPTO_aligned_alloc
  movsxd %eax, %rax
  jmp .L.return.CRYPTO_aligned_alloc_array
.L.return.CRYPTO_aligned_alloc_array:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl CRYPTO_calloc
  .text
CRYPTO_calloc:
  push %rbp
  mov %rsp, %rbp
  sub $32, %rsp
  mov %edi, -8(%rbp)
  mov %esi, -12(%rbp)
  mov %rdx, -24(%rbp)
  mov %ecx, -28(%rbp)
  .loc 1 30
  .loc 1 30
  .loc 1 32
  .loc 1 32
  .loc 1 32
  .loc 1 32
  .loc 1 32
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 32
  lea -12(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 32
  lea -4(%rbp), %rax
  push %rax
  .loc 1 32
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 32
  lea -28(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %r8
  pop %rcx
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call ossl_size_mul
  cmp $0, %rax
  sete %al
  movzx %al, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call ossl_unlikely
  cmp $0, %rax
  je  .L.else.7
  .loc 1 33
  .loc 1 33
  .loc 1 33
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  jmp .L.return.CRYPTO_calloc
  jmp .L.end.7
.L.else.7:
.L.end.7:
  .loc 1 35
  .loc 1 35
  .loc 1 35
  .loc 1 35
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 35
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 35
  lea -28(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call CRYPTO_zalloc
  movsxd %eax, %rax
  jmp .L.return.CRYPTO_calloc
.L.return.CRYPTO_calloc:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl CRYPTO_malloc_array
  .text
CRYPTO_malloc_array:
  push %rbp
  mov %rsp, %rbp
  sub $32, %rsp
  mov %edi, -8(%rbp)
  mov %esi, -12(%rbp)
  mov %rdx, -24(%rbp)
  mov %ecx, -28(%rbp)
  .loc 1 20
  .loc 1 20
  .loc 1 22
  .loc 1 22
  .loc 1 22
  .loc 1 22
  .loc 1 22
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 22
  lea -12(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 22
  lea -4(%rbp), %rax
  push %rax
  .loc 1 22
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 22
  lea -28(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %r8
  pop %rcx
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call ossl_size_mul
  cmp $0, %rax
  sete %al
  movzx %al, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call ossl_unlikely
  cmp $0, %rax
  je  .L.else.8
  .loc 1 23
  .loc 1 23
  .loc 1 23
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  jmp .L.return.CRYPTO_malloc_array
  jmp .L.end.8
.L.else.8:
.L.end.8:
  .loc 1 25
  .loc 1 25
  .loc 1 25
  .loc 1 25
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 25
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 25
  lea -28(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call CRYPTO_malloc
  movsxd %eax, %rax
  jmp .L.return.CRYPTO_malloc_array
.L.return.CRYPTO_malloc_array:
  mov %rbp, %rsp
  pop %rbp
  ret
