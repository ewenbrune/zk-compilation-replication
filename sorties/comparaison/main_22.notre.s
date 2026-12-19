.file 1 "/home/javier/main.c"
  .globl keccak_round_constants
  .align 8
  .data
keccak_round_constants:
  .byte 1
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 130
  .byte 128
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 255
  .byte 255
  .byte 255
  .byte 255
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 255
  .byte 255
  .byte 255
  .byte 255
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 139
  .byte 128
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 1
  .byte 0
  .byte 0
  .byte 128
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 255
  .byte 255
  .byte 255
  .byte 255
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 255
  .byte 255
  .byte 255
  .byte 255
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 138
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 136
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 9
  .byte 128
  .byte 0
  .byte 128
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 10
  .byte 0
  .byte 0
  .byte 128
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 139
  .byte 128
  .byte 0
  .byte 128
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 255
  .byte 255
  .byte 255
  .byte 255
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 255
  .byte 255
  .byte 255
  .byte 255
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 255
  .byte 255
  .byte 255
  .byte 255
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 255
  .byte 255
  .byte 255
  .byte 255
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 255
  .byte 255
  .byte 255
  .byte 255
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 10
  .byte 128
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 255
  .byte 255
  .byte 255
  .byte 255
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 255
  .byte 255
  .byte 255
  .byte 255
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 255
  .byte 255
  .byte 255
  .byte 255
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 1
  .byte 0
  .byte 0
  .byte 128
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 255
  .byte 255
  .byte 255
  .byte 255
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .globl keccak1600_ref_extract_bytes
  .text
keccak1600_ref_extract_bytes:
  push %rbp
  mov %rsp, %rbp
  sub $32, %rsp
  mov %rdi, -16(%rbp)
  mov %rsi, -24(%rbp)
  mov %edx, -28(%rbp)
  mov %ecx, -32(%rbp)
  .loc 1 444
  .loc 1 444
  .loc 1 444
  .loc 1 444
  .loc 1 444
  mov $8, %rcx
  lea -8(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 444
  lea -8(%rbp), %rax
  push %rax
  .loc 1 444
  .loc 1 444
  .loc 1 444
  lea -16(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 446
  .loc 1 446
  .loc 1 446
  lea -32(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 446
  .loc 1 446
  .loc 1 446
  .loc 1 446
  .loc 1 446
  mov $1, %rax
  push %rax
  .loc 1 446
  .loc 1 446
  lea -28(%rbp), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 446
  .loc 1 446
  lea -8(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 446
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call memcpy
.L.return.keccak1600_ref_extract_bytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl keccak1600_ref_xor_bytes
  .text
keccak1600_ref_xor_bytes:
  push %rbp
  mov %rsp, %rbp
  sub $64, %rsp
  mov %rdi, -40(%rbp)
  mov %rsi, -48(%rbp)
  mov %edx, -52(%rbp)
  mov %ecx, -56(%rbp)
  .loc 1 433
  .loc 1 433
  .loc 1 433
  .loc 1 433
  .loc 1 433
  mov $8, %rcx
  lea -32(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 433
  lea -32(%rbp), %rax
  push %rax
  .loc 1 433
  .loc 1 433
  .loc 1 433
  lea -40(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 434
  .loc 1 436
  .loc 1 436
  .loc 1 436
  lea -20(%rbp), %rax
  push %rax
  .loc 1 436
  .loc 1 436
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
.L.begin.1:
  .loc 1 436
  .loc 1 436
  .loc 1 436
  lea -56(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 436
  .loc 1 436
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..8
  .loc 1 437
  .loc 1 437
  .loc 1 437
  .loc 1 437
  lea -8(%rbp), %rax
  push %rax
  .loc 1 437
  .loc 1 437
  .loc 1 437
  .loc 1 437
  .loc 1 437
  .loc 1 437
  .loc 1 437
  mov $1, %rax
  push %rax
  .loc 1 437
  .loc 1 437
  .loc 1 437
  .loc 1 437
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 437
  .loc 1 437
  lea -52(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 437
  .loc 1 437
  lea -32(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 437
  .loc 1 437
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 437
  .loc 1 437
  .loc 1 437
  .loc 1 437
  .loc 1 437
  .loc 1 437
  .loc 1 437
  .loc 1 437
  .loc 1 437
  mov $1, %rax
  push %rax
  .loc 1 437
  .loc 1 437
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 437
  .loc 1 437
  lea -48(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  push %rax
  .loc 1 437
  .loc 1 437
  .loc 1 437
  lea -8(%rbp), %rax
  mov (%rax), %rax
  movzbl (%rax), %eax
  pop %rdi
  xor %rdi, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
.L..9:
  .loc 1 436
  .loc 1 436
  .loc 1 436
  .loc 1 436
  mov $-1, %rax
  push %rax
  .loc 1 436
  .loc 1 436
  .loc 1 436
  lea -16(%rbp), %rax
  push %rax
  .loc 1 436
  .loc 1 436
  lea -20(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 436
  .loc 1 436
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 436
  .loc 1 436
  .loc 1 436
  .loc 1 436
  mov $1, %rax
  push %rax
  .loc 1 436
  .loc 1 436
  .loc 1 436
  lea -16(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  pop %rdi
  add %edi, %eax
  jmp .L.begin.1
.L..8:
.L.return.keccak1600_ref_xor_bytes:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl keccak1600_ref_init
  .text
keccak1600_ref_init:
  push %rbp
  mov %rsp, %rbp
  sub $16, %rsp
  mov %rdi, -8(%rbp)
  .loc 1 427
  .loc 1 427
  .loc 1 427
  .loc 1 427
  lea KECCAK1600_STATEBYTES(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 427
  mov $0, %rax
  push %rax
  .loc 1 427
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call memset
.L.return.keccak1600_ref_init:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl keccak1600_ref_permute_12
  .text
keccak1600_ref_permute_12:
  push %rbp
  mov %rsp, %rbp
  sub $240, %rsp
  mov %rdi, -232(%rbp)
  .loc 1 410
  .loc 1 410
  .loc 1 411
  .loc 1 413
  .loc 1 413
  .loc 1 413
  lea -20(%rbp), %rax
  push %rax
  .loc 1 413
  .loc 1 413
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
.L.begin.2:
  .loc 1 413
  .loc 1 413
  .loc 1 413
  mov $25, %rax
  push %rax
  .loc 1 413
  .loc 1 413
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setb %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..4
  .loc 1 414
  .loc 1 414
  .loc 1 414
  .loc 1 414
  .loc 1 414
  .loc 1 414
  .loc 1 414
  .loc 1 414
  mov $8, %rax
  push %rax
  .loc 1 414
  .loc 1 414
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  mov %eax, %eax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 414
  .loc 1 414
  lea -224(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 414
  .loc 1 414
  sub $8, %rsp
  .loc 1 414
  .loc 1 414
  .loc 1 414
  .loc 1 414
  .loc 1 414
  mov $1, %rax
  push %rax
  .loc 1 414
  .loc 1 414
  .loc 1 414
  .loc 1 414
  mov $8, %rax
  push %rax
  .loc 1 414
  .loc 1 414
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  imul %edi, %eax
  mov %eax, %eax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 414
  .loc 1 414
  .loc 1 414
  lea -232(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call LOAD64_LE
  add $8, %rsp
  movsxd %eax, %rax
  pop %rdi
  mov %rax, (%rdi)
.L..5:
  .loc 1 413
  .loc 1 413
  .loc 1 413
  .loc 1 413
  mov $-1, %rax
  push %rax
  .loc 1 413
  .loc 1 413
  .loc 1 413
  lea -16(%rbp), %rax
  push %rax
  .loc 1 413
  .loc 1 413
  lea -20(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 413
  .loc 1 413
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 413
  .loc 1 413
  .loc 1 413
  .loc 1 413
  mov $1, %rax
  push %rax
  .loc 1 413
  .loc 1 413
  .loc 1 413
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
.L..4:
  .loc 1 417
  .loc 1 417
  .loc 1 417
  .loc 1 417
  lea -224(%rbp), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call keccakf_12_rounds
  .loc 1 419
  .loc 1 419
  .loc 1 419
  lea -20(%rbp), %rax
  push %rax
  .loc 1 419
  .loc 1 419
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
.L.begin.3:
  .loc 1 419
  .loc 1 419
  .loc 1 419
  mov $25, %rax
  push %rax
  .loc 1 419
  .loc 1 419
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setb %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..6
  .loc 1 420
  .loc 1 420
  .loc 1 420
  .loc 1 420
  .loc 1 420
  .loc 1 420
  .loc 1 420
  .loc 1 420
  .loc 1 420
  mov $8, %rax
  push %rax
  .loc 1 420
  .loc 1 420
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  mov %eax, %eax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 420
  .loc 1 420
  lea -224(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  mov (%rax), %rax
  push %rax
  .loc 1 420
  .loc 1 420
  .loc 1 420
  .loc 1 420
  .loc 1 420
  mov $1, %rax
  push %rax
  .loc 1 420
  .loc 1 420
  .loc 1 420
  .loc 1 420
  mov $8, %rax
  push %rax
  .loc 1 420
  .loc 1 420
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  imul %edi, %eax
  mov %eax, %eax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 420
  .loc 1 420
  .loc 1 420
  lea -232(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call STORE64_LE
.L..7:
  .loc 1 419
  .loc 1 419
  .loc 1 419
  .loc 1 419
  mov $-1, %rax
  push %rax
  .loc 1 419
  .loc 1 419
  .loc 1 419
  lea -8(%rbp), %rax
  push %rax
  .loc 1 419
  .loc 1 419
  lea -20(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 419
  .loc 1 419
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 419
  .loc 1 419
  .loc 1 419
  .loc 1 419
  mov $1, %rax
  push %rax
  .loc 1 419
  .loc 1 419
  .loc 1 419
  lea -8(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  pop %rdi
  add %edi, %eax
  jmp .L.begin.3
.L..6:
.L.return.keccak1600_ref_permute_12:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl keccak1600_ref_permute_24
  .text
keccak1600_ref_permute_24:
  push %rbp
  mov %rsp, %rbp
  sub $240, %rsp
  mov %rdi, -232(%rbp)
  .loc 1 393
  .loc 1 393
  .loc 1 394
  .loc 1 396
  .loc 1 396
  .loc 1 396
  lea -20(%rbp), %rax
  push %rax
  .loc 1 396
  .loc 1 396
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
.L.begin.4:
  .loc 1 396
  .loc 1 396
  .loc 1 396
  mov $25, %rax
  push %rax
  .loc 1 396
  .loc 1 396
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setb %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..0
  .loc 1 397
  .loc 1 397
  .loc 1 397
  .loc 1 397
  .loc 1 397
  .loc 1 397
  .loc 1 397
  .loc 1 397
  mov $8, %rax
  push %rax
  .loc 1 397
  .loc 1 397
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  mov %eax, %eax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 397
  .loc 1 397
  lea -224(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 397
  .loc 1 397
  sub $8, %rsp
  .loc 1 397
  .loc 1 397
  .loc 1 397
  .loc 1 397
  .loc 1 397
  mov $1, %rax
  push %rax
  .loc 1 397
  .loc 1 397
  .loc 1 397
  .loc 1 397
  mov $8, %rax
  push %rax
  .loc 1 397
  .loc 1 397
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  imul %edi, %eax
  mov %eax, %eax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 397
  .loc 1 397
  .loc 1 397
  lea -232(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call LOAD64_LE
  add $8, %rsp
  movsxd %eax, %rax
  pop %rdi
  mov %rax, (%rdi)
.L..1:
  .loc 1 396
  .loc 1 396
  .loc 1 396
  .loc 1 396
  mov $-1, %rax
  push %rax
  .loc 1 396
  .loc 1 396
  .loc 1 396
  lea -16(%rbp), %rax
  push %rax
  .loc 1 396
  .loc 1 396
  lea -20(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 396
  .loc 1 396
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 396
  .loc 1 396
  .loc 1 396
  .loc 1 396
  mov $1, %rax
  push %rax
  .loc 1 396
  .loc 1 396
  .loc 1 396
  lea -16(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  pop %rdi
  add %edi, %eax
  jmp .L.begin.4
.L..0:
  .loc 1 400
  .loc 1 400
  .loc 1 400
  .loc 1 400
  lea -224(%rbp), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call keccakf_24_rounds
  .loc 1 402
  .loc 1 402
  .loc 1 402
  lea -20(%rbp), %rax
  push %rax
  .loc 1 402
  .loc 1 402
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
.L.begin.5:
  .loc 1 402
  .loc 1 402
  .loc 1 402
  mov $25, %rax
  push %rax
  .loc 1 402
  .loc 1 402
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setb %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..2
  .loc 1 403
  .loc 1 403
  .loc 1 403
  .loc 1 403
  .loc 1 403
  .loc 1 403
  .loc 1 403
  .loc 1 403
  .loc 1 403
  mov $8, %rax
  push %rax
  .loc 1 403
  .loc 1 403
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  mov %eax, %eax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 403
  .loc 1 403
  lea -224(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  mov (%rax), %rax
  push %rax
  .loc 1 403
  .loc 1 403
  .loc 1 403
  .loc 1 403
  .loc 1 403
  mov $1, %rax
  push %rax
  .loc 1 403
  .loc 1 403
  .loc 1 403
  .loc 1 403
  mov $8, %rax
  push %rax
  .loc 1 403
  .loc 1 403
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  imul %edi, %eax
  mov %eax, %eax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 403
  .loc 1 403
  .loc 1 403
  lea -232(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call STORE64_LE
.L..3:
  .loc 1 402
  .loc 1 402
  .loc 1 402
  .loc 1 402
  mov $-1, %rax
  push %rax
  .loc 1 402
  .loc 1 402
  .loc 1 402
  lea -8(%rbp), %rax
  push %rax
  .loc 1 402
  .loc 1 402
  lea -20(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 402
  .loc 1 402
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 402
  .loc 1 402
  .loc 1 402
  .loc 1 402
  mov $1, %rax
  push %rax
  .loc 1 402
  .loc 1 402
  .loc 1 402
  lea -8(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  pop %rdi
  add %edi, %eax
  jmp .L.begin.5
.L..2:
.L.return.keccak1600_ref_permute_24:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl keccakf_12_rounds
  .text
keccakf_12_rounds:
  push %rbp
  mov %rsp, %rbp
  sub $16, %rsp
  mov %rdi, -16(%rbp)
  .loc 1 367
  .loc 1 367
  .loc 1 367
  .loc 1 367
  .loc 1 367
  mov $8, %rcx
  lea -8(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 367
  lea -8(%rbp), %rax
  push %rax
  .loc 1 367
  .loc 1 367
  lea -16(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 369
  .loc 1 369
  lea KECCAK_DECLARE_STATE(%rip), %rax
  movsxd (%rax), %rax
  .loc 1 371
  .loc 1 371
  .loc 1 371
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 371
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call KECCAK_COPY_FROM_STATE
  .loc 1 372
  .loc 1 372
  lea KECCAK_PREPARE_THETA(%rip), %rax
  movsxd (%rax), %rax
  .loc 1 374
  .loc 1 374
  .loc 1 374
  lea E(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 374
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 374
  mov $12, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call KECCAK_THETA_RHO_PI_CHI_IOTA_PRE
  .loc 1 375
  .loc 1 375
  .loc 1 375
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 375
  lea E(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 375
  mov $13, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call KECCAK_THETA_RHO_PI_CHI_IOTA_PRE
  .loc 1 376
  .loc 1 376
  .loc 1 376
  lea E(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 376
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 376
  mov $14, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call KECCAK_THETA_RHO_PI_CHI_IOTA_PRE
  .loc 1 377
  .loc 1 377
  .loc 1 377
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 377
  lea E(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 377
  mov $15, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call KECCAK_THETA_RHO_PI_CHI_IOTA_PRE
  .loc 1 378
  .loc 1 378
  .loc 1 378
  lea E(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 378
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 378
  mov $16, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call KECCAK_THETA_RHO_PI_CHI_IOTA_PRE
  .loc 1 379
  .loc 1 379
  .loc 1 379
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 379
  lea E(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 379
  mov $17, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call KECCAK_THETA_RHO_PI_CHI_IOTA_PRE
  .loc 1 380
  .loc 1 380
  .loc 1 380
  lea E(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 380
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 380
  mov $18, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call KECCAK_THETA_RHO_PI_CHI_IOTA_PRE
  .loc 1 381
  .loc 1 381
  .loc 1 381
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 381
  lea E(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 381
  mov $19, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call KECCAK_THETA_RHO_PI_CHI_IOTA_PRE
  .loc 1 382
  .loc 1 382
  .loc 1 382
  lea E(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 382
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 382
  mov $20, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call KECCAK_THETA_RHO_PI_CHI_IOTA_PRE
  .loc 1 383
  .loc 1 383
  .loc 1 383
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 383
  lea E(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 383
  mov $21, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call KECCAK_THETA_RHO_PI_CHI_IOTA_PRE
  .loc 1 384
  .loc 1 384
  .loc 1 384
  lea E(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 384
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 384
  mov $22, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call KECCAK_THETA_RHO_PI_CHI_IOTA_PRE
  .loc 1 385
  .loc 1 385
  .loc 1 385
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 385
  lea E(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 385
  mov $23, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call KECCAK_THETA_RHO_PI_CHI_IOTA
  .loc 1 387
  .loc 1 387
  .loc 1 387
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 387
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call KECCAK_COPY_TO_STATE
.L.return.keccakf_12_rounds:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl keccakf_24_rounds
  .text
keccakf_24_rounds:
  push %rbp
  mov %rsp, %rbp
  sub $16, %rsp
  mov %rdi, -16(%rbp)
  .loc 1 329
  .loc 1 329
  .loc 1 329
  .loc 1 329
  .loc 1 329
  mov $8, %rcx
  lea -8(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 329
  lea -8(%rbp), %rax
  push %rax
  .loc 1 329
  .loc 1 329
  lea -16(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 331
  .loc 1 331
  lea KECCAK_DECLARE_STATE(%rip), %rax
  movsxd (%rax), %rax
  .loc 1 333
  .loc 1 333
  .loc 1 333
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 333
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call KECCAK_COPY_FROM_STATE
  .loc 1 334
  .loc 1 334
  lea KECCAK_PREPARE_THETA(%rip), %rax
  movsxd (%rax), %rax
  .loc 1 336
  .loc 1 336
  .loc 1 336
  lea E(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 336
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 336
  mov $0, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call KECCAK_THETA_RHO_PI_CHI_IOTA_PRE
  .loc 1 337
  .loc 1 337
  .loc 1 337
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 337
  lea E(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 337
  mov $1, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call KECCAK_THETA_RHO_PI_CHI_IOTA_PRE
  .loc 1 338
  .loc 1 338
  .loc 1 338
  lea E(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 338
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 338
  mov $2, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call KECCAK_THETA_RHO_PI_CHI_IOTA_PRE
  .loc 1 339
  .loc 1 339
  .loc 1 339
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 339
  lea E(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 339
  mov $3, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call KECCAK_THETA_RHO_PI_CHI_IOTA_PRE
  .loc 1 340
  .loc 1 340
  .loc 1 340
  lea E(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 340
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 340
  mov $4, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call KECCAK_THETA_RHO_PI_CHI_IOTA_PRE
  .loc 1 341
  .loc 1 341
  .loc 1 341
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 341
  lea E(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 341
  mov $5, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call KECCAK_THETA_RHO_PI_CHI_IOTA_PRE
  .loc 1 342
  .loc 1 342
  .loc 1 342
  lea E(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 342
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 342
  mov $6, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call KECCAK_THETA_RHO_PI_CHI_IOTA_PRE
  .loc 1 343
  .loc 1 343
  .loc 1 343
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 343
  lea E(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 343
  mov $7, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call KECCAK_THETA_RHO_PI_CHI_IOTA_PRE
  .loc 1 344
  .loc 1 344
  .loc 1 344
  lea E(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 344
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 344
  mov $8, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call KECCAK_THETA_RHO_PI_CHI_IOTA_PRE
  .loc 1 345
  .loc 1 345
  .loc 1 345
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 345
  lea E(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 345
  mov $9, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call KECCAK_THETA_RHO_PI_CHI_IOTA_PRE
  .loc 1 346
  .loc 1 346
  .loc 1 346
  lea E(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 346
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 346
  mov $10, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call KECCAK_THETA_RHO_PI_CHI_IOTA_PRE
  .loc 1 347
  .loc 1 347
  .loc 1 347
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 347
  lea E(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 347
  mov $11, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call KECCAK_THETA_RHO_PI_CHI_IOTA_PRE
  .loc 1 348
  .loc 1 348
  .loc 1 348
  lea E(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 348
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 348
  mov $12, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call KECCAK_THETA_RHO_PI_CHI_IOTA_PRE
  .loc 1 349
  .loc 1 349
  .loc 1 349
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 349
  lea E(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 349
  mov $13, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call KECCAK_THETA_RHO_PI_CHI_IOTA_PRE
  .loc 1 350
  .loc 1 350
  .loc 1 350
  lea E(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 350
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 350
  mov $14, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call KECCAK_THETA_RHO_PI_CHI_IOTA_PRE
  .loc 1 351
  .loc 1 351
  .loc 1 351
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 351
  lea E(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 351
  mov $15, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call KECCAK_THETA_RHO_PI_CHI_IOTA_PRE
  .loc 1 352
  .loc 1 352
  .loc 1 352
  lea E(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 352
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 352
  mov $16, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call KECCAK_THETA_RHO_PI_CHI_IOTA_PRE
  .loc 1 353
  .loc 1 353
  .loc 1 353
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 353
  lea E(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 353
  mov $17, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call KECCAK_THETA_RHO_PI_CHI_IOTA_PRE
  .loc 1 354
  .loc 1 354
  .loc 1 354
  lea E(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 354
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 354
  mov $18, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call KECCAK_THETA_RHO_PI_CHI_IOTA_PRE
  .loc 1 355
  .loc 1 355
  .loc 1 355
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 355
  lea E(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 355
  mov $19, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call KECCAK_THETA_RHO_PI_CHI_IOTA_PRE
  .loc 1 356
  .loc 1 356
  .loc 1 356
  lea E(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 356
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 356
  mov $20, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call KECCAK_THETA_RHO_PI_CHI_IOTA_PRE
  .loc 1 357
  .loc 1 357
  .loc 1 357
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 357
  lea E(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 357
  mov $21, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call KECCAK_THETA_RHO_PI_CHI_IOTA_PRE
  .loc 1 358
  .loc 1 358
  .loc 1 358
  lea E(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 358
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 358
  mov $22, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call KECCAK_THETA_RHO_PI_CHI_IOTA_PRE
  .loc 1 359
  .loc 1 359
  .loc 1 359
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 359
  lea E(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 359
  mov $23, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call KECCAK_THETA_RHO_PI_CHI_IOTA
  .loc 1 361
  .loc 1 361
  .loc 1 361
  lea A(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 361
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call KECCAK_COPY_TO_STATE
.L.return.keccakf_24_rounds:
  mov %rbp, %rsp
  pop %rbp
  ret
