# Benchmark report: `20261113T125900Z-fast-l1`

Times are end-to-end `gnatprove` wall-clock seconds with one solver selected. `proved` counts solver-proved checks; flow/trivial checks are separate columns in the CSV. A speedup greater than 1 means the new version was faster.

Configuration: level=1, timeout=10s, step limit=20000, counterexamples=off, gnatprove `FSF 16.1.0 Why3 for gnatprove version 1.8.2+git /home/fernando/bin/gnatprove-x86_64-linux-16.1.0-1/libexec/spark/bin/alt-ergo: Alt-Ergo version 2.6.1 /home/fernando/bin/gnatprove-x86_64-linux-16.1.0-1/libexec/spark/bin/cvc5: This is cvc5 version 1.3.2 [git 86cecd8 on branch HEAD] /home/fernando/bin/gnatprove-x86_64-linux-16.1.0-1/libexec/spark/bin/z3: Z3 version 4.15.4 - 64 bit`.

## Old vs new

| benchmark | tool | old | new | old wall (s) | new wall (s) | speedup | old proved | new proved |
|---|---|---|---|---:|---:|---:|---:|---:|
| 01_linear_arith | cvc5 | 1.3.2 | 1.4.2 | 3.97 | 4.11 | 0.97x | 28 | 28 |
| 01_linear_arith | z3 | 4.15.4 | 5.4.1 | 3.56 | 3.46 | 1.03x | 31 | 31 |
| 02_nonlinear_arith | cvc5 | 1.3.2 | 1.4.2 | 3.02 | 3.87 | 0.78x | 30 | 30 |
| 02_nonlinear_arith | z3 | 4.15.4 | 5.4.1 | 7.27 | 3.22 | 2.26x | 30 | 30 |
| 03_bitvectors | cvc5 | 1.3.2 | 1.4.2 | 3.15 | 3.21 | 0.98x | 22 | 22 |
| 03_bitvectors | z3 | 4.15.4 | 5.4.1 | 3.39 | 3.29 | 1.03x | 22 | 22 |
| 04_arrays_ghost | cvc5 | 1.3.2 | 1.4.2 | 5.22 | 5.69 | 0.92x | 58 | 58 |
| 04_arrays_ghost | z3 | 4.15.4 | 5.4.1 | 4.53 | 4.95 | 0.92x | 58 | 58 |
| 05_records_variants | cvc5 | 1.3.2 | 1.4.2 | 4.27 | 4.32 | 0.99x | 49 | 49 |
| 05_records_variants | z3 | 4.15.4 | 5.4.1 | 3.82 | 3.80 | 1.01x | 49 | 49 |
| 06_floating_point | cvc5 | 1.3.2 | 1.4.2 | 3.11 | 2.93 | 1.06x | 19 | 19 |
| 06_floating_point | z3 | 4.15.4 | 5.4.1 | 3.07 | 3.58 | 0.86x | 19 | 19 |
| 07_quantifiers | cvc5 | 1.3.2 | 1.4.2 | 3.67 | 3.75 | 0.98x | 47 | 47 |
| 07_quantifiers | z3 | 4.15.4 | 5.4.1 | 3.80 | 3.25 | 1.17x | 47 | 47 |
| 08_data_structures | cvc5 | 1.3.2 | 1.4.2 | 2.71 | 2.73 | 0.99x | 29 | 29 |
| 08_data_structures | z3 | 4.15.4 | 5.4.1 | 2.37 | 2.39 | 0.99x | 29 | 29 |
| 09_fp_arithmetic | cvc5 | 1.3.2 | 1.4.2 | 8.07 | 8.04 | 1.00x | 72 | 72 |
| 09_fp_arithmetic | z3 | 4.15.4 | 5.4.1 | 10.14 | 16.50 | 0.61x | 72 | 71 |
| 10_fp_quantified | cvc5 | 1.3.2 | 1.4.2 | 6.99 | 6.64 | 1.05x | 49 | 49 |
| 10_fp_quantified | z3 | 4.15.4 | 5.4.1 | 13.87 | 11.60 | 1.20x | 49 | 49 |

## Aggregate

- **cvc5**: old 44.18s, new 45.30s, aggregate speedup **0.98x**, proved 403 -> 403 (delta +0).
- **z3**: old 55.83s, new 56.03s, aggregate speedup **1.00x**, proved 406 -> 405 (delta -1).

## Per-run detail

| benchmark | solver | role | proved | unproved | total | wall (s) | solver sum (s) | max steps |
|---|---|---|---:|---:|---:|---:|---:|---:|
| 01_linear_arith | cvc5-1.3.2 | old | 28 | 3 | 35 | 3.97 | 0.00 | 2 |
| 01_linear_arith | cvc5-1.4.2 | new | 28 | 3 | 35 | 4.11 | 0.00 | 2 |
| 01_linear_arith | z3-4.15.4 | old | 31 | 0 | 35 | 3.56 | 0.00 | 2 |
| 01_linear_arith | z3-4.16.0 | mid | 31 | 0 | 35 | 3.46 | 0.00 | 2 |
| 01_linear_arith | z3-5.4.1 | new | 31 | 0 | 35 | 3.46 | 0.00 | 2 |
| 02_nonlinear_arith | cvc5-1.3.2 | old | 30 | 0 | 38 | 3.02 | 0.00 | 1 |
| 02_nonlinear_arith | cvc5-1.4.2 | new | 30 | 0 | 38 | 3.87 | 0.00 | 1 |
| 02_nonlinear_arith | z3-4.15.4 | old | 30 | 0 | 38 | 7.27 | 1.90 | 1871 |
| 02_nonlinear_arith | z3-4.16.0 | mid | 30 | 0 | 38 | 5.93 | 1.50 | 1859 |
| 02_nonlinear_arith | z3-5.4.1 | new | 30 | 0 | 38 | 3.22 | 0.00 | 1 |
| 03_bitvectors | cvc5-1.3.2 | old | 22 | 0 | 33 | 3.15 | 0.40 | 109 |
| 03_bitvectors | cvc5-1.4.2 | new | 22 | 0 | 33 | 3.21 | 0.40 | 582 |
| 03_bitvectors | z3-4.15.4 | old | 22 | 0 | 33 | 3.39 | 0.10 | 328 |
| 03_bitvectors | z3-4.16.0 | mid | 22 | 0 | 33 | 3.30 | 0.10 | 328 |
| 03_bitvectors | z3-5.4.1 | new | 22 | 0 | 33 | 3.29 | 0.10 | 310 |
| 04_arrays_ghost | cvc5-1.3.2 | old | 58 | 0 | 64 | 5.22 | 0.00 | 2 |
| 04_arrays_ghost | cvc5-1.4.2 | new | 58 | 0 | 64 | 5.69 | 0.00 | 66 |
| 04_arrays_ghost | z3-4.15.4 | old | 58 | 0 | 64 | 4.53 | 0.00 | 2 |
| 04_arrays_ghost | z3-4.16.0 | mid | 58 | 0 | 64 | 4.59 | 0.00 | 2 |
| 04_arrays_ghost | z3-5.4.1 | new | 58 | 0 | 64 | 4.95 | 0.00 | 2 |
| 05_records_variants | cvc5-1.3.2 | old | 49 | 0 | 53 | 4.27 | 0.20 | 173 |
| 05_records_variants | cvc5-1.4.2 | new | 49 | 0 | 53 | 4.32 | 0.40 | 794 |
| 05_records_variants | z3-4.15.4 | old | 49 | 0 | 53 | 3.82 | 0.00 | 1 |
| 05_records_variants | z3-4.16.0 | mid | 49 | 0 | 53 | 3.86 | 0.00 | 1 |
| 05_records_variants | z3-5.4.1 | new | 49 | 0 | 53 | 3.80 | 0.00 | 1 |
| 06_floating_point | cvc5-1.3.2 | old | 19 | 0 | 24 | 3.11 | 0.20 | 888 |
| 06_floating_point | cvc5-1.4.2 | new | 19 | 0 | 24 | 2.93 | 0.20 | 2159 |
| 06_floating_point | z3-4.15.4 | old | 19 | 0 | 24 | 3.07 | 0.30 | 400 |
| 06_floating_point | z3-4.16.0 | mid | 19 | 0 | 24 | 3.42 | 0.80 | 5090 |
| 06_floating_point | z3-5.4.1 | new | 19 | 0 | 24 | 3.58 | 0.30 | 619 |
| 07_quantifiers | cvc5-1.3.2 | old | 47 | 0 | 55 | 3.67 | 0.00 | 1 |
| 07_quantifiers | cvc5-1.4.2 | new | 47 | 0 | 55 | 3.75 | 0.00 | 22 |
| 07_quantifiers | z3-4.15.4 | old | 47 | 0 | 55 | 3.80 | 0.00 | 1 |
| 07_quantifiers | z3-4.16.0 | mid | 47 | 0 | 55 | 3.87 | 0.00 | 1 |
| 07_quantifiers | z3-5.4.1 | new | 47 | 0 | 55 | 3.25 | 0.00 | 1 |
| 08_data_structures | cvc5-1.3.2 | old | 29 | 0 | 37 | 2.71 | 0.00 | 1 |
| 08_data_structures | cvc5-1.4.2 | new | 29 | 0 | 37 | 2.73 | 0.00 | 1 |
| 08_data_structures | z3-4.15.4 | old | 29 | 0 | 37 | 2.37 | 0.00 | 1 |
| 08_data_structures | z3-4.16.0 | mid | 29 | 0 | 37 | 2.33 | 0.00 | 1 |
| 08_data_structures | z3-5.4.1 | new | 29 | 0 | 37 | 2.39 | 0.00 | 1 |
| 09_fp_arithmetic | cvc5-1.3.2 | old | 72 | 0 | 82 | 8.07 | 2.60 | 5071 |
| 09_fp_arithmetic | cvc5-1.4.2 | new | 72 | 0 | 82 | 8.04 | 2.70 | 10196 |
| 09_fp_arithmetic | z3-4.15.4 | old | 72 | 0 | 82 | 10.14 | 5.00 | 10463 |
| 09_fp_arithmetic | z3-4.16.0 | mid | 72 | 0 | 82 | 10.53 | 5.30 | 13439 |
| 09_fp_arithmetic | z3-5.4.1 | new | 71 | 1 | 82 | 16.50 | 7.10 | 11196 |
| 10_fp_quantified | cvc5-1.3.2 | old | 49 | 0 | 54 | 6.99 | 2.00 | 4627 |
| 10_fp_quantified | cvc5-1.4.2 | new | 49 | 0 | 54 | 6.64 | 1.70 | 7924 |
| 10_fp_quantified | z3-4.15.4 | old | 49 | 0 | 54 | 13.87 | 8.60 | 19598 |
| 10_fp_quantified | z3-4.16.0 | mid | 49 | 0 | 54 | 12.19 | 6.40 | 16002 |
| 10_fp_quantified | z3-5.4.1 | new | 49 | 0 | 54 | 11.60 | 6.50 | 17654 |
