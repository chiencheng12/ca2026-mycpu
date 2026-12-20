# T4 measurements (raw numbers only)

The predictions are in `notes/t4-q1.md`, `notes/t4-q2.md` and `notes/t4-q3.md`, unchanged.
Commit 0abad0a, `4-pipeline`, rv32im_zicsr.

## Q1: Dhrystone with I_WAIT=1 D_WAIT=4

`make bench-one I_WAIT=1 D_WAIT=4 VARIANT=<variant> BENCH_OUT=../build/q1-<variant>.csv`

| variant | cycles | instret | CPI  | hpm2   | hpm4    | hpm5   | hpm6   | hpm7    |
|---------|-------:|--------:|-----:|-------:|--------:|-------:|-------:|--------:|
| Stall   | 877554 | 243020  | 3.611 | 43509 | 118000  | 87018  | 43509  | 386012  |
| Forward | 771054 | 243020  | 3.173 | 43509 | 11500   | 87018  | 43509  | 386012  |

## Q2: aluload (add a1,t1,t1; lw s0,0(a1)), 1000 iterations

`make sim VARIANT=<variant> ELF=../build/sw/mycpu/rv32im_zicsr/aluload.elf SIM_ARGS=+retire-log=<file>`

| variant     | cycles | instret | idle lines between add and lw |
|-------------|-------:|--------:|------------------------------:|
| Stall       | 10357  | 4166    | idle 2                        |
| Forward     | 6287   | 4166    | none                          |
| EarlyBranch | 6254   | 4166    | none                          |

## Q3: csrloop (csrr t0,minstret; addi t1,t1,-1; bnez t1,1b), 1000 iterations

`make sim VARIANT=<variant> ELF=../build/sw/mycpu/rv32im_zicsr/csrloop.elf SIM_ARGS=+retire-log=<file>`

| variant     | cycles | instret | CPI whole run |
|-------------|-------:|--------:|--------------:|
| Stall       | 9356   | 3164    | 2.957         |
| Forward     | 7289   | 3164    | 2.304         |
| EarlyBranch | 8255   | 3164    | 2.609         |
