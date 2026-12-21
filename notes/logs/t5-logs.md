# T5: full logs moved out of the HackMD note

Copied verbatim from my original per-task note; the merged HackMD note keeps only the summary lines.

## T5 1. Test logs / make test (summary lines)

```
[info] Run completed in 7 minutes, 50 seconds.
[info] Total number of tests run: 116
[info] Suites: completed 14, aborted 0
[info] Tests: succeeded 116, failed 0, canceled 0, ignored 0, pending 0
[info] All tests passed.
```

## T5 1. Test logs / make test-riscv-tests

```
cd /home/cheng/ca/ca2026-mycpu && MUTANT= sbt -batch -Dmycpu.build=/home/cheng/ca/ca2026-mycpu/build "soc/testOnly mycpu.soc.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/cheng/ca/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/cheng/ca/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The SoC with the Stall pipeline
[info] - should pass every rv32ui, rv32um, t3mi and t5bus test
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 9 of 9 passed
[info]   + t5bus: 4 of 4 passed
[info] The SoC with the Forward pipeline
[info] - should pass every rv32ui, rv32um, t3mi and t5bus test
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 9 of 9 passed
[info]   + t5bus: 4 of 4 passed
[info] The SoC with the EarlyBranch pipeline
[info] - should pass every rv32ui, rv32um, t3mi and t5bus test
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 9 of 9 passed
[info]   + t5bus: 4 of 4 passed
[info] Run completed in 37 seconds, 146 milliseconds.
[info] Total number of tests run: 3
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 3, failed 0, canceled 0, ignored 0, pending 0
[info] All tests passed.
[success] Total time: 38 s, completed Dec 21, 2026, 2:00:11 PM
```

## T5 1. Test logs / MUTANT runs (each must fail, and does) / `make test-riscv-tests MUTANT=no-decerr`:

```
[info] - should pass every rv32ui, rv32um, t3mi and t5bus test (mutant no-decerr: must fail) *** FAILED ***
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[error] Failed tests:
[error] 	mycpu.soc.RiscvTestsSpec
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```

## T5 1. Test logs / MUTANT runs (each must fail, and does) / `make test-riscv-tests MUTANT=ram-wstrb-reversed`:

```
[info] - should pass every rv32ui, rv32um, t3mi and t5bus test (mutant ram-wstrb-reversed: must fail) *** FAILED ***
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[error] Failed tests:
[error] 	mycpu.soc.RiscvTestsSpec
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```

## T5 1. Test logs / MUTANT runs (each must fail, and does) / `make test-riscv-tests MUTANT=vga-no-id`:

```
[info] - should pass every rv32ui, rv32um, t3mi and t5bus test (mutant vga-no-id: must fail) *** FAILED ***
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[error] Failed tests:
[error] 	mycpu.soc.RiscvTestsSpec
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```

## T5 1. Test logs / MUTANT runs (each must fail, and does) / `make test-riscv-tests MUTANT=uart-no-hold`:

```
[info] - should pass every rv32ui, rv32um, t3mi and t5bus test (mutant uart-no-hold: must fail) *** FAILED ***
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[error] Failed tests:
[error] 	mycpu.soc.RiscvTestsSpec
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```

## T5 1. Test logs / MUTANT runs (each must fail, and does) / `make test-riscv-tests MUTANT=sra`:

```
[info] - should pass every rv32ui, rv32um, t3mi and t5bus test (mutant sra: must fail) *** FAILED ***
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[error] Failed tests:
[error] 	mycpu.soc.RiscvTestsSpec
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```

## T5 1. Test logs / make test-programs

```
PASS add (exit 0, 1 lines, cycles=1466 instret=580)
PASS lw (exit 0, 1 lines, cycles=904 instret=365)
PASS beq (exit 0, 1 lines, cycles=527 instret=221)
PASS fibonacci (exit 0, 6 lines, cycles=3987500 instret=2552650)
PASS quicksort (exit 0, 2 lines, cycles=42871 instret=25616)
PASS sb (exit 0, 11 lines, cycles=23681 instret=10047)
PASS strings (exit 0, 9 lines, cycles=21200 instret=8580)
PASS muldiv (exit 0, 31 lines, cycles=252247 instret=92364)
PASS jit (exit 42, 1 lines, cycles=1728 instret=802)
PASS qrcode (exit 0, 132 lines, cycles=5920339 instret=3217141)
PASS dhrystone (exit 0, 17 lines, cycles=546127 instret=273310)
PASS duremark (exit 0, 7 lines, cycles=1781611 instret=941354)
PASS ecall (exit 0, 8 lines, cycles=9498 instret=4752)
PASS irqtrap (exit 0, 4 lines, cycles=49478 instret=31557)
PASS irqdiv (exit 0, 4 lines, cycles=163555 instret=43557)
PASS hpmwork (exit 0, 4 lines, cycles=26769 instret=11598)
PASS hazards (exit 0, 1 lines, cycles=908 instret=511)
PASS aluload (exit 0, 1 lines, cycles=8408 instret=4173)
PASS csrloop (exit 0, 1 lines, cycles=8408 instret=3171)
PASS perf (exit 0, 4 lines, cycles=30577 instret=13007)
PASS quiz-arith (exit 0, 7 lines, cycles=9009101 instret=4971803)
PASS quiz-sine (exit 0, 5 lines, cycles=10206523 instret=5535315)
PASS quiz-nn (exit 0, 7 lines, cycles=7977294 instret=4522599)
PASS quiz-enc (exit 0, 11 lines, cycles=7622652 instret=4459497)
check-model (expected): PASS (24 programs, T5, rv32im_zicsr)
```

## T5 1. Test logs / make check-rv32emu

```
PASS add (exit 0, a0 0, 1 lines, cycles=1466 instret=580)
PASS lw (exit 0, a0 0, 1 lines, cycles=904 instret=365)
PASS beq (exit 0, a0 0, 1 lines, cycles=527 instret=221)
PASS fibonacci (exit 0, a0 0, 6 lines, cycles=3987500 instret=2552650)
PASS quicksort (exit 0, a0 0, 2 lines, cycles=42871 instret=25616)
PASS sb (exit 0, a0 0, 11 lines, cycles=23681 instret=10047)
PASS strings (exit 0, a0 0, 9 lines, cycles=21200 instret=8580)
PASS muldiv (exit 0, a0 0, 31 lines, cycles=252247 instret=92364)
PASS jit (exit 42, a0 42, 1 lines, cycles=1728 instret=802)
PASS qrcode (exit 0, a0 0, 132 lines, cycles=5920339 instret=3217141)
PASS dhrystone (exit 0, a0 0, 17 lines, cycles=546127 instret=273310)
PASS duremark (exit 0, a0 0, 7 lines, cycles=1781611 instret=941354)
PASS hazards (exit 0, a0 0, 1 lines, cycles=908 instret=511)
PASS aluload (exit 0, a0 0, 1 lines, cycles=8408 instret=4173)
PASS quiz-arith (exit 0, a0 0, 7 lines, cycles=9009101 instret=4971803)
PASS quiz-sine (exit 0, a0 0, 5 lines, cycles=10206523 instret=5535315)
PASS quiz-nn (exit 0, a0 0, 7 lines, cycles=7977294 instret=4522599)
PASS quiz-enc (exit 0, a0 0, 11 lines, cycles=7622652 instret=4459497)
check-model (rv32emu): PASS (18 programs, T5, rv32im_zicsr)
```

## T5 1. Test logs / make cosim-programs

```
  RUN      fibonacci (+retire-log)
  RUN      quicksort (+retire-log)
  RUN      sb (+retire-log)
  RUN      strings (+retire-log)
  RUN      muldiv (+retire-log)
  RUN      jit (+retire-log)
  RUN      qrcode (+retire-log)
  RUN      dhrystone (+retire-log)
  RUN      duremark (+retire-log)
  RUN      ecall (+retire-log)
  RUN      perf (+retire-log)
  RUN      irqtrap (+retire-log)
  RUN      vgatest (+retire-log)
  RUN      quiz-arith (+retire-log)
  RUN      quiz-sine (+retire-log)
  RUN      quiz-nn (+retire-log)
  RUN      quiz-enc (+retire-log)
[info] PASS fibonacci: 2552650 records in 3987500 cycles (1434850 without a record) agree with the golden model, exit 0
[info] PASS quicksort: 25616 records in 42871 cycles (17255 without a record) agree with the golden model, exit 0
[info] PASS sb: 10047 records in 23681 cycles (13634 without a record) agree with the golden model, exit 0
[info] PASS strings: 8580 records in 21200 cycles (12620 without a record) agree with the golden model, exit 0
[info] PASS muldiv: 92364 records in 252247 cycles (159883 without a record) agree with the golden model, exit 0
[info] PASS jit: 802 records in 1728 cycles (926 without a record) agree with the golden model, exit 42
[info] PASS qrcode: 3217141 records in 5920339 cycles (2703198 without a record) agree with the golden model, exit 0
[info] PASS dhrystone: 273310 records in 546127 cycles (272817 without a record) agree with the golden model, exit 0
[info] PASS duremark: 941354 records in 1781611 cycles (840257 without a record) agree with the golden model, exit 0
[info] PASS ecall: 4760 records in 9498 cycles (4738 without a record) agree with the golden model, exit 0
[info] PASS perf: 13007 records in 30577 cycles (17570 without a record) agree with the golden model, exit 0
[info] PASS irqtrap: 31565 records in 49478 cycles (17913 without a record) agree with the golden model, exit 0
[info] PASS vgatest: 679701 records in 1609895 cycles (930194 without a record) agree with the golden model, exit 0
[info] PASS quiz-arith: 4971803 records in 9009101 cycles (4037298 without a record) agree with the golden model, exit 0
[info] PASS quiz-sine: 5535315 records in 10206523 cycles (4671208 without a record) agree with the golden model, exit 0
[info] PASS quiz-nn: 4522599 records in 7977294 cycles (3454695 without a record) agree with the golden model, exit 0
[info] PASS quiz-enc: 4459497 records in 7622652 cycles (3163155 without a record) agree with the golden model, exit 0
```

## T5 1. Test logs / make check-vga check-qr check-shell

```
  TOPGEN   soc/runMain mycpu.soc.Emit /home/cheng/ca/ca2026-mycpu/build/t5-forward-vgashift/gen uartDivider=16 variant=Forward divLatency=34 tickDivisor=1 syncRead=1 ramWait=0 bootRom=/home/cheng/ca/ca2026-mycpu/build/sw/boot/boot.bin vgaShift=1
  VERILATE /home/cheng/ca/ca2026-mycpu/build/t5-forward-vgashift/Vsim
  RUN     vgatest.elf: 1 frame(s), cycles=1609895 instret=679701
  RUN     nyancat.elf: 1 frame(s), cycles=1609362 instret=513512
  PASS    vgatest-1: equals the golden frame
  PASS    nyancat-1: equals the golden frame
  MUTANT  VGA_SHIFT=1: the picture one pixel late
  RUN     vgatest.elf: 1 frame(s), cycles=1609895 instret=679701
  RUN     nyancat.elf: 1 frame(s), cycles=1609362 instret=513512
  PASS    vgatest-1: differs from the golden frame, as it must
  PASS    nyancat-1: differs from the golden frame, as it must
  OK      check-vga
  RUN     qrcode-vga.elf: 6 frame(s), cycles=13368058 instret=5300209
  PASS    qr-classic: decodes to https://github.com/sysprog21/ca2026-mycpu
  PASS    qr-color: decodes to https://github.com/sysprog21/ca2026-mycpu
  PASS    qr-dots: decodes to https://github.com/sysprog21/ca2026-mycpu
  PASS    qr-rounded: decodes to https://github.com/sysprog21/ca2026-mycpu
  PASS    qr-gradient: decodes to https://github.com/sysprog21/ca2026-mycpu
  PASS    qr-logo: decodes to https://github.com/sysprog21/ca2026-mycpu
  PASS    qr-classic: equals the golden frame
  PASS    qr-color: equals the golden frame
  PASS    qr-dots: equals the golden frame
  PASS    qr-rounded: equals the golden frame
  PASS    qr-gradient: equals the golden frame
  PASS    qr-logo: equals the golden frame
  MUTANT  QR_MUTANT=1: format information of another mask
  RUN     qrcode-vga.elf: 6 frame(s), cycles=14208062 instret=5652056
  PASS    qr-classic: does not decode, as it must (read: '')
  PASS    qr-color: does not decode, as it must (read: '')
  PASS    qr-dots: does not decode, as it must (read: '')
  PASS    qr-rounded: does not decode, as it must (read: '')
  PASS    qr-gradient: does not decode, as it must (read: '')
  PASS    qr-logo: does not decode, as it must (read: '')
  OK      check-qr
  RUN     console on PUTC: exit 5, cycles=16477787 instret=7531539
  PASS    console on PUTC: the session printed the expected text (239 lines)
  RUN     console on the UART: exit 5, cycles=17164906 instret=7915387
  PASS    console on the UART: the session printed the expected text (239 lines)
  PASS    qr-classic: decodes to https://github.com/sysprog21/ca2026-mycpu
  PASS    qr-logo-text: decodes to sysprog21
  PASS    qr-classic: equals the golden frame
  PASS    nyancat-1: equals the golden frame
  OK      check-shell
```

## T5 2. ACT4 summary (`build/act4/run/mycpu-t5-forward/summary.log`) / 2. ACT4 summary (`build/act4/run/mycpu-t5-forward/summary.log`)

```
priv/ExceptionsSm/ExceptionsSm-00.log                     RVCP-SUMMARY: TEST PASSED - Test File "ExceptionsSm-00.S"
priv/ExceptionsSm/ExceptionsSm_medeleg_m-00.log           RVCP-SUMMARY: TEST PASSED - Test File "ExceptionsSm_medeleg_m-00.S"
priv/ExceptionsSm/ExceptionsSm_medeleg_s-00.log           RVCP-SUMMARY: TEST PASSED - Test File "ExceptionsSm_medeleg_s-00.S"
priv/ExceptionsSm/ExceptionsSm_medeleg_u-00.log           RVCP-SUMMARY: TEST PASSED - Test File "ExceptionsSm_medeleg_u-00.S"
priv/InterruptsSm/InterruptsSm_enable_M-00.log            RVCP-SUMMARY: TEST PASSED - Test File "InterruptsSm_enable_M-00.S"
priv/InterruptsSm/InterruptsSm_priority_mideleg_M-00.log  RVCP-SUMMARY: TEST PASSED - Test File "InterruptsSm_priority_mideleg_M-00.S"
priv/InterruptsSm/InterruptsSm_priority_mie_M-00.log      RVCP-SUMMARY: TEST PASSED - Test File "InterruptsSm_priority_mie_M-00.S"
priv/InterruptsSm/InterruptsSm_priority_mip_M-00.log      RVCP-SUMMARY: TEST PASSED - Test File "InterruptsSm_priority_mip_M-00.S"
priv/InterruptsSm/InterruptsSm_trigger_M-00.log           RVCP-SUMMARY: TEST PASSED - Test File "InterruptsSm_trigger_M-00.S"
priv/InterruptsSm/InterruptsSm_wfi_M-00.log               RVCP-SUMMARY: TEST PASSED - Test File "InterruptsSm_wfi_M-00.S"
priv/InterruptsSm/InterruptsSm_write_stip_sstc-00.log     RVCP-SUMMARY: TEST PASSED - Test File "InterruptsSm_write_stip_sstc-00.S"
priv/Sm/Sm_Zicntr-00.log                                  RVCP-SUMMARY: TEST PASSED - Test File "Sm_Zicntr-00.S"
priv/Sm/Sm_csr_insufficient_priv-00.log                   RVCP-SUMMARY: TEST PASSED - Test File "Sm_csr_insufficient_priv-00.S"
priv/Sm/Sm_csr_ro-00.log                                  RVCP-SUMMARY: TEST PASSED - Test File "Sm_csr_ro-00.S"
priv/Sm/Sm_csr_ro-01.log                                  RVCP-SUMMARY: TEST PASSED - Test File "Sm_csr_ro-01.S"
priv/Sm/Sm_inst-00.log                                    RVCP-SUMMARY: TEST PASSED - Test File "Sm_inst-00.S"
priv/Sm/Sm_mcause-00.log                                  RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcause-00.S"
priv/Sm/Sm_mcsr_access-00.log                             RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_access-00.S"
priv/Sm/Sm_mcsr_addr-00.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_addr-00.S"
priv/Sm/Sm_mcsr_cntr-00.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_cntr-00.S"
priv/Sm/Sm_mcsr_walk-00.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_walk-00.S"
priv/Sm/Sm_mcsr_walk-01.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_walk-01.S"
priv/Sm/Sm_mcsr_walk-02.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_walk-02.S"
priv/Sm/Sm_mcsr_walk-03.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_walk-03.S"
priv/Sm/Sm_mcsr_walk-04.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_walk-04.S"
priv/Sm/Sm_mcsr_walk-05.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_walk-05.S"
priv/Sm/Sm_mcsr_walk-06.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_walk-06.S"
priv/Sm/Sm_mcsr_walk-07.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_walk-07.S"
priv/Sm/Sm_mcsr_walk-08.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_walk-08.S"
priv/Sm/Sm_mcsr_walk-09.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_walk-09.S"
priv/Sm/Sm_mcsr_walk-10.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_walk-10.S"
priv/Sm/Sm_mcsr_walk-11.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_walk-11.S"
priv/Sm/Sm_misa-00.log                                    RVCP-SUMMARY: TEST PASSED - Test File "Sm_misa-00.S"
priv/Sm/Sm_mstatus_sd-00.log                              RVCP-SUMMARY: TEST PASSED - Test File "Sm_mstatus_sd-00.S"
priv/Sm/Sm_satp_from_m-00.log                             RVCP-SUMMARY: TEST PASSED - Test File "Sm_satp_from_m-00.S"
priv/Sm/Sm_satp_from_s-00.log                             RVCP-SUMMARY: TEST PASSED - Test File "Sm_satp_from_s-00.S"
priv/Sm/Sm_scsr_from_m-00.log                             RVCP-SUMMARY: TEST PASSED - Test File "Sm_scsr_from_m-00.S"
priv/Sm/Sm_shadow-00.log                                  RVCP-SUMMARY: TEST PASSED - Test File "Sm_shadow-00.S"
priv/Sm/Sm_xret-00.log                                    RVCP-SUMMARY: TEST PASSED - Test File "Sm_xret-00.S"
rv32i/I/I-add-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-add-00.S"
rv32i/I/I-addi-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "I-addi-00.S"
rv32i/I/I-and-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-and-00.S"
rv32i/I/I-andi-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "I-andi-00.S"
rv32i/I/I-auipc-00.log                                    RVCP-SUMMARY: TEST PASSED - Test File "I-auipc-00.S"
rv32i/I/I-beq-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-beq-00.S"
rv32i/I/I-bge-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-bge-00.S"
rv32i/I/I-bgeu-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "I-bgeu-00.S"
rv32i/I/I-blt-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-blt-00.S"
rv32i/I/I-bltu-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "I-bltu-00.S"
rv32i/I/I-bne-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-bne-00.S"
rv32i/I/I-fence-00.log                                    RVCP-SUMMARY: TEST PASSED - Test File "I-fence-00.S"
rv32i/I/I-jal-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-jal-00.S"
rv32i/I/I-jalr-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "I-jalr-00.S"
rv32i/I/I-lb-00.log                                       RVCP-SUMMARY: TEST PASSED - Test File "I-lb-00.S"
rv32i/I/I-lbu-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-lbu-00.S"
rv32i/I/I-lh-00.log                                       RVCP-SUMMARY: TEST PASSED - Test File "I-lh-00.S"
rv32i/I/I-lhu-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-lhu-00.S"
rv32i/I/I-lui-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-lui-00.S"
rv32i/I/I-lw-00.log                                       RVCP-SUMMARY: TEST PASSED - Test File "I-lw-00.S"
rv32i/I/I-nop-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-nop-00.S"
rv32i/I/I-or-00.log                                       RVCP-SUMMARY: TEST PASSED - Test File "I-or-00.S"
rv32i/I/I-ori-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-ori-00.S"
rv32i/I/I-sb-00.log                                       RVCP-SUMMARY: TEST PASSED - Test File "I-sb-00.S"
rv32i/I/I-sh-00.log                                       RVCP-SUMMARY: TEST PASSED - Test File "I-sh-00.S"
rv32i/I/I-sll-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-sll-00.S"
rv32i/I/I-slli-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "I-slli-00.S"
rv32i/I/I-slt-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-slt-00.S"
rv32i/I/I-slti-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "I-slti-00.S"
rv32i/I/I-sltiu-00.log                                    RVCP-SUMMARY: TEST PASSED - Test File "I-sltiu-00.S"
rv32i/I/I-sltu-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "I-sltu-00.S"
rv32i/I/I-sra-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-sra-00.S"
rv32i/I/I-srai-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "I-srai-00.S"
rv32i/I/I-srl-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-srl-00.S"
rv32i/I/I-srli-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "I-srli-00.S"
rv32i/I/I-sub-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-sub-00.S"
rv32i/I/I-sw-00.log                                       RVCP-SUMMARY: TEST PASSED - Test File "I-sw-00.S"
rv32i/I/I-xor-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-xor-00.S"
rv32i/I/I-xori-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "I-xori-00.S"
rv32i/M/M-div-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "M-div-00.S"
rv32i/M/M-divu-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "M-divu-00.S"
rv32i/M/M-mul-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "M-mul-00.S"
rv32i/M/M-mulh-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "M-mulh-00.S"
rv32i/M/M-mulhsu-00.log                                   RVCP-SUMMARY: TEST PASSED - Test File "M-mulhsu-00.S"
rv32i/M/M-mulhu-00.log                                    RVCP-SUMMARY: TEST PASSED - Test File "M-mulhu-00.S"
rv32i/M/M-rem-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "M-rem-00.S"
rv32i/M/M-remu-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "M-remu-00.S"
rv32i/Zicntr/Zicntr-csrrc-00.log                          RVCP-SUMMARY: TEST PASSED - Test File "Zicntr-csrrc-00.S"
rv32i/Zicntr/Zicntr-csrrs-00.log                          RVCP-SUMMARY: TEST PASSED - Test File "Zicntr-csrrs-00.S"
rv32i/Zicsr/Zicsr-csrrc-00.log                            RVCP-SUMMARY: TEST PASSED - Test File "Zicsr-csrrc-00.S"
rv32i/Zicsr/Zicsr-csrrci-00.log                           RVCP-SUMMARY: TEST PASSED - Test File "Zicsr-csrrci-00.S"
rv32i/Zicsr/Zicsr-csrrs-00.log                            RVCP-SUMMARY: TEST PASSED - Test File "Zicsr-csrrs-00.S"
rv32i/Zicsr/Zicsr-csrrsi-00.log                           RVCP-SUMMARY: TEST PASSED - Test File "Zicsr-csrrsi-00.S"
rv32i/Zicsr/Zicsr-csrrw-00.log                            RVCP-SUMMARY: TEST PASSED - Test File "Zicsr-csrrw-00.S"
rv32i/Zicsr/Zicsr-csrrwi-00.log                           RVCP-SUMMARY: TEST PASSED - Test File "Zicsr-csrrwi-00.S"
rv32i/Zifencei/Zifencei-fence.i-00.log                    RVCP-SUMMARY: TEST PASSED - Test File "Zifencei-fence.i-00.S"
rv32i/Zihpm/Zihpm-csrrc-00.log                            RVCP-SUMMARY: TEST PASSED - Test File "Zihpm-csrrc-00.S"
rv32i/Zihpm/Zihpm-csrrs-00.log                            RVCP-SUMMARY: TEST PASSED - Test File "Zihpm-csrrs-00.S"
rv32i/Zmmul/Zmmul-mul-00.log                              RVCP-SUMMARY: TEST PASSED - Test File "Zmmul-mul-00.S"
rv32i/Zmmul/Zmmul-mulh-00.log                             RVCP-SUMMARY: TEST PASSED - Test File "Zmmul-mulh-00.S"
rv32i/Zmmul/Zmmul-mulhsu-00.log                           RVCP-SUMMARY: TEST PASSED - Test File "Zmmul-mulhsu-00.S"
rv32i/Zmmul/Zmmul-mulhu-00.log                            RVCP-SUMMARY: TEST PASSED - Test File "Zmmul-mulhu-00.S"
```

## T5 3. Benchmark report (`make bench`, `build/bench/t5.csv`) / 3. Benchmark report (`make bench`, `build/bench/t5.csv`)

```
task,variant,arch,benchmark,cycles,instret,cpi,score,score_unit,run_cycles,run_instret,run_cpi,exit,hpm_cycles,hpm_instret,hpm1,hpm2,hpm3,hpm4,hpm5,hpm6,hpm7,hpm8
T5,Stall,rv32i_zicsr,dhrystone,592545,244520,2.423,480,DMIPS/MHz*1000,683070,285840,2.390,0,592599,244541,0,43509,0,121000,87018,43509,96503,28
T5,Stall,rv32i_zicsr,duremark,4265194,1909832,2.233,4689,DureMark/MHz*1000,4357413,1951748,2.233,0,4265479,1909846,0,396716,0,832878,793432,396716,332555,52
T5,Stall,rv32i_zicsr,qrcode-table-L,2220584,1071305,2.073,-,-,11636071,5613035,2.073,0,2220608,1071321,0,194121,0,439799,388242,194121,127091,34
T5,Stall,rv32i_zicsr,qrcode-table-M,2200430,1061124,2.074,-,-,11636071,5613035,2.073,0,2200454,1061140,0,189879,0,438621,379758,189879,131022,34
T5,Stall,rv32i_zicsr,qrcode-table-Q,3005499,1455942,2.064,-,-,11636071,5613035,2.073,0,3005523,1455958,0,266083,0,583252,532166,266083,168030,34
T5,Stall,rv32i_zicsr,qrcode-table-H,3869288,1881629,2.056,-,-,11636071,5613035,2.073,0,3869312,1881645,0,348306,0,737216,696612,348306,205499,34
T5,Stall,rv32i_zicsr,qrcode-bitwise-L,2350434,1136195,2.069,-,-,12389611,5995014,2.067,0,2350458,1136211,0,204077,0,477553,408154,204077,124429,34
T5,Stall,rv32i_zicsr,qrcode-bitwise-M,2414918,1170095,2.064,-,-,12389611,5995014,2.067,0,2414942,1170111,0,206324,0,498696,412648,206324,127129,34
T5,Stall,rv32i_zicsr,qrcode-bitwise-Q,3243625,1576474,2.058,-,-,12389611,5995014,2.067,0,3243649,1576490,0,284323,0,650339,568646,284323,163817,34
T5,Stall,rv32i_zicsr,qrcode-bitwise-H,4046511,1972502,2.051,-,-,12389611,5995014,2.067,0,4046535,1972518,0,361340,0,787825,722680,361340,202138,34
T5,Stall,rv32im_zicsr,dhrystone,588045,243020,2.420,483,DMIPS/MHz*1000,661666,273354,2.421,0,588099,243041,0,43509,0,118000,87018,43509,96503,28
T5,Stall,rv32im_zicsr,duremark,2060586,921133,2.237,9705,DureMark/MHz*1000,2116190,941358,2.248,0,2060871,921147,0,142033,0,383438,284066,142033,330135,52
T5,Stall,rv32im_zicsr,qrcode-table-L,1489058,630122,2.363,-,-,7683531,3217229,2.388,0,1489082,630138,92174,83410,0,386424,166820,83410,130082,34
T5,Stall,rv32im_zicsr,qrcode-table-M,1505529,637716,2.361,-,-,7683531,3217229,2.388,0,1505553,637732,92548,83770,0,390250,167540,83770,133679,34
T5,Stall,rv32im_zicsr,qrcode-table-Q,1966182,825486,2.382,-,-,7683531,3217229,2.388,0,1966206,825502,133824,108706,0,508756,217412,108706,171972,34
T5,Stall,rv32im_zicsr,qrcode-table-H,2448302,1023198,2.393,-,-,7683531,3217229,2.388,0,2448326,1023214,176936,134044,0,635155,268088,134044,210855,34
T5,Stall,rv32im_zicsr,qrcode-bitwise-L,1618911,695003,2.329,-,-,8437120,3599069,2.344,0,1618935,695019,92173,93366,0,424208,186732,93366,127403,34
T5,Stall,rv32im_zicsr,qrcode-bitwise-M,1720020,746678,2.304,-,-,8437120,3599069,2.344,0,1720044,746694,92547,100215,0,450355,200430,100215,129769,34
T5,Stall,rv32im_zicsr,qrcode-bitwise-Q,2204319,946013,2.330,-,-,8437120,3599069,2.344,0,2204343,946029,133823,126946,0,575876,253892,126946,167743,34
T5,Stall,rv32im_zicsr,qrcode-bitwise-H,2625553,1114075,2.357,-,-,8437120,3599069,2.344,0,2625577,1114091,176935,147078,0,685803,294156,147078,207480,34
T5,Forward,rv32i_zicsr,dhrystone,483045,244520,1.975,589,DMIPS/MHz*1000,562184,285419,1.970,0,483099,244541,0,43509,0,11500,87018,43509,96503,28
T5,Forward,rv32i_zicsr,duremark,3491741,1909832,1.828,5727,DureMark/MHz*1000,3567689,1951378,1.828,0,3491984,1909846,0,396716,0,59383,793432,396716,332555,52
T5,Forward,rv32i_zicsr,qrcode-table-L,1820626,1071305,1.699,-,-,9566887,5611223,1.705,0,1820650,1071321,0,194121,0,39841,388242,194121,127091,34
T5,Forward,rv32i_zicsr,qrcode-table-M,1801894,1061124,1.698,-,-,9566887,5611223,1.705,0,1801918,1061140,0,189879,0,40085,379758,189879,131022,34
T5,Forward,rv32i_zicsr,qrcode-table-Q,2473953,1455942,1.699,-,-,9566887,5611223,1.705,0,2473977,1455958,0,266083,0,51706,532166,266083,168030,34
T5,Forward,rv32i_zicsr,qrcode-table-H,3195015,1881629,1.698,-,-,9566887,5611223,1.705,0,3195039,1881645,0,348306,0,62943,696612,348306,205499,34
T5,Forward,rv32i_zicsr,qrcode-bitwise-L,1911762,1136195,1.683,-,-,10099925,5993158,1.685,0,1911786,1136211,0,204077,0,38881,408154,204077,124429,34
T5,Forward,rv32i_zicsr,qrcode-bitwise-M,1954786,1170095,1.671,-,-,10099925,5993158,1.685,0,1954810,1170111,0,206324,0,38564,412648,206324,127129,34
T5,Forward,rv32i_zicsr,qrcode-bitwise-Q,2643367,1576474,1.677,-,-,10099925,5993158,1.685,0,2643391,1576490,0,284323,0,50081,568646,284323,163817,34
T5,Forward,rv32i_zicsr,qrcode-bitwise-H,3320342,1972502,1.683,-,-,10099925,5993158,1.685,0,3320366,1972518,0,361340,0,61656,722680,361340,202138,34
T5,Forward,rv32im_zicsr,dhrystone,481545,243020,1.982,590,DMIPS/MHz*1000,546127,273310,1.998,0,481599,243041,0,43509,0,11500,87018,43509,96503,28
T5,Forward,rv32im_zicsr,duremark,1736373,921133,1.885,11518,DureMark/MHz*1000,1781611,941354,1.893,0,1736616,921147,0,142033,0,59183,284066,142033,330135,52
T5,Forward,rv32im_zicsr,qrcode-table-L,1145968,630122,1.819,-,-,5920339,3217141,1.840,0,1145992,630138,92174,83410,0,43334,166820,83410,130082,34
T5,Forward,rv32im_zicsr,qrcode-table-M,1158504,637716,1.817,-,-,5920339,3217141,1.840,0,1158528,637732,92548,83770,0,43225,167540,83770,133679,34
T5,Forward,rv32im_zicsr,qrcode-table-Q,1513644,825486,1.834,-,-,5920339,3217141,1.840,0,1513668,825502,133824,108706,0,56218,217412,108706,171972,34
T5,Forward,rv32im_zicsr,qrcode-table-H,1882096,1023198,1.839,-,-,5920339,3217141,1.840,0,1882120,1023214,176936,134044,0,68949,268088,134044,210855,34
T5,Forward,rv32im_zicsr,qrcode-bitwise-L,1237076,695003,1.780,-,-,6453110,3598981,1.793,0,1237100,695019,92173,93366,0,42373,186732,93366,127403,34
T5,Forward,rv32im_zicsr,qrcode-bitwise-M,1311368,746678,1.756,-,-,6453110,3598981,1.793,0,1311392,746694,92547,100215,0,41703,200430,100215,129769,34
T5,Forward,rv32im_zicsr,qrcode-bitwise-Q,1683035,946013,1.779,-,-,6453110,3598981,1.793,0,1683059,946029,133823,126946,0,54592,253892,126946,167743,34
T5,Forward,rv32im_zicsr,qrcode-bitwise-H,2007411,1114075,1.802,-,-,6453110,3598981,1.793,0,2007435,1114091,176935,147078,0,67661,294156,147078,207480,34
T5,EarlyBranch,rv32i_zicsr,dhrystone,442542,244520,1.810,643,DMIPS/MHz*1000,512277,285371,1.795,0,442590,244541,0,43509,0,35000,23009,43509,96503,28
T5,EarlyBranch,rv32i_zicsr,duremark,3353664,1909832,1.756,5963,DureMark/MHz*1000,3421660,1951484,1.753,0,3353885,1909846,0,396716,0,327609,387101,396716,332555,58
T5,EarlyBranch,rv32i_zicsr,qrcode-table-L,1683218,1071305,1.571,-,-,8811046,5611447,1.570,0,1683240,1071321,0,194121,0,100752,189921,194121,127091,34
T5,EarlyBranch,rv32i_zicsr,qrcode-table-M,1668093,1061124,1.572,-,-,8811046,5611447,1.570,0,1668115,1061140,0,189879,0,100690,185350,189879,131022,34
T5,EarlyBranch,rv32i_zicsr,qrcode-table-Q,2282851,1455942,1.568,-,-,8811046,5611447,1.570,0,2282873,1455958,0,266083,0,131532,261236,266083,168030,34
T5,EarlyBranch,rv32i_zicsr,qrcode-table-H,2942240,1881629,1.564,-,-,8811046,5611447,1.570,0,2942262,1881645,0,348306,0,163435,343343,348306,205499,34
T5,EarlyBranch,rv32i_zicsr,qrcode-bitwise-L,1763532,1136195,1.552,-,-,9280865,5993298,1.549,0,1763554,1136211,0,204077,0,99792,199011,204077,124429,34
T5,EarlyBranch,rv32i_zicsr,qrcode-bitwise-M,1802881,1170095,1.541,-,-,9280865,5993298,1.549,0,1802903,1170111,0,206324,0,99169,200136,206324,127129,34
T5,EarlyBranch,rv32i_zicsr,qrcode-bitwise-Q,2432276,1576474,1.543,-,-,9280865,5993298,1.549,0,2432298,1576490,0,284323,0,129907,277727,284323,163817,34
T5,EarlyBranch,rv32i_zicsr,qrcode-bitwise-H,3053224,1972502,1.548,-,-,9280865,5993298,1.549,0,3053246,1972518,0,361340,0,162148,355068,361340,202138,34
T5,EarlyBranch,rv32im_zicsr,dhrystone,441042,243020,1.815,645,DMIPS/MHz*1000,498813,273310,1.825,0,441090,243041,0,43509,0,35000,23009,43509,96503,28
T5,EarlyBranch,rv32im_zicsr,duremark,1686780,921133,1.831,11856,DureMark/MHz*1000,1728351,941379,1.836,0,1687001,921147,0,142033,0,163009,130619,142033,330135,58
T5,EarlyBranch,rv32im_zicsr,qrcode-table-L,1117811,630122,1.774,-,-,5758403,3217163,1.790,0,1117833,630138,92174,83410,0,106436,75559,83410,130082,34
T5,EarlyBranch,rv32im_zicsr,qrcode-table-M,1130118,637716,1.772,-,-,5758403,3217163,1.790,0,1130140,637732,92548,83770,0,106402,75975,83770,133679,34
T5,EarlyBranch,rv32im_zicsr,qrcode-table-Q,1478932,825486,1.792,-,-,5758403,3217163,1.790,0,1478954,825502,133824,108706,0,139760,99156,108706,171972,34
T5,EarlyBranch,rv32im_zicsr,qrcode-table-H,1842356,1023198,1.801,-,-,5758403,3217163,1.790,0,1842378,1023214,176936,134044,0,174400,122895,134044,210855,34
T5,EarlyBranch,rv32im_zicsr,qrcode-bitwise-L,1198092,695003,1.724,-,-,6228555,3599025,1.731,0,1198114,695019,92173,93366,0,105467,84652,93366,127403,34
T5,EarlyBranch,rv32im_zicsr,qrcode-bitwise-M,1264873,746678,1.694,-,-,6228555,3599025,1.731,0,1264895,746694,92547,100215,0,104872,90764,100215,129769,34
T5,EarlyBranch,rv32im_zicsr,qrcode-bitwise-Q,1628329,946013,1.721,-,-,6228555,3599025,1.731,0,1628351,946029,133823,126946,0,138126,115650,126946,167743,34
T5,EarlyBranch,rv32im_zicsr,qrcode-bitwise-H,1953323,1114075,1.753,-,-,6228555,3599025,1.731,0,1953345,1114091,176935,147078,0,173104,134623,147078,207480,34
```
