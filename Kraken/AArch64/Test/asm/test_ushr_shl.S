// Test: ushr and shl shift each 64-bit lane alone, ushr by up to 64

fmov d0, x1
mov v0.d[1], x2
ushr v1.2d, v0.2d, #1
mov x3, v1.d[0]
mov x4, v1.d[1]
ushr v1.2d, v0.2d, #63
mov x5, v1.d[0]
mov x6, v1.d[1]
ushr v1.2d, v0.2d, #64
mov x7, v1.d[0]
mov x8, v1.d[1]
shl v1.2d, v0.2d, #0
mov x9, v1.d[0]
mov x10, v1.d[1]
shl v1.2d, v0.2d, #1
mov x11, v1.d[0]
mov x12, v1.d[1]
shl v0.2d, v0.2d, #63
mov x13, v0.d[0]
mov x14, v0.d[1]
