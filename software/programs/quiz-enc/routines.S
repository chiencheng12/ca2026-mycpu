// SPDX-License-Identifier: MIT
// quiz-enc: write the instruction builders of Problem A of the quiz here, in RV32I
// assembly. The contracts are in quiz-enc.h; the checks in main.c say what each
// routine must return, and `make -C <task> quiz` prints what it costs.
//
// Rules: base RV32I only (no M, no CSR, no ecall: scripts/quiz-check.py reads this
// object file); the arguments are in a0, a1, ... and the word comes back in a0; s0 to
// s11 and sp must come back as they were; a routine may call another one of this file.
// Every routine below returns zero, so every check fails until you replace it.

    .text

    .globl quiz_mk_i
    .type quiz_mk_i, @function
quiz_mk_i:
    slli    a1, a1, 12
    slli    a2, a2, 7
    slli    a3, a3, 15
    slli    a4, a4, 20
    or      a0, a0, a1
    or      a0, a0, a2
    or      a0, a0, a3
    or      a0, a0, a4
    ret
    .size quiz_mk_i, .-quiz_mk_i

    .globl quiz_mk_s
    .type quiz_mk_s, @function
quiz_mk_s:
    slli    a0, a0, 12
    slli    a1, a1, 15
    slli    a2, a2, 20
    or      a0, a0, a1
    or      a0, a0, a2
    ori     a0, a0, 0x23
    andi    a4, a3, 31
    slli    a4, a4, 7
    or      a0, a0, a4
    srli    a3, a3, 5
    andi    a3, a3, 127
    slli    a3, a3, 25
    or      a0, a0, a3
    ret
    .size quiz_mk_s, .-quiz_mk_s

    .globl quiz_mk_b
    .type quiz_mk_b, @function
quiz_mk_b:
    slli    a0, a0, 12
    slli    a1, a1, 15
    slli    a2, a2, 20
    or      a0, a0, a1
    or      a0, a0, a2
    ori     a0, a0, 0x63
    srli    a4, a3, 12
    andi    a4, a4, 1
    slli    a4, a4, 31
    or      a0, a0, a4
    srli    a4, a3, 5
    andi    a4, a4, 63
    slli    a4, a4, 25
    or      a0, a0, a4
    srli    a4, a3, 1
    andi    a4, a4, 15
    slli    a4, a4, 8
    or      a0, a0, a4
    srli    a4, a3, 11
    andi    a4, a4, 1
    slli    a4, a4, 7
    or      a0, a0, a4
    ret
    .size quiz_mk_b, .-quiz_mk_b

    .globl quiz_mk_j
    .type quiz_mk_j, @function
quiz_mk_j:
    slli    a0, a0, 7
    ori     a0, a0, 0x6f
    srli    a2, a1, 20
    andi    a2, a2, 1
    slli    a2, a2, 31
    or      a0, a0, a2
    srli    a2, a1, 1
    andi    a2, a2, 1023
    slli    a2, a2, 21
    or      a0, a0, a2
    srli    a2, a1, 11
    andi    a2, a2, 1
    slli    a2, a2, 20
    or      a0, a0, a2
    srli    a2, a1, 12
    andi    a2, a2, 255
    slli    a2, a2, 12
    or      a0, a0, a2
    ret
    .size quiz_mk_j, .-quiz_mk_j

    .globl quiz_mk_u
    .type quiz_mk_u, @function
quiz_mk_u:
    slli    a1, a1, 7
    slli    a2, a2, 12
    or      a0, a0, a1
    or      a0, a0, a2
    ret
    .size quiz_mk_u, .-quiz_mk_u
