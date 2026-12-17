// Test: moves between general and SIMD registers (fmov, ins, umov, dup, and mov as orr)

// fmov to a scalar view clears the bits above it
fmov d0, x1
mov v0.d[1], x2
mov x3, v0.d[0]
mov x4, v0.d[1]
fmov d0, x5
mov x6, v0.d[1]
fmov x7, d0
fmov s1, w8
umov x9, v1.d[0]
umov x10, v1.d[1]
fmov w11, s0
fmov s1, wzr
fmov x12, d1

// ins writes one lane and keeps the other
fmov d2, x13
ins v2.d[1], x14
ins v2.d[0], x15
mov x16, v2.d[0]
mov x17, v2.d[1]

// dup copies a register to both lanes
dup v3.2d, x18
mov x19, v3.d[0]
mov x20, v3.d[1]

// orr and its alias mov
mov v4.16b, v2.16b
mov x21, v4.d[0]
mov x22, v4.d[1]
orr v5.16b, v2.16b, v3.16b
mov x23, v5.d[0]
mov x24, v5.d[1]
orr v2.16b, v2.16b, v2.16b
mov x25, v2.d[1]
