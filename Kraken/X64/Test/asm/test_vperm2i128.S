# Test: vperm2i128 picks each 128-bit block from either source, or zeroes it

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

vmovdqu 0(%rsp), %ymm0
vmovdqu 32(%rsp), %ymm1
vperm2i128 $0x21, %ymm1, %ymm0, %ymm2
vperm2i128 $0x13, %ymm1, %ymm0, %ymm3
vperm2i128 $0x80, %ymm1, %ymm0, %ymm4
vperm2i128 $0x08, 32(%rsp), %ymm0, %ymm5
vperm2i128 $0x01, %ymm0, %ymm0, %ymm6

addq $0x40, %rsp
