// SPDX-License-Identifier: MIT
// T4 Q2: an ALU result used at once as the address of a load
// (add a1, t1, t1; lw s0, 0(a1)), in a loop of LOOPS iterations.

    .equ LOOPS, 1000

    .text
    .globl main
    .type main, @function
main:
    addi    sp, sp, -16
    sw      ra, 12(sp)
    sw      s0, 8(sp)
    la      t2, buf
    srli    t1, t2, 1
    li      t3, LOOPS
1:
    add     a1, t1, t1
    lw      s0, 0(a1)
    addi    t3, t3, -1
    bnez    t3, 1b
    li      a1, 7
    bne     s0, a1, 2f
    la      a0, ok
    call    puts
    li      a0, 0
    j       3f
2:
    la      a0, bad
    call    puts
    li      a0, 1
3:
    lw      s0, 8(sp)
    lw      ra, 12(sp)
    addi    sp, sp, 16
    ret
    .size main, . - main

    .data
    .balign 8
buf:
    .word   7

    .section .rodata
ok:
    .string "aluload: done"
bad:
    .string "aluload: wrong sum"
