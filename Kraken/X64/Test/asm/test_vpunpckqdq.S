# Test: vpunpcklqdq and vpunpckhqdq interleave the low or high quadwords of each 128-bit lane
# Requires: avx512f

subq $0x40, %rsp
movq $0x0123456789abcdef, %rax
movq $0xfedcba9876543210, %rbx
movq $0x1111111111111111, %rcx
movq $0x2222222222222222, %rdx
movq %rax, 0(%rsp)
movq %rbx, 8(%rsp)
movq %rcx, 16(%rsp)
movq %rdx, 24(%rsp)
movq %rdx, 32(%rsp)
movq %rcx, 40(%rsp)
movq %rbx, 48(%rsp)
movq %rax, 56(%rsp)

vmovdqu32 0(%rsp), %ymm0
vmovdqu32 32(%rsp), %ymm1
vpunpcklqdq %xmm1, %xmm0, %xmm2
vpunpckhqdq %xmm1, %xmm0, %xmm3
vpunpcklqdq %ymm1, %ymm0, %ymm4
vpunpckhqdq 32(%rsp), %ymm0, %ymm5
vpunpckhqdq %xmm0, %xmm0, %xmm6

addq $0x40, %rsp
