# T1: full logs moved out of the HackMD note

Copied verbatim from my original per-task note; the merged HackMD note keeps only the summary lines.

## T1 1. Test logs / `make test`

```
[info] Total number of tests run: 60
[info] Suites: completed 14, aborted 0
[info] Tests: succeeded 60, failed 0, canceled 0, ignored 0, pending 0
[info] All tests passed.
```

## T1 1. Test logs / `make test-riscv-tests MUTANT=sra` (must fail)

```
[info]   + rv32ui: 37 of 40 passed
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
make: *** [test-riscv-tests] Error 1
```

## T1 1. Test logs / `make test-programs`

```
PASS add (exit 0,        1 lines, cycles=570 instret=570)
PASS lw (exit 0,        1 lines, cycles=355 instret=355)
PASS beq (exit 0,        1 lines, cycles=211 instret=211)
PASS fibonacci (exit 0,        6 lines, cycles=2554443 instret=2554443)
PASS quicksort (exit 0,        2 lines, cycles=31237 instret=31237)
PASS sb (exit 0,       11 lines, cycles=22097 instret=22097)
PASS strings (exit 0,        9 lines, cycles=33624 instret=33624)
PASS muldiv (exit 0,       31 lines, cycles=578296 instret=578296)
PASS jit (exit 42,        1 lines, cycles=932 instret=932)
PASS qrcode (exit 0,      132 lines, cycles=5569372 instret=5569372)
PASS dhrystone (exit 0,       17 lines, cycles=276699 instret=276699)
PASS duremark (exit 0,        7 lines, cycles=1940413 instret=1940413)
PASS quiz-arith (exit 0,        7 lines, cycles=7748039 instret=7748039)
PASS quiz-sine (exit 0,        5 lines, cycles=7300238 instret=7300238)
PASS quiz-nn (exit 0,        7 lines, cycles=6368099 instret=6368099)
PASS quiz-enc (exit 0,       11 lines, cycles=5904898 instret=5904898)
check-model (expected): PASS (16 programs, T1, rv32i)
```

## T1 1. Test logs / `make check-rv32emu`

```
PASS add (exit 0, a0 0,        1 lines, cycles=570 instret=570)
PASS lw (exit 0, a0 0,        1 lines, cycles=355 instret=355)
PASS beq (exit 0, a0 0,        1 lines, cycles=211 instret=211)
PASS fibonacci (exit 0, a0 0,        6 lines, cycles=2554443 instret=2554443)
PASS quicksort (exit 0, a0 0,        2 lines, cycles=31237 instret=31237)
PASS sb (exit 0, a0 0,       11 lines, cycles=22097 instret=22097)
PASS strings (exit 0, a0 0,        9 lines, cycles=33624 instret=33624)
PASS muldiv (exit 0, a0 0,       31 lines, cycles=578296 instret=578296)
PASS jit (exit 42, a0 42,        1 lines, cycles=932 instret=932)
PASS qrcode (exit 0, a0 0,      132 lines, cycles=5569372 instret=5569372)
PASS dhrystone (exit 0, a0 0,       17 lines, cycles=276699 instret=276699)
PASS duremark (exit 0, a0 0,        7 lines, cycles=1940413 instret=1940413)
PASS quiz-arith (exit 0, a0 0,        7 lines, cycles=7748039 instret=7748039)
PASS quiz-sine (exit 0, a0 0,        5 lines, cycles=7300238 instret=7300238)
PASS quiz-nn (exit 0, a0 0,        7 lines, cycles=6368099 instret=6368099)
PASS quiz-enc (exit 0, a0 0,       11 lines, cycles=5904898 instret=5904898)
check-model (rv32emu): PASS (16 programs, T1, rv32i)
```

## T1 1. Test logs / `make check-uart`

```
PASS uart (console on the UART): 62 bytes echoed in order, cycles=16734 instret=16734
PASS uart (console on PUTC): 62 bytes echoed in order, cycles=11791 instret=11791
check-model (uart): PASS
```

## T1 1. Test logs / `make cosim-programs`

```
  RUN      fibonacci (+retire-log)
  RUN      quicksort (+retire-log)
  RUN      sb (+retire-log)
  RUN      strings (+retire-log)
  RUN      jit (+retire-log)
  RUN      quiz-arith (+retire-log)
  RUN      quiz-sine (+retire-log)
  RUN      quiz-nn (+retire-log)
  RUN      quiz-enc (+retire-log)
[info] PASS fibonacci: 2554443 records in 2554443 cycles (0 without a record) agree with the golden model, exit 0
[info] PASS quicksort: 31237 records in 31237 cycles (0 without a record) agree with the golden model, exit 0
[info] PASS sb: 22097 records in 22097 cycles (0 without a record) agree with the golden model, exit 0
[info] PASS strings: 33624 records in 33624 cycles (0 without a record) agree with the golden model, exit 0
[info] PASS jit: 932 records in 932 cycles (0 without a record) agree with the golden model, exit 42
[info] PASS quiz-arith: 7748039 records in 7748039 cycles (0 without a record) agree with the golden model, exit 0
[info] PASS quiz-sine: 7300238 records in 7300238 cycles (0 without a record) agree with the golden model, exit 0
[info] PASS quiz-nn: 6368099 records in 6368099 cycles (0 without a record) agree with the golden model, exit 0
[info] PASS quiz-enc: 5904898 records in 5904898 cycles (0 without a record) agree with the golden model, exit 0
```

## T1 2. Benchmark report / 2. Benchmark report / `build/bench/t1.csv` from `make bench`:

```csv
task,variant,arch,benchmark,cycles,instret,cpi,score,score_unit,run_cycles,run_instret,run_cpi,exit
T1,single-cycle,rv32i,dhrystone,244583,244582,1.000,1163,DMIPS/MHz*1000,276699,276699,1.000,0
T1,single-cycle,rv32i,duremark,1909742,1909844,1.000,10472,DureMark/MHz*1000,1940413,1940413,1.000,0
T1,single-cycle,rv32i,qrcode-table-L,1071315,1071306,1.000,-,-,5569372,5569372,1.000,0
T1,single-cycle,rv32i,qrcode-table-M,1061134,1061125,1.000,-,-,5569372,5569372,1.000,0
T1,single-cycle,rv32i,qrcode-table-Q,1455952,1455943,1.000,-,-,5569372,5569372,1.000,0
T1,single-cycle,rv32i,qrcode-table-H,1881639,1881630,1.000,-,-,5569372,5569372,1.000,0
T1,single-cycle,rv32i,qrcode-bitwise-L,1136205,1136196,1.000,-,-,5951223,5951223,1.000,0
T1,single-cycle,rv32i,qrcode-bitwise-M,1170105,1170096,1.000,-,-,5951223,5951223,1.000,0
T1,single-cycle,rv32i,qrcode-bitwise-Q,1576484,1576475,1.000,-,-,5951223,5951223,1.000,0
T1,single-cycle,rv32i,qrcode-bitwise-H,1972512,1972503,1.000,-,-,5951223,5951223,1.000,0
```
