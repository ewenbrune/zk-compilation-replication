.file 1 "/home/javier/main.c"
  .globl ipv4_mapped_prefix
  .align 1
  .data
ipv4_mapped_prefix:
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 0
  .byte 255
  .byte 255
  .globl sodium_bin2ip
  .text
sodium_bin2ip:
  push %rbp
  mov %rsp, %rbp
  sub $192, %rsp
  mov %rdi, -168(%rbp)
  mov %esi, -172(%rbp)
  mov %rdx, -184(%rbp)
  .loc 1 538
  .loc 1 538
  .loc 1 539
  .loc 1 539
  .loc 1 539
  .loc 1 539
  mov $8, %rcx
  lea -112(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 539
  lea -112(%rbp), %rax
  push %rax
  .loc 1 539
  .loc 1 539
  lea -158(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 540
  .loc 1 541
  .loc 1 541
  .loc 1 541
  .loc 1 541
  mov $4, %rcx
  lea -100(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 541
  lea -100(%rbp), %rax
  push %rax
  .loc 1 541
  .loc 1 541
  .loc 1 541
  .loc 1 541
  mov $1, %rax
  neg %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 542
  .loc 1 542
  .loc 1 542
  .loc 1 542
  mov $4, %rcx
  lea -96(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 542
  lea -96(%rbp), %rax
  push %rax
  .loc 1 542
  .loc 1 542
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 543
  .loc 1 543
  .loc 1 543
  .loc 1 543
  mov $4, %rcx
  lea -92(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 543
  lea -92(%rbp), %rax
  push %rax
  .loc 1 543
  .loc 1 543
  .loc 1 543
  .loc 1 543
  mov $1, %rax
  neg %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 544
  .loc 1 544
  .loc 1 544
  .loc 1 544
  mov $4, %rcx
  lea -88(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 544
  lea -88(%rbp), %rax
  push %rax
  .loc 1 544
  .loc 1 544
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 545
  .loc 1 547
  .loc 1 547
  .loc 1 547
  .loc 1 547
  mov $2, %rax
  push %rax
  .loc 1 547
  .loc 1 547
  lea -172(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setbe %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.1
  .loc 1 548
  .loc 1 548
  .loc 1 548
  .loc 1 548
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  jmp .L.return.sodium_bin2ip
  jmp .L.end.1
.L.else.1:
.L.end.1:
  .loc 1 550
  .loc 1 550
  .loc 1 550
  .loc 1 550
  mov $0, %rax
  push %rax
  .loc 1 550
  .loc 1 550
  sub $8, %rsp
  .loc 1 550
  mov $12, %rax
  push %rax
  .loc 1 550
  lea ipv4_mapped_prefix(%rip), %rax
  push %rax
  .loc 1 550
  lea -184(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call memcmp
  add $8, %rsp
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.2
  .loc 1 551
  .loc 1 551
  .loc 1 551
  .loc 1 551
  lea -104(%rbp), %rax
  push %rax
  .loc 1 551
  .loc 1 551
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
.L.begin.3:
  .loc 1 551
  .loc 1 551
  .loc 1 551
  mov $4, %rax
  push %rax
  .loc 1 551
  .loc 1 551
  lea -104(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..36
  .loc 1 552
  .loc 1 552
  .loc 1 552
  .loc 1 552
  .loc 1 552
  mov $0, %rax
  push %rax
  .loc 1 552
  .loc 1 552
  lea -104(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.4
  .loc 1 553
  .loc 1 553
  .loc 1 553
  .loc 1 553
  .loc 1 553
  .loc 1 553
  .loc 1 553
  .loc 1 553
  .loc 1 553
  mov $1, %rax
  push %rax
  .loc 1 553
  .loc 1 553
  mov $-1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 553
  .loc 1 553
  .loc 1 553
  lea -72(%rbp), %rax
  push %rax
  .loc 1 553
  .loc 1 553
  lea -112(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 553
  .loc 1 553
  lea -72(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 553
  .loc 1 553
  .loc 1 553
  .loc 1 553
  .loc 1 553
  .loc 1 553
  mov $1, %rax
  push %rax
  .loc 1 553
  .loc 1 553
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 553
  .loc 1 553
  .loc 1 553
  lea -72(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 553
  .loc 1 553
  mov $46, %rax
  movsbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  jmp .L.end.4
.L.else.4:
.L.end.4:
  .loc 1 555
  .loc 1 555
  .loc 1 555
  .loc 1 555
  mov $10, %rax
  push %rax
  .loc 1 555
  .loc 1 555
  .loc 1 555
  .loc 1 555
  .loc 1 555
  .loc 1 555
  .loc 1 555
  .loc 1 555
  mov $1, %rax
  push %rax
  .loc 1 555
  .loc 1 555
  .loc 1 555
  .loc 1 555
  lea -104(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 555
  .loc 1 555
  mov $12, %rax
  pop %rdi
  add %edi, %eax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 555
  .loc 1 555
  lea -184(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  push %rax
  .loc 1 555
  .loc 1 555
  lea -112(%rbp), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call ip_write_num
.L..37:
  .loc 1 551
  .loc 1 551
  .loc 1 551
  .loc 1 551
  mov $-1, %rax
  push %rax
  .loc 1 551
  .loc 1 551
  .loc 1 551
  lea -80(%rbp), %rax
  push %rax
  .loc 1 551
  .loc 1 551
  lea -104(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 551
  .loc 1 551
  lea -80(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 551
  .loc 1 551
  .loc 1 551
  .loc 1 551
  mov $1, %rax
  push %rax
  .loc 1 551
  .loc 1 551
  .loc 1 551
  lea -80(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  pop %rdi
  add %edi, %eax
  jmp .L.begin.3
.L..36:
  .loc 1 557
  .loc 1 557
  lea -84(%rbp), %rax
  push %rax
  .loc 1 557
  .loc 1 557
  .loc 1 557
  .loc 1 557
  .loc 1 557
  mov $1, %rax
  push %rax
  .loc 1 557
  .loc 1 557
  .loc 1 557
  lea -158(%rbp), %rax
  push %rax
  .loc 1 557
  lea -112(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  sub %rdi, %rax
  pop %rdi
  cdq
  idiv %edi
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 558
  .loc 1 558
  .loc 1 558
  .loc 1 558
  lea -84(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 558
  .loc 1 558
  lea -172(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setle %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.5
  .loc 1 559
  .loc 1 559
  .loc 1 559
  .loc 1 559
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  jmp .L.return.sodium_bin2ip
  jmp .L.end.5
.L.else.5:
.L.end.5:
  .loc 1 561
  .loc 1 561
  .loc 1 561
  .loc 1 561
  .loc 1 561
  mov $1, %rax
  push %rax
  .loc 1 561
  .loc 1 561
  lea -84(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  .loc 1 561
  lea -158(%rbp), %rax
  push %rax
  .loc 1 561
  lea -168(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call memcpy
  .loc 1 562
  .loc 1 562
  .loc 1 562
  .loc 1 562
  .loc 1 562
  .loc 1 562
  .loc 1 562
  mov $1, %rax
  push %rax
  .loc 1 562
  .loc 1 562
  lea -84(%rbp), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 562
  .loc 1 562
  lea -168(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 562
  .loc 1 562
  mov $0, %rax
  movsbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 564
  .loc 1 564
  .loc 1 564
  lea -168(%rbp), %rax
  mov (%rax), %rax
  jmp .L.return.sodium_bin2ip
  jmp .L.end.2
.L.else.2:
.L.end.2:
  .loc 1 566
  .loc 1 566
  .loc 1 566
  lea -104(%rbp), %rax
  push %rax
  .loc 1 566
  .loc 1 566
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
.L.begin.6:
  .loc 1 566
  .loc 1 566
  .loc 1 566
  mov $8, %rax
  push %rax
  .loc 1 566
  .loc 1 566
  lea -104(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..38
  .loc 1 567
  .loc 1 567
  .loc 1 567
  .loc 1 567
  .loc 1 567
  mov $4, %rcx
  lea -52(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 567
  lea -52(%rbp), %rax
  push %rax
  .loc 1 567
  .loc 1 567
  .loc 1 567
  .loc 1 567
  .loc 1 567
  .loc 1 567
  .loc 1 567
  .loc 1 567
  .loc 1 567
  .loc 1 567
  mov $1, %rax
  push %rax
  .loc 1 567
  .loc 1 567
  .loc 1 567
  .loc 1 567
  mov $1, %rax
  push %rax
  .loc 1 567
  .loc 1 567
  .loc 1 567
  .loc 1 567
  mov $2, %rax
  push %rax
  .loc 1 567
  .loc 1 567
  lea -104(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  imul %edi, %eax
  pop %rdi
  add %edi, %eax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 567
  .loc 1 567
  lea -184(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  push %rax
  .loc 1 567
  .loc 1 567
  .loc 1 567
  mov $8, %rax
  push %rax
  .loc 1 567
  .loc 1 567
  .loc 1 567
  .loc 1 567
  .loc 1 567
  .loc 1 567
  .loc 1 567
  mov $1, %rax
  push %rax
  .loc 1 567
  .loc 1 567
  .loc 1 567
  .loc 1 567
  mov $2, %rax
  push %rax
  .loc 1 567
  .loc 1 567
  lea -104(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  imul %edi, %eax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 567
  .loc 1 567
  lea -184(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  pop %rdi
  mov %rdi, %rcx
  shl %cl, %eax
  pop %rdi
  or %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 569
  .loc 1 569
  .loc 1 569
  .loc 1 569
  mov $0, %rax
  push %rax
  .loc 1 569
  .loc 1 569
  lea -52(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.7
  .loc 1 570
  .loc 1 570
  .loc 1 570
  .loc 1 570
  .loc 1 570
  mov $0, %rax
  push %rax
  .loc 1 570
  .loc 1 570
  lea -92(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.8
  .loc 1 571
  .loc 1 571
  .loc 1 571
  lea -92(%rbp), %rax
  push %rax
  .loc 1 571
  .loc 1 571
  lea -104(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.end.8
.L.else.8:
.L.end.8:
  .loc 1 573
  .loc 1 573
  .loc 1 573
  .loc 1 573
  .loc 1 573
  mov $-1, %rax
  push %rax
  .loc 1 573
  .loc 1 573
  .loc 1 573
  lea -48(%rbp), %rax
  push %rax
  .loc 1 573
  .loc 1 573
  lea -88(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 573
  .loc 1 573
  lea -48(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 573
  .loc 1 573
  .loc 1 573
  .loc 1 573
  mov $1, %rax
  push %rax
  .loc 1 573
  .loc 1 573
  .loc 1 573
  lea -48(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  pop %rdi
  add %edi, %eax
  jmp .L.end.7
.L.else.7:
  .loc 1 575
  .loc 1 575
  .loc 1 575
  .loc 1 575
  .loc 1 575
  lea -88(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 575
  .loc 1 575
  lea -96(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.9
  .loc 1 576
  .loc 1 576
  .loc 1 576
  lea -100(%rbp), %rax
  push %rax
  .loc 1 576
  .loc 1 576
  lea -92(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 577
  .loc 1 577
  lea -96(%rbp), %rax
  push %rax
  .loc 1 577
  .loc 1 577
  lea -88(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.end.9
.L.else.9:
.L.end.9:
  .loc 1 579
  .loc 1 579
  lea -92(%rbp), %rax
  push %rax
  .loc 1 579
  .loc 1 579
  .loc 1 579
  .loc 1 579
  mov $1, %rax
  neg %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 580
  .loc 1 580
  lea -88(%rbp), %rax
  push %rax
  .loc 1 580
  .loc 1 580
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
.L.end.7:
.L..39:
  .loc 1 566
  .loc 1 566
  .loc 1 566
  .loc 1 566
  mov $-1, %rax
  push %rax
  .loc 1 566
  .loc 1 566
  .loc 1 566
  lea -64(%rbp), %rax
  push %rax
  .loc 1 566
  .loc 1 566
  lea -104(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 566
  .loc 1 566
  lea -64(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 566
  .loc 1 566
  .loc 1 566
  .loc 1 566
  mov $1, %rax
  push %rax
  .loc 1 566
  .loc 1 566
  .loc 1 566
  lea -64(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  pop %rdi
  add %edi, %eax
  jmp .L.begin.6
.L..38:
  .loc 1 583
  .loc 1 583
  .loc 1 583
  .loc 1 583
  lea -88(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 583
  .loc 1 583
  lea -96(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.10
  .loc 1 584
  .loc 1 584
  .loc 1 584
  lea -100(%rbp), %rax
  push %rax
  .loc 1 584
  .loc 1 584
  lea -92(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 585
  .loc 1 585
  lea -96(%rbp), %rax
  push %rax
  .loc 1 585
  .loc 1 585
  lea -88(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.end.10
.L.else.10:
.L.end.10:
  .loc 1 587
  .loc 1 587
  .loc 1 587
  .loc 1 587
  mov $2, %rax
  push %rax
  .loc 1 587
  .loc 1 587
  lea -96(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.11
  .loc 1 588
  .loc 1 588
  .loc 1 588
  lea -100(%rbp), %rax
  push %rax
  .loc 1 588
  .loc 1 588
  .loc 1 588
  .loc 1 588
  mov $1, %rax
  neg %rax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.end.11
.L.else.11:
.L.end.11:
  .loc 1 590
  .loc 1 590
  .loc 1 590
  lea -104(%rbp), %rax
  push %rax
  .loc 1 590
  .loc 1 590
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
.L.begin.12:
  .loc 1 590
  .loc 1 590
  .loc 1 590
  mov $8, %rax
  push %rax
  .loc 1 590
  .loc 1 590
  lea -104(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..40
  .loc 1 591
  .loc 1 591
  .loc 1 591
  .loc 1 591
  .loc 1 591
  lea -100(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 591
  .loc 1 591
  lea -104(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.13
  .loc 1 592
  .loc 1 592
  .loc 1 592
  .loc 1 592
  .loc 1 592
  .loc 1 592
  .loc 1 592
  .loc 1 592
  .loc 1 592
  mov $1, %rax
  push %rax
  .loc 1 592
  .loc 1 592
  mov $-1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 592
  .loc 1 592
  .loc 1 592
  lea -32(%rbp), %rax
  push %rax
  .loc 1 592
  .loc 1 592
  lea -112(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 592
  .loc 1 592
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 592
  .loc 1 592
  .loc 1 592
  .loc 1 592
  .loc 1 592
  .loc 1 592
  mov $1, %rax
  push %rax
  .loc 1 592
  .loc 1 592
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 592
  .loc 1 592
  .loc 1 592
  lea -32(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 592
  .loc 1 592
  mov $58, %rax
  movsbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 593
  .loc 1 593
  .loc 1 593
  .loc 1 593
  .loc 1 593
  .loc 1 593
  .loc 1 593
  .loc 1 593
  mov $1, %rax
  push %rax
  .loc 1 593
  .loc 1 593
  mov $-1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 593
  .loc 1 593
  .loc 1 593
  lea -24(%rbp), %rax
  push %rax
  .loc 1 593
  .loc 1 593
  lea -112(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 593
  .loc 1 593
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 593
  .loc 1 593
  .loc 1 593
  .loc 1 593
  .loc 1 593
  .loc 1 593
  mov $1, %rax
  push %rax
  .loc 1 593
  .loc 1 593
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 593
  .loc 1 593
  .loc 1 593
  lea -24(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 593
  .loc 1 593
  mov $58, %rax
  movsbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 594
  .loc 1 594
  .loc 1 594
  lea -16(%rbp), %rax
  push %rax
  .loc 1 594
  .loc 1 594
  lea -104(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 594
  .loc 1 594
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 594
  .loc 1 594
  .loc 1 594
  .loc 1 594
  .loc 1 594
  .loc 1 594
  mov $1, %rax
  push %rax
  .loc 1 594
  .loc 1 594
  lea -96(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  push %rax
  .loc 1 594
  .loc 1 594
  .loc 1 594
  lea -16(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 595
  jmp .L..41
  jmp .L.end.13
.L.else.13:
.L.end.13:
  .loc 1 597
  .loc 1 597
  .loc 1 597
  .loc 1 597
  .loc 1 597
  mov $0, %rax
  push %rax
  .loc 1 597
  .loc 1 597
  lea -104(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.false.15
  .loc 1 597
  .loc 1 597
  .loc 1 597
  .loc 1 597
  mov $0, %rax
  push %rax
  .loc 1 597
  .loc 1 597
  lea -100(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.16
  .loc 1 597
  .loc 1 597
  .loc 1 597
  .loc 1 597
  .loc 1 597
  lea -96(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 597
  .loc 1 597
  lea -100(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  .loc 1 597
  .loc 1 597
  lea -104(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.16
  mov $0, %rax
  jmp .L.end.16
.L.true.16:
  mov $1, %rax
.L.end.16:
  cmp $0, %rax
  je .L.false.15
  mov $1, %rax
  jmp .L.end.15
.L.false.15:
  mov $0, %rax
.L.end.15:
  cmp $0, %rax
  je  .L.else.14
  .loc 1 598
  .loc 1 598
  .loc 1 598
  .loc 1 598
  .loc 1 598
  .loc 1 598
  .loc 1 598
  .loc 1 598
  .loc 1 598
  mov $1, %rax
  push %rax
  .loc 1 598
  .loc 1 598
  mov $-1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 598
  .loc 1 598
  .loc 1 598
  lea -8(%rbp), %rax
  push %rax
  .loc 1 598
  .loc 1 598
  lea -112(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 598
  .loc 1 598
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 598
  .loc 1 598
  .loc 1 598
  .loc 1 598
  .loc 1 598
  .loc 1 598
  mov $1, %rax
  push %rax
  .loc 1 598
  .loc 1 598
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 598
  .loc 1 598
  .loc 1 598
  lea -8(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 598
  .loc 1 598
  mov $58, %rax
  movsbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  jmp .L.end.14
.L.else.14:
.L.end.14:
  .loc 1 600
  .loc 1 600
  .loc 1 600
  .loc 1 600
  mov $16, %rax
  push %rax
  .loc 1 600
  .loc 1 600
  .loc 1 600
  .loc 1 600
  .loc 1 600
  .loc 1 600
  .loc 1 600
  .loc 1 600
  .loc 1 600
  .loc 1 600
  mov $1, %rax
  push %rax
  .loc 1 600
  .loc 1 600
  .loc 1 600
  .loc 1 600
  mov $1, %rax
  push %rax
  .loc 1 600
  .loc 1 600
  .loc 1 600
  .loc 1 600
  mov $2, %rax
  push %rax
  .loc 1 600
  .loc 1 600
  lea -104(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  imul %edi, %eax
  pop %rdi
  add %edi, %eax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 600
  .loc 1 600
  lea -184(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  push %rax
  .loc 1 600
  .loc 1 600
  .loc 1 600
  mov $8, %rax
  push %rax
  .loc 1 600
  .loc 1 600
  .loc 1 600
  .loc 1 600
  .loc 1 600
  .loc 1 600
  .loc 1 600
  mov $1, %rax
  push %rax
  .loc 1 600
  .loc 1 600
  .loc 1 600
  .loc 1 600
  mov $2, %rax
  push %rax
  .loc 1 600
  .loc 1 600
  lea -104(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  imul %edi, %eax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 600
  .loc 1 600
  lea -184(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  pop %rdi
  mov %rdi, %rcx
  shl %cl, %eax
  pop %rdi
  or %rdi, %rax
  push %rax
  .loc 1 600
  .loc 1 600
  lea -112(%rbp), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call ip_write_num
.L..41:
  .loc 1 590
  .loc 1 590
  .loc 1 590
  .loc 1 590
  mov $-1, %rax
  push %rax
  .loc 1 590
  .loc 1 590
  .loc 1 590
  lea -40(%rbp), %rax
  push %rax
  .loc 1 590
  .loc 1 590
  lea -104(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 590
  .loc 1 590
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 590
  .loc 1 590
  .loc 1 590
  .loc 1 590
  mov $1, %rax
  push %rax
  .loc 1 590
  .loc 1 590
  .loc 1 590
  lea -40(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  pop %rdi
  add %edi, %eax
  jmp .L.begin.12
.L..40:
  .loc 1 602
  .loc 1 602
  lea -84(%rbp), %rax
  push %rax
  .loc 1 602
  .loc 1 602
  .loc 1 602
  .loc 1 602
  .loc 1 602
  mov $1, %rax
  push %rax
  .loc 1 602
  .loc 1 602
  .loc 1 602
  lea -158(%rbp), %rax
  push %rax
  .loc 1 602
  lea -112(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  sub %rdi, %rax
  pop %rdi
  cdq
  idiv %edi
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 603
  .loc 1 603
  .loc 1 603
  .loc 1 603
  lea -84(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 603
  .loc 1 603
  lea -172(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setle %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.17
  .loc 1 604
  .loc 1 604
  .loc 1 604
  .loc 1 604
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  jmp .L.return.sodium_bin2ip
  jmp .L.end.17
.L.else.17:
.L.end.17:
  .loc 1 606
  .loc 1 606
  .loc 1 606
  lea -84(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 606
  lea -158(%rbp), %rax
  push %rax
  .loc 1 606
  lea -168(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call memcpy
  .loc 1 607
  .loc 1 607
  .loc 1 607
  .loc 1 607
  .loc 1 607
  .loc 1 607
  .loc 1 607
  mov $1, %rax
  push %rax
  .loc 1 607
  .loc 1 607
  lea -84(%rbp), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 607
  .loc 1 607
  lea -168(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 607
  .loc 1 607
  mov $0, %rax
  movsbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 609
  .loc 1 609
  .loc 1 609
  lea -168(%rbp), %rax
  mov (%rax), %rax
  jmp .L.return.sodium_bin2ip
.L.return.sodium_bin2ip:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl ip_write_num
  .text
ip_write_num:
  push %rbp
  mov %rsp, %rbp
  sub $64, %rsp
  mov %rdi, -56(%rbp)
  mov %esi, -60(%rbp)
  mov %edx, -64(%rbp)
  .loc 1 520
  .loc 1 520
  .loc 1 521
  .loc 1 521
  .loc 1 521
  .loc 1 521
  mov $4, %rcx
  lea -40(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 521
  lea -40(%rbp), %rax
  push %rax
  .loc 1 521
  .loc 1 521
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 523
.L.begin.18:
  .loc 1 524
  .loc 1 524
  .loc 1 524
  .loc 1 524
  .loc 1 524
  mov $4, %rcx
  lea -36(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 524
  lea -36(%rbp), %rax
  push %rax
  .loc 1 524
  .loc 1 524
  .loc 1 524
  .loc 1 524
  .loc 1 524
  lea -64(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 524
  .loc 1 524
  lea -60(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov $0, %edx
  div %edi
  mov %rdx, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 526
  .loc 1 526
  .loc 1 526
  .loc 1 526
  .loc 1 526
  .loc 1 526
  .loc 1 526
  mov $1, %rax
  push %rax
  .loc 1 526
  .loc 1 526
  .loc 1 526
  .loc 1 526
  .loc 1 526
  mov $-1, %rax
  push %rax
  .loc 1 526
  .loc 1 526
  .loc 1 526
  lea -32(%rbp), %rax
  push %rax
  .loc 1 526
  .loc 1 526
  lea -40(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 526
  .loc 1 526
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 526
  .loc 1 526
  .loc 1 526
  .loc 1 526
  mov $1, %rax
  push %rax
  .loc 1 526
  .loc 1 526
  .loc 1 526
  lea -32(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  pop %rdi
  add %edi, %eax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 526
  .loc 1 526
  lea -44(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 526
  .loc 1 526
  .loc 1 526
  .loc 1 526
  .loc 1 526
  .loc 1 526
  mov $10, %rax
  push %rax
  .loc 1 526
  .loc 1 526
  lea -36(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setb %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.else.19
  .loc 1 526
  .loc 1 526
  .loc 1 526
  .loc 1 526
  lea -36(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 526
  .loc 1 526
  mov $48, %rax
  pop %rdi
  add %edi, %eax
  jmp .L.end.19
.L.else.19:
  .loc 1 526
  .loc 1 526
  .loc 1 526
  .loc 1 526
  mov $10, %rax
  push %rax
  .loc 1 526
  .loc 1 526
  .loc 1 526
  .loc 1 526
  lea -36(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 526
  .loc 1 526
  mov $97, %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  sub %edi, %eax
.L.end.19:
  movsbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 527
  .loc 1 527
  .loc 1 527
  lea -24(%rbp), %rax
  push %rax
  .loc 1 527
  .loc 1 527
  lea -60(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 527
  .loc 1 527
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 527
  .loc 1 527
  .loc 1 527
  .loc 1 527
  .loc 1 527
  lea -64(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 527
  .loc 1 527
  .loc 1 527
  lea -24(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov $0, %edx
  div %edi
  pop %rdi
  mov %eax, (%rdi)
.L..33:
  .loc 1 528
  .loc 1 528
  .loc 1 528
  mov $0, %rax
  push %rax
  .loc 1 528
  .loc 1 528
  lea -60(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.begin.18
.L..32:
  .loc 1 530
.L.begin.20:
  .loc 1 530
  .loc 1 530
  .loc 1 530
  .loc 1 530
  .loc 1 530
  .loc 1 530
  mov $1, %rax
  push %rax
  .loc 1 530
  .loc 1 530
  .loc 1 530
  lea -16(%rbp), %rax
  push %rax
  .loc 1 530
  .loc 1 530
  lea -40(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 530
  .loc 1 530
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 530
  .loc 1 530
  .loc 1 530
  .loc 1 530
  mov $-1, %rax
  push %rax
  .loc 1 530
  .loc 1 530
  .loc 1 530
  lea -16(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  pop %rdi
  add %edi, %eax
  push %rax
  .loc 1 530
  .loc 1 530
  mov $0, %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..34
  .loc 1 531
  .loc 1 531
  .loc 1 531
  .loc 1 531
  .loc 1 531
  .loc 1 531
  .loc 1 531
  .loc 1 531
  .loc 1 531
  mov $1, %rax
  push %rax
  .loc 1 531
  .loc 1 531
  mov $-1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 531
  .loc 1 531
  .loc 1 531
  lea -8(%rbp), %rax
  push %rax
  .loc 1 531
  .loc 1 531
  .loc 1 531
  lea -56(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 531
  .loc 1 531
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 531
  .loc 1 531
  .loc 1 531
  .loc 1 531
  .loc 1 531
  .loc 1 531
  mov $1, %rax
  push %rax
  .loc 1 531
  .loc 1 531
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 531
  .loc 1 531
  .loc 1 531
  lea -8(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 531
  .loc 1 531
  .loc 1 531
  .loc 1 531
  .loc 1 531
  .loc 1 531
  .loc 1 531
  mov $1, %rax
  push %rax
  .loc 1 531
  .loc 1 531
  lea -40(%rbp), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 531
  .loc 1 531
  lea -44(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  movsbl (%rax), %eax
  pop %rdi
  mov %al, (%rdi)
.L..35:
  jmp .L.begin.20
.L..34:
.L.return.ip_write_num:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl sodium_ip2bin
  .text
sodium_ip2bin:
  push %rbp
  mov %rsp, %rbp
  sub $80, %rsp
  mov %rdi, -56(%rbp)
  mov %rsi, -64(%rbp)
  mov %edx, -68(%rbp)
  .loc 1 479
  .loc 1 479
  .loc 1 479
  .loc 1 479
  .loc 1 479
  mov $8, %rcx
  lea -48(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 479
  lea -48(%rbp), %rax
  push %rax
  .loc 1 479
  .loc 1 479
  .loc 1 479
  .loc 1 479
  .loc 1 479
  .loc 1 479
  mov $1, %rax
  push %rax
  .loc 1 479
  .loc 1 479
  lea -68(%rbp), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 479
  .loc 1 479
  lea -64(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 480
  .loc 1 481
  .loc 1 482
  .loc 1 484
  .loc 1 484
  .loc 1 484
  lea -40(%rbp), %rax
  push %rax
  .loc 1 484
  .loc 1 484
  lea -64(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  mov %rax, (%rdi)
.L.begin.21:
  .loc 1 484
  .loc 1 484
  .loc 1 484
  .loc 1 484
  .loc 1 484
  lea -48(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 484
  .loc 1 484
  lea -40(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.false.23
  .loc 1 484
  .loc 1 484
  .loc 1 484
  mov $0, %rax
  push %rax
  .loc 1 484
  .loc 1 484
  .loc 1 484
  lea -40(%rbp), %rax
  mov (%rax), %rax
  movsbl (%rax), %eax
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.false.23
  mov $1, %rax
  jmp .L.end.23
.L.false.23:
  mov $0, %rax
.L.end.23:
  cmp $0, %rax
  je .L.false.22
  .loc 1 484
  .loc 1 484
  .loc 1 484
  mov $37, %rax
  push %rax
  .loc 1 484
  .loc 1 484
  .loc 1 484
  lea -40(%rbp), %rax
  mov (%rax), %rax
  movsbl (%rax), %eax
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.false.22
  mov $1, %rax
  jmp .L.end.22
.L.false.22:
  mov $0, %rax
.L.end.22:
  cmp $0, %rax
  je .L..28
  .loc 1 486
.L..29:
  .loc 1 484
  .loc 1 484
  .loc 1 484
  .loc 1 484
  .loc 1 484
  .loc 1 484
  mov $1, %rax
  push %rax
  .loc 1 484
  .loc 1 484
  mov $-1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 484
  .loc 1 484
  .loc 1 484
  lea -16(%rbp), %rax
  push %rax
  .loc 1 484
  .loc 1 484
  lea -40(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 484
  .loc 1 484
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 484
  .loc 1 484
  .loc 1 484
  .loc 1 484
  .loc 1 484
  .loc 1 484
  mov $1, %rax
  push %rax
  .loc 1 484
  .loc 1 484
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 484
  .loc 1 484
  .loc 1 484
  lea -16(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  pop %rdi
  add %rdi, %rax
  jmp .L.begin.21
.L..28:
  .loc 1 487
  .loc 1 487
  .loc 1 487
  .loc 1 487
  .loc 1 487
  lea -48(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 487
  .loc 1 487
  lea -40(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.false.25
  .loc 1 487
  .loc 1 487
  .loc 1 487
  mov $37, %rax
  push %rax
  .loc 1 487
  .loc 1 487
  .loc 1 487
  lea -40(%rbp), %rax
  mov (%rax), %rax
  movsbl (%rax), %eax
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.false.25
  mov $1, %rax
  jmp .L.end.25
.L.false.25:
  mov $0, %rax
.L.end.25:
  cmp $0, %rax
  je  .L.else.24
  .loc 1 488
  .loc 1 488
  .loc 1 488
  .loc 1 488
  lea -32(%rbp), %rax
  push %rax
  .loc 1 488
  .loc 1 488
  .loc 1 488
  .loc 1 488
  .loc 1 488
  .loc 1 488
  mov $1, %rax
  push %rax
  .loc 1 488
  .loc 1 488
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 488
  .loc 1 488
  lea -40(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
.L.begin.26:
  .loc 1 488
  .loc 1 488
  .loc 1 488
  .loc 1 488
  lea -48(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 488
  .loc 1 488
  lea -32(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.false.27
  .loc 1 488
  .loc 1 488
  .loc 1 488
  mov $0, %rax
  push %rax
  .loc 1 488
  .loc 1 488
  .loc 1 488
  lea -32(%rbp), %rax
  mov (%rax), %rax
  movsbl (%rax), %eax
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.false.27
  mov $1, %rax
  jmp .L.end.27
.L.false.27:
  mov $0, %rax
.L.end.27:
  cmp $0, %rax
  je .L..30
  .loc 1 489
  .loc 1 489
  .loc 1 489
  .loc 1 489
  .loc 1 489
  .loc 1 489
  lea -32(%rbp), %rax
  mov (%rax), %rax
  movsbl (%rax), %eax
  movzbl %al, %eax
  push %rax
  pop %rdi
  mov $0, %rax
  call isspace
  cmp $0, %rax
  je  .L.else.28
  .loc 1 490
  .loc 1 490
  .loc 1 490
  .loc 1 490
  .loc 1 490
  .loc 1 490
  mov $1, %rax
  neg %rax
  jmp .L.return.sodium_ip2bin
  jmp .L.end.28
.L.else.28:
.L.end.28:
.L..31:
  .loc 1 488
  .loc 1 488
  .loc 1 488
  .loc 1 488
  .loc 1 488
  .loc 1 488
  mov $1, %rax
  push %rax
  .loc 1 488
  .loc 1 488
  mov $-1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 488
  .loc 1 488
  .loc 1 488
  lea -8(%rbp), %rax
  push %rax
  .loc 1 488
  .loc 1 488
  lea -32(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 488
  .loc 1 488
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 488
  .loc 1 488
  .loc 1 488
  .loc 1 488
  .loc 1 488
  .loc 1 488
  mov $1, %rax
  push %rax
  .loc 1 488
  .loc 1 488
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 488
  .loc 1 488
  .loc 1 488
  lea -8(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  pop %rdi
  add %rdi, %rax
  jmp .L.begin.26
.L..30:
  .loc 1 493
  .loc 1 493
  .loc 1 493
  .loc 1 493
  .loc 1 493
  .loc 1 493
  .loc 1 493
  .loc 1 493
  mov $1, %rax
  push %rax
  .loc 1 493
  .loc 1 493
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 493
  .loc 1 493
  lea -40(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 493
  .loc 1 493
  lea -32(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.29
  .loc 1 494
  .loc 1 494
  .loc 1 494
  .loc 1 494
  .loc 1 494
  .loc 1 494
  mov $1, %rax
  neg %rax
  jmp .L.return.sodium_ip2bin
  jmp .L.end.29
.L.else.29:
.L.end.29:
  jmp .L.end.24
.L.else.24:
.L.end.24:
  .loc 1 497
  .loc 1 497
  .loc 1 497
  .loc 1 497
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 497
  .loc 1 497
  sub $8, %rsp
  .loc 1 497
  .loc 1 497
  .loc 1 497
  .loc 1 497
  mov $1, %rax
  push %rax
  .loc 1 497
  .loc 1 497
  .loc 1 497
  lea -64(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 497
  lea -40(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  sub %rdi, %rax
  pop %rdi
  cdq
  idiv %edi
  push %rax
  .loc 1 497
  mov $58, %rax
  push %rax
  .loc 1 497
  lea -64(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call memchr
  add $8, %rsp
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.30
  .loc 1 498
  .loc 1 498
  .loc 1 498
  .loc 1 498
  .loc 1 498
  .loc 1 498
  .loc 1 498
  mov $0, %rax
  push %rax
  .loc 1 498
  .loc 1 498
  sub $8, %rsp
  .loc 1 498
  .loc 1 498
  lea -56(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 498
  .loc 1 498
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 498
  .loc 1 498
  lea -64(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call parse_ipv6
  add $8, %rsp
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.else.31
  .loc 1 498
  .loc 1 498
  mov $0, %rax
  jmp .L.end.31
.L.else.31:
  .loc 1 498
  .loc 1 498
  .loc 1 498
  .loc 1 498
  mov $1, %rax
  neg %rax
.L.end.31:
  jmp .L.return.sodium_ip2bin
  jmp .L.end.30
.L.else.30:
.L.end.30:
  .loc 1 500
  .loc 1 500
  .loc 1 500
  .loc 1 500
  .loc 1 500
  lea -48(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 500
  .loc 1 500
  lea -40(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.false.33
  .loc 1 500
  .loc 1 500
  .loc 1 500
  mov $37, %rax
  push %rax
  .loc 1 500
  .loc 1 500
  .loc 1 500
  lea -40(%rbp), %rax
  mov (%rax), %rax
  movsbl (%rax), %eax
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.false.33
  mov $1, %rax
  jmp .L.end.33
.L.false.33:
  mov $0, %rax
.L.end.33:
  cmp $0, %rax
  je  .L.else.32
  .loc 1 501
  .loc 1 501
  .loc 1 501
  .loc 1 501
  .loc 1 501
  .loc 1 501
  mov $1, %rax
  neg %rax
  jmp .L.return.sodium_ip2bin
  jmp .L.end.32
.L.else.32:
.L.end.32:
  .loc 1 503
  .loc 1 503
  .loc 1 503
  .loc 1 503
  mov $0, %rax
  push %rax
  .loc 1 503
  .loc 1 503
  sub $8, %rsp
  .loc 1 503
  .loc 1 503
  lea -20(%rbp), %rax
  push %rax
  .loc 1 503
  .loc 1 503
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 503
  .loc 1 503
  lea -64(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call parse_ipv4
  add $8, %rsp
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.34
  .loc 1 504
  .loc 1 504
  .loc 1 504
  .loc 1 504
  .loc 1 504
  .loc 1 504
  mov $1, %rax
  neg %rax
  jmp .L.return.sodium_ip2bin
  jmp .L.end.34
.L.else.34:
.L.end.34:
  .loc 1 506
  .loc 1 506
  .loc 1 506
  mov $10, %rax
  push %rax
  .loc 1 506
  mov $0, %rax
  push %rax
  .loc 1 506
  lea -56(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call memset
  .loc 1 507
  .loc 1 507
  .loc 1 507
  .loc 1 507
  .loc 1 507
  .loc 1 507
  .loc 1 507
  mov $1, %rax
  push %rax
  .loc 1 507
  .loc 1 507
  mov $10, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 507
  .loc 1 507
  lea -56(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 507
  .loc 1 507
  mov $255, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 508
  .loc 1 508
  .loc 1 508
  .loc 1 508
  .loc 1 508
  .loc 1 508
  .loc 1 508
  mov $1, %rax
  push %rax
  .loc 1 508
  .loc 1 508
  mov $11, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 508
  .loc 1 508
  lea -56(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 508
  .loc 1 508
  mov $255, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 509
  .loc 1 509
  .loc 1 509
  mov $4, %rax
  push %rax
  .loc 1 509
  lea -20(%rbp), %rax
  push %rax
  .loc 1 509
  .loc 1 509
  .loc 1 509
  .loc 1 509
  .loc 1 509
  mov $1, %rax
  push %rax
  .loc 1 509
  .loc 1 509
  mov $12, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 509
  .loc 1 509
  lea -56(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call memcpy
  .loc 1 511
  .loc 1 511
  .loc 1 511
  mov $0, %rax
  jmp .L.return.sodium_ip2bin
.L.return.sodium_ip2bin:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl parse_ipv6
  .text
parse_ipv6:
  push %rbp
  mov %rsp, %rbp
  sub $208, %rsp
  mov %rdi, -184(%rbp)
  mov %rsi, -192(%rbp)
  mov %rdx, -200(%rbp)
  .loc 1 386
  .loc 1 386
  .loc 1 386
  .loc 1 386
  .loc 1 386
  mov $16, %rcx
  lea -176(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 386
  .loc 1 386
  .loc 1 386
  .loc 1 386
  .loc 1 386
  .loc 1 386
  .loc 1 386
  .loc 1 386
  .loc 1 386
  .loc 1 386
  .loc 1 386
  .loc 1 386
  .loc 1 386
  .loc 1 386
  .loc 1 386
  .loc 1 386
  .loc 1 386
  .loc 1 386
  .loc 1 386
  .loc 1 386
  .loc 1 386
  .loc 1 386
  .loc 1 386
  mov $1, %rax
  push %rax
  .loc 1 386
  .loc 1 386
  mov $0, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 386
  .loc 1 386
  lea -176(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 386
  .loc 1 386
  mov $0, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 386
  .loc 1 386
  .loc 1 386
  .loc 1 386
  .loc 1 386
  .loc 1 386
  .loc 1 386
  .loc 1 386
  .loc 1 386
  .loc 1 386
  .loc 1 386
  .loc 1 386
  .loc 1 386
  .loc 1 386
  .loc 1 386
  .loc 1 387
  .loc 1 387
  .loc 1 387
  .loc 1 387
  mov $8, %rcx
  lea -160(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 387
  lea -160(%rbp), %rax
  push %rax
  .loc 1 387
  .loc 1 387
  lea -176(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 388
  .loc 1 388
  .loc 1 388
  .loc 1 388
  mov $8, %rcx
  lea -152(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 388
  lea -152(%rbp), %rax
  push %rax
  .loc 1 388
  .loc 1 388
  .loc 1 388
  .loc 1 388
  .loc 1 388
  .loc 1 388
  mov $1, %rax
  push %rax
  .loc 1 388
  .loc 1 388
  mov $16, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 388
  .loc 1 388
  lea -176(%rbp), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 389
  .loc 1 389
  .loc 1 389
  .loc 1 389
  mov $8, %rcx
  lea -144(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 389
  lea -144(%rbp), %rax
  push %rax
  .loc 1 389
  .loc 1 389
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 390
  .loc 1 390
  .loc 1 390
  .loc 1 390
  mov $8, %rcx
  lea -136(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 390
  lea -136(%rbp), %rax
  push %rax
  .loc 1 390
  .loc 1 390
  lea -184(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 391
  .loc 1 391
  .loc 1 391
  .loc 1 391
  mov $8, %rcx
  lea -128(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 391
  lea -128(%rbp), %rax
  push %rax
  .loc 1 391
  .loc 1 391
  lea -184(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 392
  .loc 1 392
  .loc 1 392
  .loc 1 392
  mov $4, %rcx
  lea -116(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 392
  lea -116(%rbp), %rax
  push %rax
  .loc 1 392
  .loc 1 392
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 393
  .loc 1 393
  .loc 1 393
  .loc 1 393
  mov $4, %rcx
  lea -112(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 393
  lea -112(%rbp), %rax
  push %rax
  .loc 1 393
  .loc 1 393
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 394
  .loc 1 394
  .loc 1 394
  .loc 1 394
  mov $4, %rcx
  lea -108(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 394
  lea -108(%rbp), %rax
  push %rax
  .loc 1 394
  .loc 1 394
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 395
  .loc 1 396
  .loc 1 398
  .loc 1 398
  .loc 1 398
  .loc 1 398
  .loc 1 398
  .loc 1 398
  .loc 1 398
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 398
  .loc 1 398
  lea -184(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.38
  .loc 1 398
  .loc 1 398
  .loc 1 398
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 398
  .loc 1 398
  lea -192(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.38
  mov $0, %rax
  jmp .L.end.38
.L.true.38:
  mov $1, %rax
.L.end.38:
  cmp $0, %rax
  jne .L.true.37
  .loc 1 398
  .loc 1 398
  .loc 1 398
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 398
  .loc 1 398
  lea -200(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.37
  mov $0, %rax
  jmp .L.end.37
.L.true.37:
  mov $1, %rax
.L.end.37:
  cmp $0, %rax
  jne .L.true.36
  .loc 1 398
  .loc 1 398
  .loc 1 398
  lea -184(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 398
  .loc 1 398
  lea -192(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setle %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.36
  mov $0, %rax
  jmp .L.end.36
.L.true.36:
  mov $1, %rax
.L.end.36:
  cmp $0, %rax
  je  .L.else.35
  .loc 1 399
  .loc 1 399
  .loc 1 399
  .loc 1 399
  mov $0, %rax
  jmp .L.return.parse_ipv6
  jmp .L.end.35
.L.else.35:
.L.end.35:
  .loc 1 401
  .loc 1 401
  .loc 1 401
  .loc 1 401
  mov $58, %rax
  push %rax
  .loc 1 401
  .loc 1 401
  .loc 1 401
  lea -136(%rbp), %rax
  mov (%rax), %rax
  movsbl (%rax), %eax
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.39
  .loc 1 402
  .loc 1 402
  .loc 1 402
  .loc 1 402
  .loc 1 402
  .loc 1 402
  .loc 1 402
  lea -96(%rbp), %rax
  push %rax
  .loc 1 402
  .loc 1 402
  lea -136(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 402
  .loc 1 402
  lea -96(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 402
  .loc 1 402
  .loc 1 402
  .loc 1 402
  .loc 1 402
  .loc 1 402
  mov $1, %rax
  push %rax
  .loc 1 402
  .loc 1 402
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 402
  .loc 1 402
  .loc 1 402
  lea -96(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  push %rax
  .loc 1 402
  .loc 1 402
  lea -192(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setle %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.41
  .loc 1 402
  .loc 1 402
  .loc 1 402
  mov $58, %rax
  push %rax
  .loc 1 402
  .loc 1 402
  .loc 1 402
  lea -136(%rbp), %rax
  mov (%rax), %rax
  movsbl (%rax), %eax
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.41
  mov $0, %rax
  jmp .L.end.41
.L.true.41:
  mov $1, %rax
.L.end.41:
  cmp $0, %rax
  je  .L.else.40
  .loc 1 403
  .loc 1 403
  .loc 1 403
  .loc 1 403
  mov $0, %rax
  jmp .L.return.parse_ipv6
  jmp .L.end.40
.L.else.40:
.L.end.40:
  .loc 1 405
  .loc 1 405
  lea -144(%rbp), %rax
  push %rax
  .loc 1 405
  .loc 1 405
  lea -160(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 406
  .loc 1 406
  lea -128(%rbp), %rax
  push %rax
  .loc 1 406
  .loc 1 406
  .loc 1 406
  lea -88(%rbp), %rax
  push %rax
  .loc 1 406
  .loc 1 406
  lea -136(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 406
  .loc 1 406
  lea -88(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 406
  .loc 1 406
  .loc 1 406
  .loc 1 406
  .loc 1 406
  .loc 1 406
  mov $1, %rax
  push %rax
  .loc 1 406
  .loc 1 406
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 406
  .loc 1 406
  .loc 1 406
  lea -88(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  pop %rdi
  mov %rax, (%rdi)
  jmp .L.end.39
.L.else.39:
.L.end.39:
  .loc 1 408
.L.begin.42:
  .loc 1 408
  .loc 1 408
  .loc 1 408
  lea -192(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 408
  .loc 1 408
  lea -136(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..26
  .loc 1 409
  .loc 1 409
  .loc 1 409
  lea -104(%rbp), %rax
  push %rax
  .loc 1 409
  .loc 1 409
  .loc 1 409
  lea -136(%rbp), %rax
  mov (%rax), %rax
  movsbl (%rax), %eax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 411
  .loc 1 411
  .loc 1 411
  .loc 1 411
  mov $58, %rax
  push %rax
  .loc 1 411
  .loc 1 411
  lea -104(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.43
  .loc 1 412
  .loc 1 412
  .loc 1 412
  .loc 1 412
  lea -112(%rbp), %rax
  movsxd (%rax), %rax
  cmp $0, %rax
  sete %al
  movzx %al, %rax
  cmp $0, %rax
  je  .L.else.44
  .loc 1 413
  .loc 1 413
  .loc 1 413
  .loc 1 413
  .loc 1 413
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 413
  .loc 1 413
  lea -144(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.45
  .loc 1 414
  .loc 1 414
  .loc 1 414
  .loc 1 414
  mov $0, %rax
  jmp .L.return.parse_ipv6
  jmp .L.end.45
.L.else.45:
.L.end.45:
  .loc 1 416
  .loc 1 416
  lea -144(%rbp), %rax
  push %rax
  .loc 1 416
  .loc 1 416
  lea -160(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 417
  .loc 1 417
  lea -128(%rbp), %rax
  push %rax
  .loc 1 417
  .loc 1 417
  .loc 1 417
  lea -80(%rbp), %rax
  push %rax
  .loc 1 417
  .loc 1 417
  lea -136(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 417
  .loc 1 417
  lea -80(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 417
  .loc 1 417
  .loc 1 417
  .loc 1 417
  .loc 1 417
  .loc 1 417
  mov $1, %rax
  push %rax
  .loc 1 417
  .loc 1 417
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 417
  .loc 1 417
  .loc 1 417
  lea -80(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 418
  jmp .L..27
  jmp .L.end.44
.L.else.44:
.L.end.44:
  .loc 1 420
  .loc 1 420
  .loc 1 420
  .loc 1 420
  .loc 1 420
  .loc 1 420
  .loc 1 420
  .loc 1 420
  mov $1, %rax
  push %rax
  .loc 1 420
  .loc 1 420
  mov $2, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 420
  .loc 1 420
  lea -160(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 420
  .loc 1 420
  lea -152(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.46
  .loc 1 421
  .loc 1 421
  .loc 1 421
  .loc 1 421
  mov $0, %rax
  jmp .L.return.parse_ipv6
  jmp .L.end.46
.L.else.46:
.L.end.46:
  .loc 1 423
  .loc 1 423
  .loc 1 423
  .loc 1 423
  .loc 1 423
  .loc 1 423
  .loc 1 423
  .loc 1 423
  mov $1, %rax
  push %rax
  .loc 1 423
  .loc 1 423
  mov $-1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 423
  .loc 1 423
  .loc 1 423
  lea -72(%rbp), %rax
  push %rax
  .loc 1 423
  .loc 1 423
  lea -160(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 423
  .loc 1 423
  lea -72(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 423
  .loc 1 423
  .loc 1 423
  .loc 1 423
  .loc 1 423
  .loc 1 423
  mov $1, %rax
  push %rax
  .loc 1 423
  .loc 1 423
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 423
  .loc 1 423
  .loc 1 423
  lea -72(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 423
  .loc 1 423
  .loc 1 423
  .loc 1 423
  mov $8, %rax
  push %rax
  .loc 1 423
  lea -116(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %rdi, %rcx
  shr %cl, %eax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 424
  .loc 1 424
  .loc 1 424
  .loc 1 424
  .loc 1 424
  .loc 1 424
  .loc 1 424
  .loc 1 424
  mov $1, %rax
  push %rax
  .loc 1 424
  .loc 1 424
  mov $-1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 424
  .loc 1 424
  .loc 1 424
  lea -64(%rbp), %rax
  push %rax
  .loc 1 424
  .loc 1 424
  lea -160(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 424
  .loc 1 424
  lea -64(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 424
  .loc 1 424
  .loc 1 424
  .loc 1 424
  .loc 1 424
  .loc 1 424
  mov $1, %rax
  push %rax
  .loc 1 424
  .loc 1 424
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 424
  .loc 1 424
  .loc 1 424
  lea -64(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 424
  .loc 1 424
  .loc 1 424
  .loc 1 424
  .loc 1 424
  mov $255, %rax
  push %rax
  .loc 1 424
  .loc 1 424
  lea -116(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  and %rdi, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 425
  .loc 1 425
  lea -116(%rbp), %rax
  push %rax
  .loc 1 425
  .loc 1 425
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 426
  .loc 1 426
  lea -112(%rbp), %rax
  push %rax
  .loc 1 426
  .loc 1 426
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 427
  .loc 1 427
  lea -108(%rbp), %rax
  push %rax
  .loc 1 427
  .loc 1 427
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 428
  .loc 1 428
  lea -128(%rbp), %rax
  push %rax
  .loc 1 428
  .loc 1 428
  .loc 1 428
  lea -56(%rbp), %rax
  push %rax
  .loc 1 428
  .loc 1 428
  lea -136(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 428
  .loc 1 428
  lea -56(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 428
  .loc 1 428
  .loc 1 428
  .loc 1 428
  .loc 1 428
  .loc 1 428
  mov $1, %rax
  push %rax
  .loc 1 428
  .loc 1 428
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 428
  .loc 1 428
  .loc 1 428
  lea -56(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 429
  .loc 1 429
  .loc 1 429
  .loc 1 429
  lea -136(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 429
  .loc 1 429
  lea -192(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setle %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.47
  .loc 1 430
  .loc 1 430
  .loc 1 430
  .loc 1 430
  mov $0, %rax
  jmp .L.return.parse_ipv6
  jmp .L.end.47
.L.else.47:
.L.end.47:
  .loc 1 432
  jmp .L..27
  jmp .L.end.43
.L.else.43:
.L.end.43:
  .loc 1 434
  .loc 1 434
  .loc 1 434
  .loc 1 434
  mov $46, %rax
  push %rax
  .loc 1 434
  .loc 1 434
  lea -104(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.48
  .loc 1 435
  .loc 1 435
  .loc 1 435
  .loc 1 435
  .loc 1 435
  .loc 1 435
  .loc 1 435
  .loc 1 435
  .loc 1 435
  .loc 1 435
  mov $1, %rax
  push %rax
  .loc 1 435
  .loc 1 435
  mov $4, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 435
  .loc 1 435
  lea -160(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 435
  .loc 1 435
  lea -152(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.50
  .loc 1 435
  .loc 1 435
  .loc 1 435
  mov $0, %rax
  push %rax
  .loc 1 435
  .loc 1 435
  sub $8, %rsp
  .loc 1 435
  .loc 1 435
  lea -160(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 435
  .loc 1 435
  lea -192(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 435
  .loc 1 435
  lea -128(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call parse_ipv4
  add $8, %rsp
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.50
  mov $0, %rax
  jmp .L.end.50
.L.true.50:
  mov $1, %rax
.L.end.50:
  cmp $0, %rax
  je  .L.else.49
  .loc 1 436
  .loc 1 436
  .loc 1 436
  .loc 1 436
  mov $0, %rax
  jmp .L.return.parse_ipv6
  jmp .L.end.49
.L.else.49:
.L.end.49:
  .loc 1 438
  .loc 1 438
  .loc 1 438
  lea -48(%rbp), %rax
  push %rax
  .loc 1 438
  .loc 1 438
  lea -160(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 438
  .loc 1 438
  lea -48(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 438
  .loc 1 438
  .loc 1 438
  .loc 1 438
  .loc 1 438
  .loc 1 438
  mov $1, %rax
  push %rax
  .loc 1 438
  .loc 1 438
  mov $4, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 438
  .loc 1 438
  .loc 1 438
  lea -48(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 439
  .loc 1 439
  lea -112(%rbp), %rax
  push %rax
  .loc 1 439
  .loc 1 439
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 440
  jmp .L..26
  jmp .L.end.48
.L.else.48:
.L.end.48:
  .loc 1 442
  .loc 1 442
  lea -100(%rbp), %rax
  push %rax
  .loc 1 442
  .loc 1 442
  sub $8, %rsp
  .loc 1 442
  .loc 1 442
  lea -104(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call ip_hex_digit
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 443
  .loc 1 443
  .loc 1 443
  .loc 1 443
  .loc 1 443
  mov $0, %rax
  push %rax
  .loc 1 443
  .loc 1 443
  lea -100(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.52
  .loc 1 443
  .loc 1 443
  .loc 1 443
  lea -108(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 443
  .loc 1 443
  mov $4, %rax
  pop %rdi
  cmp %edi, %eax
  setle %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.52
  mov $0, %rax
  jmp .L.end.52
.L.true.52:
  mov $1, %rax
.L.end.52:
  cmp $0, %rax
  je  .L.else.51
  .loc 1 444
  .loc 1 444
  .loc 1 444
  .loc 1 444
  mov $0, %rax
  jmp .L.return.parse_ipv6
  jmp .L.end.51
.L.else.51:
.L.end.51:
  .loc 1 446
  .loc 1 446
  lea -116(%rbp), %rax
  push %rax
  .loc 1 446
  .loc 1 446
  .loc 1 446
  .loc 1 446
  .loc 1 446
  lea -100(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 446
  .loc 1 446
  .loc 1 446
  mov $4, %rax
  push %rax
  .loc 1 446
  lea -116(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %rdi, %rcx
  shl %cl, %eax
  pop %rdi
  or %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 447
  .loc 1 447
  lea -112(%rbp), %rax
  push %rax
  .loc 1 447
  .loc 1 447
  mov $1, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 448
  .loc 1 448
  .loc 1 448
  .loc 1 448
  .loc 1 448
  mov $-1, %rax
  push %rax
  .loc 1 448
  .loc 1 448
  .loc 1 448
  lea -40(%rbp), %rax
  push %rax
  .loc 1 448
  .loc 1 448
  lea -108(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 448
  .loc 1 448
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 448
  .loc 1 448
  .loc 1 448
  .loc 1 448
  mov $1, %rax
  push %rax
  .loc 1 448
  .loc 1 448
  .loc 1 448
  lea -40(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  pop %rdi
  add %edi, %eax
  .loc 1 449
  .loc 1 449
  .loc 1 449
  .loc 1 449
  .loc 1 449
  .loc 1 449
  .loc 1 449
  mov $1, %rax
  push %rax
  .loc 1 449
  .loc 1 449
  mov $-1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 449
  .loc 1 449
  .loc 1 449
  lea -32(%rbp), %rax
  push %rax
  .loc 1 449
  .loc 1 449
  lea -136(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 449
  .loc 1 449
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 449
  .loc 1 449
  .loc 1 449
  .loc 1 449
  .loc 1 449
  .loc 1 449
  mov $1, %rax
  push %rax
  .loc 1 449
  .loc 1 449
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 449
  .loc 1 449
  .loc 1 449
  lea -32(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  pop %rdi
  add %rdi, %rax
.L..27:
  jmp .L.begin.42
.L..26:
  .loc 1 451
  .loc 1 451
  lea -112(%rbp), %rax
  movsxd (%rax), %rax
  cmp $0, %rax
  je  .L.else.53
  .loc 1 452
  .loc 1 452
  .loc 1 452
  .loc 1 452
  .loc 1 452
  .loc 1 452
  .loc 1 452
  .loc 1 452
  .loc 1 452
  mov $1, %rax
  push %rax
  .loc 1 452
  .loc 1 452
  mov $2, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 452
  .loc 1 452
  lea -160(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 452
  .loc 1 452
  lea -152(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.54
  .loc 1 453
  .loc 1 453
  .loc 1 453
  .loc 1 453
  mov $0, %rax
  jmp .L.return.parse_ipv6
  jmp .L.end.54
.L.else.54:
.L.end.54:
  .loc 1 455
  .loc 1 455
  .loc 1 455
  .loc 1 455
  .loc 1 455
  .loc 1 455
  .loc 1 455
  .loc 1 455
  mov $1, %rax
  push %rax
  .loc 1 455
  .loc 1 455
  mov $-1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 455
  .loc 1 455
  .loc 1 455
  lea -24(%rbp), %rax
  push %rax
  .loc 1 455
  .loc 1 455
  lea -160(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 455
  .loc 1 455
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 455
  .loc 1 455
  .loc 1 455
  .loc 1 455
  .loc 1 455
  .loc 1 455
  mov $1, %rax
  push %rax
  .loc 1 455
  .loc 1 455
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 455
  .loc 1 455
  .loc 1 455
  lea -24(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 455
  .loc 1 455
  .loc 1 455
  .loc 1 455
  mov $8, %rax
  push %rax
  .loc 1 455
  lea -116(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %rdi, %rcx
  shr %cl, %eax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 456
  .loc 1 456
  .loc 1 456
  .loc 1 456
  .loc 1 456
  .loc 1 456
  .loc 1 456
  .loc 1 456
  mov $1, %rax
  push %rax
  .loc 1 456
  .loc 1 456
  mov $-1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 456
  .loc 1 456
  .loc 1 456
  lea -16(%rbp), %rax
  push %rax
  .loc 1 456
  .loc 1 456
  lea -160(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 456
  .loc 1 456
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 456
  .loc 1 456
  .loc 1 456
  .loc 1 456
  .loc 1 456
  .loc 1 456
  mov $1, %rax
  push %rax
  .loc 1 456
  .loc 1 456
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 456
  .loc 1 456
  .loc 1 456
  lea -16(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 456
  .loc 1 456
  .loc 1 456
  .loc 1 456
  .loc 1 456
  mov $255, %rax
  push %rax
  .loc 1 456
  .loc 1 456
  lea -116(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  and %rdi, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  jmp .L.end.53
.L.else.53:
.L.end.53:
  .loc 1 458
  .loc 1 458
  .loc 1 458
  .loc 1 458
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 458
  .loc 1 458
  lea -144(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.55
  .loc 1 459
  .loc 1 459
  .loc 1 459
  .loc 1 459
  .loc 1 459
  mov $4, %rcx
  lea -4(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 459
  lea -4(%rbp), %rax
  push %rax
  .loc 1 459
  .loc 1 459
  .loc 1 459
  .loc 1 459
  .loc 1 459
  mov $1, %rax
  push %rax
  .loc 1 459
  .loc 1 459
  .loc 1 459
  lea -144(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 459
  lea -160(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  sub %rdi, %rax
  pop %rdi
  cdq
  idiv %edi
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 461
  .loc 1 461
  .loc 1 461
  .loc 1 461
  lea -152(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 461
  .loc 1 461
  lea -160(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.56
  .loc 1 462
  .loc 1 462
  .loc 1 462
  .loc 1 462
  mov $0, %rax
  jmp .L.return.parse_ipv6
  jmp .L.end.56
.L.else.56:
.L.end.56:
  .loc 1 464
  .loc 1 464
  .loc 1 464
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 464
  lea -144(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 464
  .loc 1 464
  .loc 1 464
  .loc 1 464
  mov $1, %rax
  push %rax
  .loc 1 464
  .loc 1 464
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 464
  lea -152(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  sub %rdi, %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call memmove
  .loc 1 465
  .loc 1 465
  .loc 1 465
  .loc 1 465
  .loc 1 465
  .loc 1 465
  mov $1, %rax
  push %rax
  .loc 1 465
  .loc 1 465
  .loc 1 465
  lea -144(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 465
  .loc 1 465
  .loc 1 465
  .loc 1 465
  mov $1, %rax
  push %rax
  .loc 1 465
  .loc 1 465
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 465
  lea -152(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  sub %rdi, %rax
  pop %rdi
  sub %rdi, %rax
  pop %rdi
  cdq
  idiv %edi
  push %rax
  .loc 1 465
  mov $0, %rax
  push %rax
  .loc 1 465
  lea -144(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call memset
  .loc 1 466
  .loc 1 466
  lea -160(%rbp), %rax
  push %rax
  .loc 1 466
  .loc 1 466
  lea -152(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  mov %rax, (%rdi)
  jmp .L.end.55
.L.else.55:
.L.end.55:
  .loc 1 468
  .loc 1 468
  .loc 1 468
  .loc 1 468
  lea -152(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 468
  .loc 1 468
  lea -160(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.57
  .loc 1 469
  .loc 1 469
  .loc 1 469
  .loc 1 469
  mov $0, %rax
  jmp .L.return.parse_ipv6
  jmp .L.end.57
.L.else.57:
.L.end.57:
  .loc 1 471
  .loc 1 471
  .loc 1 471
  mov $16, %rax
  push %rax
  .loc 1 471
  lea -176(%rbp), %rax
  push %rax
  .loc 1 471
  lea -200(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  mov $0, %rax
  call memcpy
  .loc 1 473
  .loc 1 473
  .loc 1 473
  mov $1, %rax
  jmp .L.return.parse_ipv6
.L.return.parse_ipv6:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl parse_ipv4
  .text
parse_ipv4:
  push %rbp
  mov %rsp, %rbp
  sub $80, %rsp
  mov %rdi, -64(%rbp)
  mov %rsi, -72(%rbp)
  mov %rdx, -80(%rbp)
  .loc 1 353
  .loc 1 353
  .loc 1 353
  .loc 1 353
  .loc 1 353
  mov $8, %rcx
  lea -56(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 353
  lea -56(%rbp), %rax
  push %rax
  .loc 1 353
  .loc 1 353
  lea -64(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 354
  .loc 1 356
  .loc 1 356
  .loc 1 356
  .loc 1 356
  .loc 1 356
  .loc 1 356
  .loc 1 356
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 356
  .loc 1 356
  lea -64(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.61
  .loc 1 356
  .loc 1 356
  .loc 1 356
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 356
  .loc 1 356
  lea -72(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.61
  mov $0, %rax
  jmp .L.end.61
.L.true.61:
  mov $1, %rax
.L.end.61:
  cmp $0, %rax
  jne .L.true.60
  .loc 1 356
  .loc 1 356
  .loc 1 356
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 356
  .loc 1 356
  lea -80(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.60
  mov $0, %rax
  jmp .L.end.60
.L.true.60:
  mov $1, %rax
.L.end.60:
  cmp $0, %rax
  jne .L.true.59
  .loc 1 356
  .loc 1 356
  .loc 1 356
  lea -64(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 356
  .loc 1 356
  lea -72(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setle %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.59
  mov $0, %rax
  jmp .L.end.59
.L.true.59:
  mov $1, %rax
.L.end.59:
  cmp $0, %rax
  je  .L.else.58
  .loc 1 357
  .loc 1 357
  .loc 1 357
  .loc 1 357
  mov $0, %rax
  jmp .L.return.parse_ipv4
  jmp .L.end.58
.L.else.58:
.L.end.58:
  .loc 1 359
  .loc 1 359
  .loc 1 359
  lea -44(%rbp), %rax
  push %rax
  .loc 1 359
  .loc 1 359
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
.L.begin.62:
  .loc 1 359
  .loc 1 359
  .loc 1 359
  mov $4, %rax
  push %rax
  .loc 1 359
  .loc 1 359
  lea -44(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..22
  .loc 1 360
  .loc 1 360
  .loc 1 360
  .loc 1 360
  .loc 1 360
  mov $4, %rcx
  lea -32(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 360
  lea -32(%rbp), %rax
  push %rax
  .loc 1 360
  .loc 1 360
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 361
  .loc 1 361
  .loc 1 361
  .loc 1 361
  mov $4, %rcx
  lea -28(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 361
  lea -28(%rbp), %rax
  push %rax
  .loc 1 361
  .loc 1 361
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 363
.L.begin.63:
  .loc 1 363
  .loc 1 363
  .loc 1 363
  .loc 1 363
  .loc 1 363
  lea -72(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 363
  .loc 1 363
  lea -56(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.false.65
  .loc 1 363
  .loc 1 363
  .loc 1 363
  .loc 1 363
  lea -56(%rbp), %rax
  mov (%rax), %rax
  movsbl (%rax), %eax
  push %rax
  .loc 1 363
  .loc 1 363
  mov $48, %rax
  pop %rdi
  cmp %edi, %eax
  setle %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.false.65
  mov $1, %rax
  jmp .L.end.65
.L.false.65:
  mov $0, %rax
.L.end.65:
  cmp $0, %rax
  je .L.false.64
  .loc 1 363
  .loc 1 363
  .loc 1 363
  mov $57, %rax
  push %rax
  .loc 1 363
  .loc 1 363
  .loc 1 363
  lea -56(%rbp), %rax
  mov (%rax), %rax
  movsbl (%rax), %eax
  pop %rdi
  cmp %edi, %eax
  setle %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.false.64
  mov $1, %rax
  jmp .L.end.64
.L.false.64:
  mov $0, %rax
.L.end.64:
  cmp $0, %rax
  je .L..24
  .loc 1 364
  .loc 1 364
  .loc 1 364
  lea -32(%rbp), %rax
  push %rax
  .loc 1 364
  .loc 1 364
  .loc 1 364
  .loc 1 364
  .loc 1 364
  .loc 1 364
  .loc 1 364
  mov $48, %rax
  push %rax
  .loc 1 364
  .loc 1 364
  .loc 1 364
  .loc 1 364
  .loc 1 364
  .loc 1 364
  .loc 1 364
  .loc 1 364
  mov $1, %rax
  push %rax
  .loc 1 364
  .loc 1 364
  mov $-1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 364
  .loc 1 364
  .loc 1 364
  lea -24(%rbp), %rax
  push %rax
  .loc 1 364
  .loc 1 364
  lea -56(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 364
  .loc 1 364
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 364
  .loc 1 364
  .loc 1 364
  .loc 1 364
  .loc 1 364
  .loc 1 364
  mov $1, %rax
  push %rax
  .loc 1 364
  .loc 1 364
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 364
  .loc 1 364
  .loc 1 364
  lea -24(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  pop %rdi
  add %rdi, %rax
  movsbl (%rax), %eax
  pop %rdi
  sub %edi, %eax
  push %rax
  .loc 1 364
  .loc 1 364
  .loc 1 364
  .loc 1 364
  mov $10, %rax
  push %rax
  .loc 1 364
  .loc 1 364
  lea -32(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  imul %edi, %eax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 365
  .loc 1 365
  .loc 1 365
  .loc 1 365
  .loc 1 365
  .loc 1 365
  lea -16(%rbp), %rax
  push %rax
  .loc 1 365
  .loc 1 365
  lea -28(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 365
  .loc 1 365
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 365
  .loc 1 365
  .loc 1 365
  .loc 1 365
  mov $1, %rax
  push %rax
  .loc 1 365
  .loc 1 365
  .loc 1 365
  lea -16(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  push %rax
  .loc 1 365
  .loc 1 365
  mov $3, %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.67
  .loc 1 365
  .loc 1 365
  .loc 1 365
  lea -32(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 365
  .loc 1 365
  mov $255, %rax
  pop %rdi
  cmp %edi, %eax
  setb %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.67
  mov $0, %rax
  jmp .L.end.67
.L.true.67:
  mov $1, %rax
.L.end.67:
  cmp $0, %rax
  je  .L.else.66
  .loc 1 366
  .loc 1 366
  .loc 1 366
  .loc 1 366
  mov $0, %rax
  jmp .L.return.parse_ipv4
  jmp .L.end.66
.L.else.66:
.L.end.66:
.L..25:
  jmp .L.begin.63
.L..24:
  .loc 1 369
  .loc 1 369
  .loc 1 369
  .loc 1 369
  mov $0, %rax
  push %rax
  .loc 1 369
  .loc 1 369
  lea -28(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.68
  .loc 1 370
  .loc 1 370
  .loc 1 370
  .loc 1 370
  mov $0, %rax
  jmp .L.return.parse_ipv4
  jmp .L.end.68
.L.else.68:
.L.end.68:
  .loc 1 372
  .loc 1 372
  .loc 1 372
  .loc 1 372
  .loc 1 372
  .loc 1 372
  .loc 1 372
  mov $1, %rax
  push %rax
  .loc 1 372
  .loc 1 372
  lea -44(%rbp), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 372
  .loc 1 372
  lea -80(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 372
  .loc 1 372
  .loc 1 372
  lea -32(%rbp), %rax
  movsxd (%rax), %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 374
  .loc 1 374
  .loc 1 374
  .loc 1 374
  mov $3, %rax
  push %rax
  .loc 1 374
  .loc 1 374
  lea -44(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.69
  .loc 1 375
  .loc 1 375
  .loc 1 375
  .loc 1 375
  .loc 1 375
  .loc 1 375
  lea -56(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 375
  .loc 1 375
  lea -72(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setle %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.71
  .loc 1 375
  .loc 1 375
  .loc 1 375
  mov $46, %rax
  push %rax
  .loc 1 375
  .loc 1 375
  .loc 1 375
  .loc 1 375
  .loc 1 375
  .loc 1 375
  .loc 1 375
  .loc 1 375
  mov $1, %rax
  push %rax
  .loc 1 375
  .loc 1 375
  mov $-1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 375
  .loc 1 375
  .loc 1 375
  lea -8(%rbp), %rax
  push %rax
  .loc 1 375
  .loc 1 375
  lea -56(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 375
  .loc 1 375
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 375
  .loc 1 375
  .loc 1 375
  .loc 1 375
  .loc 1 375
  .loc 1 375
  mov $1, %rax
  push %rax
  .loc 1 375
  .loc 1 375
  mov $1, %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 375
  .loc 1 375
  .loc 1 375
  lea -8(%rbp), %rax
  mov (%rax), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  pop %rdi
  add %rdi, %rax
  movsbl (%rax), %eax
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.71
  mov $0, %rax
  jmp .L.end.71
.L.true.71:
  mov $1, %rax
.L.end.71:
  cmp $0, %rax
  je  .L.else.70
  .loc 1 376
  .loc 1 376
  .loc 1 376
  .loc 1 376
  mov $0, %rax
  jmp .L.return.parse_ipv4
  jmp .L.end.70
.L.else.70:
.L.end.70:
  jmp .L.end.69
.L.else.69:
.L.end.69:
.L..23:
  .loc 1 359
  .loc 1 359
  .loc 1 359
  .loc 1 359
  mov $-1, %rax
  push %rax
  .loc 1 359
  .loc 1 359
  .loc 1 359
  lea -40(%rbp), %rax
  push %rax
  .loc 1 359
  .loc 1 359
  lea -44(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 359
  .loc 1 359
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 359
  .loc 1 359
  .loc 1 359
  .loc 1 359
  mov $1, %rax
  push %rax
  .loc 1 359
  .loc 1 359
  .loc 1 359
  lea -40(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  pop %rdi
  add %edi, %eax
  jmp .L.begin.62
.L..22:
  .loc 1 380
  .loc 1 380
  .loc 1 380
  .loc 1 380
  .loc 1 380
  lea -72(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 380
  .loc 1 380
  lea -56(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  sete %al
  movzb %al, %rax
  jmp .L.return.parse_ipv4
.L.return.parse_ipv4:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl ip_hex_digit
  .text
ip_hex_digit:
  push %rbp
  mov %rsp, %rbp
  sub $16, %rsp
  mov %edi, -4(%rbp)
  .loc 1 341
  .loc 1 341
  .loc 1 341
  .loc 1 341
  .loc 1 341
  .loc 1 341
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 341
  .loc 1 341
  mov $48, %rax
  pop %rdi
  cmp %edi, %eax
  setle %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.false.73
  .loc 1 341
  .loc 1 341
  .loc 1 341
  mov $57, %rax
  push %rax
  .loc 1 341
  .loc 1 341
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setle %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.false.73
  mov $1, %rax
  jmp .L.end.73
.L.false.73:
  mov $0, %rax
.L.end.73:
  cmp $0, %rax
  je  .L.else.72
  .loc 1 342
  .loc 1 342
  .loc 1 342
  .loc 1 342
  .loc 1 342
  .loc 1 342
  mov $48, %rax
  push %rax
  .loc 1 342
  .loc 1 342
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  jmp .L.return.ip_hex_digit
  jmp .L.end.72
.L.else.72:
.L.end.72:
  .loc 1 344
  .loc 1 344
  .loc 1 344
  .loc 1 344
  .loc 1 344
  .loc 1 344
  .loc 1 344
  mov $32, %rax
  push %rax
  .loc 1 344
  .loc 1 344
  .loc 1 344
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  or %rdi, %rax
  push %rax
  .loc 1 344
  .loc 1 344
  mov $97, %rax
  pop %rdi
  cmp %edi, %eax
  setbe %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.false.75
  .loc 1 344
  .loc 1 344
  .loc 1 344
  mov $102, %rax
  push %rax
  .loc 1 344
  .loc 1 344
  .loc 1 344
  .loc 1 344
  mov $32, %rax
  push %rax
  .loc 1 344
  .loc 1 344
  .loc 1 344
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  or %rdi, %rax
  pop %rdi
  cmp %edi, %eax
  setbe %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.false.75
  mov $1, %rax
  jmp .L.end.75
.L.false.75:
  mov $0, %rax
.L.end.75:
  cmp $0, %rax
  je  .L.else.74
  .loc 1 345
  .loc 1 345
  .loc 1 345
  .loc 1 345
  .loc 1 345
  .loc 1 345
  mov $10, %rax
  push %rax
  .loc 1 345
  .loc 1 345
  .loc 1 345
  .loc 1 345
  mov $97, %rax
  push %rax
  .loc 1 345
  .loc 1 345
  .loc 1 345
  .loc 1 345
  mov $32, %rax
  push %rax
  .loc 1 345
  .loc 1 345
  .loc 1 345
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  or %rdi, %rax
  pop %rdi
  sub %edi, %eax
  pop %rdi
  add %edi, %eax
  jmp .L.return.ip_hex_digit
  jmp .L.end.74
.L.else.74:
.L.end.74:
  .loc 1 347
  .loc 1 347
  .loc 1 347
  .loc 1 347
  .loc 1 347
  mov $1, %rax
  neg %rax
  jmp .L.return.ip_hex_digit
.L.return.ip_hex_digit:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl sodium_base642bin
  .text
sodium_base642bin:
  push %rbp
  mov %rsp, %rbp
  sub $144, %rsp
  mov %rdi, -88(%rbp)
  mov %esi, -92(%rbp)
  mov %rdx, -104(%rbp)
  mov %ecx, -108(%rbp)
  mov %r8, -120(%rbp)
  mov %r9, -128(%rbp)
  mov 16(%rbp), %rax
  mov %rax, -136(%rbp)
  mov 24(%rbp), %rax
  mov %eax, -140(%rbp)
  .loc 1 274
  .loc 1 274
  .loc 1 274
  .loc 1 274
  .loc 1 274
  mov $4, %rcx
  lea -80(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 274
  lea -80(%rbp), %rax
  push %rax
  .loc 1 274
  .loc 1 274
  .loc 1 274
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 275
  .loc 1 275
  .loc 1 275
  .loc 1 275
  mov $4, %rcx
  lea -76(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 275
  lea -76(%rbp), %rax
  push %rax
  .loc 1 275
  .loc 1 275
  .loc 1 275
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 276
  .loc 1 276
  .loc 1 276
  .loc 1 276
  mov $4, %rcx
  lea -72(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 276
  lea -72(%rbp), %rax
  push %rax
  .loc 1 276
  .loc 1 276
  .loc 1 276
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 277
  .loc 1 278
  .loc 1 278
  .loc 1 278
  .loc 1 278
  mov $4, %rcx
  lea -64(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 278
  lea -64(%rbp), %rax
  push %rax
  .loc 1 278
  .loc 1 278
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 279
  .loc 1 279
  .loc 1 279
  .loc 1 279
  mov $4, %rcx
  lea -60(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 279
  lea -60(%rbp), %rax
  push %rax
  .loc 1 279
  .loc 1 279
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 280
  .loc 1 281
  .loc 1 283
  .loc 1 283
  .loc 1 283
  .loc 1 283
  lea -140(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call sodium_base64_check_variant
  .loc 1 284
  .loc 1 284
  lea -68(%rbp), %rax
  push %rax
  .loc 1 284
  .loc 1 284
  .loc 1 284
  .loc 1 284
  lea VARIANT_URLSAFE_MASK(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 284
  .loc 1 284
  .loc 1 284
  lea -140(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 285
.L.begin.76:
  .loc 1 285
  .loc 1 285
  .loc 1 285
  lea -108(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 285
  .loc 1 285
  lea -76(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..18
  .loc 1 286
  .loc 1 286
  .loc 1 286
  lea -49(%rbp), %rax
  push %rax
  .loc 1 286
  .loc 1 286
  .loc 1 286
  .loc 1 286
  .loc 1 286
  .loc 1 286
  .loc 1 286
  mov $1, %rax
  push %rax
  .loc 1 286
  .loc 1 286
  lea -76(%rbp), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 286
  .loc 1 286
  lea -104(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  movsbl (%rax), %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 287
  .loc 1 287
  lea -68(%rbp), %rax
  movsxd (%rax), %rax
  cmp $0, %rax
  je  .L.else.77
  .loc 1 288
  .loc 1 288
  .loc 1 288
  lea -56(%rbp), %rax
  push %rax
  .loc 1 288
  .loc 1 288
  sub $8, %rsp
  .loc 1 288
  .loc 1 288
  lea -49(%rbp), %rax
  movsbl (%rax), %eax
  push %rax
  pop %rdi
  mov $0, %rax
  call b64_urlsafe_char_to_byte
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.end.77
.L.else.77:
  .loc 1 290
  .loc 1 290
  .loc 1 290
  lea -56(%rbp), %rax
  push %rax
  .loc 1 290
  .loc 1 290
  sub $8, %rsp
  .loc 1 290
  .loc 1 290
  lea -49(%rbp), %rax
  movsbl (%rax), %eax
  push %rax
  pop %rdi
  mov $0, %rax
  call b64_char_to_byte
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
.L.end.77:
  .loc 1 292
  .loc 1 292
  .loc 1 292
  .loc 1 292
  mov $255, %rax
  push %rax
  .loc 1 292
  .loc 1 292
  lea -56(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.78
  .loc 1 293
  .loc 1 293
  .loc 1 293
  .loc 1 293
  .loc 1 293
  .loc 1 293
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 293
  .loc 1 293
  lea -120(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.false.80
  .loc 1 293
  .loc 1 293
  .loc 1 293
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 293
  .loc 1 293
  sub $8, %rsp
  .loc 1 293
  lea -49(%rbp), %rax
  movsbl (%rax), %eax
  push %rax
  .loc 1 293
  lea -120(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call strchr
  add $8, %rsp
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.false.80
  mov $1, %rax
  jmp .L.end.80
.L.false.80:
  mov $0, %rax
.L.end.80:
  cmp $0, %rax
  je  .L.else.79
  .loc 1 294
  .loc 1 294
  .loc 1 294
  .loc 1 294
  .loc 1 294
  .loc 1 294
  mov $-1, %rax
  push %rax
  .loc 1 294
  .loc 1 294
  .loc 1 294
  lea -48(%rbp), %rax
  push %rax
  .loc 1 294
  .loc 1 294
  lea -76(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 294
  .loc 1 294
  lea -48(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 294
  .loc 1 294
  .loc 1 294
  .loc 1 294
  mov $1, %rax
  push %rax
  .loc 1 294
  .loc 1 294
  .loc 1 294
  lea -48(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  pop %rdi
  add %edi, %eax
  .loc 1 295
  jmp .L..19
  jmp .L.end.79
.L.else.79:
.L.end.79:
  .loc 1 297
  jmp .L..18
  jmp .L.end.78
.L.else.78:
.L.end.78:
  .loc 1 299
  .loc 1 299
  lea -60(%rbp), %rax
  push %rax
  .loc 1 299
  .loc 1 299
  .loc 1 299
  .loc 1 299
  lea -56(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 299
  .loc 1 299
  .loc 1 299
  mov $6, %rax
  push %rax
  .loc 1 299
  lea -60(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %rdi, %rcx
  shl %cl, %eax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 300
  .loc 1 300
  .loc 1 300
  lea -40(%rbp), %rax
  push %rax
  .loc 1 300
  .loc 1 300
  lea -80(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 300
  .loc 1 300
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 300
  .loc 1 300
  .loc 1 300
  .loc 1 300
  mov $6, %rax
  push %rax
  .loc 1 300
  .loc 1 300
  .loc 1 300
  lea -40(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 301
  .loc 1 301
  .loc 1 301
  .loc 1 301
  lea -80(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 301
  .loc 1 301
  mov $8, %rax
  pop %rdi
  cmp %edi, %eax
  setle %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.81
  .loc 1 302
  .loc 1 302
  .loc 1 302
  .loc 1 302
  lea -32(%rbp), %rax
  push %rax
  .loc 1 302
  .loc 1 302
  lea -80(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 302
  .loc 1 302
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 302
  .loc 1 302
  .loc 1 302
  .loc 1 302
  mov $8, %rax
  push %rax
  .loc 1 302
  .loc 1 302
  .loc 1 302
  lea -32(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 303
  .loc 1 303
  .loc 1 303
  .loc 1 303
  lea -72(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 303
  .loc 1 303
  lea -92(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setle %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.82
  .loc 1 304
  .loc 1 304
  .loc 1 304
  lea errno(%rip), %rax
  push %rax
  .loc 1 304
  .loc 1 304
  lea ERANGE(%rip), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 305
  .loc 1 305
  lea -64(%rbp), %rax
  push %rax
  .loc 1 305
  .loc 1 305
  .loc 1 305
  .loc 1 305
  mov $1, %rax
  neg %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 306
  jmp .L..18
  jmp .L.end.82
.L.else.82:
.L.end.82:
  .loc 1 308
  .loc 1 308
  .loc 1 308
  .loc 1 308
  .loc 1 308
  .loc 1 308
  .loc 1 308
  mov $1, %rax
  push %rax
  .loc 1 308
  .loc 1 308
  .loc 1 308
  .loc 1 308
  .loc 1 308
  mov $-1, %rax
  push %rax
  .loc 1 308
  .loc 1 308
  .loc 1 308
  lea -24(%rbp), %rax
  push %rax
  .loc 1 308
  .loc 1 308
  lea -72(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 308
  .loc 1 308
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 308
  .loc 1 308
  .loc 1 308
  .loc 1 308
  mov $1, %rax
  push %rax
  .loc 1 308
  .loc 1 308
  .loc 1 308
  lea -24(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  pop %rdi
  add %edi, %eax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 308
  .loc 1 308
  lea -88(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 308
  .loc 1 308
  .loc 1 308
  .loc 1 308
  mov $255, %rax
  push %rax
  .loc 1 308
  .loc 1 308
  .loc 1 308
  lea -80(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 308
  lea -60(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %rdi, %rcx
  shr %cl, %eax
  pop %rdi
  and %rdi, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  jmp .L.end.81
.L.else.81:
.L.end.81:
  .loc 1 310
  .loc 1 310
  .loc 1 310
  .loc 1 310
  .loc 1 310
  mov $-1, %rax
  push %rax
  .loc 1 310
  .loc 1 310
  .loc 1 310
  lea -16(%rbp), %rax
  push %rax
  .loc 1 310
  .loc 1 310
  lea -76(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 310
  .loc 1 310
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 310
  .loc 1 310
  .loc 1 310
  .loc 1 310
  mov $1, %rax
  push %rax
  .loc 1 310
  .loc 1 310
  .loc 1 310
  lea -16(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  pop %rdi
  add %edi, %eax
.L..19:
  jmp .L.begin.76
.L..18:
  .loc 1 312
  .loc 1 312
  .loc 1 312
  .loc 1 312
  .loc 1 312
  lea -80(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 312
  .loc 1 312
  mov $4, %rax
  pop %rdi
  cmp %edi, %eax
  setb %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.84
  .loc 1 312
  .loc 1 312
  .loc 1 312
  mov $0, %rax
  push %rax
  .loc 1 312
  .loc 1 312
  .loc 1 312
  .loc 1 312
  .loc 1 312
  .loc 1 312
  mov $1, %rax
  push %rax
  .loc 1 312
  .loc 1 312
  .loc 1 312
  lea -80(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 312
  mov $1, %rax
  pop %rdi
  mov %rdi, %rcx
  shl %cl, %eax
  pop %rdi
  sub %edi, %eax
  push %rax
  .loc 1 312
  .loc 1 312
  lea -60(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.84
  mov $0, %rax
  jmp .L.end.84
.L.true.84:
  mov $1, %rax
.L.end.84:
  cmp $0, %rax
  je  .L.else.83
  .loc 1 313
  .loc 1 313
  .loc 1 313
  lea -64(%rbp), %rax
  push %rax
  .loc 1 313
  .loc 1 313
  .loc 1 313
  .loc 1 313
  mov $1, %rax
  neg %rax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.end.83
.L.else.83:
  .loc 1 314
  .loc 1 314
  .loc 1 314
  .loc 1 314
  .loc 1 314
  mov $0, %rax
  push %rax
  .loc 1 314
  .loc 1 314
  lea -64(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.false.86
  .loc 1 315
  .loc 1 315
  .loc 1 315
  mov $0, %rax
  push %rax
  .loc 1 315
  .loc 1 315
  .loc 1 315
  .loc 1 315
  lea VARIANT_NO_PADDING_MASK(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 315
  .loc 1 315
  .loc 1 315
  lea -140(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.false.86
  mov $1, %rax
  jmp .L.end.86
.L.false.86:
  mov $0, %rax
.L.end.86:
  cmp $0, %rax
  je  .L.else.85
  .loc 1 316
  .loc 1 316
  .loc 1 316
  lea -64(%rbp), %rax
  push %rax
  .loc 1 316
  .loc 1 316
  sub $8, %rsp
  .loc 1 317
  .loc 1 317
  .loc 1 317
  .loc 1 317
  mov $2, %rax
  push %rax
  .loc 1 317
  .loc 1 317
  lea -80(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cdq
  idiv %edi
  push %rax
  .loc 1 316
  .loc 1 316
  lea -120(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 316
  .loc 1 316
  lea -76(%rbp), %rax
  push %rax
  .loc 1 316
  .loc 1 316
  lea -108(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 316
  .loc 1 316
  lea -104(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  pop %rdx
  pop %rcx
  pop %r8
  mov $0, %rax
  call _sodium_base642bin_skip_padding
  add $8, %rsp
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.end.85
.L.else.85:
.L.end.85:
.L.end.83:
  .loc 1 319
  .loc 1 319
  .loc 1 319
  .loc 1 319
  mov $0, %rax
  push %rax
  .loc 1 319
  .loc 1 319
  lea -64(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.87
  .loc 1 320
  .loc 1 320
  .loc 1 320
  lea -72(%rbp), %rax
  push %rax
  .loc 1 320
  .loc 1 320
  .loc 1 320
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.end.87
.L.else.87:
  .loc 1 321
  .loc 1 321
  .loc 1 321
  .loc 1 321
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 321
  .loc 1 321
  lea -120(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.88
  .loc 1 322
  .loc 1 322
.L.begin.89:
  .loc 1 322
  .loc 1 322
  .loc 1 322
  .loc 1 322
  lea -108(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 322
  .loc 1 322
  lea -76(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.false.90
  .loc 1 322
  .loc 1 322
  .loc 1 322
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 322
  .loc 1 322
  sub $8, %rsp
  .loc 1 322
  .loc 1 322
  .loc 1 322
  .loc 1 322
  .loc 1 322
  .loc 1 322
  mov $1, %rax
  push %rax
  .loc 1 322
  .loc 1 322
  lea -76(%rbp), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 322
  .loc 1 322
  lea -104(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  movsbl (%rax), %eax
  push %rax
  .loc 1 322
  lea -120(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call strchr
  add $8, %rsp
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.false.90
  mov $1, %rax
  jmp .L.end.90
.L.false.90:
  mov $0, %rax
.L.end.90:
  cmp $0, %rax
  je .L..20
  .loc 1 323
  .loc 1 323
  .loc 1 323
  .loc 1 323
  .loc 1 323
  .loc 1 323
  mov $-1, %rax
  push %rax
  .loc 1 323
  .loc 1 323
  .loc 1 323
  lea -8(%rbp), %rax
  push %rax
  .loc 1 323
  .loc 1 323
  lea -76(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 323
  .loc 1 323
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 323
  .loc 1 323
  .loc 1 323
  .loc 1 323
  mov $1, %rax
  push %rax
  .loc 1 323
  .loc 1 323
  .loc 1 323
  lea -8(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  pop %rdi
  add %edi, %eax
.L..21:
  jmp .L.begin.89
.L..20:
  jmp .L.end.88
.L.else.88:
.L.end.88:
.L.end.87:
  .loc 1 326
  .loc 1 326
  .loc 1 326
  .loc 1 326
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 326
  .loc 1 326
  lea -136(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.91
  .loc 1 327
  .loc 1 327
  .loc 1 327
  .loc 1 327
  lea -136(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 327
  .loc 1 327
  .loc 1 327
  .loc 1 327
  .loc 1 327
  .loc 1 327
  .loc 1 327
  mov $1, %rax
  push %rax
  .loc 1 327
  .loc 1 327
  lea -76(%rbp), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 327
  .loc 1 327
  lea -104(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  jmp .L.end.91
.L.else.91:
  .loc 1 328
  .loc 1 328
  .loc 1 328
  .loc 1 328
  lea -108(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 328
  .loc 1 328
  lea -76(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.92
  .loc 1 329
  .loc 1 329
  .loc 1 329
  lea errno(%rip), %rax
  push %rax
  .loc 1 329
  .loc 1 329
  lea EINVAL(%rip), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 330
  .loc 1 330
  lea -64(%rbp), %rax
  push %rax
  .loc 1 330
  .loc 1 330
  .loc 1 330
  .loc 1 330
  mov $1, %rax
  neg %rax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.end.92
.L.else.92:
.L.end.92:
.L.end.91:
  .loc 1 332
  .loc 1 332
  .loc 1 332
  .loc 1 332
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 332
  .loc 1 332
  lea -128(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.93
  .loc 1 333
  .loc 1 333
  .loc 1 333
  .loc 1 333
  lea -128(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 333
  .loc 1 333
  lea -72(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.end.93
.L.else.93:
.L.end.93:
  .loc 1 335
  .loc 1 335
  .loc 1 335
  lea -64(%rbp), %rax
  movsxd (%rax), %rax
  jmp .L.return.sodium_base642bin
.L.return.sodium_base642bin:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl _sodium_base642bin_skip_padding
  .text
_sodium_base642bin_skip_padding:
  push %rbp
  mov %rsp, %rbp
  sub $64, %rsp
  mov %rdi, -32(%rbp)
  mov %esi, -36(%rbp)
  mov %rdx, -48(%rbp)
  mov %rcx, -56(%rbp)
  mov %r8d, -60(%rbp)
  .loc 1 248
  .loc 1 248
  .loc 1 250
.L.begin.94:
  .loc 1 250
  .loc 1 250
  .loc 1 250
  lea -60(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 250
  .loc 1 250
  mov $0, %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..16
  .loc 1 251
  .loc 1 251
  .loc 1 251
  .loc 1 251
  .loc 1 251
  .loc 1 251
  lea -48(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 251
  .loc 1 251
  lea -36(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setle %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.95
  .loc 1 252
  .loc 1 252
  .loc 1 252
  lea errno(%rip), %rax
  push %rax
  .loc 1 252
  .loc 1 252
  lea ERANGE(%rip), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 253
  .loc 1 253
  .loc 1 253
  .loc 1 253
  .loc 1 253
  mov $1, %rax
  neg %rax
  jmp .L.return._sodium_base642bin_skip_padding
  jmp .L.end.95
.L.else.95:
.L.end.95:
  .loc 1 255
  .loc 1 255
  lea ACQUIRE_FENCE(%rip), %rax
  movsxd (%rax), %rax
  .loc 1 256
  .loc 1 256
  lea -20(%rbp), %rax
  push %rax
  .loc 1 256
  .loc 1 256
  .loc 1 256
  .loc 1 256
  .loc 1 256
  .loc 1 256
  .loc 1 256
  mov $1, %rax
  push %rax
  .loc 1 256
  .loc 1 256
  .loc 1 256
  lea -48(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 256
  .loc 1 256
  lea -32(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  movsbl (%rax), %eax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 257
  .loc 1 257
  .loc 1 257
  .loc 1 257
  mov $61, %rax
  push %rax
  .loc 1 257
  .loc 1 257
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.96
  .loc 1 258
  .loc 1 258
  .loc 1 258
  .loc 1 258
  .loc 1 258
  .loc 1 258
  mov $1, %rax
  push %rax
  .loc 1 258
  .loc 1 258
  .loc 1 258
  lea -16(%rbp), %rax
  push %rax
  .loc 1 258
  .loc 1 258
  lea -60(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 258
  .loc 1 258
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 258
  .loc 1 258
  .loc 1 258
  .loc 1 258
  mov $-1, %rax
  push %rax
  .loc 1 258
  .loc 1 258
  .loc 1 258
  lea -16(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  pop %rdi
  add %edi, %eax
  jmp .L.end.96
.L.else.96:
  .loc 1 259
  .loc 1 259
  .loc 1 259
  .loc 1 259
  .loc 1 259
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 259
  .loc 1 259
  lea -56(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.98
  .loc 1 259
  .loc 1 259
  .loc 1 259
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 259
  .loc 1 259
  sub $8, %rsp
  .loc 1 259
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 259
  lea -56(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call strchr
  add $8, %rsp
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.98
  mov $0, %rax
  jmp .L.end.98
.L.true.98:
  mov $1, %rax
.L.end.98:
  cmp $0, %rax
  je  .L.else.97
  .loc 1 260
  .loc 1 260
  .loc 1 260
  lea errno(%rip), %rax
  push %rax
  .loc 1 260
  .loc 1 260
  lea EINVAL(%rip), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 261
  .loc 1 261
  .loc 1 261
  .loc 1 261
  .loc 1 261
  mov $1, %rax
  neg %rax
  jmp .L.return._sodium_base642bin_skip_padding
  jmp .L.end.97
.L.else.97:
.L.end.97:
.L.end.96:
  .loc 1 263
  .loc 1 263
  .loc 1 263
  .loc 1 263
  .loc 1 263
  mov $-1, %rax
  push %rax
  .loc 1 263
  .loc 1 263
  .loc 1 263
  lea -8(%rbp), %rax
  push %rax
  .loc 1 263
  .loc 1 263
  .loc 1 263
  lea -48(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 263
  .loc 1 263
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 263
  .loc 1 263
  .loc 1 263
  .loc 1 263
  mov $1, %rax
  push %rax
  .loc 1 263
  .loc 1 263
  .loc 1 263
  lea -8(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  pop %rdi
  add %edi, %eax
.L..17:
  jmp .L.begin.94
.L..16:
  .loc 1 265
  .loc 1 265
  .loc 1 265
  mov $0, %rax
  jmp .L.return._sodium_base642bin_skip_padding
.L.return._sodium_base642bin_skip_padding:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl sodium_bin2base64
  .text
sodium_bin2base64:
  push %rbp
  mov %rsp, %rbp
  sub $176, %rsp
  mov %rdi, -152(%rbp)
  mov %esi, -156(%rbp)
  mov %rdx, -168(%rbp)
  mov %ecx, -172(%rbp)
  mov %r8d, -176(%rbp)
  .loc 1 185
  .loc 1 185
  .loc 1 185
  .loc 1 185
  .loc 1 185
  mov $4, %rcx
  lea -140(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 185
  lea -140(%rbp), %rax
  push %rax
  .loc 1 185
  .loc 1 185
  .loc 1 185
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 186
  .loc 1 187
  .loc 1 187
  .loc 1 187
  .loc 1 187
  mov $4, %rcx
  lea -132(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 187
  lea -132(%rbp), %rax
  push %rax
  .loc 1 187
  .loc 1 187
  .loc 1 187
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 188
  .loc 1 188
  .loc 1 188
  .loc 1 188
  mov $4, %rcx
  lea -128(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 188
  lea -128(%rbp), %rax
  push %rax
  .loc 1 188
  .loc 1 188
  .loc 1 188
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 189
  .loc 1 190
  .loc 1 191
  .loc 1 191
  .loc 1 191
  .loc 1 191
  mov $4, %rcx
  lea -116(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 191
  lea -116(%rbp), %rax
  push %rax
  .loc 1 191
  .loc 1 191
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 193
  .loc 1 193
  .loc 1 193
  .loc 1 193
  lea -176(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call sodium_base64_check_variant
  .loc 1 194
  .loc 1 194
  lea -124(%rbp), %rax
  push %rax
  .loc 1 194
  .loc 1 194
  .loc 1 194
  .loc 1 194
  mov $3, %rax
  push %rax
  .loc 1 194
  .loc 1 194
  lea -172(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cdq
  idiv %edi
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 195
  .loc 1 195
  lea -120(%rbp), %rax
  push %rax
  .loc 1 195
  .loc 1 195
  .loc 1 195
  .loc 1 195
  .loc 1 195
  .loc 1 195
  lea -124(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 195
  .loc 1 195
  mov $3, %rax
  pop %rdi
  imul %edi, %eax
  push %rax
  .loc 1 195
  .loc 1 195
  lea -172(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 196
  .loc 1 196
  lea -136(%rbp), %rax
  push %rax
  .loc 1 196
  .loc 1 196
  .loc 1 196
  .loc 1 196
  mov $4, %rax
  push %rax
  .loc 1 196
  .loc 1 196
  lea -124(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  imul %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 197
  .loc 1 197
  .loc 1 197
  .loc 1 197
  mov $0, %rax
  push %rax
  .loc 1 197
  .loc 1 197
  lea -120(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.99
  .loc 1 198
  .loc 1 198
  .loc 1 198
  .loc 1 198
  .loc 1 198
  mov $0, %rax
  push %rax
  .loc 1 198
  .loc 1 198
  .loc 1 198
  .loc 1 198
  lea VARIANT_NO_PADDING_MASK(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 198
  .loc 1 198
  .loc 1 198
  lea -176(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.100
  .loc 1 199
  .loc 1 199
  .loc 1 199
  .loc 1 199
  lea -112(%rbp), %rax
  push %rax
  .loc 1 199
  .loc 1 199
  lea -136(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 199
  .loc 1 199
  lea -112(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 199
  .loc 1 199
  .loc 1 199
  .loc 1 199
  mov $4, %rax
  push %rax
  .loc 1 199
  .loc 1 199
  .loc 1 199
  lea -112(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.end.100
.L.else.100:
  .loc 1 201
  .loc 1 201
  .loc 1 201
  .loc 1 201
  lea -104(%rbp), %rax
  push %rax
  .loc 1 201
  .loc 1 201
  lea -136(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 201
  .loc 1 201
  lea -104(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 201
  .loc 1 201
  .loc 1 201
  .loc 1 201
  .loc 1 201
  .loc 1 201
  .loc 1 201
  mov $1, %rax
  push %rax
  .loc 1 201
  lea -120(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %rdi, %rcx
  sar %cl, %eax
  push %rax
  .loc 1 201
  .loc 1 201
  mov $2, %rax
  pop %rdi
  add %edi, %eax
  push %rax
  .loc 1 201
  .loc 1 201
  .loc 1 201
  lea -104(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
.L.end.100:
  jmp .L.end.99
.L.else.99:
.L.end.99:
  .loc 1 204
  .loc 1 204
  .loc 1 204
  .loc 1 204
  lea -136(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 204
  .loc 1 204
  lea -156(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setle %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.101
  .loc 1 205
  .loc 1 205
  .loc 1 205
  mov $0, %rax
  call sodium_misuse
  jmp .L.end.101
.L.else.101:
.L.end.101:
  .loc 1 207
  .loc 1 207
  .loc 1 207
  .loc 1 207
  mov $0, %rax
  push %rax
  .loc 1 207
  .loc 1 207
  .loc 1 207
  .loc 1 207
  lea VARIANT_URLSAFE_MASK(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 207
  .loc 1 207
  .loc 1 207
  lea -176(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.102
  .loc 1 208
  .loc 1 208
.L.begin.103:
  .loc 1 208
  .loc 1 208
  .loc 1 208
  lea -172(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 208
  .loc 1 208
  lea -128(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..4
  .loc 1 209
  .loc 1 209
  .loc 1 209
  lea -116(%rbp), %rax
  push %rax
  .loc 1 209
  .loc 1 209
  .loc 1 209
  .loc 1 209
  .loc 1 209
  .loc 1 209
  .loc 1 209
  .loc 1 209
  .loc 1 209
  mov $1, %rax
  push %rax
  .loc 1 209
  .loc 1 209
  .loc 1 209
  .loc 1 209
  .loc 1 209
  mov $-1, %rax
  push %rax
  .loc 1 209
  .loc 1 209
  .loc 1 209
  lea -96(%rbp), %rax
  push %rax
  .loc 1 209
  .loc 1 209
  lea -128(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 209
  .loc 1 209
  lea -96(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 209
  .loc 1 209
  .loc 1 209
  .loc 1 209
  mov $1, %rax
  push %rax
  .loc 1 209
  .loc 1 209
  .loc 1 209
  lea -96(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  pop %rdi
  add %edi, %eax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 209
  .loc 1 209
  lea -168(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  push %rax
  .loc 1 209
  .loc 1 209
  .loc 1 209
  mov $8, %rax
  push %rax
  .loc 1 209
  lea -116(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %rdi, %rcx
  shl %cl, %eax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 210
  .loc 1 210
  .loc 1 210
  lea -88(%rbp), %rax
  push %rax
  .loc 1 210
  .loc 1 210
  lea -140(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 210
  .loc 1 210
  lea -88(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 210
  .loc 1 210
  .loc 1 210
  .loc 1 210
  mov $8, %rax
  push %rax
  .loc 1 210
  .loc 1 210
  .loc 1 210
  lea -88(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 211
.L.begin.104:
  .loc 1 211
  .loc 1 211
  .loc 1 211
  lea -140(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 211
  .loc 1 211
  mov $6, %rax
  pop %rdi
  cmp %edi, %eax
  setle %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..6
  .loc 1 212
  .loc 1 212
  .loc 1 212
  .loc 1 212
  lea -80(%rbp), %rax
  push %rax
  .loc 1 212
  .loc 1 212
  lea -140(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 212
  .loc 1 212
  lea -80(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 212
  .loc 1 212
  .loc 1 212
  .loc 1 212
  mov $6, %rax
  push %rax
  .loc 1 212
  .loc 1 212
  .loc 1 212
  lea -80(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 213
  .loc 1 213
  .loc 1 213
  .loc 1 213
  .loc 1 213
  .loc 1 213
  .loc 1 213
  mov $1, %rax
  push %rax
  .loc 1 213
  .loc 1 213
  .loc 1 213
  .loc 1 213
  .loc 1 213
  mov $-1, %rax
  push %rax
  .loc 1 213
  .loc 1 213
  .loc 1 213
  lea -72(%rbp), %rax
  push %rax
  .loc 1 213
  .loc 1 213
  lea -132(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 213
  .loc 1 213
  lea -72(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 213
  .loc 1 213
  .loc 1 213
  .loc 1 213
  mov $1, %rax
  push %rax
  .loc 1 213
  .loc 1 213
  .loc 1 213
  lea -72(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  pop %rdi
  add %edi, %eax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 213
  .loc 1 213
  lea -152(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 213
  .loc 1 213
  .loc 1 213
  sub $8, %rsp
  .loc 1 213
  .loc 1 213
  .loc 1 213
  .loc 1 213
  mov $63, %rax
  push %rax
  .loc 1 213
  .loc 1 213
  .loc 1 213
  lea -140(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 213
  lea -116(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %rdi, %rcx
  shr %cl, %eax
  pop %rdi
  and %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call b64_byte_to_urlsafe_char
  add $8, %rsp
  movsbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
.L..7:
  jmp .L.begin.104
.L..6:
.L..5:
  jmp .L.begin.103
.L..4:
  .loc 1 216
  .loc 1 216
  .loc 1 216
  .loc 1 216
  lea -140(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 216
  .loc 1 216
  mov $0, %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.105
  .loc 1 217
  .loc 1 217
  .loc 1 217
  .loc 1 217
  .loc 1 217
  .loc 1 217
  .loc 1 217
  .loc 1 217
  mov $1, %rax
  push %rax
  .loc 1 217
  .loc 1 217
  .loc 1 217
  .loc 1 217
  .loc 1 217
  mov $-1, %rax
  push %rax
  .loc 1 217
  .loc 1 217
  .loc 1 217
  lea -64(%rbp), %rax
  push %rax
  .loc 1 217
  .loc 1 217
  lea -132(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 217
  .loc 1 217
  lea -64(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 217
  .loc 1 217
  .loc 1 217
  .loc 1 217
  mov $1, %rax
  push %rax
  .loc 1 217
  .loc 1 217
  .loc 1 217
  lea -64(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  pop %rdi
  add %edi, %eax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 217
  .loc 1 217
  lea -152(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 217
  .loc 1 217
  .loc 1 217
  sub $8, %rsp
  .loc 1 217
  .loc 1 217
  .loc 1 217
  .loc 1 217
  mov $63, %rax
  push %rax
  .loc 1 217
  .loc 1 217
  .loc 1 217
  .loc 1 217
  .loc 1 217
  lea -140(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 217
  .loc 1 217
  mov $6, %rax
  pop %rdi
  sub %edi, %eax
  push %rax
  .loc 1 217
  lea -116(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %rdi, %rcx
  shl %cl, %eax
  pop %rdi
  and %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call b64_byte_to_urlsafe_char
  add $8, %rsp
  movsbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  jmp .L.end.105
.L.else.105:
.L.end.105:
  jmp .L.end.102
.L.else.102:
  .loc 1 220
  .loc 1 220
.L.begin.106:
  .loc 1 220
  .loc 1 220
  .loc 1 220
  lea -172(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 220
  .loc 1 220
  lea -128(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..8
  .loc 1 221
  .loc 1 221
  .loc 1 221
  lea -116(%rbp), %rax
  push %rax
  .loc 1 221
  .loc 1 221
  .loc 1 221
  .loc 1 221
  .loc 1 221
  .loc 1 221
  .loc 1 221
  .loc 1 221
  .loc 1 221
  mov $1, %rax
  push %rax
  .loc 1 221
  .loc 1 221
  .loc 1 221
  .loc 1 221
  .loc 1 221
  mov $-1, %rax
  push %rax
  .loc 1 221
  .loc 1 221
  .loc 1 221
  lea -56(%rbp), %rax
  push %rax
  .loc 1 221
  .loc 1 221
  lea -128(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 221
  .loc 1 221
  lea -56(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 221
  .loc 1 221
  .loc 1 221
  .loc 1 221
  mov $1, %rax
  push %rax
  .loc 1 221
  .loc 1 221
  .loc 1 221
  lea -56(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  pop %rdi
  add %edi, %eax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 221
  .loc 1 221
  lea -168(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  push %rax
  .loc 1 221
  .loc 1 221
  .loc 1 221
  mov $8, %rax
  push %rax
  .loc 1 221
  lea -116(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %rdi, %rcx
  shl %cl, %eax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 222
  .loc 1 222
  .loc 1 222
  lea -48(%rbp), %rax
  push %rax
  .loc 1 222
  .loc 1 222
  lea -140(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 222
  .loc 1 222
  lea -48(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 222
  .loc 1 222
  .loc 1 222
  .loc 1 222
  mov $8, %rax
  push %rax
  .loc 1 222
  .loc 1 222
  .loc 1 222
  lea -48(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 223
.L.begin.107:
  .loc 1 223
  .loc 1 223
  .loc 1 223
  lea -140(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 223
  .loc 1 223
  mov $6, %rax
  pop %rdi
  cmp %edi, %eax
  setle %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..10
  .loc 1 224
  .loc 1 224
  .loc 1 224
  .loc 1 224
  lea -40(%rbp), %rax
  push %rax
  .loc 1 224
  .loc 1 224
  lea -140(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 224
  .loc 1 224
  lea -40(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 224
  .loc 1 224
  .loc 1 224
  .loc 1 224
  mov $6, %rax
  push %rax
  .loc 1 224
  .loc 1 224
  .loc 1 224
  lea -40(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 225
  .loc 1 225
  .loc 1 225
  .loc 1 225
  .loc 1 225
  .loc 1 225
  .loc 1 225
  mov $1, %rax
  push %rax
  .loc 1 225
  .loc 1 225
  .loc 1 225
  .loc 1 225
  .loc 1 225
  mov $-1, %rax
  push %rax
  .loc 1 225
  .loc 1 225
  .loc 1 225
  lea -32(%rbp), %rax
  push %rax
  .loc 1 225
  .loc 1 225
  lea -132(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 225
  .loc 1 225
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 225
  .loc 1 225
  .loc 1 225
  .loc 1 225
  mov $1, %rax
  push %rax
  .loc 1 225
  .loc 1 225
  .loc 1 225
  lea -32(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  pop %rdi
  add %edi, %eax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 225
  .loc 1 225
  lea -152(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 225
  .loc 1 225
  .loc 1 225
  sub $8, %rsp
  .loc 1 225
  .loc 1 225
  .loc 1 225
  .loc 1 225
  mov $63, %rax
  push %rax
  .loc 1 225
  .loc 1 225
  .loc 1 225
  lea -140(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 225
  lea -116(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %rdi, %rcx
  shr %cl, %eax
  pop %rdi
  and %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call b64_byte_to_char
  add $8, %rsp
  movsbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
.L..11:
  jmp .L.begin.107
.L..10:
.L..9:
  jmp .L.begin.106
.L..8:
  .loc 1 228
  .loc 1 228
  .loc 1 228
  .loc 1 228
  lea -140(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 228
  .loc 1 228
  mov $0, %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.108
  .loc 1 229
  .loc 1 229
  .loc 1 229
  .loc 1 229
  .loc 1 229
  .loc 1 229
  .loc 1 229
  .loc 1 229
  mov $1, %rax
  push %rax
  .loc 1 229
  .loc 1 229
  .loc 1 229
  .loc 1 229
  .loc 1 229
  mov $-1, %rax
  push %rax
  .loc 1 229
  .loc 1 229
  .loc 1 229
  lea -24(%rbp), %rax
  push %rax
  .loc 1 229
  .loc 1 229
  lea -132(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 229
  .loc 1 229
  lea -24(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 229
  .loc 1 229
  .loc 1 229
  .loc 1 229
  mov $1, %rax
  push %rax
  .loc 1 229
  .loc 1 229
  .loc 1 229
  lea -24(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  pop %rdi
  add %edi, %eax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 229
  .loc 1 229
  lea -152(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 229
  .loc 1 229
  .loc 1 229
  sub $8, %rsp
  .loc 1 229
  .loc 1 229
  .loc 1 229
  .loc 1 229
  mov $63, %rax
  push %rax
  .loc 1 229
  .loc 1 229
  .loc 1 229
  .loc 1 229
  .loc 1 229
  lea -140(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 229
  .loc 1 229
  mov $6, %rax
  pop %rdi
  sub %edi, %eax
  push %rax
  .loc 1 229
  lea -116(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %rdi, %rcx
  shl %cl, %eax
  pop %rdi
  and %rdi, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call b64_byte_to_char
  add $8, %rsp
  movsbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  jmp .L.end.108
.L.else.108:
.L.end.108:
.L.end.102:
  .loc 1 232
  .loc 1 232
  .loc 1 232
  .loc 1 232
  .loc 1 232
  lea -136(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 232
  .loc 1 232
  lea -132(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setle %al
  movzb %al, %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call assert
  .loc 1 233
.L.begin.109:
  .loc 1 233
  .loc 1 233
  .loc 1 233
  lea -136(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 233
  .loc 1 233
  lea -132(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..12
  .loc 1 234
  .loc 1 234
  .loc 1 234
  .loc 1 234
  .loc 1 234
  .loc 1 234
  .loc 1 234
  .loc 1 234
  mov $1, %rax
  push %rax
  .loc 1 234
  .loc 1 234
  .loc 1 234
  .loc 1 234
  .loc 1 234
  mov $-1, %rax
  push %rax
  .loc 1 234
  .loc 1 234
  .loc 1 234
  lea -16(%rbp), %rax
  push %rax
  .loc 1 234
  .loc 1 234
  lea -132(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 234
  .loc 1 234
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 234
  .loc 1 234
  .loc 1 234
  .loc 1 234
  mov $1, %rax
  push %rax
  .loc 1 234
  .loc 1 234
  .loc 1 234
  lea -16(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  pop %rdi
  add %edi, %eax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 234
  .loc 1 234
  lea -152(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 234
  .loc 1 234
  mov $61, %rax
  movsbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
.L..13:
  jmp .L.begin.109
.L..12:
  .loc 1 236
.L.begin.110:
  .loc 1 237
  .loc 1 237
  .loc 1 237
  .loc 1 237
  .loc 1 237
  .loc 1 237
  .loc 1 237
  .loc 1 237
  mov $1, %rax
  push %rax
  .loc 1 237
  .loc 1 237
  .loc 1 237
  .loc 1 237
  .loc 1 237
  mov $-1, %rax
  push %rax
  .loc 1 237
  .loc 1 237
  .loc 1 237
  lea -8(%rbp), %rax
  push %rax
  .loc 1 237
  .loc 1 237
  lea -132(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 237
  .loc 1 237
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 237
  .loc 1 237
  .loc 1 237
  .loc 1 237
  mov $1, %rax
  push %rax
  .loc 1 237
  .loc 1 237
  .loc 1 237
  lea -8(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  pop %rdi
  add %edi, %eax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 237
  .loc 1 237
  lea -152(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 237
  .loc 1 237
  mov $0, %rax
  movsbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
.L..15:
  .loc 1 238
  .loc 1 238
  .loc 1 238
  lea -156(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 238
  .loc 1 238
  lea -132(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.begin.110
.L..14:
  .loc 1 240
  .loc 1 240
  .loc 1 240
  lea -152(%rbp), %rax
  mov (%rax), %rax
  jmp .L.return.sodium_bin2base64
.L.return.sodium_bin2base64:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl sodium_base64_encoded_len
  .text
sodium_base64_encoded_len:
  push %rbp
  mov %rsp, %rbp
  sub $16, %rsp
  mov %edi, -4(%rbp)
  mov %esi, -8(%rbp)
  .loc 1 175
  .loc 1 175
  .loc 1 175
  .loc 1 175
  .loc 1 175
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  mov $0, %rax
  call sodium_base64_check_variant
  .loc 1 177
  .loc 1 177
  .loc 1 177
  .loc 1 177
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 177
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call sodium_base64_ENCODED_LEN
  jmp .L.return.sodium_base64_encoded_len
.L.return.sodium_base64_encoded_len:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl sodium_base64_check_variant
  .text
sodium_base64_check_variant:
  push %rbp
  mov %rsp, %rbp
  sub $16, %rsp
  mov %edi, -4(%rbp)
  .loc 1 167
  .loc 1 167
  .loc 1 167
  .loc 1 167
  .loc 1 167
  mov $1, %rax
  push %rax
  .loc 1 167
  .loc 1 167
  .loc 1 167
  .loc 1 167
  .loc 1 167
  mov $6, %rax
  not %rax
  push %rax
  .loc 1 167
  .loc 1 167
  .loc 1 167
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.111
  .loc 1 168
  .loc 1 168
  .loc 1 168
  mov $0, %rax
  call sodium_misuse
  jmp .L.end.111
.L.else.111:
.L.end.111:
.L.return.sodium_base64_check_variant:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl b64_urlsafe_char_to_byte
  .text
b64_urlsafe_char_to_byte:
  push %rbp
  mov %rsp, %rbp
  sub $16, %rsp
  mov %edi, -8(%rbp)
  .loc 1 151
  .loc 1 155
  .loc 1 155
  .loc 1 152
  .loc 1 152
  mov $4, %rcx
  lea -4(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 152
  lea -4(%rbp), %rax
  push %rax
  .loc 1 154
  .loc 1 154
  .loc 1 155
  .loc 1 155
  .loc 1 155
  .loc 1 155
  mov $63, %rax
  push %rax
  .loc 1 155
  .loc 1 155
  .loc 1 155
  mov $95, %rax
  push %rax
  .loc 1 155
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call EQ
  pop %rdi
  and %rdi, %rax
  push %rax
  .loc 1 154
  .loc 1 154
  .loc 1 154
  .loc 1 154
  .loc 1 154
  .loc 1 154
  mov $62, %rax
  push %rax
  .loc 1 154
  .loc 1 154
  sub $8, %rsp
  .loc 1 154
  mov $45, %rax
  push %rax
  .loc 1 154
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call EQ
  add $8, %rsp
  pop %rdi
  and %rdi, %rax
  push %rax
  .loc 1 153
  .loc 1 153
  .loc 1 154
  .loc 1 154
  .loc 1 154
  .loc 1 154
  .loc 1 154
  .loc 1 154
  .loc 1 154
  .loc 1 154
  mov $52, %rax
  push %rax
  .loc 1 154
  .loc 1 154
  mov $48, %rax
  pop %rdi
  sub %edi, %eax
  push %rax
  .loc 1 154
  .loc 1 154
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  push %rax
  .loc 1 154
  .loc 1 154
  .loc 1 154
  .loc 1 154
  .loc 1 154
  mov $57, %rax
  push %rax
  .loc 1 154
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call LE
  push %rax
  .loc 1 154
  .loc 1 154
  sub $8, %rsp
  .loc 1 154
  mov $48, %rax
  push %rax
  .loc 1 154
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call GE
  add $8, %rsp
  pop %rdi
  and %rdi, %rax
  pop %rdi
  and %rdi, %rax
  push %rax
  .loc 1 152
  .loc 1 152
  .loc 1 153
  .loc 1 153
  .loc 1 153
  .loc 1 153
  .loc 1 153
  .loc 1 153
  .loc 1 153
  .loc 1 153
  mov $26, %rax
  push %rax
  .loc 1 153
  .loc 1 153
  mov $97, %rax
  pop %rdi
  sub %edi, %eax
  push %rax
  .loc 1 153
  .loc 1 153
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  push %rax
  .loc 1 153
  .loc 1 153
  .loc 1 153
  .loc 1 153
  sub $8, %rsp
  .loc 1 153
  mov $122, %rax
  push %rax
  .loc 1 153
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call LE
  add $8, %rsp
  push %rax
  .loc 1 153
  .loc 1 153
  .loc 1 153
  mov $97, %rax
  push %rax
  .loc 1 153
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call GE
  pop %rdi
  and %rdi, %rax
  pop %rdi
  and %rdi, %rax
  push %rax
  .loc 1 152
  .loc 1 152
  .loc 1 152
  .loc 1 152
  .loc 1 152
  .loc 1 152
  mov $65, %rax
  push %rax
  .loc 1 152
  .loc 1 152
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  push %rax
  .loc 1 152
  .loc 1 152
  .loc 1 152
  .loc 1 152
  .loc 1 152
  mov $90, %rax
  push %rax
  .loc 1 152
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call LE
  push %rax
  .loc 1 152
  .loc 1 152
  sub $8, %rsp
  .loc 1 152
  mov $65, %rax
  push %rax
  .loc 1 152
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call GE
  add $8, %rsp
  pop %rdi
  and %rdi, %rax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  or %rdi, %rax
  pop %rdi
  or %rdi, %rax
  pop %rdi
  or %rdi, %rax
  pop %rdi
  or %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 157
  .loc 1 157
  .loc 1 157
  .loc 1 157
  .loc 1 157
  .loc 1 157
  .loc 1 157
  .loc 1 157
  .loc 1 157
  mov $255, %rax
  push %rax
  .loc 1 157
  .loc 1 157
  sub $8, %rsp
  .loc 1 157
  mov $65, %rax
  push %rax
  .loc 1 157
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call EQ
  add $8, %rsp
  pop %rdi
  xor %rdi, %rax
  push %rax
  .loc 1 157
  .loc 1 157
  sub $8, %rsp
  .loc 1 157
  mov $0, %rax
  push %rax
  .loc 1 157
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call EQ
  add $8, %rsp
  pop %rdi
  and %rdi, %rax
  push %rax
  .loc 1 157
  .loc 1 157
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  or %rdi, %rax
  jmp .L.return.b64_urlsafe_char_to_byte
.L.return.b64_urlsafe_char_to_byte:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl b64_byte_to_urlsafe_char
  .text
b64_byte_to_urlsafe_char:
  push %rbp
  mov %rsp, %rbp
  sub $16, %rsp
  mov %edi, -4(%rbp)
  .loc 1 142
  .loc 1 142
  .loc 1 144
  .loc 1 144
  .loc 1 145
  .loc 1 145
  .loc 1 145
  .loc 1 145
  mov $95, %rax
  push %rax
  .loc 1 145
  .loc 1 145
  sub $8, %rsp
  .loc 1 145
  mov $63, %rax
  push %rax
  .loc 1 145
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call EQ
  add $8, %rsp
  pop %rdi
  and %rdi, %rax
  push %rax
  .loc 1 144
  .loc 1 144
  .loc 1 144
  .loc 1 144
  .loc 1 144
  .loc 1 144
  mov $45, %rax
  push %rax
  .loc 1 144
  .loc 1 144
  .loc 1 144
  mov $62, %rax
  push %rax
  .loc 1 144
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call EQ
  pop %rdi
  and %rdi, %rax
  push %rax
  .loc 1 143
  .loc 1 143
  .loc 1 144
  .loc 1 144
  .loc 1 144
  .loc 1 144
  .loc 1 144
  .loc 1 144
  .loc 1 144
  .loc 1 144
  mov $52, %rax
  push %rax
  .loc 1 144
  .loc 1 144
  mov $48, %rax
  pop %rdi
  sub %edi, %eax
  push %rax
  .loc 1 144
  .loc 1 144
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  .loc 1 144
  .loc 1 144
  .loc 1 144
  .loc 1 144
  sub $8, %rsp
  .loc 1 144
  mov $62, %rax
  push %rax
  .loc 1 144
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call LT
  add $8, %rsp
  push %rax
  .loc 1 144
  .loc 1 144
  .loc 1 144
  mov $52, %rax
  push %rax
  .loc 1 144
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call GE
  pop %rdi
  and %rdi, %rax
  pop %rdi
  and %rdi, %rax
  push %rax
  .loc 1 142
  .loc 1 142
  .loc 1 143
  .loc 1 143
  .loc 1 143
  .loc 1 143
  .loc 1 143
  .loc 1 143
  .loc 1 143
  .loc 1 143
  mov $26, %rax
  push %rax
  .loc 1 143
  .loc 1 143
  mov $97, %rax
  pop %rdi
  sub %edi, %eax
  push %rax
  .loc 1 143
  .loc 1 143
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  .loc 1 143
  .loc 1 143
  .loc 1 143
  .loc 1 143
  .loc 1 143
  mov $52, %rax
  push %rax
  .loc 1 143
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call LT
  push %rax
  .loc 1 143
  .loc 1 143
  sub $8, %rsp
  .loc 1 143
  mov $26, %rax
  push %rax
  .loc 1 143
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call GE
  add $8, %rsp
  pop %rdi
  and %rdi, %rax
  pop %rdi
  and %rdi, %rax
  push %rax
  .loc 1 142
  .loc 1 142
  .loc 1 142
  .loc 1 142
  .loc 1 142
  .loc 1 142
  mov $65, %rax
  push %rax
  .loc 1 142
  .loc 1 142
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  .loc 1 142
  .loc 1 142
  sub $8, %rsp
  .loc 1 142
  mov $26, %rax
  push %rax
  .loc 1 142
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call LT
  add $8, %rsp
  pop %rdi
  and %rdi, %rax
  pop %rdi
  or %rdi, %rax
  pop %rdi
  or %rdi, %rax
  pop %rdi
  or %rdi, %rax
  pop %rdi
  or %rdi, %rax
  jmp .L.return.b64_byte_to_urlsafe_char
.L.return.b64_byte_to_urlsafe_char:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl b64_char_to_byte
  .text
b64_char_to_byte:
  push %rbp
  mov %rsp, %rbp
  sub $16, %rsp
  mov %edi, -8(%rbp)
  .loc 1 130
  .loc 1 134
  .loc 1 134
  .loc 1 131
  .loc 1 131
  mov $4, %rcx
  lea -4(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 131
  lea -4(%rbp), %rax
  push %rax
  .loc 1 133
  .loc 1 133
  .loc 1 134
  .loc 1 134
  .loc 1 134
  .loc 1 134
  mov $63, %rax
  push %rax
  .loc 1 134
  .loc 1 134
  .loc 1 134
  mov $47, %rax
  push %rax
  .loc 1 134
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call EQ
  pop %rdi
  and %rdi, %rax
  push %rax
  .loc 1 133
  .loc 1 133
  .loc 1 133
  .loc 1 133
  .loc 1 133
  .loc 1 133
  mov $62, %rax
  push %rax
  .loc 1 133
  .loc 1 133
  sub $8, %rsp
  .loc 1 133
  mov $43, %rax
  push %rax
  .loc 1 133
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call EQ
  add $8, %rsp
  pop %rdi
  and %rdi, %rax
  push %rax
  .loc 1 132
  .loc 1 132
  .loc 1 133
  .loc 1 133
  .loc 1 133
  .loc 1 133
  .loc 1 133
  .loc 1 133
  .loc 1 133
  .loc 1 133
  mov $52, %rax
  push %rax
  .loc 1 133
  .loc 1 133
  mov $48, %rax
  pop %rdi
  sub %edi, %eax
  push %rax
  .loc 1 133
  .loc 1 133
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  push %rax
  .loc 1 133
  .loc 1 133
  .loc 1 133
  .loc 1 133
  .loc 1 133
  mov $57, %rax
  push %rax
  .loc 1 133
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call LE
  push %rax
  .loc 1 133
  .loc 1 133
  sub $8, %rsp
  .loc 1 133
  mov $48, %rax
  push %rax
  .loc 1 133
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call GE
  add $8, %rsp
  pop %rdi
  and %rdi, %rax
  pop %rdi
  and %rdi, %rax
  push %rax
  .loc 1 131
  .loc 1 131
  .loc 1 132
  .loc 1 132
  .loc 1 132
  .loc 1 132
  .loc 1 132
  .loc 1 132
  .loc 1 132
  .loc 1 132
  mov $26, %rax
  push %rax
  .loc 1 132
  .loc 1 132
  mov $97, %rax
  pop %rdi
  sub %edi, %eax
  push %rax
  .loc 1 132
  .loc 1 132
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  push %rax
  .loc 1 132
  .loc 1 132
  .loc 1 132
  .loc 1 132
  sub $8, %rsp
  .loc 1 132
  mov $122, %rax
  push %rax
  .loc 1 132
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call LE
  add $8, %rsp
  push %rax
  .loc 1 132
  .loc 1 132
  .loc 1 132
  mov $97, %rax
  push %rax
  .loc 1 132
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call GE
  pop %rdi
  and %rdi, %rax
  pop %rdi
  and %rdi, %rax
  push %rax
  .loc 1 131
  .loc 1 131
  .loc 1 131
  .loc 1 131
  .loc 1 131
  .loc 1 131
  mov $65, %rax
  push %rax
  .loc 1 131
  .loc 1 131
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  push %rax
  .loc 1 131
  .loc 1 131
  .loc 1 131
  .loc 1 131
  .loc 1 131
  mov $90, %rax
  push %rax
  .loc 1 131
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call LE
  push %rax
  .loc 1 131
  .loc 1 131
  sub $8, %rsp
  .loc 1 131
  mov $65, %rax
  push %rax
  .loc 1 131
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call GE
  add $8, %rsp
  pop %rdi
  and %rdi, %rax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  or %rdi, %rax
  pop %rdi
  or %rdi, %rax
  pop %rdi
  or %rdi, %rax
  pop %rdi
  or %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 136
  .loc 1 136
  .loc 1 136
  .loc 1 136
  .loc 1 136
  .loc 1 136
  .loc 1 136
  .loc 1 136
  .loc 1 136
  mov $255, %rax
  push %rax
  .loc 1 136
  .loc 1 136
  sub $8, %rsp
  .loc 1 136
  mov $65, %rax
  push %rax
  .loc 1 136
  lea -8(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call EQ
  add $8, %rsp
  pop %rdi
  xor %rdi, %rax
  push %rax
  .loc 1 136
  .loc 1 136
  sub $8, %rsp
  .loc 1 136
  mov $0, %rax
  push %rax
  .loc 1 136
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call EQ
  add $8, %rsp
  pop %rdi
  and %rdi, %rax
  push %rax
  .loc 1 136
  .loc 1 136
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  or %rdi, %rax
  jmp .L.return.b64_char_to_byte
.L.return.b64_char_to_byte:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl b64_byte_to_char
  .text
b64_byte_to_char:
  push %rbp
  mov %rsp, %rbp
  sub $16, %rsp
  mov %edi, -4(%rbp)
  .loc 1 121
  .loc 1 121
  .loc 1 123
  .loc 1 123
  .loc 1 124
  .loc 1 124
  .loc 1 124
  .loc 1 124
  mov $47, %rax
  push %rax
  .loc 1 124
  .loc 1 124
  sub $8, %rsp
  .loc 1 124
  mov $63, %rax
  push %rax
  .loc 1 124
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call EQ
  add $8, %rsp
  pop %rdi
  and %rdi, %rax
  push %rax
  .loc 1 123
  .loc 1 123
  .loc 1 123
  .loc 1 123
  .loc 1 123
  .loc 1 123
  mov $43, %rax
  push %rax
  .loc 1 123
  .loc 1 123
  .loc 1 123
  mov $62, %rax
  push %rax
  .loc 1 123
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call EQ
  pop %rdi
  and %rdi, %rax
  push %rax
  .loc 1 122
  .loc 1 122
  .loc 1 123
  .loc 1 123
  .loc 1 123
  .loc 1 123
  .loc 1 123
  .loc 1 123
  .loc 1 123
  .loc 1 123
  mov $52, %rax
  push %rax
  .loc 1 123
  .loc 1 123
  mov $48, %rax
  pop %rdi
  sub %edi, %eax
  push %rax
  .loc 1 123
  .loc 1 123
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  .loc 1 123
  .loc 1 123
  .loc 1 123
  .loc 1 123
  sub $8, %rsp
  .loc 1 123
  mov $62, %rax
  push %rax
  .loc 1 123
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call LT
  add $8, %rsp
  push %rax
  .loc 1 123
  .loc 1 123
  .loc 1 123
  mov $52, %rax
  push %rax
  .loc 1 123
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call GE
  pop %rdi
  and %rdi, %rax
  pop %rdi
  and %rdi, %rax
  push %rax
  .loc 1 121
  .loc 1 121
  .loc 1 122
  .loc 1 122
  .loc 1 122
  .loc 1 122
  .loc 1 122
  .loc 1 122
  .loc 1 122
  .loc 1 122
  mov $26, %rax
  push %rax
  .loc 1 122
  .loc 1 122
  mov $97, %rax
  pop %rdi
  sub %edi, %eax
  push %rax
  .loc 1 122
  .loc 1 122
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  .loc 1 122
  .loc 1 122
  .loc 1 122
  .loc 1 122
  .loc 1 122
  mov $52, %rax
  push %rax
  .loc 1 122
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call LT
  push %rax
  .loc 1 122
  .loc 1 122
  sub $8, %rsp
  .loc 1 122
  mov $26, %rax
  push %rax
  .loc 1 122
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call GE
  add $8, %rsp
  pop %rdi
  and %rdi, %rax
  pop %rdi
  and %rdi, %rax
  push %rax
  .loc 1 121
  .loc 1 121
  .loc 1 121
  .loc 1 121
  .loc 1 121
  .loc 1 121
  mov $65, %rax
  push %rax
  .loc 1 121
  .loc 1 121
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  push %rax
  .loc 1 121
  .loc 1 121
  sub $8, %rsp
  .loc 1 121
  mov $26, %rax
  push %rax
  .loc 1 121
  lea -4(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call LT
  add $8, %rsp
  pop %rdi
  and %rdi, %rax
  pop %rdi
  or %rdi, %rax
  pop %rdi
  or %rdi, %rax
  pop %rdi
  or %rdi, %rax
  pop %rdi
  or %rdi, %rax
  jmp .L.return.b64_byte_to_char
.L.return.b64_byte_to_char:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl sodium_hex2bin
  .text
sodium_hex2bin:
  push %rbp
  mov %rsp, %rbp
  sub $112, %rsp
  mov %rdi, -64(%rbp)
  mov %esi, -68(%rbp)
  mov %rdx, -80(%rbp)
  mov %ecx, -84(%rbp)
  mov %r8, -96(%rbp)
  mov %r9, -104(%rbp)
  mov 16(%rbp), %rax
  mov %rax, -112(%rbp)
  .loc 1 48
  .loc 1 48
  .loc 1 48
  .loc 1 48
  .loc 1 48
  mov $4, %rcx
  lea -52(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 48
  lea -52(%rbp), %rax
  push %rax
  .loc 1 48
  .loc 1 48
  .loc 1 48
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 49
  .loc 1 49
  .loc 1 49
  .loc 1 49
  mov $4, %rcx
  lea -48(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 49
  lea -48(%rbp), %rax
  push %rax
  .loc 1 49
  .loc 1 49
  .loc 1 49
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 50
  .loc 1 50
  .loc 1 50
  .loc 1 50
  mov $4, %rcx
  lea -44(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 50
  lea -44(%rbp), %rax
  push %rax
  .loc 1 50
  .loc 1 50
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 51
  .loc 1 52
  .loc 1 52
  .loc 1 52
  .loc 1 52
  mov $1, %rcx
  lea -39(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 52
  lea -39(%rbp), %rax
  push %rax
  .loc 1 52
  .loc 1 52
  mov $0, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 53
  .loc 1 54
  .loc 1 55
  .loc 1 56
  .loc 1 56
  .loc 1 56
  .loc 1 56
  mov $1, %rcx
  lea -33(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 56
  lea -33(%rbp), %rax
  push %rax
  .loc 1 56
  .loc 1 56
  mov $0, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 58
.L.begin.112:
  .loc 1 58
  .loc 1 58
  .loc 1 58
  lea -84(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 58
  .loc 1 58
  lea -48(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..2
  .loc 1 59
  .loc 1 59
  .loc 1 59
  lea -40(%rbp), %rax
  push %rax
  .loc 1 59
  .loc 1 59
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
  lea -48(%rbp), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 59
  .loc 1 59
  lea -80(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  movsbl (%rax), %eax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 60
  .loc 1 60
  lea -35(%rbp), %rax
  push %rax
  .loc 1 60
  .loc 1 60
  .loc 1 60
  .loc 1 60
  mov $48, %rax
  push %rax
  .loc 1 60
  .loc 1 60
  lea -40(%rbp), %rax
  movzbl (%rax), %eax
  pop %rdi
  xor %rdi, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 61
  .loc 1 61
  lea -36(%rbp), %rax
  push %rax
  .loc 1 61
  .loc 1 61
  .loc 1 61
  mov $8, %rax
  push %rax
  .loc 1 61
  .loc 1 61
  .loc 1 61
  mov $10, %rax
  push %rax
  .loc 1 61
  .loc 1 61
  lea -35(%rbp), %rax
  movzbl (%rax), %eax
  pop %rdi
  sub %edi, %eax
  pop %rdi
  mov %rdi, %rcx
  shr %cl, %eax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 62
  .loc 1 62
  lea -37(%rbp), %rax
  push %rax
  .loc 1 62
  .loc 1 62
  .loc 1 62
  .loc 1 62
  mov $55, %rax
  push %rax
  .loc 1 62
  .loc 1 62
  .loc 1 62
  .loc 1 62
  .loc 1 62
  mov $32, %rax
  not %rax
  push %rax
  .loc 1 62
  .loc 1 62
  lea -40(%rbp), %rax
  movzbl (%rax), %eax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  sub %edi, %eax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 63
  .loc 1 63
  lea -38(%rbp), %rax
  push %rax
  .loc 1 63
  .loc 1 63
  .loc 1 63
  mov $8, %rax
  push %rax
  .loc 1 63
  .loc 1 63
  .loc 1 63
  .loc 1 63
  .loc 1 63
  mov $16, %rax
  push %rax
  .loc 1 63
  .loc 1 63
  lea -37(%rbp), %rax
  movzbl (%rax), %eax
  pop %rdi
  sub %edi, %eax
  push %rax
  .loc 1 63
  .loc 1 63
  .loc 1 63
  .loc 1 63
  mov $10, %rax
  push %rax
  .loc 1 63
  .loc 1 63
  lea -37(%rbp), %rax
  movzbl (%rax), %eax
  pop %rdi
  sub %edi, %eax
  pop %rdi
  xor %rdi, %rax
  pop %rdi
  mov %rdi, %rcx
  shr %cl, %eax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 64
  .loc 1 64
  .loc 1 64
  .loc 1 64
  mov $0, %rax
  push %rax
  .loc 1 64
  .loc 1 64
  .loc 1 64
  .loc 1 64
  lea -38(%rbp), %rax
  movzbl (%rax), %eax
  push %rax
  .loc 1 64
  .loc 1 64
  lea -36(%rbp), %rax
  movzbl (%rax), %eax
  pop %rdi
  or %rdi, %rax
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.113
  .loc 1 65
  .loc 1 65
  .loc 1 65
  .loc 1 65
  .loc 1 65
  .loc 1 65
  .loc 1 65
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 65
  .loc 1 65
  lea -96(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.false.116
  .loc 1 65
  .loc 1 65
  .loc 1 65
  mov $0, %rax
  push %rax
  .loc 1 65
  .loc 1 65
  lea -33(%rbp), %rax
  movzbl (%rax), %eax
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.false.116
  mov $1, %rax
  jmp .L.end.116
.L.false.116:
  mov $0, %rax
.L.end.116:
  cmp $0, %rax
  je .L.false.115
  .loc 1 65
  .loc 1 65
  .loc 1 65
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 65
  .loc 1 65
  sub $8, %rsp
  .loc 1 65
  lea -40(%rbp), %rax
  movzbl (%rax), %eax
  push %rax
  .loc 1 65
  lea -96(%rbp), %rax
  mov (%rax), %rax
  push %rax
  pop %rdi
  pop %rsi
  mov $0, %rax
  call strchr
  add $8, %rsp
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je .L.false.115
  mov $1, %rax
  jmp .L.end.115
.L.false.115:
  mov $0, %rax
.L.end.115:
  cmp $0, %rax
  je  .L.else.114
  .loc 1 66
  .loc 1 66
  .loc 1 66
  .loc 1 66
  .loc 1 66
  .loc 1 66
  mov $-1, %rax
  push %rax
  .loc 1 66
  .loc 1 66
  .loc 1 66
  lea -32(%rbp), %rax
  push %rax
  .loc 1 66
  .loc 1 66
  lea -48(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 66
  .loc 1 66
  lea -32(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 66
  .loc 1 66
  .loc 1 66
  .loc 1 66
  mov $1, %rax
  push %rax
  .loc 1 66
  .loc 1 66
  .loc 1 66
  lea -32(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  pop %rdi
  add %edi, %eax
  .loc 1 67
  jmp .L..3
  jmp .L.end.114
.L.else.114:
.L.end.114:
  .loc 1 69
  jmp .L..2
  jmp .L.end.113
.L.else.113:
.L.end.113:
  .loc 1 71
  .loc 1 71
  lea -34(%rbp), %rax
  push %rax
  .loc 1 71
  .loc 1 71
  .loc 1 71
  .loc 1 71
  .loc 1 71
  .loc 1 71
  lea -37(%rbp), %rax
  movzbl (%rax), %eax
  push %rax
  .loc 1 71
  .loc 1 71
  lea -38(%rbp), %rax
  movzbl (%rax), %eax
  pop %rdi
  and %rdi, %rax
  push %rax
  .loc 1 71
  .loc 1 71
  .loc 1 71
  .loc 1 71
  lea -35(%rbp), %rax
  movzbl (%rax), %eax
  push %rax
  .loc 1 71
  .loc 1 71
  lea -36(%rbp), %rax
  movzbl (%rax), %eax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  or %rdi, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 72
  .loc 1 72
  .loc 1 72
  .loc 1 72
  lea -52(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 72
  .loc 1 72
  lea -68(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setle %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.117
  .loc 1 73
  .loc 1 73
  .loc 1 73
  lea -44(%rbp), %rax
  push %rax
  .loc 1 73
  .loc 1 73
  .loc 1 73
  .loc 1 73
  mov $1, %rax
  neg %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 74
  .loc 1 74
  lea errno(%rip), %rax
  push %rax
  .loc 1 74
  .loc 1 74
  lea ERANGE(%rip), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 75
  jmp .L..2
  jmp .L.end.117
.L.else.117:
.L.end.117:
  .loc 1 77
  .loc 1 77
  .loc 1 77
  .loc 1 77
  mov $0, %rax
  push %rax
  .loc 1 77
  .loc 1 77
  lea -33(%rbp), %rax
  movzbl (%rax), %eax
  pop %rdi
  cmp %edi, %eax
  sete %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.118
  .loc 1 78
  .loc 1 78
  .loc 1 78
  lea -39(%rbp), %rax
  push %rax
  .loc 1 78
  .loc 1 78
  .loc 1 78
  .loc 1 78
  mov $16, %rax
  push %rax
  .loc 1 78
  .loc 1 78
  lea -34(%rbp), %rax
  movzbl (%rax), %eax
  pop %rdi
  imul %edi, %eax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  jmp .L.end.118
.L.else.118:
  .loc 1 80
  .loc 1 80
  .loc 1 80
  .loc 1 80
  .loc 1 80
  .loc 1 80
  .loc 1 80
  .loc 1 80
  mov $1, %rax
  push %rax
  .loc 1 80
  .loc 1 80
  .loc 1 80
  .loc 1 80
  .loc 1 80
  mov $-1, %rax
  push %rax
  .loc 1 80
  .loc 1 80
  .loc 1 80
  lea -24(%rbp), %rax
  push %rax
  .loc 1 80
  .loc 1 80
  lea -52(%rbp), %rax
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
  mov $1, %rax
  push %rax
  .loc 1 80
  .loc 1 80
  .loc 1 80
  lea -24(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  pop %rdi
  add %edi, %eax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 80
  .loc 1 80
  lea -64(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 80
  .loc 1 80
  .loc 1 80
  .loc 1 80
  lea -34(%rbp), %rax
  movzbl (%rax), %eax
  push %rax
  .loc 1 80
  .loc 1 80
  lea -39(%rbp), %rax
  movzbl (%rax), %eax
  pop %rdi
  or %rdi, %rax
  movzbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
.L.end.118:
  .loc 1 82
  .loc 1 82
  lea -33(%rbp), %rax
  push %rax
  .loc 1 82
  .loc 1 82
  .loc 1 82
  lea -33(%rbp), %rax
  movzbl (%rax), %eax
  not %rax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 83
  .loc 1 83
  .loc 1 83
  .loc 1 83
  .loc 1 83
  mov $-1, %rax
  push %rax
  .loc 1 83
  .loc 1 83
  .loc 1 83
  lea -16(%rbp), %rax
  push %rax
  .loc 1 83
  .loc 1 83
  lea -48(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 83
  .loc 1 83
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 83
  .loc 1 83
  .loc 1 83
  .loc 1 83
  mov $1, %rax
  push %rax
  .loc 1 83
  .loc 1 83
  .loc 1 83
  lea -16(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  pop %rdi
  add %edi, %eax
.L..3:
  jmp .L.begin.112
.L..2:
  .loc 1 85
  .loc 1 85
  .loc 1 85
  .loc 1 85
  mov $0, %rax
  push %rax
  .loc 1 85
  .loc 1 85
  lea -33(%rbp), %rax
  movzbl (%rax), %eax
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.119
  .loc 1 86
  .loc 1 86
  .loc 1 86
  .loc 1 86
  .loc 1 86
  .loc 1 86
  mov $1, %rax
  push %rax
  .loc 1 86
  .loc 1 86
  .loc 1 86
  lea -8(%rbp), %rax
  push %rax
  .loc 1 86
  .loc 1 86
  lea -48(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 86
  .loc 1 86
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 86
  .loc 1 86
  .loc 1 86
  .loc 1 86
  mov $-1, %rax
  push %rax
  .loc 1 86
  .loc 1 86
  .loc 1 86
  lea -8(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  pop %rdi
  add %edi, %eax
  .loc 1 87
  .loc 1 87
  lea errno(%rip), %rax
  push %rax
  .loc 1 87
  .loc 1 87
  lea EINVAL(%rip), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 88
  .loc 1 88
  lea -44(%rbp), %rax
  push %rax
  .loc 1 88
  .loc 1 88
  .loc 1 88
  .loc 1 88
  mov $1, %rax
  neg %rax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.end.119
.L.else.119:
.L.end.119:
  .loc 1 90
  .loc 1 90
  .loc 1 90
  .loc 1 90
  mov $0, %rax
  push %rax
  .loc 1 90
  .loc 1 90
  lea -44(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.120
  .loc 1 91
  .loc 1 91
  .loc 1 91
  lea -52(%rbp), %rax
  push %rax
  .loc 1 91
  .loc 1 91
  .loc 1 91
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.end.120
.L.else.120:
.L.end.120:
  .loc 1 93
  .loc 1 93
  .loc 1 93
  .loc 1 93
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 93
  .loc 1 93
  lea -112(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.121
  .loc 1 94
  .loc 1 94
  .loc 1 94
  .loc 1 94
  lea -112(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 94
  .loc 1 94
  .loc 1 94
  .loc 1 94
  .loc 1 94
  .loc 1 94
  .loc 1 94
  mov $1, %rax
  push %rax
  .loc 1 94
  .loc 1 94
  lea -48(%rbp), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 94
  .loc 1 94
  lea -80(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  pop %rdi
  mov %rax, (%rdi)
  jmp .L.end.121
.L.else.121:
  .loc 1 95
  .loc 1 95
  .loc 1 95
  .loc 1 95
  lea -84(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 95
  .loc 1 95
  lea -48(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.122
  .loc 1 96
  .loc 1 96
  .loc 1 96
  lea errno(%rip), %rax
  push %rax
  .loc 1 96
  .loc 1 96
  lea EINVAL(%rip), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 97
  .loc 1 97
  lea -44(%rbp), %rax
  push %rax
  .loc 1 97
  .loc 1 97
  .loc 1 97
  .loc 1 97
  mov $1, %rax
  neg %rax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.end.122
.L.else.122:
.L.end.122:
.L.end.121:
  .loc 1 99
  .loc 1 99
  .loc 1 99
  .loc 1 99
  lea NULL(%rip), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  push %rax
  .loc 1 99
  .loc 1 99
  lea -104(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  cmp %rdi, %rax
  setne %al
  movzb %al, %rax
  cmp $0, %rax
  je  .L.else.123
  .loc 1 100
  .loc 1 100
  .loc 1 100
  .loc 1 100
  lea -104(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 100
  .loc 1 100
  lea -52(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %eax, (%rdi)
  jmp .L.end.123
.L.else.123:
.L.end.123:
  .loc 1 102
  .loc 1 102
  .loc 1 102
  lea -44(%rbp), %rax
  movsxd (%rax), %rax
  jmp .L.return.sodium_hex2bin
.L.return.sodium_hex2bin:
  mov %rbp, %rsp
  pop %rbp
  ret
  .globl sodium_bin2hex
  .text
sodium_bin2hex:
  push %rbp
  mov %rsp, %rbp
  sub $64, %rsp
  mov %rdi, -40(%rbp)
  mov %esi, -44(%rbp)
  mov %rdx, -56(%rbp)
  mov %ecx, -60(%rbp)
  .loc 1 19
  .loc 1 19
  .loc 1 19
  .loc 1 19
  .loc 1 19
  mov $4, %rcx
  lea -32(%rbp), %rdi
  mov $0, %al
  rep stosb
  .loc 1 19
  lea -32(%rbp), %rax
  push %rax
  .loc 1 19
  .loc 1 19
  .loc 1 19
  mov $0, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 20
  .loc 1 21
  .loc 1 22
  .loc 1 24
  .loc 1 24
  .loc 1 24
  .loc 1 24
  .loc 1 24
  lea -60(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 24
  .loc 1 24
  .loc 1 24
  .loc 1 24
  mov $2, %rax
  push %rax
  .loc 1 24
  .loc 1 24
  lea SIZE_MAX(%rip), %rax
  movsxd (%rax), %rax
  pop %rdi
  cdq
  idiv %edi
  pop %rdi
  cmp %edi, %eax
  setle %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.125
  .loc 1 24
  .loc 1 24
  .loc 1 24
  .loc 1 24
  .loc 1 24
  mov $2, %rax
  push %rax
  .loc 1 24
  .loc 1 24
  lea -60(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  imul %edi, %eax
  push %rax
  .loc 1 24
  .loc 1 24
  lea -44(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setbe %al
  movzb %al, %rax
  cmp $0, %rax
  jne .L.true.125
  mov $0, %rax
  jmp .L.end.125
.L.true.125:
  mov $1, %rax
.L.end.125:
  cmp $0, %rax
  je  .L.else.124
  .loc 1 25
  .loc 1 25
  .loc 1 25
  mov $0, %rax
  call sodium_misuse
  jmp .L.end.124
.L.else.124:
.L.end.124:
  .loc 1 27
.L.begin.126:
  .loc 1 27
  .loc 1 27
  .loc 1 27
  lea -60(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 27
  .loc 1 27
  lea -32(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  cmp %edi, %eax
  setl %al
  movzb %al, %rax
  cmp $0, %rax
  je .L..0
  .loc 1 28
  .loc 1 28
  .loc 1 28
  lea -20(%rbp), %rax
  push %rax
  .loc 1 28
  .loc 1 28
  .loc 1 28
  .loc 1 28
  mov $15, %rax
  push %rax
  .loc 1 28
  .loc 1 28
  .loc 1 28
  .loc 1 28
  .loc 1 28
  .loc 1 28
  .loc 1 28
  mov $1, %rax
  push %rax
  .loc 1 28
  .loc 1 28
  lea -32(%rbp), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 28
  .loc 1 28
  lea -56(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  pop %rdi
  and %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 29
  .loc 1 29
  lea -24(%rbp), %rax
  push %rax
  .loc 1 29
  .loc 1 29
  .loc 1 29
  mov $4, %rax
  push %rax
  .loc 1 29
  .loc 1 29
  .loc 1 29
  .loc 1 29
  .loc 1 29
  .loc 1 29
  mov $1, %rax
  push %rax
  .loc 1 29
  .loc 1 29
  lea -32(%rbp), %rax
  movsxd (%rax), %rax
  movsxd %eax, %rax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 29
  .loc 1 29
  lea -56(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  movzbl (%rax), %eax
  pop %rdi
  mov %rdi, %rcx
  shr %cl, %eax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 30
  .loc 1 30
  lea -28(%rbp), %rax
  push %rax
  .loc 1 30
  .loc 1 30
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  mov $38, %rax
  not %rax
  push %rax
  .loc 1 31
  .loc 1 31
  .loc 1 31
  mov $8, %rax
  push %rax
  .loc 1 31
  .loc 1 31
  .loc 1 31
  mov $10, %rax
  push %rax
  .loc 1 31
  .loc 1 31
  lea -24(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  pop %rdi
  mov %rdi, %rcx
  shr %cl, %eax
  pop %rdi
  and %rdi, %rax
  push %rax
  .loc 1 31
  .loc 1 31
  .loc 1 31
  .loc 1 31
  lea -24(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 31
  .loc 1 31
  mov $87, %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  add %edi, %eax
  movzbl %al, %eax
  push %rax
  .loc 1 30
  .loc 1 30
  .loc 1 30
  mov $8, %rax
  push %rax
  .loc 1 30
  .loc 1 30
  .loc 1 30
  .loc 1 30
  .loc 1 30
  .loc 1 30
  .loc 1 30
  mov $38, %rax
  not %rax
  push %rax
  .loc 1 30
  .loc 1 30
  .loc 1 30
  mov $8, %rax
  push %rax
  .loc 1 30
  .loc 1 30
  .loc 1 30
  mov $10, %rax
  push %rax
  .loc 1 30
  .loc 1 30
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  sub %edi, %eax
  pop %rdi
  mov %rdi, %rcx
  shr %cl, %eax
  pop %rdi
  and %rdi, %rax
  push %rax
  .loc 1 30
  .loc 1 30
  .loc 1 30
  .loc 1 30
  lea -20(%rbp), %rax
  movsxd (%rax), %rax
  push %rax
  .loc 1 30
  .loc 1 30
  mov $87, %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  add %edi, %eax
  movzbl %al, %eax
  pop %rdi
  mov %rdi, %rcx
  shl %cl, %eax
  pop %rdi
  or %rdi, %rax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 32
  .loc 1 32
  .loc 1 32
  .loc 1 32
  .loc 1 32
  .loc 1 32
  .loc 1 32
  mov $1, %rax
  push %rax
  .loc 1 32
  .loc 1 32
  .loc 1 32
  .loc 1 32
  mov $2, %rax
  push %rax
  .loc 1 32
  .loc 1 32
  lea -32(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  imul %edi, %eax
  mov %eax, %eax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 32
  .loc 1 32
  lea -40(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 32
  .loc 1 32
  .loc 1 32
  lea -28(%rbp), %rax
  movsxd (%rax), %rax
  movsbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 33
  .loc 1 33
  .loc 1 33
  lea -16(%rbp), %rax
  push %rax
  .loc 1 33
  .loc 1 33
  lea -28(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 33
  .loc 1 33
  lea -16(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 33
  .loc 1 33
  .loc 1 33
  mov $8, %rax
  push %rax
  .loc 1 33
  .loc 1 33
  lea -16(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  mov %rdi, %rcx
  shr %cl, %eax
  pop %rdi
  mov %eax, (%rdi)
  .loc 1 34
  .loc 1 34
  .loc 1 34
  .loc 1 34
  .loc 1 34
  .loc 1 34
  .loc 1 34
  mov $1, %rax
  push %rax
  .loc 1 34
  .loc 1 34
  .loc 1 34
  .loc 1 34
  mov $1, %rax
  push %rax
  .loc 1 34
  .loc 1 34
  .loc 1 34
  .loc 1 34
  mov $2, %rax
  push %rax
  .loc 1 34
  .loc 1 34
  lea -32(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  imul %edi, %eax
  pop %rdi
  add %edi, %eax
  mov %eax, %eax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 34
  .loc 1 34
  lea -40(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 34
  .loc 1 34
  .loc 1 34
  lea -28(%rbp), %rax
  movsxd (%rax), %rax
  movsbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 35
  .loc 1 35
  .loc 1 35
  .loc 1 35
  .loc 1 35
  mov $-1, %rax
  push %rax
  .loc 1 35
  .loc 1 35
  .loc 1 35
  lea -8(%rbp), %rax
  push %rax
  .loc 1 35
  .loc 1 35
  lea -32(%rbp), %rax
  pop %rdi
  mov %rax, (%rdi)
  .loc 1 35
  .loc 1 35
  lea -8(%rbp), %rax
  mov (%rax), %rax
  push %rax
  .loc 1 35
  .loc 1 35
  .loc 1 35
  .loc 1 35
  mov $1, %rax
  push %rax
  .loc 1 35
  .loc 1 35
  .loc 1 35
  lea -8(%rbp), %rax
  mov (%rax), %rax
  movsxd (%rax), %rax
  pop %rdi
  add %edi, %eax
  pop %rdi
  mov %eax, (%rdi)
  pop %rdi
  add %edi, %eax
.L..1:
  jmp .L.begin.126
.L..0:
  .loc 1 37
  .loc 1 37
  .loc 1 37
  .loc 1 37
  .loc 1 37
  .loc 1 37
  .loc 1 37
  mov $1, %rax
  push %rax
  .loc 1 37
  .loc 1 37
  .loc 1 37
  .loc 1 37
  mov $2, %rax
  push %rax
  .loc 1 37
  .loc 1 37
  lea -32(%rbp), %rax
  movsxd (%rax), %rax
  pop %rdi
  imul %edi, %eax
  mov %eax, %eax
  pop %rdi
  imul %rdi, %rax
  push %rax
  .loc 1 37
  .loc 1 37
  lea -40(%rbp), %rax
  mov (%rax), %rax
  pop %rdi
  add %rdi, %rax
  push %rax
  .loc 1 37
  .loc 1 37
  mov $0, %rax
  movsbl %al, %eax
  pop %rdi
  mov %al, (%rdi)
  .loc 1 39
  .loc 1 39
  .loc 1 39
  lea -40(%rbp), %rax
  mov (%rax), %rax
  jmp .L.return.sodium_bin2hex
.L.return.sodium_bin2hex:
  mov %rbp, %rsp
  pop %rbp
  ret
