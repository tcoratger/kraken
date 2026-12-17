# Test: vpshufb looks up bytes of the first source by the second within each 128-bit lane, a set top bit giving zero
# Requires: avx512f

subq $0x80, %rsp
movq $0x0706050403020100, %rax
movq $0x0f0e0d0c0b0a0908, %rbx
movq %rax, 0(%rsp)
movq %rbx, 8(%rsp)
movq %rax, 16(%rsp)
movq %rbx, 24(%rsp)
movq $0x8001020304050607, %rcx
movq $0x0f8f0e0d0c0b0a09, %rdx
movq %rcx, 32(%rsp)
movq %rdx, 40(%rsp)
movq %rdx, 48(%rsp)
movq %rcx, 56(%rsp)

vmovdqu32 0(%rsp), %ymm0
vmovdqu32 32(%rsp), %ymm1
vpshufb %xmm1, %xmm0, %xmm2
vpshufb %ymm1, %ymm0, %ymm3
vpshufb 32(%rsp), %xmm0, %xmm4

addq $0x80, %rsp
