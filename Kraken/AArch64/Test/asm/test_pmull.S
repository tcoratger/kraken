// Test: pmull and pmull2 multiply the low and the high 64-bit lanes carry-lessly
.arch_extension aes

fmov d0, x1
mov v0.d[1], x2
fmov d1, x3
mov v1.d[1], x4
pmull v2.1q, v0.1d, v1.1d
mov x5, v2.d[0]
mov x6, v2.d[1]
pmull2 v3.1q, v0.2d, v1.2d
mov x7, v3.d[0]
mov x8, v3.d[1]

// all-ones operands, and a destination that is also a source
mov x9, #-1
dup v4.2d, x9
pmull v5.1q, v4.1d, v4.1d
mov x10, v5.d[0]
mov x11, v5.d[1]
pmull2 v0.1q, v0.2d, v0.2d
mov x12, v0.d[0]
mov x13, v0.d[1]
