.file 1 "/home/javier/main.c"
  .globl crypto_generichash_blake2b_keygen
  .text
crypto_generichash_blake2b_keygen:
  push %rbp
  mov %rsp, %rbp
  sub $16, %rsp
  mov %rdi, -8(%rbp)
  .loc 1 54
  .loc 1 54
  .loc 1 54
  .loc 1 54
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 54
  lea crypto_generichash_blake2b_KEYBYTES(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rsi
  pop %rdi
  mov $0, %rax
  call randombytes_buf
.L.return.crypto_generichash_blake2b_keygen:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_generichash_blake2b_statebytes
  .text
crypto_generichash_blake2b_statebytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 47
  .loc 1 47
  .loc 1 48
  .loc 1 48
  .loc 1 48
  .loc 1 48
  .loc 1 48
  .loc 1 48
  mov $63, %rax
  not %rax
  push %rax
  .loc 1 47
  .loc 1 47
  .loc 1 47
  .loc 1 47
  .loc 1 47
  mov $63, %rax
  push %rax
  .loc 1 47
  .loc 1 47
  mov $4, %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  and %rdi, %rax
  jmp .L.return.crypto_generichash_blake2b_statebytes
.L.return.crypto_generichash_blake2b_statebytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_generichash_blake2b_personalbytes
  .text
crypto_generichash_blake2b_personalbytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 41
  .loc 1 41
  .loc 1 41
  .loc 1 41
  lea crypto_generichash_blake2b_PERSONALBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_generichash_blake2b_personalbytes
.L.return.crypto_generichash_blake2b_personalbytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_generichash_blake2b_saltbytes
  .text
crypto_generichash_blake2b_saltbytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 36
  .loc 1 36
  .loc 1 36
  .loc 1 36
  lea crypto_generichash_blake2b_SALTBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_generichash_blake2b_saltbytes
.L.return.crypto_generichash_blake2b_saltbytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_generichash_blake2b_keybytes
  .text
crypto_generichash_blake2b_keybytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  lea crypto_generichash_blake2b_KEYBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_generichash_blake2b_keybytes
.L.return.crypto_generichash_blake2b_keybytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_generichash_blake2b_keybytes_max
  .text
crypto_generichash_blake2b_keybytes_max:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 26
  .loc 1 26
  .loc 1 26
  .loc 1 26
  lea crypto_generichash_blake2b_KEYBYTES_MAX(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_generichash_blake2b_keybytes_max
.L.return.crypto_generichash_blake2b_keybytes_max:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_generichash_blake2b_keybytes_min
  .text
crypto_generichash_blake2b_keybytes_min:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 21
  .loc 1 21
  .loc 1 21
  .loc 1 21
  lea crypto_generichash_blake2b_KEYBYTES_MIN(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_generichash_blake2b_keybytes_min
.L.return.crypto_generichash_blake2b_keybytes_min:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_generichash_blake2b_bytes
  .text
crypto_generichash_blake2b_bytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 16
  .loc 1 16
  .loc 1 16
  .loc 1 16
  lea crypto_generichash_blake2b_BYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_generichash_blake2b_bytes
.L.return.crypto_generichash_blake2b_bytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_generichash_blake2b_bytes_max
  .text
crypto_generichash_blake2b_bytes_max:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 11
  .loc 1 11
  .loc 1 11
  .loc 1 11
  lea crypto_generichash_blake2b_BYTES_MAX(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_generichash_blake2b_bytes_max
.L.return.crypto_generichash_blake2b_bytes_max:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_generichash_blake2b_bytes_min
  .text
crypto_generichash_blake2b_bytes_min:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 6
  .loc 1 6
  .loc 1 6
  .loc 1 6
  lea crypto_generichash_blake2b_BYTES_MIN(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_generichash_blake2b_bytes_min
.L.return.crypto_generichash_blake2b_bytes_min:
  mov %rbp, %rsp
  pop %rbp
  ret
