// Test: ext takes 16 consecutive bytes of the 32-byte concatenation of two vectors

fmov d0, x1
mov v0.d[1], x2
fmov d1, x3
mov v1.d[1], x4
ext v2.16b, v0.16b, v1.16b, #0
mov x5, v2.d[0]
mov x6, v2.d[1]
ext v2.16b, v0.16b, v1.16b, #1
mov x7, v2.d[0]
mov x8, v2.d[1]
ext v2.16b, v0.16b, v1.16b, #8
mov x9, v2.d[0]
mov x10, v2.d[1]
ext v2.16b, v0.16b, v1.16b, #15
mov x11, v2.d[0]
mov x12, v2.d[1]
ext v0.16b, v0.16b, v0.16b, #5
mov x13, v0.d[0]
mov x14, v0.d[1]
