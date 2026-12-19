// SPDX-License-Identifier: MIT
// quiz-arith: write the routines of Problem C of the quiz here, in RV32I
// assembly. The contracts are in quiz-arith.h; the checks in main.c say what each
// routine must compute, and `make -C <task> quiz` prints what it costs.
//
// Rules: base RV32I only (no M, no CSR, no ecall: scripts/quiz-check.py reads this
// object file); a0 and a1 carry the arguments and the results; s0 to s11 and sp
// must come back as they were; a routine may call another one of this file.
// Every routine below returns zeros, so every check fails until you replace it.

    .text

    .globl quiz_mulu
    .type quiz_mulu, @function
quiz_mulu:                      # a0 = a * b modulo 2^32, a = a0, b = a1
    li      a2, 0
.Lmulu_loop:
    beqz    a1, .Lmulu_done
    andi    a3, a1, 1
    beqz    a3, .Lmulu_skip
    add     a2, a2, a0
.Lmulu_skip:
    slli    a0, a0, 1
    srli    a1, a1, 1
    j       .Lmulu_loop
.Lmulu_done:
    mv      a0, a2
    ret
    .size quiz_mulu, .-quiz_mulu

    .globl quiz_qmul15
    .type quiz_qmul15, @function
quiz_qmul15:                    # a0 = a * b in Q15, rounded, a tie away from zero
    xor     a2, a0, a1
    srai    a2, a2, 31
    srai    a3, a0, 31
    xor     a0, a0, a3
    sub     a0, a0, a3
    srai    a3, a1, 31
    xor     a1, a1, a3
    sub     a1, a1, a3
    li      a3, 0
.Lq_loop:
    beqz    a1, .Lq_done
    andi    a4, a1, 1
    beqz    a4, .Lq_skip
    add     a3, a3, a0
.Lq_skip:
    slli    a0, a0, 1
    srli    a1, a1, 1
    j       .Lq_loop
.Lq_done:
    lui     a4, 4
    add     a3, a3, a4
    srli    a3, a3, 15
    xor     a3, a3, a2
    sub     a0, a3, a2
    ret
    .size quiz_qmul15, .-quiz_qmul15

    .globl quiz_udivmod
    .type quiz_udivmod, @function
quiz_udivmod:                   # a0 = n / d, a1 = n % d (unsigned, d != 0)
    li      a2, 0
    li      a3, 32
.Ld_loop:
    srli    a4, a0, 31
    srli    a5, a2, 31
    slli    a2, a2, 1
    or      a2, a2, a4
    slli    a0, a0, 1
    bnez    a5, .Ld_sub
    bltu    a2, a1, .Ld_next
.Ld_sub:
    sub     a2, a2, a1
    ori     a0, a0, 1
.Ld_next:
    addi    a3, a3, -1
    bnez    a3, .Ld_loop
    mv      a1, a2
    ret
    .size quiz_udivmod, .-quiz_udivmod

    .globl quiz_isqrt
    .type quiz_isqrt, @function
quiz_isqrt:                     # a0 = floor(sqrt(x)), a1 = x - a0 * a0
    li      a1, 0
    lui     a2, 0x40000
.Lsq_find:
    bgeu    a0, a2, .Lsq_loop
    srli    a2, a2, 2
    j       .Lsq_find
.Lsq_loop:
    beqz    a2, .Lsq_done
    add     a3, a1, a2
    srli    a1, a1, 1
    bltu    a0, a3, .Lsq_next
    sub     a0, a0, a3
    add     a1, a1, a2
.Lsq_next:
    srli    a2, a2, 2
    j       .Lsq_loop
.Lsq_done:
    mv      a3, a0
    mv      a0, a1
    mv      a1, a3
    ret
    .size quiz_isqrt, .-quiz_isqrt

    .globl quiz_smin
    .type quiz_smin, @function
quiz_smin:                      # a0 = the smaller of a0 and a1 (signed)
    slt     a2, a0, a1
    addi    a2, a2, -1
    sub     a3, a1, a0
    and     a3, a3, a2
    add     a0, a0, a3
    ret
    .size quiz_smin, .-quiz_smin

    .globl quiz_clz5
    .type quiz_clz5, @function
quiz_clz5:                      # a0 = the leading zeros of a0 (a0 != 0)
    li      a1, 0
    srli    a2, a0, 16
    bnez    a2, .Lc16
    slli    a0, a0, 16
    addi    a1, a1, 16
.Lc16:
    srli    a2, a0, 24
    bnez    a2, .Lc8
    slli    a0, a0, 8
    addi    a1, a1, 8
.Lc8:
    srli    a2, a0, 28
    bnez    a2, .Lc4
    slli    a0, a0, 4
    addi    a1, a1, 4
.Lc4:
    srli    a2, a0, 30
    bnez    a2, .Lc2
    slli    a0, a0, 2
    addi    a1, a1, 2
.Lc2:
    srli    a2, a0, 31
    bnez    a2, .Lc1
    addi    a1, a1, 1
.Lc1:
    mv      a0, a1
    ret
    .size quiz_clz5, .-quiz_clz5
