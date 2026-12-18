# Test: vpermt2q picks each quadword from the destination or the last source by the index's low bits, at every width
# Requires: avx512f

subq $0xc0, %rsp
movq $0x0123456789abcdef, %rax
movq $0xfedcba9876543210, %rbx
movq $0x8000000000000001, %rcx
movq $0x00000000ffffffff, %rdx
movq %rax, 0(%rsp)
movq %rbx, 8(%rsp)
movq %rcx, 16(%rsp)
movq %rdx, 24(%rsp)
movq %rdx, 32(%rsp)
movq %rcx, 40(%rsp)
movq %rbx, 48(%rsp)
movq %rax, 56(%rsp)
movq %rcx, 64(%rsp)
movq %rax, 72(%rsp)
movq %rax, 80(%rsp)
movq %rdx, 88(%rsp)
movq %rbx, 96(%rsp)
movq %rcx, 104(%rsp)
movq %rdx, 112(%rsp)
movq %rbx, 120(%rsp)
movq $13, 128(%rsp)
movq $2, 136(%rsp)
movq $0xfffffffffffffff8, 144(%rsp)
movq $7, 152(%rsp)
movq $0x19, 160(%rsp)
movq $4, 168(%rsp)
movq $15, 176(%rsp)
movq $9, 184(%rsp)

vmovdqu32 0(%rsp), %zmm0
vmovdqu32 64(%rsp), %zmm1
vmovdqu32 128(%rsp), %zmm2
vmovdqu32 %zmm0, %zmm3
vpermt2q %zmm1, %zmm2, %zmm3
vmovdqu32 %zmm0, %zmm4
vpermt2q 64(%rsp), %zmm2, %zmm4
vmovdqu32 %zmm1, %zmm5
vpermt2q %ymm0, %ymm2, %ymm5
vmovdqu32 %zmm1, %zmm6
vpermt2q %xmm0, %xmm2, %xmm6

addq $0xc0, %rsp
