.file 1 "/home/javier/main.c"
  .globl crypto_kem_mlkem768_dec
  .text
crypto_kem_mlkem768_dec:
  push %rbp
  mov %rsp, %rbp
  sub $32, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %rdx, -24(%rbp)
  .loc 1 62
  .loc 1 62
  .loc 1 62
  .loc 1 62
  .loc 1 62
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 62
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 62
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call mlkem768_ref_dec
  jmp .L.return.crypto_kem_mlkem768_dec
.L.return.crypto_kem_mlkem768_dec:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_kem_mlkem768_enc_deterministic
  .text
crypto_kem_mlkem768_enc_deterministic:
  push %rbp
  mov %rsp, %rbp
  sub $32, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %rdx, -24(%rbp)
  mov %rcx, -32(%rbp)
  .loc 1 56
  .loc 1 56
  .loc 1 56
  .loc 1 56
  .loc 1 56
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 56
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 56
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 56
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  pop %rcx
  mov $0, %rax
  call mlkem768_ref_enc_deterministic
  jmp .L.return.crypto_kem_mlkem768_enc_deterministic
.L.return.crypto_kem_mlkem768_enc_deterministic:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_kem_mlkem768_enc
  .text
crypto_kem_mlkem768_enc:
  push %rbp
  mov %rsp, %rbp
  sub $32, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %rdx, -24(%rbp)
  .loc 1 49
  .loc 1 49
  .loc 1 49
  .loc 1 49
  .loc 1 49
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 49
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 49
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call mlkem768_ref_enc
  jmp .L.return.crypto_kem_mlkem768_enc
.L.return.crypto_kem_mlkem768_enc:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_kem_mlkem768_keypair
  .text
crypto_kem_mlkem768_keypair:
  push %rbp
  mov %rsp, %rbp
  sub $16, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  .loc 1 43
  .loc 1 43
  .loc 1 43
  .loc 1 43
  .loc 1 43
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 43
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call mlkem768_ref_keypair
  jmp .L.return.crypto_kem_mlkem768_keypair
.L.return.crypto_kem_mlkem768_keypair:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_kem_mlkem768_seed_keypair
  .text
crypto_kem_mlkem768_seed_keypair:
  push %rbp
  mov %rsp, %rbp
  sub $32, %rsp
  mov %rdi, -8(%rbp)
  mov %rsi, -16(%rbp)
  mov %rdx, -24(%rbp)
  .loc 1 37
  .loc 1 37
  .loc 1 37
  .loc 1 37
  .loc 1 37
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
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
  pop %rdx
  mov $0, %rax
  call mlkem768_ref_seed_keypair
  jmp .L.return.crypto_kem_mlkem768_seed_keypair
.L.return.crypto_kem_mlkem768_seed_keypair:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_kem_mlkem768_seedbytes
  .text
crypto_kem_mlkem768_seedbytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  lea crypto_kem_mlkem768_SEEDBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_kem_mlkem768_seedbytes
.L.return.crypto_kem_mlkem768_seedbytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_kem_mlkem768_sharedsecretbytes
  .text
crypto_kem_mlkem768_sharedsecretbytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 25
  .loc 1 25
  .loc 1 25
  .loc 1 25
  lea crypto_kem_mlkem768_SHAREDSECRETBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_kem_mlkem768_sharedsecretbytes
.L.return.crypto_kem_mlkem768_sharedsecretbytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_kem_mlkem768_ciphertextbytes
  .text
crypto_kem_mlkem768_ciphertextbytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 19
  .loc 1 19
  .loc 1 19
  .loc 1 19
  lea crypto_kem_mlkem768_CIPHERTEXTBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_kem_mlkem768_ciphertextbytes
.L.return.crypto_kem_mlkem768_ciphertextbytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_kem_mlkem768_secretkeybytes
  .text
crypto_kem_mlkem768_secretkeybytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 13
  .loc 1 13
  .loc 1 13
  .loc 1 13
  lea crypto_kem_mlkem768_SECRETKEYBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_kem_mlkem768_secretkeybytes
.L.return.crypto_kem_mlkem768_secretkeybytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl crypto_kem_mlkem768_publickeybytes
  .text
crypto_kem_mlkem768_publickeybytes:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 7
  .loc 1 7
  .loc 1 7
  .loc 1 7
  lea crypto_kem_mlkem768_PUBLICKEYBYTES(%rip), %rax
  movsxd (%rax), %rax
  jmp .L.return.crypto_kem_mlkem768_publickeybytes
.L.return.crypto_kem_mlkem768_publickeybytes:
  mov %rbp, %rsp
  pop %rbp
  ret
