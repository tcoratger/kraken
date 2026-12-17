# Test: vshufi64x2 picks the low result blocks from src1 and the high ones from src2
# Requires: avx512f

subq $0x80, %rsp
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

vmovdqu32 0(%rsp), %zmm0
vmovdqu32 64(%rsp), %zmm1
vshufi64x2 $0x4e, %zmm1, %zmm0, %zmm2
vshufi64x2 $0xb1, %zmm0, %zmm0, %zmm3
vshufi64x2 $0x1b, 64(%rsp), %zmm0, %zmm4
vshufi64x2 $0x02, %ymm1, %ymm0, %ymm5
vshufi64x2 $0x01, %ymm1, %ymm0, %ymm6

addq $0x80, %rsp
