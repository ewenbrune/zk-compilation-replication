.file 1 "/home/javier/main.c"
  .globl crypto_kem_dec
  .text
crypto_kem_dec:
  push %rbp
  mov %rsp, %rbp
  sub $32, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %rdx, -24(%rbp)
  .loc 1 61
  .loc 1 61
  .loc 1 61
  .loc 1 61
  .loc 1 61
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 61
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 61
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call crypto_kem_xwing_dec
  jmp .L.return.crypto_kem_dec
.L.return.crypto_kem_dec:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_kem_enc
  .text
crypto_kem_enc:
  push %rbp
  mov %rsp, %rbp
  sub $32, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %rdx, -24(%rbp)
  .loc 1 55
  .loc 1 55
  .loc 1 55
  .loc 1 55
  .loc 1 55
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 55
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 55
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call crypto_kem_xwing_enc
  jmp .L.return.crypto_kem_enc
.L.return.crypto_kem_enc:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_kem_keypair
  .text
crypto_kem_keypair:
  push %rbp
  mov %rsp, %rbp
  sub $16, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  .loc 1 49
  .loc 1 49
  .loc 1 49
  .loc 1 49
  .loc 1 49
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 49
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rsi
  pop %rdi
  mov $0, %rax
  call crypto_kem_xwing_keypair
  jmp .L.return.crypto_kem_keypair
.L.return.crypto_kem_keypair:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_kem_seed_keypair
  .text
crypto_kem_seed_keypair:
  push %rbp
  mov %rsp, %rbp
  sub $32, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %rdx, -24(%rbp)
  .loc 1 43
  .loc 1 43
  .loc 1 43
  .loc 1 43
  .loc 1 43
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 43
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 43
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdx
  pop %rsi
  pop %rdi
  mov $0, %rax
  call crypto_kem_xwing_seed_keypair
  jmp .L.return.crypto_kem_seed_keypair
.L.return.crypto_kem_seed_keypair:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_kem_primitive
  .text
crypto_kem_primitive:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 36
  .loc 1 36
  .loc 1 36
  .loc 1 36
  lea crypto_kem_PRIMITIVE(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  jmp .L.return.crypto_kem_primitive
.L.return.crypto_kem_primitive:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_kem_seedbytes
  .text
crypto_kem_seedbytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 30
  .loc 1 30
  .loc 1 30
  .loc 1 30
  lea crypto_kem_SEEDBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_kem_seedbytes
.L.return.crypto_kem_seedbytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_kem_sharedsecretbytes
  .text
crypto_kem_sharedsecretbytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 24
  .loc 1 24
  .loc 1 24
  .loc 1 24
  lea crypto_kem_SHAREDSECRETBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_kem_sharedsecretbytes
.L.return.crypto_kem_sharedsecretbytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_kem_ciphertextbytes
  .text
crypto_kem_ciphertextbytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 18
  .loc 1 18
  .loc 1 18
  .loc 1 18
  lea crypto_kem_CIPHERTEXTBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_kem_ciphertextbytes
.L.return.crypto_kem_ciphertextbytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_kem_secretkeybytes
  .text
crypto_kem_secretkeybytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 12
  .loc 1 12
  .loc 1 12
  .loc 1 12
  lea crypto_kem_SECRETKEYBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_kem_secretkeybytes
.L.return.crypto_kem_secretkeybytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_kem_publickeybytes
  .text
crypto_kem_publickeybytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 6
  .loc 1 6
  .loc 1 6
  .loc 1 6
  lea crypto_kem_PUBLICKEYBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_kem_publickeybytes
.L.return.crypto_kem_publickeybytes:
  mov %rbp, %rsp
  pop %rbp
  ret
