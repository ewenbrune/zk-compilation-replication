.file 1 "/home/javier/main.c"
  .globl OPENSSL_load_builtin_modules
  .text
OPENSSL_load_builtin_modules:
  push %rbp
  mov %rsp, %rbp
  sub $0, %rsp
  .loc 1 25
  .loc 1 25
  .loc 1 25
  mov $0, %rax
  call ASN1_add_oid_module
  .loc 1 26
  .loc 1 26
  mov $0, %rax
  call ASN1_add_stable_module
  .loc 1 27
  .loc 1 27
  mov $0, %rax
  call EVP_add_alg_module
  .loc 1 28
  .loc 1 28
  mov $0, %rax
  call ossl_config_add_ssl_module
  .loc 1 29
  .loc 1 29
  mov $0, %rax
  call ossl_provider_add_conf_module
  .loc 1 30
  .loc 1 30
  mov $0, %rax
  call ossl_random_add_conf_module
.L.return.OPENSSL_load_builtin_modules:
  mov %rbp, %rsp
  pop %rbp
  ret
