// Test: eor and eor3 exclusive-or two and three vectors
.arch_extension sha3

fmov d0, x1
mov v0.d[1], x2
fmov d1, x3
mov v1.d[1], x4
fmov d2, x5
mov v2.d[1], x6
eor v3.16b, v0.16b, v1.16b
mov x7, v3.d[0]
mov x8, v3.d[1]
eor3 v4.16b, v0.16b, v1.16b, v2.16b
mov x9, v4.d[0]
mov x10, v4.d[1]
eor3 v0.16b, v0.16b, v0.16b, v2.16b
mov x11, v0.d[0]
mov x12, v0.d[1]
eor v1.16b, v1.16b, v1.16b
mov x13, v1.d[0]
mov x14, v1.d[1]
