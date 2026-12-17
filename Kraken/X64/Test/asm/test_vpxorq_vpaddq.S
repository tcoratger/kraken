# Test: vpxorq is the bitwise xor, vpaddq adds each quadword modulo 2^64
# Requires: avx512f

subq $0x80, %rsp
movq $0x0123456789abcdef, %rax
movq $0xfedcba9876543210, %rbx
movq $0x8000000000000001, %rcx
movq $0xffffffffffffffff, %rdx
movq %rax, 0(%rsp)
movq %rbx, 8(%rsp)
movq %rcx, 16(%rsp)
movq %rdx, 24(%rsp)
movq %rdx, 32(%rsp)
movq %rcx, 40(%rsp)
movq %rbx, 48(%rsp)
movq %rax, 56(%rsp)
movq %rcx, 64(%rsp)
movq %rcx, 72(%rsp)
movq %rax, 80(%rsp)
movq %rdx, 88(%rsp)
movq %rbx, 96(%rsp)
movq %rax, 104(%rsp)
movq %rdx, 112(%rsp)
movq %rbx, 120(%rsp)

vmovdqu32 0(%rsp), %zmm0
vmovdqu32 64(%rsp), %zmm1
vpxorq %zmm1, %zmm0, %zmm2
vpxorq 64(%rsp), %zmm0, %zmm3
vpaddq %zmm1, %zmm0, %zmm4
vpaddq %zmm0, %zmm0, %zmm5
vpaddq %ymm1, %ymm0, %ymm6
vpaddq %xmm0, %xmm1, %xmm7
vpxorq %xmm1, %xmm0, %xmm8

addq $0x80, %rsp
