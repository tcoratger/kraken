# Test: vpternlogq applies the truth table bit by bit, like vpternlogd, at every width
# Requires: avx512f

subq $0x80, %rsp
movq $0x0123456789abcdef, %rax
movq $0xfedcba9876543210, %rbx
movq $0xf0f0f0f00f0f0f0f, %rcx
movq %rax, 0(%rsp)
movq %rbx, 8(%rsp)
movq %rcx, 16(%rsp)
movq %rax, 24(%rsp)
movq %rbx, 32(%rsp)
movq %rcx, 40(%rsp)
movq %rax, 48(%rsp)
movq %rbx, 56(%rsp)
movq %rcx, 64(%rsp)
movq %rax, 72(%rsp)

vmovdqu32 0(%rsp), %zmm0
vmovdqu32 8(%rsp), %zmm1
vmovdqu32 16(%rsp), %zmm2
vmovdqu32 0(%rsp), %zmm3
vmovdqu32 0(%rsp), %zmm4
vpternlogq $0x96, %xmm2, %xmm1, %xmm3
vpternlogq $0xca, %ymm2, %ymm1, %ymm4
vpternlogq $0xe8, 16(%rsp), %zmm1, %zmm0

addq $0x80, %rsp
