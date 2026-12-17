# Test: vpextrq copies the selected quadword of an xmm register to a register or to memory
# Requires: avx

subq $0x20, %rsp
movq $0x0123456789abcdef, %rax
movq $0xfedcba9876543210, %rbx
movq %rax, 0(%rsp)
movq %rbx, 8(%rsp)
vmovdqu 0(%rsp), %xmm0
vpextrq $0, %xmm0, %rcx
vpextrq $1, %xmm0, %rdx
vpextrq $1, %xmm0, 16(%rsp)
movq 16(%rsp), %rsi
vpextrq $3, %xmm0, %rdi

addq $0x20, %rsp
