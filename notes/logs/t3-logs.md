# T3: full logs moved out of the HackMD note

Copied verbatim from my original per-task note; the merged HackMD note keeps only the summary lines.

## T3 1. Test logs / `make test`

```
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 9 of 9 passed
[info] Total number of tests run: 141
[info] Suites: completed 20, aborted 0
[info] Tests: succeeded 141, failed 0, canceled 0, ignored 0, pending 0
[info] All tests passed.
```

## T3 1. Test logs / `make test-riscv-tests`

```
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 9 of 9 passed
[info] Tests: succeeded 1, failed 0, canceled 0, ignored 0, pending 0
[info] All tests passed.
```

## T3 1. Test logs / The four `MUTANT` runs (must fail)

```
$ make test-riscv-tests MUTANT=sra
[info]   + rv32ui: 37 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 9 of 9 passed
[info] *** 1 TEST FAILED ***
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1

$ make test-riscv-tests MUTANT=no-sign-fix
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 6 of 8 passed
[info]   + t3mi: 9 of 9 passed
[info] *** 1 TEST FAILED ***
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1

$ make test-riscv-tests MUTANT=mtip-bit5
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 7 of 9 passed
[info] *** 1 TEST FAILED ***
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1

$ make test-riscv-tests MUTANT=mret-no-mpie
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 7 of 9 passed
[info] *** 1 TEST FAILED ***
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```

## T3 1. Test logs / `make test-programs`

```
PASS add (exit 0, 1 lines, cycles=573 instret=573)
PASS lw (exit 0, 1 lines, cycles=358 instret=358)
PASS beq (exit 0, 1 lines, cycles=214 instret=214)
PASS fibonacci (exit 0, 6 lines, cycles=2552643 instret=2552643)
PASS quicksort (exit 0, 2 lines, cycles=26153 instret=25609)
PASS sb (exit 0, 11 lines, cycles=14664 instret=10040)
PASS strings (exit 0, 9 lines, cycles=13605 instret=8573)
PASS muldiv (exit 0, 31 lines, cycles=176923 instret=92357)
PASS jit (exit 42, 1 lines, cycles=795 instret=795)
PASS qrcode (exit 0, 132 lines, cycles=3722192 instret=3215286)
PASS dhrystone (exit 0, 17 lines, cycles=276147 instret=272951)
PASS duremark (exit 0, 7 lines, cycles=945691 instret=940863)
PASS ecall (exit 0, 8 lines, cycles=4889 instret=4745)
PASS irqtrap (exit 0, 4 lines, cycles=35528 instret=31550)
PASS irqdiv (exit 0, 4 lines, cycles=149603 instret=43550)
PASS hpmwork (exit 0, 4 lines, cycles=14155 instret=11503)
PASS perf (exit 0, 4 lines, cycles=17028 instret=12846)
PASS quiz-arith (exit 0, 7 lines, cycles=5252092 instret=4971796)
PASS quiz-sine (exit 0, 5 lines, cycles=5538550 instret=5535286)
PASS quiz-nn (exit 0, 7 lines, cycles=4530572 instret=4522548)
PASS quiz-enc (exit 0, 11 lines, cycles=4463230 instret=4459490)
check-model (expected): PASS (21 programs, T3, rv32im_zicsr)
```

## T3 1. Test logs / `make check-rv32emu`

```
PASS add (exit 0, a0 0, 1 lines, cycles=573 instret=573)
PASS lw (exit 0, a0 0, 1 lines, cycles=358 instret=358)
PASS beq (exit 0, a0 0, 1 lines, cycles=214 instret=214)
PASS fibonacci (exit 0, a0 0, 6 lines, cycles=2552643 instret=2552643)
PASS quicksort (exit 0, a0 0, 2 lines, cycles=26153 instret=25609)
PASS sb (exit 0, a0 0, 11 lines, cycles=14664 instret=10040)
PASS strings (exit 0, a0 0, 9 lines, cycles=13605 instret=8573)
PASS muldiv (exit 0, a0 0, 31 lines, cycles=176923 instret=92357)
PASS jit (exit 42, a0 42, 1 lines, cycles=795 instret=795)
PASS qrcode (exit 0, a0 0, 132 lines, cycles=3722192 instret=3215286)
PASS dhrystone (exit 0, a0 0, 17 lines, cycles=276147 instret=272951)
PASS duremark (exit 0, a0 0, 7 lines, cycles=945691 instret=940863)
PASS quiz-arith (exit 0, a0 0, 7 lines, cycles=5252092 instret=4971796)
PASS quiz-sine (exit 0, a0 0, 5 lines, cycles=5538550 instret=5535286)
PASS quiz-nn (exit 0, a0 0, 7 lines, cycles=4530572 instret=4522548)
PASS quiz-enc (exit 0, a0 0, 11 lines, cycles=4463230 instret=4459490)
check-model (rv32emu): PASS (16 programs, T3, rv32im_zicsr)
```

## T3 1. Test logs / `make check-uart`

```
PASS uart (console on the UART): 62 bytes echoed in order, cycles=16734 instret=16598
PASS uart (console on PUTC): 62 bytes echoed in order, cycles=11771 instret=11635
check-model (uart): PASS
```

## T3 1. Test logs / `make cosim-programs`

```
[info] PASS quicksort: 25609 records in 26153 cycles (544 without a record) agree with the golden model, exit 0
[info] PASS sb: 10040 records in 14664 cycles (4624 without a record) agree with the golden model, exit 0
[info] PASS strings: 8573 records in 13605 cycles (5032 without a record) agree with the golden model, exit 0
[info] PASS muldiv: 92357 records in 176923 cycles (84566 without a record) agree with the golden model, exit 0
[info] PASS qrcode: 3215286 records in 3722192 cycles (506906 without a record) agree with the golden model, exit 0
[info] PASS dhrystone: 272951 records in 276147 cycles (3196 without a record) agree with the golden model, exit 0
[info] PASS duremark: 940863 records in 945691 cycles (4828 without a record) agree with the golden model, exit 0
[info] PASS ecall: 4753 records in 4889 cycles (136 without a record) agree with the golden model, exit 0
[info] PASS perf: 12846 records in 17028 cycles (4182 without a record) agree with the golden model, exit 0
[info] PASS irqtrap: 31558 records in 35528 cycles (3970 without a record) agree with the golden model, exit 0
[info] PASS quiz-arith: 4971796 records in 5252092 cycles (280296 without a record) agree with the golden model, exit 0
[info] PASS quiz-sine: 5535286 records in 5538550 cycles (3264 without a record) agree with the golden model, exit 0
[info] PASS quiz-nn: 4522548 records in 4530572 cycles (8024 without a record) agree with the golden model, exit 0
[info] PASS quiz-enc: 4459490 records in 4463230 cycles (3740 without a record) agree with the golden model, exit 0
[info] PASS fibonacci: 2552643 records in 2552643 cycles (0 without a record) agree with the golden model, exit 0
[info] PASS jit: 795 records in 795 cycles (0 without a record) agree with the golden model, exit 42
```

## T3 2. ACT4 summary / 2. ACT4 summary / `make act4`:

```
  RESULT: All 101 tests passed.
  suite            expected      ran   passed
  ExceptionsSm            4        4        4
  I                      39       39       39
  InterruptsSm            7        7        7
  M                       8        8        8
  Sm                     28       28       28
  Zicntr                  2        2        2
  Zicsr                   6        6        6
  Zifencei                1        1        1
  Zihpm                   2        2        2
  Zmmul                   4        4        4
  PASS: 101 tests in 10 suites
```

## T3 2. ACT4 summary / 2. ACT4 summary / `../build/act4/run/mycpu-t3/summary.log` (101 lines, `RVCP-SUMMARY:` removed from each line):

```
priv/ExceptionsSm/ExceptionsSm-00.log  TEST PASSED - Test File "ExceptionsSm-00.S"
priv/ExceptionsSm/ExceptionsSm_medeleg_m-00.log  TEST PASSED - Test File "ExceptionsSm_medeleg_m-00.S"
priv/ExceptionsSm/ExceptionsSm_medeleg_s-00.log  TEST PASSED - Test File "ExceptionsSm_medeleg_s-00.S"
priv/ExceptionsSm/ExceptionsSm_medeleg_u-00.log  TEST PASSED - Test File "ExceptionsSm_medeleg_u-00.S"
priv/InterruptsSm/InterruptsSm_enable_M-00.log  TEST PASSED - Test File "InterruptsSm_enable_M-00.S"
priv/InterruptsSm/InterruptsSm_priority_mideleg_M-00.log  TEST PASSED - Test File "InterruptsSm_priority_mideleg_M-00.S"
priv/InterruptsSm/InterruptsSm_priority_mie_M-00.log  TEST PASSED - Test File "InterruptsSm_priority_mie_M-00.S"
priv/InterruptsSm/InterruptsSm_priority_mip_M-00.log  TEST PASSED - Test File "InterruptsSm_priority_mip_M-00.S"
priv/InterruptsSm/InterruptsSm_trigger_M-00.log  TEST PASSED - Test File "InterruptsSm_trigger_M-00.S"
priv/InterruptsSm/InterruptsSm_wfi_M-00.log  TEST PASSED - Test File "InterruptsSm_wfi_M-00.S"
priv/InterruptsSm/InterruptsSm_write_stip_sstc-00.log  TEST PASSED - Test File "InterruptsSm_write_stip_sstc-00.S"
priv/Sm/Sm_Zicntr-00.log  TEST PASSED - Test File "Sm_Zicntr-00.S"
priv/Sm/Sm_csr_insufficient_priv-00.log  TEST PASSED - Test File "Sm_csr_insufficient_priv-00.S"
priv/Sm/Sm_csr_ro-00.log  TEST PASSED - Test File "Sm_csr_ro-00.S"
priv/Sm/Sm_csr_ro-01.log  TEST PASSED - Test File "Sm_csr_ro-01.S"
priv/Sm/Sm_inst-00.log  TEST PASSED - Test File "Sm_inst-00.S"
priv/Sm/Sm_mcause-00.log  TEST PASSED - Test File "Sm_mcause-00.S"
priv/Sm/Sm_mcsr_access-00.log  TEST PASSED - Test File "Sm_mcsr_access-00.S"
priv/Sm/Sm_mcsr_addr-00.log  TEST PASSED - Test File "Sm_mcsr_addr-00.S"
priv/Sm/Sm_mcsr_cntr-00.log  TEST PASSED - Test File "Sm_mcsr_cntr-00.S"
priv/Sm/Sm_mcsr_walk-00.log  TEST PASSED - Test File "Sm_mcsr_walk-00.S"
priv/Sm/Sm_mcsr_walk-01.log  TEST PASSED - Test File "Sm_mcsr_walk-01.S"
priv/Sm/Sm_mcsr_walk-02.log  TEST PASSED - Test File "Sm_mcsr_walk-02.S"
priv/Sm/Sm_mcsr_walk-03.log  TEST PASSED - Test File "Sm_mcsr_walk-03.S"
priv/Sm/Sm_mcsr_walk-04.log  TEST PASSED - Test File "Sm_mcsr_walk-04.S"
priv/Sm/Sm_mcsr_walk-05.log  TEST PASSED - Test File "Sm_mcsr_walk-05.S"
priv/Sm/Sm_mcsr_walk-06.log  TEST PASSED - Test File "Sm_mcsr_walk-06.S"
priv/Sm/Sm_mcsr_walk-07.log  TEST PASSED - Test File "Sm_mcsr_walk-07.S"
priv/Sm/Sm_mcsr_walk-08.log  TEST PASSED - Test File "Sm_mcsr_walk-08.S"
priv/Sm/Sm_mcsr_walk-09.log  TEST PASSED - Test File "Sm_mcsr_walk-09.S"
priv/Sm/Sm_mcsr_walk-10.log  TEST PASSED - Test File "Sm_mcsr_walk-10.S"
priv/Sm/Sm_mcsr_walk-11.log  TEST PASSED - Test File "Sm_mcsr_walk-11.S"
priv/Sm/Sm_misa-00.log  TEST PASSED - Test File "Sm_misa-00.S"
priv/Sm/Sm_mstatus_sd-00.log  TEST PASSED - Test File "Sm_mstatus_sd-00.S"
priv/Sm/Sm_satp_from_m-00.log  TEST PASSED - Test File "Sm_satp_from_m-00.S"
priv/Sm/Sm_satp_from_s-00.log  TEST PASSED - Test File "Sm_satp_from_s-00.S"
priv/Sm/Sm_scsr_from_m-00.log  TEST PASSED - Test File "Sm_scsr_from_m-00.S"
priv/Sm/Sm_shadow-00.log  TEST PASSED - Test File "Sm_shadow-00.S"
priv/Sm/Sm_xret-00.log  TEST PASSED - Test File "Sm_xret-00.S"
rv32i/I/I-add-00.log  TEST PASSED - Test File "I-add-00.S"
rv32i/I/I-addi-00.log  TEST PASSED - Test File "I-addi-00.S"
rv32i/I/I-and-00.log  TEST PASSED - Test File "I-and-00.S"
rv32i/I/I-andi-00.log  TEST PASSED - Test File "I-andi-00.S"
rv32i/I/I-auipc-00.log  TEST PASSED - Test File "I-auipc-00.S"
rv32i/I/I-beq-00.log  TEST PASSED - Test File "I-beq-00.S"
rv32i/I/I-bge-00.log  TEST PASSED - Test File "I-bge-00.S"
rv32i/I/I-bgeu-00.log  TEST PASSED - Test File "I-bgeu-00.S"
rv32i/I/I-blt-00.log  TEST PASSED - Test File "I-blt-00.S"
rv32i/I/I-bltu-00.log  TEST PASSED - Test File "I-bltu-00.S"
rv32i/I/I-bne-00.log  TEST PASSED - Test File "I-bne-00.S"
rv32i/I/I-fence-00.log  TEST PASSED - Test File "I-fence-00.S"
rv32i/I/I-jal-00.log  TEST PASSED - Test File "I-jal-00.S"
rv32i/I/I-jalr-00.log  TEST PASSED - Test File "I-jalr-00.S"
rv32i/I/I-lb-00.log  TEST PASSED - Test File "I-lb-00.S"
rv32i/I/I-lbu-00.log  TEST PASSED - Test File "I-lbu-00.S"
rv32i/I/I-lh-00.log  TEST PASSED - Test File "I-lh-00.S"
rv32i/I/I-lhu-00.log  TEST PASSED - Test File "I-lhu-00.S"
rv32i/I/I-lui-00.log  TEST PASSED - Test File "I-lui-00.S"
rv32i/I/I-lw-00.log  TEST PASSED - Test File "I-lw-00.S"
rv32i/I/I-nop-00.log  TEST PASSED - Test File "I-nop-00.S"
rv32i/I/I-or-00.log  TEST PASSED - Test File "I-or-00.S"
rv32i/I/I-ori-00.log  TEST PASSED - Test File "I-ori-00.S"
rv32i/I/I-sb-00.log  TEST PASSED - Test File "I-sb-00.S"
rv32i/I/I-sh-00.log  TEST PASSED - Test File "I-sh-00.S"
rv32i/I/I-sll-00.log  TEST PASSED - Test File "I-sll-00.S"
rv32i/I/I-slli-00.log  TEST PASSED - Test File "I-slli-00.S"
rv32i/I/I-slt-00.log  TEST PASSED - Test File "I-slt-00.S"
rv32i/I/I-slti-00.log  TEST PASSED - Test File "I-slti-00.S"
rv32i/I/I-sltiu-00.log  TEST PASSED - Test File "I-sltiu-00.S"
rv32i/I/I-sltu-00.log  TEST PASSED - Test File "I-sltu-00.S"
rv32i/I/I-sra-00.log  TEST PASSED - Test File "I-sra-00.S"
rv32i/I/I-srai-00.log  TEST PASSED - Test File "I-srai-00.S"
rv32i/I/I-srl-00.log  TEST PASSED - Test File "I-srl-00.S"
rv32i/I/I-srli-00.log  TEST PASSED - Test File "I-srli-00.S"
rv32i/I/I-sub-00.log  TEST PASSED - Test File "I-sub-00.S"
rv32i/I/I-sw-00.log  TEST PASSED - Test File "I-sw-00.S"
rv32i/I/I-xor-00.log  TEST PASSED - Test File "I-xor-00.S"
rv32i/I/I-xori-00.log  TEST PASSED - Test File "I-xori-00.S"
rv32i/M/M-div-00.log  TEST PASSED - Test File "M-div-00.S"
rv32i/M/M-divu-00.log  TEST PASSED - Test File "M-divu-00.S"
rv32i/M/M-mul-00.log  TEST PASSED - Test File "M-mul-00.S"
rv32i/M/M-mulh-00.log  TEST PASSED - Test File "M-mulh-00.S"
rv32i/M/M-mulhsu-00.log  TEST PASSED - Test File "M-mulhsu-00.S"
rv32i/M/M-mulhu-00.log  TEST PASSED - Test File "M-mulhu-00.S"
rv32i/M/M-rem-00.log  TEST PASSED - Test File "M-rem-00.S"
rv32i/M/M-remu-00.log  TEST PASSED - Test File "M-remu-00.S"
rv32i/Zicntr/Zicntr-csrrc-00.log  TEST PASSED - Test File "Zicntr-csrrc-00.S"
rv32i/Zicntr/Zicntr-csrrs-00.log  TEST PASSED - Test File "Zicntr-csrrs-00.S"
rv32i/Zicsr/Zicsr-csrrc-00.log  TEST PASSED - Test File "Zicsr-csrrc-00.S"
rv32i/Zicsr/Zicsr-csrrci-00.log  TEST PASSED - Test File "Zicsr-csrrci-00.S"
rv32i/Zicsr/Zicsr-csrrs-00.log  TEST PASSED - Test File "Zicsr-csrrs-00.S"
rv32i/Zicsr/Zicsr-csrrsi-00.log  TEST PASSED - Test File "Zicsr-csrrsi-00.S"
rv32i/Zicsr/Zicsr-csrrw-00.log  TEST PASSED - Test File "Zicsr-csrrw-00.S"
rv32i/Zicsr/Zicsr-csrrwi-00.log  TEST PASSED - Test File "Zicsr-csrrwi-00.S"
rv32i/Zifencei/Zifencei-fence.i-00.log  TEST PASSED - Test File "Zifencei-fence.i-00.S"
rv32i/Zihpm/Zihpm-csrrc-00.log  TEST PASSED - Test File "Zihpm-csrrc-00.S"
rv32i/Zihpm/Zihpm-csrrs-00.log  TEST PASSED - Test File "Zihpm-csrrs-00.S"
rv32i/Zmmul/Zmmul-mul-00.log  TEST PASSED - Test File "Zmmul-mul-00.S"
rv32i/Zmmul/Zmmul-mulh-00.log  TEST PASSED - Test File "Zmmul-mulh-00.S"
rv32i/Zmmul/Zmmul-mulhsu-00.log  TEST PASSED - Test File "Zmmul-mulhsu-00.S"
rv32i/Zmmul/Zmmul-mulhu-00.log  TEST PASSED - Test File "Zmmul-mulhu-00.S"
```

## T3 3. Benchmark report / 3. Benchmark report / `build/bench/t3.csv` from `make bench`:

```csv
task,variant,arch,benchmark,cycles,instret,cpi,score,score_unit,run_cycles,run_instret,run_cpi,exit,hpm_cycles,hpm_instret,hpm1,hpm2,hpm3,hpm4,hpm5,hpm6,hpm7,hpm8
T3,div34,rv32i_zicsr,dhrystone,244521,244520,1.000,1163,DMIPS/MHz*1000,282004,282004,1.000,0,244541,244541,0,43509,0,0,0,0,0,0
T3,div34,rv32i_zicsr,duremark,1909733,1909832,1.000,10472,DureMark/MHz*1000,1946880,1946880,1.000,0,1909846,1909846,0,396716,0,0,0,0,0,0
T3,div34,rv32i_zicsr,qrcode-table-L,1071313,1071305,1.000,-,-,5594280,5594280,1.000,0,1071321,1071321,0,194121,0,0,0,0,0,0
T3,div34,rv32i_zicsr,qrcode-table-M,1061132,1061124,1.000,-,-,5594280,5594280,1.000,0,1061140,1061140,0,189879,0,0,0,0,0,0
T3,div34,rv32i_zicsr,qrcode-table-Q,1455950,1455942,1.000,-,-,5594280,5594280,1.000,0,1455958,1455958,0,266083,0,0,0,0,0,0
T3,div34,rv32i_zicsr,qrcode-table-H,1881637,1881629,1.000,-,-,5594280,5594280,1.000,0,1881645,1881645,0,348306,0,0,0,0,0,0
T3,div34,rv32i_zicsr,qrcode-bitwise-L,1136203,1136195,1.000,-,-,5976211,5976211,1.000,0,1136211,1136211,0,204077,0,0,0,0,0,0
T3,div34,rv32i_zicsr,qrcode-bitwise-M,1170103,1170095,1.000,-,-,5976211,5976211,1.000,0,1170111,1170111,0,206324,0,0,0,0,0,0
T3,div34,rv32i_zicsr,qrcode-bitwise-Q,1576482,1576474,1.000,-,-,5976211,5976211,1.000,0,1576490,1576490,0,284323,0,0,0,0,0,0
T3,div34,rv32i_zicsr,qrcode-bitwise-H,1972510,1972502,1.000,-,-,5976211,5976211,1.000,0,1972518,1972518,0,361340,0,0,0,0,0,0
T3,div34,rv32im_zicsr,dhrystone,243021,243020,1.000,1170,DMIPS/MHz*1000,276147,272951,1.012,0,243041,243041,0,43509,0,0,0,0,0,0
T3,div34,rv32im_zicsr,duremark,921034,921133,1.000,21714,DureMark/MHz*1000,945691,940863,1.005,0,921147,921147,0,142033,0,0,0,0,0,0
T3,div34,rv32im_zicsr,qrcode-table-L,722304,630122,1.146,-,-,3722192,3215286,1.158,0,722312,630138,92174,83410,0,0,0,0,0,0
T3,div34,rv32im_zicsr,qrcode-table-M,730272,637716,1.145,-,-,3722192,3215286,1.158,0,730280,637732,92548,83770,0,0,0,0,0,0
T3,div34,rv32im_zicsr,qrcode-table-Q,959318,825486,1.162,-,-,3722192,3215286,1.158,0,959326,825502,133824,108706,0,0,0,0,0,0
T3,div34,rv32im_zicsr,qrcode-table-H,1200142,1023198,1.173,-,-,3722192,3215286,1.158,0,1200150,1023214,176936,134044,0,0,0,0,0,0
T3,div34,rv32im_zicsr,qrcode-bitwise-L,787185,695003,1.133,-,-,4104258,3597148,1.141,0,787193,695019,92174,93366,0,0,0,0,0,0
T3,div34,rv32im_zicsr,qrcode-bitwise-M,839234,746678,1.124,-,-,4104258,3597148,1.141,0,839242,746694,92548,100215,0,0,0,0,0,0
T3,div34,rv32im_zicsr,qrcode-bitwise-Q,1079845,946013,1.141,-,-,4104258,3597148,1.141,0,1079853,946029,133824,126946,0,0,0,0,0,0
T3,div34,rv32im_zicsr,qrcode-bitwise-H,1291019,1114075,1.159,-,-,4104258,3597148,1.141,0,1291027,1114091,176936,147078,0,0,0,0,0,0
T3,div66,rv32im_zicsr,dhrystone,243021,243020,1.000,1170,DMIPS/MHz*1000,279155,272951,1.023,0,243041,243041,0,43509,0,0,0,0,0,0
T3,div66,rv32im_zicsr,duremark,921034,921133,1.000,21714,DureMark/MHz*1000,950235,940863,1.010,0,921147,921147,0,142033,0,0,0,0,0,0
T3,div66,rv32im_zicsr,qrcode-table-L,809056,630122,1.284,-,-,4199896,3215374,1.306,0,809064,630138,178926,83410,0,0,0,0,0,0
T3,div66,rv32im_zicsr,qrcode-table-M,817376,637716,1.282,-,-,4199896,3215374,1.306,0,817384,637732,179652,83770,0,0,0,0,0,0
T3,div66,rv32im_zicsr,qrcode-table-Q,1085270,825486,1.315,-,-,4199896,3215374,1.306,0,1085278,825502,259776,108706,0,0,0,0,0,0
T3,div66,rv32im_zicsr,qrcode-table-H,1366670,1023198,1.336,-,-,4199896,3215374,1.306,0,1366678,1023214,343464,134044,0,0,0,0,0,0
T3,div66,rv32im_zicsr,qrcode-bitwise-L,873937,695003,1.257,-,-,4581846,3597192,1.274,0,873945,695019,178926,93366,0,0,0,0,0,0
T3,div66,rv32im_zicsr,qrcode-bitwise-M,926338,746678,1.241,-,-,4581846,3597192,1.274,0,926346,746694,179652,100215,0,0,0,0,0,0
T3,div66,rv32im_zicsr,qrcode-bitwise-Q,1205797,946013,1.275,-,-,4581846,3597192,1.274,0,1205805,946029,259776,126946,0,0,0,0,0,0
T3,div66,rv32im_zicsr,qrcode-bitwise-H,1457547,1114075,1.308,-,-,4581846,3597192,1.274,0,1457555,1114091,343464,147078,0,0,0,0,0,0
```
