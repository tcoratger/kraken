# Test: vpsllq and vpsrlq shift each quadword, a count of 64 or more clearing it, at every width
# Requires: avx512f

subq $0x80, %rsp
movq $0x8123456789abcdef, %rax
movq $0xfedcba9876543211, %rbx
movq %rax, 0(%rsp)
movq %rbx, 8(%rsp)
movq %rbx, 16(%rsp)
movq %rax, 24(%rsp)
movq %rax, 32(%rsp)
movq %rbx, 40(%rsp)
movq %rbx, 48(%rsp)
movq %rax, 56(%rsp)

vmovdqu32 0(%rsp), %ymm0
vpsllq $1, %xmm0, %xmm1
vpsllq $3, %ymm0, %ymm2
vpsrlq $60, %xmm0, %xmm3
vpsrlq $63, %ymm0, %ymm4
vpsrlq $64, %xmm0, %xmm5
vpsllq $200, %ymm0, %ymm6
vpsllq $0, 0(%rsp), %xmm7
vmovdqu32 0(%rsp), %zmm8
vpsrlq $4, %zmm8, %zmm9

addq $0x80, %rsp
