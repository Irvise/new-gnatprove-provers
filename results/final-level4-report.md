# Benchmark report: `final2-deep-l4`

Times are end-to-end `gnatprove` wall-clock seconds with one solver selected. `proved` counts solver-proved checks; flow/trivial checks are separate columns in the CSV. A speedup greater than 1 means the new version was faster.

Configuration: level=4, timeout=30s, step limit=100000, counterexamples=off, gnatprove `FSF 16.1.0 Why3 for gnatprove version 1.8.2+git /home/fernando/bin/gnatprove-x86_64-linux-16.1.0-1/libexec/spark/bin/alt-ergo: Alt-Ergo version 2.6.1 /home/fernando/bin/gnatprove-x86_64-linux-16.1.0-1/libexec/spark/bin/cvc5: This is cvc5 version 1.3.2 [git 86cecd8 on branch HEAD] /home/fernando/bin/gnatprove-x86_64-linux-16.1.0-1/libexec/spark/bin/z3: Z3 version 4.15.4 - 64 bit`.

## Old vs new

| benchmark | tool | old | new | old wall (s) | new wall (s) | speedup | old proved | new proved |
|---|---|---|---|---:|---:|---:|---:|---:|
| 01_linear_arith | cvc5 | 1.3.2 | 1.4.2 | 2.50 | 2.58 | 0.97x | 28 | 28 |
| 01_linear_arith | z3 | 4.15.4 | 5.4.1 | 2.15 | 2.32 | 0.92x | 31 | 31 |
| 02_nonlinear_arith | cvc5 | 1.3.2 | 1.4.2 | 2.50 | 2.54 | 0.98x | 30 | 30 |
| 02_nonlinear_arith | z3 | 4.15.4 | 5.4.1 | 4.64 | 2.48 | 1.87x | 30 | 30 |
| 03_bitvectors | cvc5 | 1.3.2 | 1.4.2 | 2.59 | 2.69 | 0.97x | 22 | 22 |
| 03_bitvectors | z3 | 4.15.4 | 5.4.1 | 2.28 | 2.37 | 0.96x | 22 | 22 |
| 04_arrays_ghost | cvc5 | 1.3.2 | 1.4.2 | 4.40 | 4.61 | 0.95x | 58 | 58 |
| 04_arrays_ghost | z3 | 4.15.4 | 5.4.1 | 3.68 | 3.69 | 1.00x | 58 | 58 |
| 05_records_variants | cvc5 | 1.3.2 | 1.4.2 | 3.33 | 3.46 | 0.96x | 49 | 49 |
| 05_records_variants | z3 | 4.15.4 | 5.4.1 | 2.73 | 2.83 | 0.97x | 49 | 49 |
| 06_floating_point | cvc5 | 1.3.2 | 1.4.2 | 2.42 | 2.52 | 0.96x | 19 | 19 |
| 06_floating_point | z3 | 4.15.4 | 5.4.1 | 2.43 | 2.49 | 0.98x | 19 | 19 |
| 07_quantifiers | cvc5 | 1.3.2 | 1.4.2 | 3.63 | 3.79 | 0.96x | 47 | 47 |
| 07_quantifiers | z3 | 4.15.4 | 5.4.1 | 3.30 | 3.33 | 0.99x | 47 | 47 |
| 08_data_structures | cvc5 | 1.3.2 | 1.4.2 | 2.67 | 2.75 | 0.97x | 29 | 29 |
| 08_data_structures | z3 | 4.15.4 | 5.4.1 | 2.53 | 2.59 | 0.98x | 29 | 29 |
| 09_fp_arithmetic | cvc5 | 1.3.2 | 1.4.2 | 4.05 | 4.19 | 0.97x | 35 | 35 |
| 09_fp_arithmetic | z3 | 4.15.4 | 5.4.1 | 5.23 | 5.84 | 0.90x | 35 | 35 |
| 10_fp_quantified | cvc5 | 1.3.2 | 1.4.2 | 4.31 | 4.18 | 1.03x | 35 | 35 |
| 10_fp_quantified | z3 | 4.15.4 | 5.4.1 | 9.17 | 7.31 | 1.25x | 35 | 35 |

## Aggregate

- **cvc5**: old 32.42s, new 33.30s, aggregate speedup **0.97x**, proved 352 -> 352 (delta +0).
- **z3**: old 38.12s, new 35.23s, aggregate speedup **1.08x**, proved 355 -> 355 (delta +0).

## Per-run detail

| benchmark | solver | role | proved | unproved | total | wall (s) | solver sum (s) | max steps |
|---|---|---|---:|---:|---:|---:|---:|---:|
| 01_linear_arith | cvc5-1.3.2 | old | 28 | 3 | 35 | 2.50 | 0.00 | 2 |
| 01_linear_arith | cvc5-1.4.2 | new | 28 | 3 | 35 | 2.58 | 0.00 | 2 |
| 01_linear_arith | z3-4.15.4 | old | 31 | 0 | 35 | 2.15 | 0.00 | 2 |
| 01_linear_arith | z3-4.16.0 | mid | 31 | 0 | 35 | 2.25 | 0.00 | 2 |
| 01_linear_arith | z3-5.4.1 | new | 31 | 0 | 35 | 2.32 | 0.00 | 2 |
| 02_nonlinear_arith | cvc5-1.3.2 | old | 30 | 0 | 38 | 2.50 | 0.00 | 1 |
| 02_nonlinear_arith | cvc5-1.4.2 | new | 30 | 0 | 38 | 2.54 | 0.00 | 1 |
| 02_nonlinear_arith | z3-4.15.4 | old | 30 | 0 | 38 | 4.64 | 1.40 | 1871 |
| 02_nonlinear_arith | z3-4.16.0 | mid | 30 | 0 | 38 | 4.60 | 1.40 | 1859 |
| 02_nonlinear_arith | z3-5.4.1 | new | 30 | 0 | 38 | 2.48 | 0.00 | 1 |
| 03_bitvectors | cvc5-1.3.2 | old | 22 | 0 | 33 | 2.59 | 0.10 | 109 |
| 03_bitvectors | cvc5-1.4.2 | new | 22 | 0 | 33 | 2.69 | 0.10 | 582 |
| 03_bitvectors | z3-4.15.4 | old | 22 | 0 | 33 | 2.28 | 0.10 | 328 |
| 03_bitvectors | z3-4.16.0 | mid | 22 | 0 | 33 | 2.31 | 0.10 | 328 |
| 03_bitvectors | z3-5.4.1 | new | 22 | 0 | 33 | 2.37 | 0.10 | 310 |
| 04_arrays_ghost | cvc5-1.3.2 | old | 58 | 0 | 64 | 4.40 | 0.00 | 2 |
| 04_arrays_ghost | cvc5-1.4.2 | new | 58 | 0 | 64 | 4.61 | 0.00 | 66 |
| 04_arrays_ghost | z3-4.15.4 | old | 58 | 0 | 64 | 3.68 | 0.00 | 2 |
| 04_arrays_ghost | z3-4.16.0 | mid | 58 | 0 | 64 | 3.61 | 0.00 | 2 |
| 04_arrays_ghost | z3-5.4.1 | new | 58 | 0 | 64 | 3.69 | 0.00 | 2 |
| 05_records_variants | cvc5-1.3.2 | old | 49 | 0 | 53 | 3.33 | 0.10 | 173 |
| 05_records_variants | cvc5-1.4.2 | new | 49 | 0 | 53 | 3.46 | 0.10 | 794 |
| 05_records_variants | z3-4.15.4 | old | 49 | 0 | 53 | 2.73 | 0.00 | 1 |
| 05_records_variants | z3-4.16.0 | mid | 49 | 0 | 53 | 2.86 | 0.00 | 1 |
| 05_records_variants | z3-5.4.1 | new | 49 | 0 | 53 | 2.83 | 0.00 | 1 |
| 06_floating_point | cvc5-1.3.2 | old | 19 | 0 | 24 | 2.42 | 0.10 | 888 |
| 06_floating_point | cvc5-1.4.2 | new | 19 | 0 | 24 | 2.52 | 0.20 | 2159 |
| 06_floating_point | z3-4.15.4 | old | 19 | 0 | 24 | 2.43 | 0.30 | 400 |
| 06_floating_point | z3-4.16.0 | mid | 19 | 0 | 24 | 2.87 | 0.70 | 5090 |
| 06_floating_point | z3-5.4.1 | new | 19 | 0 | 24 | 2.49 | 0.30 | 619 |
| 07_quantifiers | cvc5-1.3.2 | old | 47 | 0 | 55 | 3.63 | 0.00 | 1 |
| 07_quantifiers | cvc5-1.4.2 | new | 47 | 0 | 55 | 3.79 | 0.00 | 22 |
| 07_quantifiers | z3-4.15.4 | old | 47 | 0 | 55 | 3.30 | 0.00 | 1 |
| 07_quantifiers | z3-4.16.0 | mid | 47 | 0 | 55 | 3.24 | 0.00 | 1 |
| 07_quantifiers | z3-5.4.1 | new | 47 | 0 | 55 | 3.33 | 0.00 | 1 |
| 08_data_structures | cvc5-1.3.2 | old | 29 | 0 | 37 | 2.67 | 0.00 | 1 |
| 08_data_structures | cvc5-1.4.2 | new | 29 | 0 | 37 | 2.75 | 0.00 | 1 |
| 08_data_structures | z3-4.15.4 | old | 29 | 0 | 37 | 2.53 | 0.00 | 1 |
| 08_data_structures | z3-4.16.0 | mid | 29 | 0 | 37 | 2.54 | 0.00 | 1 |
| 08_data_structures | z3-5.4.1 | new | 29 | 0 | 37 | 2.59 | 0.00 | 1 |
| 09_fp_arithmetic | cvc5-1.3.2 | old | 35 | 0 | 42 | 4.05 | 0.70 | 4065 |
| 09_fp_arithmetic | cvc5-1.4.2 | new | 35 | 0 | 42 | 4.19 | 0.90 | 8478 |
| 09_fp_arithmetic | z3-4.15.4 | old | 35 | 0 | 42 | 5.23 | 1.60 | 1353 |
| 09_fp_arithmetic | z3-4.16.0 | mid | 35 | 0 | 42 | 5.35 | 1.70 | 1355 |
| 09_fp_arithmetic | z3-5.4.1 | new | 35 | 0 | 42 | 5.84 | 2.20 | 6751 |
| 10_fp_quantified | cvc5-1.3.2 | old | 35 | 0 | 39 | 4.31 | 1.00 | 4627 |
| 10_fp_quantified | cvc5-1.4.2 | new | 35 | 0 | 39 | 4.18 | 0.90 | 7924 |
| 10_fp_quantified | z3-4.15.4 | old | 35 | 0 | 39 | 9.17 | 5.70 | 19598 |
| 10_fp_quantified | z3-4.16.0 | mid | 35 | 0 | 39 | 7.88 | 3.80 | 16002 |
| 10_fp_quantified | z3-5.4.1 | new | 35 | 0 | 39 | 7.31 | 3.60 | 17654 |
