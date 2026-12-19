.file 1 "/home/javier/main.c"
  .globl crypto_kdf_blake2b_derive_from_key
  .text
crypto_kdf_blake2b_derive_from_key:
  push %rbp
  mov %rsp, %rbp
  sub $128, %rsp
  mov %rdi, -96(%rbp)
  mov %esi, -100(%rbp)
  mov %rdx, -112(%rbp)
  mov %rcx, -120(%rbp)
  mov %r8, -128(%rbp)
  .loc 1 36
  .loc 1 36
  .loc 1 37
  .loc 1 39
  .loc 1 39
  .loc 1 39
  lea crypto_kdf_blake2b_CONTEXTBYTES(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 39
  lea -120(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 39
  lea -84(%rbp), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call memcpy
  .loc 1 40
  .loc 1 40
  .loc 1 40
  .loc 1 40
  .loc 1 40
  lea crypto_kdf_blake2b_CONTEXTBYTES(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 40
  .loc 1 40
  mov $42, %rax
  pop %rdi
  sub %edi, %eax
  push %rax
  .loc 1 40
  mov $0, %rax
  push %rax
  .loc 1 40
  .loc 1 40
  .loc 1 40
  .loc 1 40
  .loc 1 40
  mov $1, %rax
  push %rax
  .loc 1 40
  .loc 1 40
  lea crypto_kdf_blake2b_CONTEXTBYTES(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 40
  .loc 1 40
  lea -84(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call memset
  .loc 1 41
  .loc 1 41
  .loc 1 41
  lea -112(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 41
  lea -42(%rbp), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call STORE64_LE
  .loc 1 42
  .loc 1 42
  .loc 1 42
  .loc 1 42
  .loc 1 42
  mov $8, %rax
  push %rax
  .loc 1 42
  .loc 1 42
  mov $42, %rax
  pop %rdi
  sub %edi, %eax
  push %rax
  .loc 1 42
  mov $0, %rax
  push %rax
  .loc 1 42
  .loc 1 42
  .loc 1 42
  .loc 1 42
  .loc 1 42
  mov $1, %rax
  push %rax
  .loc 1 42
  .loc 1 42
  mov $8, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 42
  .loc 1 42
  lea -42(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call memset
  .loc 1 43
  .loc 1 43
  .loc 1 43
  .loc 1 43
  .loc 1 43
  lea crypto_kdf_blake2b_BYTES_MIN(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 43
  .loc 1 43
  lea -100(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.2
  .loc 1 44
  .loc 1 44
  .loc 1 44
  lea -100(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 44
  .loc 1 44
  lea crypto_kdf_blake2b_BYTES_MAX(%rip), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.2
  mov $0, %rax
  jmp .L.end.2
.L.true.2:
  mov $1, %rax
.L.end.2:
  cmp $0, %rax
  je  .L.else.1
  .loc 1 45
  .loc 1 45
  .loc 1 45
  lea errno(%rip), %rax
  push %rax
  .loc 1 45
  .loc 1 45
  lea EINVAL(%rip), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 46
  .loc 1 46
  .loc 1 46
  .loc 1 46
  .loc 1 46
  mov $1, %rax
  neg %rax
  jmp .L.return.crypto_kdf_blake2b_derive_from_key
  jmp .L.end.1
.L.else.1:
.L.end.1:
  .loc 1 48
  .loc 1 48
  .loc 1 48
  .loc 1 51
  lea -84(%rbp), %rax
  push %rax
  .loc 1 51
  lea -42(%rbp), %rax
  push %rax
  .loc 1 50
  lea crypto_kdf_blake2b_KEYBYTES(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 50
  lea -128(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 49
  mov $0, %rax
  push %rax
  .loc 1 49
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 48
  lea -100(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 48
  lea -96(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  pop %rcx
  pop %r8
  pop %r9
  mov $0, %rax
  call crypto_generichash_blake2b_salt_personal
  add $16, %rsp
  jmp .L.return.crypto_kdf_blake2b_derive_from_key
.L.return.crypto_kdf_blake2b_derive_from_key:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_kdf_blake2b_keybytes
  .text
crypto_kdf_blake2b_keybytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 28
  .loc 1 28
  .loc 1 28
  .loc 1 28
  lea crypto_kdf_blake2b_KEYBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_kdf_blake2b_keybytes
.L.return.crypto_kdf_blake2b_keybytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_kdf_blake2b_contextbytes
  .text
crypto_kdf_blake2b_contextbytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 22
  .loc 1 22
  .loc 1 22
  .loc 1 22
  lea crypto_kdf_blake2b_CONTEXTBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_kdf_blake2b_contextbytes
.L.return.crypto_kdf_blake2b_contextbytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_kdf_blake2b_bytes_max
  .text
crypto_kdf_blake2b_bytes_max:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 16
  .loc 1 16
  .loc 1 16
  .loc 1 16
  lea crypto_kdf_blake2b_BYTES_MAX(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_kdf_blake2b_bytes_max
.L.return.crypto_kdf_blake2b_bytes_max:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_kdf_blake2b_bytes_min
  .text
crypto_kdf_blake2b_bytes_min:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 10
  .loc 1 10
  .loc 1 10
  .loc 1 10
  lea crypto_kdf_blake2b_BYTES_MIN(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_kdf_blake2b_bytes_min
.L.return.crypto_kdf_blake2b_bytes_min:
  mov %rbp, %rsp
  pop %rbp
  ret
