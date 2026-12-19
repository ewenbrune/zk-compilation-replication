.file 1 "/home/javier/main.c"
  .local .L..13
  .align 1
  .data
.L..13:
  .byte 83
  .byte 121
  .byte 109
  .byte 109
  .byte 101
  .byte 116
  .byte 114
  .byte 105
  .byte 99
  .byte 32
  .byte 107
  .byte 101
  .byte 121
  .byte 0
  .local .L..12
  .align 1
  .data
.L..12:
  .byte 67
  .byte 82
  .byte 76
  .byte 0
  .local .L..11
  .align 1
  .data
.L..11:
  .byte 67
  .byte 101
  .byte 114
  .byte 116
  .byte 105
  .byte 102
  .byte 105
  .byte 99
  .byte 97
  .byte 116
  .byte 101
  .byte 0
  .local .L..10
  .align 1
  .data
.L..10:
  .byte 80
  .byte 107
  .byte 101
  .byte 121
  .byte 0
  .local .L..9
  .align 1
  .data
.L..9:
  .byte 80
  .byte 117
  .byte 98
  .byte 108
  .byte 105
  .byte 99
  .byte 32
  .byte 107
  .byte 101
  .byte 121
  .byte 0
  .local .L..8
  .align 1
  .data
.L..8:
  .byte 80
  .byte 97
  .byte 114
  .byte 97
  .byte 109
  .byte 101
  .byte 116
  .byte 101
  .byte 114
  .byte 115
  .byte 0
  .local .L..7
  .align 1
  .data
.L..7:
  .byte 78
  .byte 97
  .byte 109
  .byte 101
  .byte 0
  .local .L..6
  .align 1
  .data
.L..6:
  .byte 83
  .byte 121
  .byte 109
  .byte 109
  .byte 101
  .byte 116
  .byte 114
  .byte 105
  .byte 99
  .byte 32
  .byte 107
  .byte 101
  .byte 121
  .byte 0
  .local .L..5
  .align 1
  .data
.L..5:
  .byte 67
  .byte 82
  .byte 76
  .byte 0
  .local .L..4
  .align 1
  .data
.L..4:
  .byte 67
  .byte 101
  .byte 114
  .byte 116
  .byte 105
  .byte 102
  .byte 105
  .byte 99
  .byte 97
  .byte 116
  .byte 101
  .byte 0
  .local .L..3
  .align 1
  .data
.L..3:
  .byte 80
  .byte 107
  .byte 101
  .byte 121
  .byte 0
  .local .L..2
  .align 1
  .data
.L..2:
  .byte 80
  .byte 117
  .byte 98
  .byte 108
  .byte 105
  .byte 99
  .byte 32
  .byte 107
  .byte 101
  .byte 121
  .byte 0
  .local .L..1
  .align 1
  .data
.L..1:
  .byte 80
  .byte 97
  .byte 114
  .byte 97
  .byte 109
  .byte 101
  .byte 116
  .byte 101
  .byte 114
  .byte 115
  .byte 0
  .local .L..0
  .align 1
  .data
.L..0:
  .byte 78
  .byte 97
  .byte 109
  .byte 101
  .byte 0
  .globl type_strings
  .align 8
  .data
type_strings:
  .quad .L..7+0
  .quad .L..8+0
  .quad .L..9+0
  .quad .L..10+0
  .quad .L..11+0
  .quad .L..12+0
  .quad .L..13+0
  .globl OSSL_STORE_INFO_type_string
  .text
OSSL_STORE_INFO_type_string:
  push %rbp
  mov %rsp, %rbp
  sub $16, %rsp
  mov %edi, -8(%rbp)
  .loc 1 26
  .loc 1 26
  .loc 1 26
  .loc 1 26
  .loc 1 26
  mov $4, %rcx
  lea -4(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 26
  lea -4(%rbp), %rax
  push %rax
  .loc 1 26
  .loc 1 26
  sub $8, %rsp
  .loc 1 26
  lea type_strings(%rip), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call OSSL_NELEM
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 28
  .loc 1 28
  .loc 1 28
  .loc 1 28
  .loc 1 28
  mov $1, %rax
  push %rax
  .loc 1 28
  .loc 1 28
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.2
  .loc 1 28
  .loc 1 28
  .loc 1 28
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 28
  .loc 1 28
  lea -4(%rbp), %rax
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
  .loc 1 29
  .loc 1 29
  .loc 1 29
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  jmp .L.return.OSSL_STORE_INFO_type_string
  jmp .L.end.1
.L.else.1:
.L.end.1:
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  mov $8, %rax
  push %rax
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  mov $1, %rax
  push %rax
  .loc 1 31
  .loc 1 31
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 31
  .loc 1 31
  lea type_strings(%rip), %rax
  pop %rdi
  add %rdi, %rax
  mov (%rax), %rax
  jmp .L.return.OSSL_STORE_INFO_type_string
.L.return.OSSL_STORE_INFO_type_string:
  mov %rbp, %rsp
  pop %rbp
  ret
