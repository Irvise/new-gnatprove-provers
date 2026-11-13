# Benchmark report: `final2-fast-l1`

Times are end-to-end `gnatprove` wall-clock seconds with one solver selected. `proved` counts solver-proved checks; flow/trivial checks are separate columns in the CSV. A speedup greater than 1 means the new version was faster.

Configuration: level=1, timeout=10s, step limit=20000, counterexamples=off, gnatprove `FSF 16.1.0 Why3 for gnatprove version 1.8.2+git /home/fernando/bin/gnatprove-x86_64-linux-16.1.0-1/libexec/spark/bin/alt-ergo: Alt-Ergo version 2.6.1 /home/fernando/bin/gnatprove-x86_64-linux-16.1.0-1/libexec/spark/bin/cvc5: This is cvc5 version 1.3.2 [git 86cecd8 on branch HEAD] /home/fernando/bin/gnatprove-x86_64-linux-16.1.0-1/libexec/spark/bin/z3: Z3 version 4.15.4 - 64 bit`.

## Old vs new

| benchmark | tool | old | new | old wall (s) | new wall (s) | speedup | old proved | new proved |
|---|---|---|---|---:|---:|---:|---:|---:|
| 01_linear_arith | cvc5 | 1.3.2 | 1.4.2 | 2.79 | 2.84 | 0.98x | 28 | 28 |
| 01_linear_arith | z3 | 4.15.4 | 5.4.1 | 2.53 | 2.59 | 0.98x | 31 | 31 |
| 02_nonlinear_arith | cvc5 | 1.3.2 | 1.4.2 | 2.73 | 2.71 | 1.01x | 30 | 30 |
| 02_nonlinear_arith | z3 | 4.15.4 | 5.4.1 | 5.41 | 2.77 | 1.95x | 30 | 30 |
| 03_bitvectors | cvc5 | 1.3.2 | 1.4.2 | 2.61 | 2.67 | 0.98x | 22 | 22 |
| 03_bitvectors | z3 | 4.15.4 | 5.4.1 | 2.25 | 2.28 | 0.99x | 22 | 22 |
| 04_arrays_ghost | cvc5 | 1.3.2 | 1.4.2 | 4.57 | 5.02 | 0.91x | 58 | 58 |
| 04_arrays_ghost | z3 | 4.15.4 | 5.4.1 | 3.64 | 3.46 | 1.05x | 58 | 58 |
| 05_records_variants | cvc5 | 1.3.2 | 1.4.2 | 3.74 | 3.83 | 0.98x | 49 | 49 |
| 05_records_variants | z3 | 4.15.4 | 5.4.1 | 3.20 | 3.27 | 0.98x | 49 | 49 |
| 06_floating_point | cvc5 | 1.3.2 | 1.4.2 | 2.72 | 2.79 | 0.97x | 19 | 19 |
| 06_floating_point | z3 | 4.15.4 | 5.4.1 | 2.75 | 2.79 | 0.98x | 19 | 19 |
| 07_quantifiers | cvc5 | 1.3.2 | 1.4.2 | 4.00 | 4.30 | 0.93x | 47 | 47 |
| 07_quantifiers | z3 | 4.15.4 | 5.4.1 | 3.71 | 3.89 | 0.95x | 47 | 47 |
| 08_data_structures | cvc5 | 1.3.2 | 1.4.2 | 2.96 | 3.05 | 0.97x | 29 | 29 |
| 08_data_structures | z3 | 4.15.4 | 5.4.1 | 2.83 | 2.86 | 0.99x | 29 | 29 |
| 09_fp_arithmetic | cvc5 | 1.3.2 | 1.4.2 | 4.44 | 4.22 | 1.05x | 35 | 35 |
| 09_fp_arithmetic | z3 | 4.15.4 | 5.4.1 | 5.76 | 6.36 | 0.91x | 35 | 35 |
| 10_fp_quantified | cvc5 | 1.3.2 | 1.4.2 | 4.41 | 4.23 | 1.04x | 35 | 35 |
| 10_fp_quantified | z3 | 4.15.4 | 5.4.1 | 9.14 | 7.06 | 1.30x | 35 | 35 |

## Aggregate

- **cvc5**: old 34.95s, new 35.65s, aggregate speedup **0.98x**, proved 352 -> 352 (delta +0).
- **z3**: old 41.21s, new 37.34s, aggregate speedup **1.10x**, proved 355 -> 355 (delta +0).

## Per-run detail

| benchmark | solver | role | proved | unproved | total | wall (s) | solver sum (s) | max steps |
|---|---|---|---:|---:|---:|---:|---:|---:|
| 01_linear_arith | cvc5-1.3.2 | old | 28 | 3 | 35 | 2.79 | 0.00 | 2 |
| 01_linear_arith | cvc5-1.4.2 | new | 28 | 3 | 35 | 2.84 | 0.00 | 2 |
| 01_linear_arith | z3-4.15.4 | old | 31 | 0 | 35 | 2.53 | 0.00 | 2 |
| 01_linear_arith | z3-4.16.0 | mid | 31 | 0 | 35 | 2.53 | 0.00 | 2 |
| 01_linear_arith | z3-5.4.1 | new | 31 | 0 | 35 | 2.59 | 0.00 | 2 |
| 02_nonlinear_arith | cvc5-1.3.2 | old | 30 | 0 | 38 | 2.73 | 0.00 | 1 |
| 02_nonlinear_arith | cvc5-1.4.2 | new | 30 | 0 | 38 | 2.71 | 0.00 | 1 |
| 02_nonlinear_arith | z3-4.15.4 | old | 30 | 0 | 38 | 5.41 | 1.40 | 1871 |
| 02_nonlinear_arith | z3-4.16.0 | mid | 30 | 0 | 38 | 5.21 | 1.40 | 1859 |
| 02_nonlinear_arith | z3-5.4.1 | new | 30 | 0 | 38 | 2.77 | 0.00 | 1 |
| 03_bitvectors | cvc5-1.3.2 | old | 22 | 0 | 33 | 2.61 | 0.10 | 109 |
| 03_bitvectors | cvc5-1.4.2 | new | 22 | 0 | 33 | 2.67 | 0.20 | 582 |
| 03_bitvectors | z3-4.15.4 | old | 22 | 0 | 33 | 2.25 | 0.10 | 328 |
| 03_bitvectors | z3-4.16.0 | mid | 22 | 0 | 33 | 2.29 | 0.10 | 328 |
| 03_bitvectors | z3-5.4.1 | new | 22 | 0 | 33 | 2.28 | 0.10 | 310 |
| 04_arrays_ghost | cvc5-1.3.2 | old | 58 | 0 | 64 | 4.57 | 0.00 | 2 |
| 04_arrays_ghost | cvc5-1.4.2 | new | 58 | 0 | 64 | 5.02 | 0.00 | 66 |
| 04_arrays_ghost | z3-4.15.4 | old | 58 | 0 | 64 | 3.64 | 0.00 | 2 |
| 04_arrays_ghost | z3-4.16.0 | mid | 58 | 0 | 64 | 3.69 | 0.00 | 2 |
| 04_arrays_ghost | z3-5.4.1 | new | 58 | 0 | 64 | 3.46 | 0.00 | 2 |
| 05_records_variants | cvc5-1.3.2 | old | 49 | 0 | 53 | 3.74 | 0.20 | 173 |
| 05_records_variants | cvc5-1.4.2 | new | 49 | 0 | 53 | 3.83 | 0.20 | 794 |
| 05_records_variants | z3-4.15.4 | old | 49 | 0 | 53 | 3.20 | 0.00 | 1 |
| 05_records_variants | z3-4.16.0 | mid | 49 | 0 | 53 | 3.24 | 0.00 | 1 |
| 05_records_variants | z3-5.4.1 | new | 49 | 0 | 53 | 3.27 | 0.00 | 1 |
| 06_floating_point | cvc5-1.3.2 | old | 19 | 0 | 24 | 2.72 | 0.20 | 888 |
| 06_floating_point | cvc5-1.4.2 | new | 19 | 0 | 24 | 2.79 | 0.20 | 2159 |
| 06_floating_point | z3-4.15.4 | old | 19 | 0 | 24 | 2.75 | 0.30 | 400 |
| 06_floating_point | z3-4.16.0 | mid | 19 | 0 | 24 | 3.17 | 0.70 | 5090 |
| 06_floating_point | z3-5.4.1 | new | 19 | 0 | 24 | 2.79 | 0.30 | 619 |
| 07_quantifiers | cvc5-1.3.2 | old | 47 | 0 | 55 | 4.00 | 0.00 | 1 |
| 07_quantifiers | cvc5-1.4.2 | new | 47 | 0 | 55 | 4.30 | 0.00 | 22 |
| 07_quantifiers | z3-4.15.4 | old | 47 | 0 | 55 | 3.71 | 0.00 | 1 |
| 07_quantifiers | z3-4.16.0 | mid | 47 | 0 | 55 | 3.81 | 0.00 | 1 |
| 07_quantifiers | z3-5.4.1 | new | 47 | 0 | 55 | 3.89 | 0.00 | 1 |
| 08_data_structures | cvc5-1.3.2 | old | 29 | 0 | 37 | 2.96 | 0.00 | 1 |
| 08_data_structures | cvc5-1.4.2 | new | 29 | 0 | 37 | 3.05 | 0.00 | 1 |
| 08_data_structures | z3-4.15.4 | old | 29 | 0 | 37 | 2.83 | 0.00 | 1 |
| 08_data_structures | z3-4.16.0 | mid | 29 | 0 | 37 | 2.81 | 0.00 | 1 |
| 08_data_structures | z3-5.4.1 | new | 29 | 0 | 37 | 2.86 | 0.00 | 1 |
| 09_fp_arithmetic | cvc5-1.3.2 | old | 35 | 0 | 42 | 4.44 | 0.70 | 4065 |
| 09_fp_arithmetic | cvc5-1.4.2 | new | 35 | 0 | 42 | 4.22 | 0.90 | 8478 |
| 09_fp_arithmetic | z3-4.15.4 | old | 35 | 0 | 42 | 5.76 | 1.90 | 1353 |
| 09_fp_arithmetic | z3-4.16.0 | mid | 35 | 0 | 42 | 5.87 | 2.00 | 1355 |
| 09_fp_arithmetic | z3-5.4.1 | new | 35 | 0 | 42 | 6.36 | 2.60 | 6751 |
| 10_fp_quantified | cvc5-1.3.2 | old | 35 | 0 | 39 | 4.41 | 1.00 | 4627 |
| 10_fp_quantified | cvc5-1.4.2 | new | 35 | 0 | 39 | 4.23 | 1.00 | 7924 |
| 10_fp_quantified | z3-4.15.4 | old | 35 | 0 | 39 | 9.14 | 5.80 | 19598 |
| 10_fp_quantified | z3-4.16.0 | mid | 35 | 0 | 39 | 7.71 | 3.90 | 16002 |
| 10_fp_quantified | z3-5.4.1 | new | 35 | 0 | 39 | 7.06 | 3.70 | 17654 |
