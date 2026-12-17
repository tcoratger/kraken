// Test: zip1 and zip2 interleave the low and the high 64-bit lanes of two vectors

fmov d0, x1
mov v0.d[1], x2
fmov d1, x3
mov v1.d[1], x4
zip1 v2.2d, v0.2d, v1.2d
mov x5, v2.d[0]
mov x6, v2.d[1]
zip2 v3.2d, v0.2d, v1.2d
mov x7, v3.d[0]
mov x8, v3.d[1]
zip1 v0.2d, v1.2d, v0.2d
mov x9, v0.d[0]
mov x10, v0.d[1]
zip2 v1.2d, v1.2d, v1.2d
mov x11, v1.d[0]
mov x12, v1.d[1]
