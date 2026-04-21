; Symbol table GLOBAL
; name a type INT location 0x20000000
; name b type INT location 0x20000004

.section .text

GETI t0
GETI t1

blt t0, t1, isless
bgt t0, t1, isgreater
LA t5 0x10000004
PUTS t5
J end
isless:
LA t3, 0x10000000
PUTS t3
J end
isgreater:
LA t4, 0x10000008
PUTS t4
end:
HALT

.section .strings
0x10000000 "a is less than b"
0x10000004 "a equal to b"
0x10000008 "a greater than b"
