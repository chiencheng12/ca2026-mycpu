// SPDX-License-Identifier: MIT
// quiz-nn: write the routines of Problem E of the quiz here, in RV32I assembly.
// The contracts are in quiz-nn.h; the checks in main.c say what each routine
// must compute, and `make -C <task> quiz` prints what it costs.
//
// Rules: base RV32I only (no M, no CSR, no ecall: scripts/quiz-check.py reads this
// object file); a0 and a1 carry the arguments and the results; s0 to s11 and sp
// must come back as they were; a routine may call another one of this file.
// quiz_states (the array of states) is defined by main.c: use
// lui/addi with %hi(quiz_states) and %lo(quiz_states). The tables of the network
// come in through the pointer in a1 of quiz_net.
// Every routine below returns zeros, so every check fails until you replace it.

    .text

    .globl quiz_rank
    .type quiz_rank, @function
quiz_rank:                      # a0 = p * 1197 + o, p = a0, o = a1
    slli    a2, a0, 3
    add     a2, a2, a0
    slli    a3, a2, 7
    slli    a4, a2, 2
    add     a3, a3, a4
    add     a3, a3, a2
    add     a0, a3, a1
    ret
    .size quiz_rank, .-quiz_rank


    .globl quiz_slot
    .type quiz_slot, @function
quiz_slot:                      # a0 = quiz_states + 130 * i, i = a0
    slli    a1, a0, 7
    slli    a0, a0, 1
    add     a0, a0, a1
    lui     a1, %hi(quiz_states)
    addi    a1, a1, %lo(quiz_states)
    add     a0, a0, a1
    ret
    .size quiz_slot, .-quiz_slot


    .globl quiz_state_copy
    .type quiz_state_copy, @function
quiz_state_copy:                # element dst = element src, dst = a0, src = a1 (even)
    lui     a4, %hi(quiz_states)
    addi    a4, a4, %lo(quiz_states)
    slli    a2, a0, 7
    slli    a3, a0, 1
    add     a2, a2, a3
    add     a2, a2, a4
    slli    a3, a1, 7
    slli    a5, a1, 1
    add     a3, a3, a5
    add     a3, a3, a4
    lw      a4, 0(a3)
    sw      a4, 0(a2)
    lw      a4, 4(a3)
    sw      a4, 4(a2)
    lw      a4, 8(a3)
    sw      a4, 8(a2)
    lw      a4, 12(a3)
    sw      a4, 12(a2)
    lw      a4, 16(a3)
    sw      a4, 16(a2)
    lw      a4, 20(a3)
    sw      a4, 20(a2)
    lw      a4, 24(a3)
    sw      a4, 24(a2)
    lw      a4, 28(a3)
    sw      a4, 28(a2)
    lw      a4, 32(a3)
    sw      a4, 32(a2)
    lw      a4, 36(a3)
    sw      a4, 36(a2)
    lw      a4, 40(a3)
    sw      a4, 40(a2)
    lw      a4, 44(a3)
    sw      a4, 44(a2)
    lw      a4, 48(a3)
    sw      a4, 48(a2)
    lw      a4, 52(a3)
    sw      a4, 52(a2)
    lw      a4, 56(a3)
    sw      a4, 56(a2)
    lw      a4, 60(a3)
    sw      a4, 60(a2)
    lw      a4, 64(a3)
    sw      a4, 64(a2)
    lw      a4, 68(a3)
    sw      a4, 68(a2)
    lw      a4, 72(a3)
    sw      a4, 72(a2)
    lw      a4, 76(a3)
    sw      a4, 76(a2)
    lw      a4, 80(a3)
    sw      a4, 80(a2)
    lw      a4, 84(a3)
    sw      a4, 84(a2)
    lw      a4, 88(a3)
    sw      a4, 88(a2)
    lw      a4, 92(a3)
    sw      a4, 92(a2)
    lw      a4, 96(a3)
    sw      a4, 96(a2)
    lw      a4, 100(a3)
    sw      a4, 100(a2)
    lw      a4, 104(a3)
    sw      a4, 104(a2)
    lw      a4, 108(a3)
    sw      a4, 108(a2)
    lw      a4, 112(a3)
    sw      a4, 112(a2)
    lw      a4, 116(a3)
    sw      a4, 116(a2)
    lw      a4, 120(a3)
    sw      a4, 120(a2)
    lw      a4, 124(a3)
    sw      a4, 124(a2)
    lh      a4, 128(a3)
    sh      a4, 128(a2)
    ret
    .size quiz_state_copy, .-quiz_state_copy


    .globl quiz_mul16
    .type quiz_mul16, @function
quiz_mul16:                     # a0 = a * b, a = a0, b = a1 from -4096 to 4096
    srai    a2, a1, 31
    xor     a1, a1, a2
    sub     a1, a1, a2
    xor     a0, a0, a2
    sub     a0, a0, a2
    li      a2, 0
.Lm16_loop:
    beqz    a1, .Lm16_done
    andi    a3, a1, 1
    beqz    a3, .Lm16_skip
    add     a2, a2, a0
.Lm16_skip:
    slli    a0, a0, 1
    srli    a1, a1, 1
    j       .Lm16_loop
.Lm16_done:
    mv      a0, a2
    ret
    .size quiz_mul16, .-quiz_mul16


    .globl quiz_net
    .type quiz_net, @function
quiz_net:                       # a0 = the sine of u in Q4.12, u = a0, tables at a1
    addi    sp, sp, -32
    sw      ra, 28(sp)
    sw      s0, 24(sp)
    sw      s1, 20(sp)
    sw      s2, 16(sp)
    sw      s3, 12(sp)
    sw      s4, 8(sp)
    sw      s5, 4(sp)
    mv      s0, a1
    mv      s1, a0
    lh      s3, 48(s0)
    slli    s3, s3, 12
    mv      s2, s0
    addi    s4, s0, 16
.Lnet_loop:
    lh      a0, 0(s2)
    mv      a1, s1
    call    quiz_mul16
    srai    a0, a0, 12
    lh      a1, 16(s2)
    add     a0, a0, a1
    lui     a1, 4
    add     a0, a0, a1
    bgez    a0, .Lnet_lo
    li      a0, 0
.Lnet_lo:
    li      a1, 32767
    ble     a0, a1, .Lnet_hi
    mv      a0, a1
.Lnet_hi:
    srli    a1, a0, 10
    andi    a0, a0, 1023
    slli    a1, a1, 1
    add     a1, a1, s0
    lh      a2, 50(a1)
    lh      a3, 52(a1)
    sub     a3, a3, a2
    mv      s5, a2
    mv      a1, a0
    mv      a0, a3
    call    quiz_mul16
    srai    a0, a0, 10
    add     a0, a0, s5
    mv      a1, a0
    lh      a0, 32(s2)
    call    quiz_mul16
    add     s3, s3, a0
    addi    s2, s2, 2
    bne     s2, s4, .Lnet_loop
    srai    a0, s3, 12
    lw      ra, 28(sp)
    lw      s0, 24(sp)
    lw      s1, 20(sp)
    lw      s2, 16(sp)
    lw      s3, 12(sp)
    lw      s4, 8(sp)
    lw      s5, 4(sp)
    addi    sp, sp, 32
    ret
    .size quiz_net, .-quiz_net


    .globl quiz_dfs
    .type quiz_dfs, @function
quiz_dfs:                       # a0 = sum over m = n..0 of (x ^ m), n = a0, x = a1
    addi    sp, sp, -16
    sw      ra, 12(sp)
    sw      s0, 8(sp)
    sw      s1, 4(sp)
    beqz    a0, .Ldfs_base
    mv      s0, a0
    mv      s1, a1
    addi    a0, a0, -1
    call    quiz_dfs
    xor     a1, s1, s0
    add     a0, a0, a1
    j       .Ldfs_ret
.Ldfs_base:
    mv      a0, a1
.Ldfs_ret:
    lw      ra, 12(sp)
    lw      s0, 8(sp)
    lw      s1, 4(sp)
    addi    sp, sp, 16
    ret
    .size quiz_dfs, .-quiz_dfs
