# Test: vpclmulqdq multiplies the selected quadwords of each 128-bit lane carry-lessly, at every width
# Requires: avx512f

subq $0x100, %rsp
movq $0x8000000000000001, %rax
movq $0xfedcba9876543210, %rbx
movq %rax, 0(%rsp)
movq %rbx, 8(%rsp)
movq $0xffffffffffffffff, %rcx
movq %rcx, 16(%rsp)
movq $0x0123456789abcdef, %rcx
movq %rcx, 24(%rsp)
movq %rbx, 32(%rsp)
movq %rax, 40(%rsp)
movq $0x5555555555555555, %rcx
movq %rcx, 48(%rsp)
movq $0x00000000000000ff, %rcx
movq %rcx, 56(%rsp)
movq $0x1b, %rcx
movq %rcx, 64(%rsp)
movq $0xaaaaaaaaaaaaaaaa, %rcx
movq %rcx, 72(%rsp)
movq %rax, 80(%rsp)
movq %rbx, 88(%rsp)
movq $0xf0f0f0f0f0f0f0f0, %rcx
movq %rcx, 96(%rsp)
movq $0x3, %rcx
movq %rcx, 104(%rsp)
movq %rbx, 112(%rsp)
movq $0x8000000000000000, %rcx
movq %rcx, 120(%rsp)

vmovdqu32 0(%rsp), %zmm0
vmovdqu32 64(%rsp), %zmm1
vpclmulqdq $0x00, %xmm1, %xmm0, %xmm2
vpclmulqdq $0x01, %xmm1, %xmm0, %xmm3
vpclmulqdq $0x10, %xmm1, %xmm0, %xmm4
vpclmulqdq $0x11, %xmm1, %xmm0, %xmm5
vpclmulqdq $0x01, %ymm1, %ymm0, %ymm6
vpclmulqdq $0x10, %zmm1, %zmm0, %zmm7
vpclmulqdq $0x11, 64(%rsp), %zmm0, %zmm8
vpclmulqdq $0x00, %xmm0, %xmm0, %xmm0

addq $0x100, %rsp
