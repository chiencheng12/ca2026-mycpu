// SPDX-License-Identifier: MIT
// T5 Q3: stores to a device register and to the RAM. The first loop stores to
// VGA palette entry 0 (0x2000_0040) LOOPS times, the second one to a word of
// the RAM; each loop is sw, addi, bnez.

    .equ LOOPS, 1000
    .equ PALETTE0, 0x20000040

    .text
    .globl main
    .type main, @function
main:
    addi    sp, sp, -16
    sw      ra, 12(sp)

    li      t0, PALETTE0
    li      t1, 0x123456
    li      t2, LOOPS
1:
    sw      t1, 0(t0)
    addi    t2, t2, -1
    bnez    t2, 1b

    la      t0, word
    li      t2, LOOPS
2:
    sw      t1, 0(t0)
    addi    t2, t2, -1
    bnez    t2, 2b

    li      t0, PALETTE0
    lw      a1, 0(t0)
    bne     a1, t1, 3f
    la      t0, word
    lw      a1, 0(t0)
    bne     a1, t1, 3f
    la      a0, ok
    call    puts
    li      a0, 0
    j       4f
3:
    la      a0, bad
    call    puts
    li      a0, 1
4:
    lw      ra, 12(sp)
    addi    sp, sp, 16
    ret
    .size main, . - main

    .data
    .balign 4
word:
    .word   0

    .section .rodata
ok:
    .string "storeloop: done"
bad:
    .string "storeloop: wrong value"
