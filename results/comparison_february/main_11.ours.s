.file 1 "/home/javier/main.c"
  .globl crypto_kdf_keygen
  .text
crypto_kdf_keygen:
  push %rbp
  mov %rsp, %rbp
  sub $16, %rsp
  mov %rdi, -8(%rbp)
  .loc 1 48
  .loc 1 48
  .loc 1 48
  .loc 1 48
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 48
  lea crypto_kdf_KEYBYTES(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rsi
  pop %rdi
  mov $0, %rax
  call randombytes_buf
.L.return.crypto_kdf_keygen:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_kdf_derive_from_key
  .text
crypto_kdf_derive_from_key:
  push %rbp
  mov %rsp, %rbp
  sub $48, %rsp
  mov %rdi, -8(%rbp)
  mov %esi, -12(%rbp)
  mov %rdx, -24(%rbp)
  mov %rcx, -32(%rbp)
  mov %r8, -40(%rbp)
  .loc 1 41
  .loc 1 41
  .loc 1 41
  .loc 1 41
  .loc 1 41
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 41
  lea -12(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 42
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 42
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 42
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %r8
  pop %rcx
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call crypto_kdf_blake2b_derive_from_key
  jmp .L.return.crypto_kdf_derive_from_key
.L.return.crypto_kdf_derive_from_key:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_kdf_keybytes
  .text
crypto_kdf_keybytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 32
  .loc 1 32
  .loc 1 32
  .loc 1 32
  lea crypto_kdf_KEYBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_kdf_keybytes
.L.return.crypto_kdf_keybytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_kdf_contextbytes
  .text
crypto_kdf_contextbytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 26
  .loc 1 26
  .loc 1 26
  .loc 1 26
  lea crypto_kdf_CONTEXTBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_kdf_contextbytes
.L.return.crypto_kdf_contextbytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_kdf_bytes_max
  .text
crypto_kdf_bytes_max:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 20
  .loc 1 20
  .loc 1 20
  .loc 1 20
  lea crypto_kdf_BYTES_MAX(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_kdf_bytes_max
.L.return.crypto_kdf_bytes_max:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_kdf_bytes_min
  .text
crypto_kdf_bytes_min:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 14
  .loc 1 14
  .loc 1 14
  .loc 1 14
  lea crypto_kdf_BYTES_MIN(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_kdf_bytes_min
.L.return.crypto_kdf_bytes_min:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_kdf_primitive
  .text
crypto_kdf_primitive:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 8
  .loc 1 8
  .loc 1 8
  .loc 1 8
  lea crypto_kdf_PRIMITIVE(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  jmp .L.return.crypto_kdf_primitive
.L.return.crypto_kdf_primitive:
  mov %rbp, %rsp
  pop %rbp
  ret
