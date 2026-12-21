# T5 measurements (raw numbers only)

All rows: rv32im_zicsr, hpm region of `make bench`.

## Q1: qrcode-table-L (T4: 4-pipeline make bench, T5: 5-soc make bench)

| task | variant | hpm_cycles | hpm1 | hpm2 | hpm4 | hpm5 | hpm6 | hpm7 | hpm8 |
|------|---------|-----------:|-----:|-----:|-----:|-----:|-----:|-----:|-----:|
| T4 | Forward | 932500 | 92174 | 83410 | 43334 | 166820 | 0 | 0 | 34 |
| T5 | Forward | 1145992 | 92174 | 83410 | 43334 | 166820 | 83410 | 130082 | 34 |
| T4 | Stall | 1279574 | 92174 | 83410 | 390408 | 166820 | 0 | 0 | 34 |
| T5 | Stall | 1489082 | 92174 | 83410 | 386424 | 166820 | 83410 | 130082 | 34 |

## Q2: qrcode-table-M, Forward, RAM_WAIT=4

Command: `make bench-one RAM_WAIT=4 BENCH_OUT=../build/q2.csv` (in 5-soc)

| RAM_WAIT | hpm_cycles | hpm_instret | CPI | hpm1 | hpm4 | hpm5 | hpm6 | hpm7 | hpm8 |
|---------:|-----------:|------------:|----:|-----:|-----:|-----:|-----:|-----:|-----:|
| 0 | 1158528 | 637732 | 1.817 | 92548 | 43225 | 167540 | 83770 | 133679 | 34 |
| 4 | 3687634 | 637732 | 5.782 | 92548 | 43225 | 167540 | 2078194 | 668395 | 0 |

Waveform: `make sim RAM_WAIT=4 ELF=../build/sw/mycpu/rv32im_zicsr/qrcode.elf MAX_CYCLES=3800080 SIM_ARGS="+trace=q2.fst +trace-start=3800000"`, stamp `pred=T5.Q2@fb5c362b96`.

- fetch 0x80002b5c: AR handshake cycle 3800014, R valid cycle 3800019
- load 0x803fffb0: AR handshake cycle 3800047, R valid cycle 3800052
