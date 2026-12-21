# T2: full logs moved out of the HackMD note

Copied verbatim from my original per-task note; the merged HackMD note keeps only the summary lines.

## T2 1. Test logs / `make test`

```
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info] Total number of tests run: 70
[info] Suites: completed 14, aborted 0
[info] Tests: succeeded 70, failed 0, canceled 0, ignored 0, pending 0
[info] All tests passed.
```

## T2 1. Test logs / `make test-riscv-tests`

```
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info] Tests: succeeded 1, failed 0, canceled 0, ignored 0, pending 0
[info] All tests passed.
```

## T2 1. Test logs / `make test-riscv-tests MUTANT=sra` (must fail)

```
[info]   + rv32ui: 37 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```

## T2 1. Test logs / `make test-riscv-tests MUTANT=no-sign-fix` (must fail)

```
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 6 of 8 passed
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```

## T2 1. Test logs / `make test-programs`

```
PASS add (exit 0, 1 lines, cycles=570 instret=570)
PASS lw (exit 0, 1 lines, cycles=355 instret=355)
PASS beq (exit 0, 1 lines, cycles=211 instret=211)
PASS fibonacci (exit 0, 6 lines, cycles=2552640 instret=2552640)
PASS quicksort (exit 0, 2 lines, cycles=26150 instret=25606)
PASS sb (exit 0, 11 lines, cycles=14661 instret=10037)
PASS strings (exit 0, 9 lines, cycles=13602 instret=8570)
PASS muldiv (exit 0, 31 lines, cycles=176920 instret=92354)
PASS jit (exit 42, 1 lines, cycles=792 instret=792)
PASS qrcode (exit 0, 132 lines, cycles=3704176 instret=3205294)
PASS dhrystone (exit 0, 17 lines, cycles=272217 instret=270653)
PASS duremark (exit 0, 7 lines, cycles=941560 instret=938432)
PASS quiz-arith (exit 0, 7 lines, cycles=5252163 instret=4971867)
PASS quiz-sine (exit 0, 5 lines, cycles=5538573 instret=5535309)
PASS quiz-nn (exit 0, 7 lines, cycles=4530611 instret=4522587)
PASS quiz-enc (exit 0, 11 lines, cycles=4463263 instret=4459523)
check-model (expected): PASS (16 programs, T2, rv32im)
```

## T2 1. Test logs / `make check-rv32emu`

```
PASS add (exit 0, a0 0, 1 lines, cycles=570 instret=570)
PASS lw (exit 0, a0 0, 1 lines, cycles=355 instret=355)
PASS beq (exit 0, a0 0, 1 lines, cycles=211 instret=211)
PASS fibonacci (exit 0, a0 0, 6 lines, cycles=2552640 instret=2552640)
PASS quicksort (exit 0, a0 0, 2 lines, cycles=26150 instret=25606)
PASS sb (exit 0, a0 0, 11 lines, cycles=14661 instret=10037)
PASS strings (exit 0, a0 0, 9 lines, cycles=13602 instret=8570)
PASS muldiv (exit 0, a0 0, 31 lines, cycles=176920 instret=92354)
PASS jit (exit 42, a0 42, 1 lines, cycles=792 instret=792)
PASS qrcode (exit 0, a0 0, 132 lines, cycles=3704176 instret=3205294)
PASS dhrystone (exit 0, a0 0, 17 lines, cycles=272217 instret=270653)
PASS duremark (exit 0, a0 0, 7 lines, cycles=941560 instret=938432)
PASS quiz-arith (exit 0, a0 0, 7 lines, cycles=5252163 instret=4971867)
PASS quiz-sine (exit 0, a0 0, 5 lines, cycles=5538573 instret=5535309)
PASS quiz-nn (exit 0, a0 0, 7 lines, cycles=4530611 instret=4522587)
PASS quiz-enc (exit 0, a0 0, 11 lines, cycles=4463263 instret=4459523)
check-model (rv32emu): PASS (16 programs, T2, rv32im)
```

## T2 1. Test logs / `make check-uart`

```
PASS uart (console on the UART): 62 bytes echoed in order, cycles=16731 instret=16595
PASS uart (console on PUTC): 62 bytes echoed in order, cycles=11768 instret=11632
check-model (uart): PASS
```

## T2 1. Test logs / `make cosim-programs`

```
[info] PASS quicksort: 25606 records in 26150 cycles (544 without a record) agree with the golden model, exit 0
[info] PASS sb: 10037 records in 14661 cycles (4624 without a record) agree with the golden model, exit 0
[info] PASS strings: 8570 records in 13602 cycles (5032 without a record) agree with the golden model, exit 0
[info] PASS muldiv: 92354 records in 176920 cycles (84566 without a record) agree with the golden model, exit 0
[info] PASS qrcode: 3205294 records in 3704176 cycles (498882 without a record) agree with the golden model, exit 0
[info] PASS dhrystone: 270653 records in 272217 cycles (1564 without a record) agree with the golden model, exit 0
[info] PASS duremark: 938432 records in 941560 cycles (3128 without a record) agree with the golden model, exit 0
[info] PASS quiz-arith: 4971867 records in 5252163 cycles (280296 without a record) agree with the golden model, exit 0
[info] PASS quiz-sine: 5535309 records in 5538573 cycles (3264 without a record) agree with the golden model, exit 0
[info] PASS quiz-nn: 4522587 records in 4530611 cycles (8024 without a record) agree with the golden model, exit 0
[info] PASS quiz-enc: 4459523 records in 4463263 cycles (3740 without a record) agree with the golden model, exit 0
[info] PASS fibonacci: 2552640 records in 2552640 cycles (0 without a record) agree with the golden model, exit 0
[info] PASS jit: 792 records in 792 cycles (0 without a record) agree with the golden model, exit 42
```

## T2 2. Benchmark report / 2. Benchmark report / `build/bench/t2.csv` from `make bench`:

```csv
task,variant,arch,benchmark,cycles,instret,cpi,score,score_unit,run_cycles,run_instret,run_cpi,exit
T2,div34,rv32i,dhrystone,244583,244582,1.000,1163,DMIPS/MHz*1000,276699,276699,1.000,0
T2,div34,rv32i,duremark,1909742,1909844,1.000,10472,DureMark/MHz*1000,1940413,1940413,1.000,0
T2,div34,rv32i,qrcode-table-L,1071315,1071306,1.000,-,-,5569372,5569372,1.000,0
T2,div34,rv32i,qrcode-table-M,1061134,1061125,1.000,-,-,5569372,5569372,1.000,0
T2,div34,rv32i,qrcode-table-Q,1455952,1455943,1.000,-,-,5569372,5569372,1.000,0
T2,div34,rv32i,qrcode-table-H,1881639,1881630,1.000,-,-,5569372,5569372,1.000,0
T2,div34,rv32i,qrcode-bitwise-L,1136205,1136196,1.000,-,-,5951223,5951223,1.000,0
T2,div34,rv32i,qrcode-bitwise-M,1170105,1170096,1.000,-,-,5951223,5951223,1.000,0
T2,div34,rv32i,qrcode-bitwise-Q,1576484,1576475,1.000,-,-,5951223,5951223,1.000,0
T2,div34,rv32i,qrcode-bitwise-H,1972512,1972503,1.000,-,-,5951223,5951223,1.000,0
T2,div34,rv32im,dhrystone,243083,243082,1.000,1170,DMIPS/MHz*1000,272217,270653,1.006,0
T2,div34,rv32im,duremark,921043,921145,1.000,21714,DureMark/MHz*1000,941560,938432,1.003,0
T2,div34,rv32im,qrcode-table-L,722306,630123,1.146,-,-,3704176,3205294,1.156,0
T2,div34,rv32im,qrcode-table-M,730274,637717,1.145,-,-,3704176,3205294,1.156,0
T2,div34,rv32im,qrcode-table-Q,959320,825487,1.162,-,-,3704176,3205294,1.156,0
T2,div34,rv32im,qrcode-table-H,1200144,1023199,1.173,-,-,3704176,3205294,1.156,0
T2,div34,rv32im,qrcode-bitwise-L,787187,695004,1.133,-,-,4086062,3587112,1.139,0
T2,div34,rv32im,qrcode-bitwise-M,839236,746679,1.124,-,-,4086062,3587112,1.139,0
T2,div34,rv32im,qrcode-bitwise-Q,1079847,946014,1.141,-,-,4086062,3587112,1.139,0
T2,div34,rv32im,qrcode-bitwise-H,1291021,1114076,1.159,-,-,4086062,3587112,1.139,0
T2,div66,rv32im,dhrystone,243083,243082,1.000,1170,DMIPS/MHz*1000,273689,270653,1.011,0
T2,div66,rv32im,duremark,921043,921145,1.000,21714,DureMark/MHz*1000,944504,938432,1.006,0
T2,div66,rv32im,qrcode-table-L,809058,630123,1.284,-,-,4173866,3205316,1.302,0
T2,div66,rv32im,qrcode-table-M,817378,637717,1.282,-,-,4173866,3205316,1.302,0
T2,div66,rv32im,qrcode-table-Q,1085272,825487,1.315,-,-,4173866,3205316,1.302,0
T2,div66,rv32im,qrcode-table-H,1366672,1023199,1.336,-,-,4173866,3205316,1.302,0
T2,div66,rv32im,qrcode-bitwise-L,873939,695004,1.257,-,-,4555662,3587112,1.270,0
T2,div66,rv32im,qrcode-bitwise-M,926340,746679,1.241,-,-,4555662,3587112,1.270,0
T2,div66,rv32im,qrcode-bitwise-Q,1205799,946014,1.275,-,-,4555662,3587112,1.270,0
T2,div66,rv32im,qrcode-bitwise-H,1457549,1114076,1.308,-,-,4555662,3587112,1.270,0
```
