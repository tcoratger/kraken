// Test: tbl looks up bytes of a one-register table, an index above 15 giving zero

fmov d0, x1
mov v0.d[1], x2

// indices in range
and x5, x3, #0x0f0f0f0f0f0f0f0f
and x6, x4, #0x0f0f0f0f0f0f0f0f
fmov d1, x5
mov v1.d[1], x6
tbl v2.16b, {v0.16b}, v1.16b
mov x7, v2.d[0]
mov x8, v2.d[1]

// indices half in range
and x5, x3, #0x1f1f1f1f1f1f1f1f
and x6, x4, #0x1f1f1f1f1f1f1f1f
fmov d1, x5
mov v1.d[1], x6
tbl v2.16b, {v0.16b}, v1.16b
mov x9, v2.d[0]
mov x10, v2.d[1]

// the boundary indices 15, 16 and 255, and any byte
ldr x5, =0x00ff10ff0f10000f
fmov d1, x5
mov v1.d[1], x4
tbl v2.16b, {v0.16b}, v1.16b
mov x11, v2.d[0]
mov x12, v2.d[1]

// the table is also the destination
tbl v0.16b, {v0.16b}, v1.16b
mov x13, v0.d[0]
mov x14, v0.d[1]
