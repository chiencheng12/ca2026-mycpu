// SPDX-License-Identifier: MIT
// T4 Q3: a loop that reads minstret with csrr in every iteration
// (csrr t0, minstret; addi t1, t1, -1; bnez t1, loop).

    .equ LOOPS, 1000

    .text
    .globl main
    .type main, @function
main:
    addi    sp, sp, -16
    sw      ra, 12(sp)
    li      t1, LOOPS
    .option push
    .option arch, +zicsr
    csrr    t2, minstret
1:
    csrr    t0, minstret
    addi    t1, t1, -1
    bnez    t1, 1b
    .option pop
    sub     t3, t0, t2
    li      a1, 3 * LOOPS - 2
    bne     t3, a1, 2f
    la      a0, ok
    call    puts
    li      a0, 0
    j       3f
2:
    la      a0, bad
    call    puts
    li      a0, 1
3:
    lw      ra, 12(sp)
    addi    sp, sp, 16
    ret
    .size main, . - main

    .section .rodata
ok:
    .string "csrloop: done"
bad:
    .string "csrloop: wrong count"
