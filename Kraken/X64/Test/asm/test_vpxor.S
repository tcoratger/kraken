# Test: vpxor xors bit by bit and clears the destination above the operation width
# Requires: avx512f

subq $0x80, %rsp
movq $0x0123456789abcdef, %rax
movq $0xfedcba9876543210, %rbx
movq %rax, 0(%rsp)
movq %rbx, 8(%rsp)
movq %rbx, 16(%rsp)
movq %rax, 24(%rsp)
movq $0xffff0000ffff0000, %rcx
movq %rcx, 32(%rsp)
movq %rax, 40(%rsp)
movq %rcx, 48(%rsp)
movq %rbx, 56(%rsp)

vmovdqu32 0(%rsp), %zmm0
vmovdqu32 32(%rsp), %ymm1
vmovdqu32 0(%rsp), %zmm2
vmovdqu32 0(%rsp), %zmm3
vpxor %xmm1, %xmm0, %xmm2
vpxor %ymm1, %ymm0, %ymm3
vpxor 32(%rsp), %ymm0, %ymm4
vpxor %xmm0, %xmm0, %xmm0

addq $0x80, %rsp
