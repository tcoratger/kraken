# Test: vpshufd picks dwords within each 128-bit lane and clears the destination above its width
# Requires: avx512f

subq $0x40, %rsp
movq $0x0123456789abcdef, %rax
movq $0xfedcba9876543210, %rbx
movq %rax, 0(%rsp)
movq %rbx, 8(%rsp)
movq %rbx, 16(%rsp)
movq %rax, 24(%rsp)

vmovdqu32 0(%rsp), %zmm0
vmovdqu32 0(%rsp), %zmm1
vmovdqu32 0(%rsp), %zmm2
vpshufd $0x4e, %xmm0, %xmm1
vpshufd $0x1b, %ymm0, %ymm2
vpshufd $0xee, 0(%rsp), %xmm3

addq $0x40, %rsp
