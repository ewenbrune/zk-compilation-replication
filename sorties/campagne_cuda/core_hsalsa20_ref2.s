.file 1 "/home/javier/main.c"
  .globl crypto_core_hsalsa20
  .text
crypto_core_hsalsa20:
  push %rbp
  mov %rsp, %rbp
  sub $368, %rsp
  mov %rdi, -344(%rbp)
  mov %rsi, -352(%rbp)
  mov %rdx, -360(%rbp)
  mov %rcx, -368(%rbp)
  .loc 1 22
  .loc 1 23
  .loc 1 24
  .loc 1 26
  .loc 1 26
  .loc 1 26
  .loc 1 26
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 26
  .loc 1 26
  lea -368(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.1
  .loc 1 27
  .loc 1 27
  .loc 1 27
  lea -332(%rbp), %rax
  push %rax
  .loc 1 27
  .loc 1 27
  sub $8, %rsp
  .loc 1 27
  mov $1634760805, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call U32C
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 28
  .loc 1 28
  lea -312(%rbp), %rax
  push %rax
  .loc 1 28
  .loc 1 28
  sub $8, %rsp
  .loc 1 28
  mov $857760878, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call U32C
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 29
  .loc 1 29
  lea -292(%rbp), %rax
  push %rax
  .loc 1 29
  .loc 1 29
  sub $8, %rsp
  .loc 1 29
  mov $2036477234, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call U32C
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 30
  .loc 1 30
  lea -272(%rbp), %rax
  push %rax
  .loc 1 30
  .loc 1 30
  sub $8, %rsp
  .loc 1 30
  mov $1797285236, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call U32C
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.end.1
.L.else.1:
  .loc 1 32
  .loc 1 32
  .loc 1 32
  lea -332(%rbp), %rax
  push %rax
  .loc 1 32
  .loc 1 32
  sub $8, %rsp
  .loc 1 32
  .loc 1 32
  .loc 1 32
  .loc 1 32
  .loc 1 32
  mov $1, %rax
  push %rax
  .loc 1 32
  .loc 1 32
  mov $0, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 32
  .loc 1 32
  lea -368(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call LOAD32_LE
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 33
  .loc 1 33
  lea -312(%rbp), %rax
  push %rax
  .loc 1 33
  .loc 1 33
  sub $8, %rsp
  .loc 1 33
  .loc 1 33
  .loc 1 33
  .loc 1 33
  .loc 1 33
  mov $1, %rax
  push %rax
  .loc 1 33
  .loc 1 33
  mov $4, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 33
  .loc 1 33
  lea -368(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call LOAD32_LE
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 34
  .loc 1 34
  lea -292(%rbp), %rax
  push %rax
  .loc 1 34
  .loc 1 34
  sub $8, %rsp
  .loc 1 34
  .loc 1 34
  .loc 1 34
  .loc 1 34
  .loc 1 34
  mov $1, %rax
  push %rax
  .loc 1 34
  .loc 1 34
  mov $8, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 34
  .loc 1 34
  lea -368(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call LOAD32_LE
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 35
  .loc 1 35
  lea -272(%rbp), %rax
  push %rax
  .loc 1 35
  .loc 1 35
  sub $8, %rsp
  .loc 1 35
  .loc 1 35
  .loc 1 35
  .loc 1 35
  .loc 1 35
  mov $1, %rax
  push %rax
  .loc 1 35
  .loc 1 35
  mov $12, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 35
  .loc 1 35
  lea -368(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call LOAD32_LE
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
.L.end.1:
  .loc 1 37
  .loc 1 37
  lea -328(%rbp), %rax
  push %rax
  .loc 1 37
  .loc 1 37
  sub $8, %rsp
  .loc 1 37
  .loc 1 37
  .loc 1 37
  .loc 1 37
  .loc 1 37
  mov $1, %rax
  push %rax
  .loc 1 37
  .loc 1 37
  mov $0, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 37
  .loc 1 37
  lea -360(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call LOAD32_LE
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 38
  .loc 1 38
  lea -324(%rbp), %rax
  push %rax
  .loc 1 38
  .loc 1 38
  sub $8, %rsp
  .loc 1 38
  .loc 1 38
  .loc 1 38
  .loc 1 38
  .loc 1 38
  mov $1, %rax
  push %rax
  .loc 1 38
  .loc 1 38
  mov $4, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 38
  .loc 1 38
  lea -360(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call LOAD32_LE
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 39
  .loc 1 39
  lea -320(%rbp), %rax
  push %rax
  .loc 1 39
  .loc 1 39
  sub $8, %rsp
  .loc 1 39
  .loc 1 39
  .loc 1 39
  .loc 1 39
  .loc 1 39
  mov $1, %rax
  push %rax
  .loc 1 39
  .loc 1 39
  mov $8, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 39
  .loc 1 39
  lea -360(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call LOAD32_LE
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 40
  .loc 1 40
  lea -316(%rbp), %rax
  push %rax
  .loc 1 40
  .loc 1 40
  sub $8, %rsp
  .loc 1 40
  .loc 1 40
  .loc 1 40
  .loc 1 40
  .loc 1 40
  mov $1, %rax
  push %rax
  .loc 1 40
  .loc 1 40
  mov $12, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 40
  .loc 1 40
  lea -360(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call LOAD32_LE
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 41
  .loc 1 41
  lea -288(%rbp), %rax
  push %rax
  .loc 1 41
  .loc 1 41
  sub $8, %rsp
  .loc 1 41
  .loc 1 41
  .loc 1 41
  .loc 1 41
  .loc 1 41
  mov $1, %rax
  push %rax
  .loc 1 41
  .loc 1 41
  mov $16, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 41
  .loc 1 41
  lea -360(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call LOAD32_LE
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 42
  .loc 1 42
  lea -284(%rbp), %rax
  push %rax
  .loc 1 42
  .loc 1 42
  sub $8, %rsp
  .loc 1 42
  .loc 1 42
  .loc 1 42
  .loc 1 42
  .loc 1 42
  mov $1, %rax
  push %rax
  .loc 1 42
  .loc 1 42
  mov $20, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 42
  .loc 1 42
  lea -360(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call LOAD32_LE
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 43
  .loc 1 43
  lea -280(%rbp), %rax
  push %rax
  .loc 1 43
  .loc 1 43
  sub $8, %rsp
  .loc 1 43
  .loc 1 43
  .loc 1 43
  .loc 1 43
  .loc 1 43
  mov $1, %rax
  push %rax
  .loc 1 43
  .loc 1 43
  mov $24, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 43
  .loc 1 43
  lea -360(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call LOAD32_LE
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 44
  .loc 1 44
  lea -276(%rbp), %rax
  push %rax
  .loc 1 44
  .loc 1 44
  sub $8, %rsp
  .loc 1 44
  .loc 1 44
  .loc 1 44
  .loc 1 44
  .loc 1 44
  mov $1, %rax
  push %rax
  .loc 1 44
  .loc 1 44
  mov $28, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 44
  .loc 1 44
  lea -360(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call LOAD32_LE
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 45
  .loc 1 45
  lea -308(%rbp), %rax
  push %rax
  .loc 1 45
  .loc 1 45
  sub $8, %rsp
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
  lea -352(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call LOAD32_LE
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 46
  .loc 1 46
  lea -304(%rbp), %rax
  push %rax
  .loc 1 46
  .loc 1 46
  sub $8, %rsp
  .loc 1 46
  .loc 1 46
  .loc 1 46
  .loc 1 46
  .loc 1 46
  mov $1, %rax
  push %rax
  .loc 1 46
  .loc 1 46
  mov $4, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 46
  .loc 1 46
  lea -352(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call LOAD32_LE
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 47
  .loc 1 47
  lea -300(%rbp), %rax
  push %rax
  .loc 1 47
  .loc 1 47
  sub $8, %rsp
  .loc 1 47
  .loc 1 47
  .loc 1 47
  .loc 1 47
  .loc 1 47
  mov $1, %rax
  push %rax
  .loc 1 47
  .loc 1 47
  mov $8, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 47
  .loc 1 47
  lea -352(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call LOAD32_LE
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 48
  .loc 1 48
  lea -296(%rbp), %rax
  push %rax
  .loc 1 48
  .loc 1 48
  sub $8, %rsp
  .loc 1 48
  .loc 1 48
  .loc 1 48
  .loc 1 48
  .loc 1 48
  mov $1, %rax
  push %rax
  .loc 1 48
  .loc 1 48
  mov $12, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 48
  .loc 1 48
  lea -352(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call LOAD32_LE
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 50
  .loc 1 50
  .loc 1 50
  lea -268(%rbp), %rax
  push %rax
  .loc 1 50
  .loc 1 50
  lea ROUNDS(%rip), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %eax, (%rdi)
.L.begin.2:
  .loc 1 50
  .loc 1 50
  .loc 1 50
  lea -268(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 50
  .loc 1 50
  mov $0, %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..0
  .loc 1 51
  .loc 1 51
  .loc 1 51
  .loc 1 51
  lea -256(%rbp), %rax
  push %rax
  .loc 1 51
  .loc 1 51
  lea -316(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 51
  .loc 1 51
  lea -256(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 51
  .loc 1 51
  .loc 1 51
  .loc 1 51
  sub $8, %rsp
  .loc 1 51
  mov $7, %rax
  push %rax
  .loc 1 51
  .loc 1 51
  .loc 1 51
  lea -284(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 51
  .loc 1 51
  lea -332(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ROTL32
  add $8, %rsp
  push %rax
  .loc 1 51
  .loc 1 51
  .loc 1 51
  lea -256(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  xor %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 52
  .loc 1 52
  .loc 1 52
  lea -248(%rbp), %rax
  push %rax
  .loc 1 52
  .loc 1 52
  lea -300(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 52
  .loc 1 52
  lea -248(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 52
  .loc 1 52
  .loc 1 52
  .loc 1 52
  sub $8, %rsp
  .loc 1 52
  mov $9, %rax
  push %rax
  .loc 1 52
  .loc 1 52
  .loc 1 52
  lea -332(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 52
  .loc 1 52
  lea -316(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ROTL32
  add $8, %rsp
  push %rax
  .loc 1 52
  .loc 1 52
  .loc 1 52
  lea -248(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  xor %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 53
  .loc 1 53
  .loc 1 53
  lea -240(%rbp), %rax
  push %rax
  .loc 1 53
  .loc 1 53
  lea -284(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 53
  .loc 1 53
  lea -240(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 53
  .loc 1 53
  .loc 1 53
  .loc 1 53
  sub $8, %rsp
  .loc 1 53
  mov $13, %rax
  push %rax
  .loc 1 53
  .loc 1 53
  .loc 1 53
  lea -316(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 53
  .loc 1 53
  lea -300(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ROTL32
  add $8, %rsp
  push %rax
  .loc 1 53
  .loc 1 53
  .loc 1 53
  lea -240(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  xor %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 54
  .loc 1 54
  .loc 1 54
  lea -232(%rbp), %rax
  push %rax
  .loc 1 54
  .loc 1 54
  lea -332(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 54
  .loc 1 54
  lea -232(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 54
  .loc 1 54
  .loc 1 54
  .loc 1 54
  sub $8, %rsp
  .loc 1 54
  mov $18, %rax
  push %rax
  .loc 1 54
  .loc 1 54
  .loc 1 54
  lea -300(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 54
  .loc 1 54
  lea -284(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ROTL32
  add $8, %rsp
  push %rax
  .loc 1 54
  .loc 1 54
  .loc 1 54
  lea -232(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  xor %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 55
  .loc 1 55
  .loc 1 55
  lea -224(%rbp), %rax
  push %rax
  .loc 1 55
  .loc 1 55
  lea -296(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 55
  .loc 1 55
  lea -224(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 55
  .loc 1 55
  .loc 1 55
  .loc 1 55
  sub $8, %rsp
  .loc 1 55
  mov $7, %rax
  push %rax
  .loc 1 55
  .loc 1 55
  .loc 1 55
  lea -328(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 55
  .loc 1 55
  lea -312(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ROTL32
  add $8, %rsp
  push %rax
  .loc 1 55
  .loc 1 55
  .loc 1 55
  lea -224(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  xor %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 56
  .loc 1 56
  .loc 1 56
  lea -216(%rbp), %rax
  push %rax
  .loc 1 56
  .loc 1 56
  lea -280(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 56
  .loc 1 56
  lea -216(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 56
  .loc 1 56
  .loc 1 56
  .loc 1 56
  sub $8, %rsp
  .loc 1 56
  mov $9, %rax
  push %rax
  .loc 1 56
  .loc 1 56
  .loc 1 56
  lea -312(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 56
  .loc 1 56
  lea -296(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ROTL32
  add $8, %rsp
  push %rax
  .loc 1 56
  .loc 1 56
  .loc 1 56
  lea -216(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  xor %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 57
  .loc 1 57
  .loc 1 57
  lea -208(%rbp), %rax
  push %rax
  .loc 1 57
  .loc 1 57
  lea -328(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 57
  .loc 1 57
  lea -208(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 57
  .loc 1 57
  .loc 1 57
  .loc 1 57
  sub $8, %rsp
  .loc 1 57
  mov $13, %rax
  push %rax
  .loc 1 57
  .loc 1 57
  .loc 1 57
  lea -296(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 57
  .loc 1 57
  lea -280(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ROTL32
  add $8, %rsp
  push %rax
  .loc 1 57
  .loc 1 57
  .loc 1 57
  lea -208(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  xor %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 58
  .loc 1 58
  .loc 1 58
  lea -200(%rbp), %rax
  push %rax
  .loc 1 58
  .loc 1 58
  lea -312(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 58
  .loc 1 58
  lea -200(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 58
  .loc 1 58
  .loc 1 58
  .loc 1 58
  sub $8, %rsp
  .loc 1 58
  mov $18, %rax
  push %rax
  .loc 1 58
  .loc 1 58
  .loc 1 58
  lea -280(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 58
  .loc 1 58
  lea -328(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ROTL32
  add $8, %rsp
  push %rax
  .loc 1 58
  .loc 1 58
  .loc 1 58
  lea -200(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  xor %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 59
  .loc 1 59
  .loc 1 59
  lea -192(%rbp), %rax
  push %rax
  .loc 1 59
  .loc 1 59
  lea -276(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 59
  .loc 1 59
  lea -192(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 59
  .loc 1 59
  .loc 1 59
  .loc 1 59
  sub $8, %rsp
  .loc 1 59
  mov $7, %rax
  push %rax
  .loc 1 59
  .loc 1 59
  .loc 1 59
  lea -308(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 59
  .loc 1 59
  lea -292(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ROTL32
  add $8, %rsp
  push %rax
  .loc 1 59
  .loc 1 59
  .loc 1 59
  lea -192(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  xor %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 60
  .loc 1 60
  .loc 1 60
  lea -184(%rbp), %rax
  push %rax
  .loc 1 60
  .loc 1 60
  lea -324(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 60
  .loc 1 60
  lea -184(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 60
  .loc 1 60
  .loc 1 60
  .loc 1 60
  sub $8, %rsp
  .loc 1 60
  mov $9, %rax
  push %rax
  .loc 1 60
  .loc 1 60
  .loc 1 60
  lea -292(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 60
  .loc 1 60
  lea -276(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ROTL32
  add $8, %rsp
  push %rax
  .loc 1 60
  .loc 1 60
  .loc 1 60
  lea -184(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  xor %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 61
  .loc 1 61
  .loc 1 61
  lea -176(%rbp), %rax
  push %rax
  .loc 1 61
  .loc 1 61
  lea -308(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 61
  .loc 1 61
  lea -176(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 61
  .loc 1 61
  .loc 1 61
  .loc 1 61
  sub $8, %rsp
  .loc 1 61
  mov $13, %rax
  push %rax
  .loc 1 61
  .loc 1 61
  .loc 1 61
  lea -276(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 61
  .loc 1 61
  lea -324(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ROTL32
  add $8, %rsp
  push %rax
  .loc 1 61
  .loc 1 61
  .loc 1 61
  lea -176(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  xor %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 62
  .loc 1 62
  .loc 1 62
  lea -168(%rbp), %rax
  push %rax
  .loc 1 62
  .loc 1 62
  lea -292(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 62
  .loc 1 62
  lea -168(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 62
  .loc 1 62
  .loc 1 62
  .loc 1 62
  sub $8, %rsp
  .loc 1 62
  mov $18, %rax
  push %rax
  .loc 1 62
  .loc 1 62
  .loc 1 62
  lea -324(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 62
  .loc 1 62
  lea -308(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ROTL32
  add $8, %rsp
  push %rax
  .loc 1 62
  .loc 1 62
  .loc 1 62
  lea -168(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  xor %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 63
  .loc 1 63
  .loc 1 63
  lea -160(%rbp), %rax
  push %rax
  .loc 1 63
  .loc 1 63
  lea -320(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 63
  .loc 1 63
  lea -160(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 63
  .loc 1 63
  .loc 1 63
  .loc 1 63
  sub $8, %rsp
  .loc 1 63
  mov $7, %rax
  push %rax
  .loc 1 63
  .loc 1 63
  .loc 1 63
  lea -288(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 63
  .loc 1 63
  lea -272(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ROTL32
  add $8, %rsp
  push %rax
  .loc 1 63
  .loc 1 63
  .loc 1 63
  lea -160(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  xor %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 64
  .loc 1 64
  .loc 1 64
  lea -152(%rbp), %rax
  push %rax
  .loc 1 64
  .loc 1 64
  lea -304(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 64
  .loc 1 64
  lea -152(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 64
  .loc 1 64
  .loc 1 64
  .loc 1 64
  sub $8, %rsp
  .loc 1 64
  mov $9, %rax
  push %rax
  .loc 1 64
  .loc 1 64
  .loc 1 64
  lea -272(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 64
  .loc 1 64
  lea -320(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ROTL32
  add $8, %rsp
  push %rax
  .loc 1 64
  .loc 1 64
  .loc 1 64
  lea -152(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  xor %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 65
  .loc 1 65
  .loc 1 65
  lea -144(%rbp), %rax
  push %rax
  .loc 1 65
  .loc 1 65
  lea -288(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 65
  .loc 1 65
  lea -144(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 65
  .loc 1 65
  .loc 1 65
  .loc 1 65
  sub $8, %rsp
  .loc 1 65
  mov $13, %rax
  push %rax
  .loc 1 65
  .loc 1 65
  .loc 1 65
  lea -320(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 65
  .loc 1 65
  lea -304(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ROTL32
  add $8, %rsp
  push %rax
  .loc 1 65
  .loc 1 65
  .loc 1 65
  lea -144(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  xor %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 66
  .loc 1 66
  .loc 1 66
  lea -136(%rbp), %rax
  push %rax
  .loc 1 66
  .loc 1 66
  lea -272(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 66
  .loc 1 66
  lea -136(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 66
  .loc 1 66
  .loc 1 66
  .loc 1 66
  sub $8, %rsp
  .loc 1 66
  mov $18, %rax
  push %rax
  .loc 1 66
  .loc 1 66
  .loc 1 66
  lea -304(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 66
  .loc 1 66
  lea -288(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ROTL32
  add $8, %rsp
  push %rax
  .loc 1 66
  .loc 1 66
  .loc 1 66
  lea -136(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  xor %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 67
  .loc 1 67
  .loc 1 67
  lea -128(%rbp), %rax
  push %rax
  .loc 1 67
  .loc 1 67
  lea -328(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 67
  .loc 1 67
  lea -128(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 67
  .loc 1 67
  .loc 1 67
  .loc 1 67
  sub $8, %rsp
  .loc 1 67
  mov $7, %rax
  push %rax
  .loc 1 67
  .loc 1 67
  .loc 1 67
  lea -320(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 67
  .loc 1 67
  lea -332(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ROTL32
  add $8, %rsp
  push %rax
  .loc 1 67
  .loc 1 67
  .loc 1 67
  lea -128(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  xor %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 68
  .loc 1 68
  .loc 1 68
  lea -120(%rbp), %rax
  push %rax
  .loc 1 68
  .loc 1 68
  lea -324(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 68
  .loc 1 68
  lea -120(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 68
  .loc 1 68
  .loc 1 68
  .loc 1 68
  sub $8, %rsp
  .loc 1 68
  mov $9, %rax
  push %rax
  .loc 1 68
  .loc 1 68
  .loc 1 68
  lea -332(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 68
  .loc 1 68
  lea -328(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ROTL32
  add $8, %rsp
  push %rax
  .loc 1 68
  .loc 1 68
  .loc 1 68
  lea -120(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  xor %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 69
  .loc 1 69
  .loc 1 69
  lea -112(%rbp), %rax
  push %rax
  .loc 1 69
  .loc 1 69
  lea -320(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 69
  .loc 1 69
  lea -112(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 69
  .loc 1 69
  .loc 1 69
  .loc 1 69
  sub $8, %rsp
  .loc 1 69
  mov $13, %rax
  push %rax
  .loc 1 69
  .loc 1 69
  .loc 1 69
  lea -328(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 69
  .loc 1 69
  lea -324(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ROTL32
  add $8, %rsp
  push %rax
  .loc 1 69
  .loc 1 69
  .loc 1 69
  lea -112(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  xor %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 70
  .loc 1 70
  .loc 1 70
  lea -104(%rbp), %rax
  push %rax
  .loc 1 70
  .loc 1 70
  lea -332(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 70
  .loc 1 70
  lea -104(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 70
  .loc 1 70
  .loc 1 70
  .loc 1 70
  sub $8, %rsp
  .loc 1 70
  mov $18, %rax
  push %rax
  .loc 1 70
  .loc 1 70
  .loc 1 70
  lea -324(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 70
  .loc 1 70
  lea -320(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ROTL32
  add $8, %rsp
  push %rax
  .loc 1 70
  .loc 1 70
  .loc 1 70
  lea -104(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  xor %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 71
  .loc 1 71
  .loc 1 71
  lea -96(%rbp), %rax
  push %rax
  .loc 1 71
  .loc 1 71
  lea -308(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 71
  .loc 1 71
  lea -96(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 71
  .loc 1 71
  .loc 1 71
  .loc 1 71
  sub $8, %rsp
  .loc 1 71
  mov $7, %rax
  push %rax
  .loc 1 71
  .loc 1 71
  .loc 1 71
  lea -316(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 71
  .loc 1 71
  lea -312(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ROTL32
  add $8, %rsp
  push %rax
  .loc 1 71
  .loc 1 71
  .loc 1 71
  lea -96(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  xor %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 72
  .loc 1 72
  .loc 1 72
  lea -88(%rbp), %rax
  push %rax
  .loc 1 72
  .loc 1 72
  lea -304(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 72
  .loc 1 72
  lea -88(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 72
  .loc 1 72
  .loc 1 72
  .loc 1 72
  sub $8, %rsp
  .loc 1 72
  mov $9, %rax
  push %rax
  .loc 1 72
  .loc 1 72
  .loc 1 72
  lea -312(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 72
  .loc 1 72
  lea -308(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ROTL32
  add $8, %rsp
  push %rax
  .loc 1 72
  .loc 1 72
  .loc 1 72
  lea -88(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  xor %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 73
  .loc 1 73
  .loc 1 73
  lea -80(%rbp), %rax
  push %rax
  .loc 1 73
  .loc 1 73
  lea -316(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 73
  .loc 1 73
  lea -80(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 73
  .loc 1 73
  .loc 1 73
  .loc 1 73
  sub $8, %rsp
  .loc 1 73
  mov $13, %rax
  push %rax
  .loc 1 73
  .loc 1 73
  .loc 1 73
  lea -308(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 73
  .loc 1 73
  lea -304(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ROTL32
  add $8, %rsp
  push %rax
  .loc 1 73
  .loc 1 73
  .loc 1 73
  lea -80(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  xor %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 74
  .loc 1 74
  .loc 1 74
  lea -72(%rbp), %rax
  push %rax
  .loc 1 74
  .loc 1 74
  lea -312(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 74
  .loc 1 74
  lea -72(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 74
  .loc 1 74
  .loc 1 74
  .loc 1 74
  sub $8, %rsp
  .loc 1 74
  mov $18, %rax
  push %rax
  .loc 1 74
  .loc 1 74
  .loc 1 74
  lea -304(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 74
  .loc 1 74
  lea -316(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ROTL32
  add $8, %rsp
  push %rax
  .loc 1 74
  .loc 1 74
  .loc 1 74
  lea -72(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  xor %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 75
  .loc 1 75
  .loc 1 75
  lea -64(%rbp), %rax
  push %rax
  .loc 1 75
  .loc 1 75
  lea -288(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 75
  .loc 1 75
  lea -64(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 75
  .loc 1 75
  .loc 1 75
  .loc 1 75
  sub $8, %rsp
  .loc 1 75
  mov $7, %rax
  push %rax
  .loc 1 75
  .loc 1 75
  .loc 1 75
  lea -296(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 75
  .loc 1 75
  lea -292(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ROTL32
  add $8, %rsp
  push %rax
  .loc 1 75
  .loc 1 75
  .loc 1 75
  lea -64(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  xor %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 76
  .loc 1 76
  .loc 1 76
  lea -56(%rbp), %rax
  push %rax
  .loc 1 76
  .loc 1 76
  lea -300(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 76
  .loc 1 76
  lea -56(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 76
  .loc 1 76
  .loc 1 76
  .loc 1 76
  sub $8, %rsp
  .loc 1 76
  mov $9, %rax
  push %rax
  .loc 1 76
  .loc 1 76
  .loc 1 76
  lea -292(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 76
  .loc 1 76
  lea -288(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ROTL32
  add $8, %rsp
  push %rax
  .loc 1 76
  .loc 1 76
  .loc 1 76
  lea -56(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  xor %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 77
  .loc 1 77
  .loc 1 77
  lea -48(%rbp), %rax
  push %rax
  .loc 1 77
  .loc 1 77
  lea -296(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 77
  .loc 1 77
  lea -48(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 77
  .loc 1 77
  .loc 1 77
  .loc 1 77
  sub $8, %rsp
  .loc 1 77
  mov $13, %rax
  push %rax
  .loc 1 77
  .loc 1 77
  .loc 1 77
  lea -288(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 77
  .loc 1 77
  lea -300(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ROTL32
  add $8, %rsp
  push %rax
  .loc 1 77
  .loc 1 77
  .loc 1 77
  lea -48(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  xor %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 78
  .loc 1 78
  .loc 1 78
  lea -40(%rbp), %rax
  push %rax
  .loc 1 78
  .loc 1 78
  lea -292(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 78
  .loc 1 78
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 78
  .loc 1 78
  .loc 1 78
  .loc 1 78
  sub $8, %rsp
  .loc 1 78
  mov $18, %rax
  push %rax
  .loc 1 78
  .loc 1 78
  .loc 1 78
  lea -300(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 78
  .loc 1 78
  lea -296(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ROTL32
  add $8, %rsp
  push %rax
  .loc 1 78
  .loc 1 78
  .loc 1 78
  lea -40(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  xor %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 79
  .loc 1 79
  .loc 1 79
  lea -32(%rbp), %rax
  push %rax
  .loc 1 79
  .loc 1 79
  lea -284(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 79
  .loc 1 79
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 79
  .loc 1 79
  .loc 1 79
  .loc 1 79
  sub $8, %rsp
  .loc 1 79
  mov $7, %rax
  push %rax
  .loc 1 79
  .loc 1 79
  .loc 1 79
  lea -276(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 79
  .loc 1 79
  lea -272(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ROTL32
  add $8, %rsp
  push %rax
  .loc 1 79
  .loc 1 79
  .loc 1 79
  lea -32(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  xor %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 80
  .loc 1 80
  .loc 1 80
  lea -24(%rbp), %rax
  push %rax
  .loc 1 80
  .loc 1 80
  lea -280(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 80
  .loc 1 80
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 80
  .loc 1 80
  .loc 1 80
  .loc 1 80
  sub $8, %rsp
  .loc 1 80
  mov $9, %rax
  push %rax
  .loc 1 80
  .loc 1 80
  .loc 1 80
  lea -272(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 80
  .loc 1 80
  lea -284(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ROTL32
  add $8, %rsp
  push %rax
  .loc 1 80
  .loc 1 80
  .loc 1 80
  lea -24(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  xor %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 81
  .loc 1 81
  .loc 1 81
  lea -16(%rbp), %rax
  push %rax
  .loc 1 81
  .loc 1 81
  lea -276(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 81
  .loc 1 81
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 81
  .loc 1 81
  .loc 1 81
  .loc 1 81
  sub $8, %rsp
  .loc 1 81
  mov $13, %rax
  push %rax
  .loc 1 81
  .loc 1 81
  .loc 1 81
  lea -284(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 81
  .loc 1 81
  lea -280(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ROTL32
  add $8, %rsp
  push %rax
  .loc 1 81
  .loc 1 81
  .loc 1 81
  lea -16(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  xor %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 82
  .loc 1 82
  .loc 1 82
  lea -8(%rbp), %rax
  push %rax
  .loc 1 82
  .loc 1 82
  lea -272(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 82
  .loc 1 82
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 82
  .loc 1 82
  .loc 1 82
  .loc 1 82
  sub $8, %rsp
  .loc 1 82
  mov $18, %rax
  push %rax
  .loc 1 82
  .loc 1 82
  .loc 1 82
  lea -280(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 82
  .loc 1 82
  lea -276(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call ROTL32
  add $8, %rsp
  push %rax
  .loc 1 82
  .loc 1 82
  .loc 1 82
  lea -8(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  xor %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
.L..1:
  .loc 1 50
  .loc 1 50
  lea -264(%rbp), %rax
  push %rax
  .loc 1 50
  .loc 1 50
  lea -268(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 50
  .loc 1 50
  lea -264(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 50
  .loc 1 50
  .loc 1 50
  .loc 1 50
  mov $2, %rax
  push %rax
  .loc 1 50
  .loc 1 50
  .loc 1 50
  lea -264(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.begin.2
.L..0:
  .loc 1 85
  .loc 1 85
  .loc 1 85
  lea -332(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 85
  .loc 1 85
  .loc 1 85
  .loc 1 85
  .loc 1 85
  mov $1, %rax
  push %rax
  .loc 1 85
  .loc 1 85
  mov $0, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 85
  .loc 1 85
  lea -344(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call STORE32_LE
  .loc 1 86
  .loc 1 86
  .loc 1 86
  lea -312(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 86
  .loc 1 86
  .loc 1 86
  .loc 1 86
  .loc 1 86
  mov $1, %rax
  push %rax
  .loc 1 86
  .loc 1 86
  mov $4, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 86
  .loc 1 86
  lea -344(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call STORE32_LE
  .loc 1 87
  .loc 1 87
  .loc 1 87
  lea -292(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 87
  .loc 1 87
  .loc 1 87
  .loc 1 87
  .loc 1 87
  mov $1, %rax
  push %rax
  .loc 1 87
  .loc 1 87
  mov $8, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 87
  .loc 1 87
  lea -344(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call STORE32_LE
  .loc 1 88
  .loc 1 88
  .loc 1 88
  lea -272(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 88
  .loc 1 88
  .loc 1 88
  .loc 1 88
  .loc 1 88
  mov $1, %rax
  push %rax
  .loc 1 88
  .loc 1 88
  mov $12, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 88
  .loc 1 88
  lea -344(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call STORE32_LE
  .loc 1 89
  .loc 1 89
  .loc 1 89
  lea -308(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 89
  .loc 1 89
  .loc 1 89
  .loc 1 89
  .loc 1 89
  mov $1, %rax
  push %rax
  .loc 1 89
  .loc 1 89
  mov $16, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 89
  .loc 1 89
  lea -344(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call STORE32_LE
  .loc 1 90
  .loc 1 90
  .loc 1 90
  lea -304(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 90
  .loc 1 90
  .loc 1 90
  .loc 1 90
  .loc 1 90
  mov $1, %rax
  push %rax
  .loc 1 90
  .loc 1 90
  mov $20, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 90
  .loc 1 90
  lea -344(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call STORE32_LE
  .loc 1 91
  .loc 1 91
  .loc 1 91
  lea -300(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 91
  .loc 1 91
  .loc 1 91
  .loc 1 91
  .loc 1 91
  mov $1, %rax
  push %rax
  .loc 1 91
  .loc 1 91
  mov $24, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 91
  .loc 1 91
  lea -344(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call STORE32_LE
  .loc 1 92
  .loc 1 92
  .loc 1 92
  lea -296(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 92
  .loc 1 92
  .loc 1 92
  .loc 1 92
  .loc 1 92
  mov $1, %rax
  push %rax
  .loc 1 92
  .loc 1 92
  mov $28, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 92
  .loc 1 92
  lea -344(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call STORE32_LE
  .loc 1 94
  .loc 1 94
  .loc 1 94
  mov $0, %rax
  jmp .L.return.crypto_core_hsalsa20
.L.return.crypto_core_hsalsa20:
  mov %rbp, %rsp
  pop %rbp
  ret
