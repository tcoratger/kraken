# Test: vpermq permutes the quadwords of each 256-bit half by the immediate
# Requires: avx512f

subq $0x40, %rsp
movq $0x0123456789abcdef, %rax
movq %rax, 0(%rsp)
movq $0xfedcba9876543210, %rax
movq %rax, 8(%rsp)
movq $0x8000000000000001, %rax
movq %rax, 16(%rsp)
movq $0x00000000ffffffff, %rax
movq %rax, 24(%rsp)
movq $1, 32(%rsp)
movq $2, 40(%rsp)
movq $3, 48(%rsp)
movq $4, 56(%rsp)

vmovdqu32 0(%rsp), %zmm0
vpermq $0xd8, %ymm0, %ymm1
vpermq $0x1b, %zmm0, %zmm2
vpermq $0x4e, 0(%rsp), %ymm3
vpermq $0x00, %zmm0, %zmm4

addq $0x40, %rsp
