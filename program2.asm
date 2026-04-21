.section .text

SW fp, 0(sp)
MV fp, sp
ADDI sp, sp, -8

LA t0, 0x10000000

iput_loop:
PUTS t0
GETI t1
LI t2, 0
BLE t1, t2, iput_loop

SW t1, -4(fp)
SW t2, -8(fp)
LI t3, 1
loop_start:
LW t4, -4(fp)
BEQ t4, t3, end
LW t2, -8(fp)
ADDI t2, t2, 1
SW t2, -8(fp)
DIVI t5, t4, 2
MULI t6, t5, 2
BNE t4, t6, odd

even:
DIVI t7, t4, 2
SW t7, -4(fp)
J loop_start
odd:
MULI t8, t4, 3
ADDI t8, t8, 1
SW t7, -4(fp)
J loop_start

end:
LA t9, 0x10000004
LA t10, 0x10000008
LW t11, -4(fp)
LW t12, -8(fp)
PUTS t9
PUTI t11
PUTS t10
PUTI t12

MV sp, fp
LW fp, 0(fp)
RET

.section .strings
0x10000000 "Enter a value for n above 0: "
0x10000004 "N: "
0x10000008 "Count: "
