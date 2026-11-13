# Benchmark report: `final-fast-l1`

Times are end-to-end `gnatprove` wall-clock seconds with one solver selected. `proved` counts solver-proved checks; flow/trivial checks are separate columns in the CSV. A speedup greater than 1 means the new version was faster.

Configuration: level=1, timeout=10s, step limit=20000, counterexamples=off, gnatprove `FSF 16.1.0 Why3 for gnatprove version 1.8.2+git /home/fernando/bin/gnatprove-x86_64-linux-16.1.0-1/libexec/spark/bin/alt-ergo: Alt-Ergo version 2.6.1 /home/fernando/bin/gnatprove-x86_64-linux-16.1.0-1/libexec/spark/bin/cvc5: This is cvc5 version 1.3.2 [git 86cecd8 on branch HEAD] /home/fernando/bin/gnatprove-x86_64-linux-16.1.0-1/libexec/spark/bin/z3: Z3 version 4.15.4 - 64 bit`.

## Old vs new

| benchmark | tool | old | new | old wall (s) | new wall (s) | speedup | old proved | new proved |
|---|---|---|---|---:|---:|---:|---:|---:|
| 01_linear_arith | cvc5 | 1.3.2 | 1.4.2 | 2.90 | 2.99 | 0.97x | 28 | 28 |
| 01_linear_arith | z3 | 4.15.4 | 5.4.1 | 2.74 | 2.68 | 1.02x | 31 | 31 |
| 02_nonlinear_arith | cvc5 | 1.3.2 | 1.4.2 | 2.83 | 2.88 | 0.98x | 30 | 30 |
| 02_nonlinear_arith | z3 | 4.15.4 | 5.4.1 | 5.67 | 3.17 | 1.79x | 30 | 30 |
| 03_bitvectors | cvc5 | 1.3.2 | 1.4.2 | 3.04 | 3.06 | 0.99x | 22 | 22 |
| 03_bitvectors | z3 | 4.15.4 | 5.4.1 | 2.72 | 2.79 | 0.98x | 22 | 22 |
| 04_arrays_ghost | cvc5 | 1.3.2 | 1.4.2 | 5.16 | 6.92 | 0.75x | 58 | 58 |
| 04_arrays_ghost | z3 | 4.15.4 | 5.4.1 | 4.33 | 4.31 | 1.00x | 58 | 58 |
| 05_records_variants | cvc5 | 1.3.2 | 1.4.2 | 3.85 | 4.04 | 0.95x | 49 | 49 |
| 05_records_variants | z3 | 4.15.4 | 5.4.1 | 3.48 | 3.52 | 0.99x | 49 | 49 |
| 06_floating_point | cvc5 | 1.3.2 | 1.4.2 | 2.87 | 3.05 | 0.94x | 19 | 19 |
| 06_floating_point | z3 | 4.15.4 | 5.4.1 | 2.96 | 3.23 | 0.92x | 19 | 19 |
| 07_quantifiers | cvc5 | 1.3.2 | 1.4.2 | 4.26 | 4.48 | 0.95x | 47 | 47 |
| 07_quantifiers | z3 | 4.15.4 | 5.4.1 | 3.96 | 4.15 | 0.96x | 47 | 47 |
| 08_data_structures | cvc5 | 1.3.2 | 1.4.2 | 3.09 | 3.23 | 0.96x | 29 | 29 |
| 08_data_structures | z3 | 4.15.4 | 5.4.1 | 3.33 | 3.07 | 1.08x | 29 | 29 |
| 09_fp_arithmetic | cvc5 | 1.3.2 | 1.4.2 | 6.35 | 5.93 | 1.07x | 54 | 54 |
| 09_fp_arithmetic | z3 | 4.15.4 | 5.4.1 | 10.33 | 13.62 | 0.76x | 54 | 53 |
| 10_fp_quantified | cvc5 | 1.3.2 | 1.4.2 | 5.27 | 4.94 | 1.07x | 35 | 35 |
| 10_fp_quantified | z3 | 4.15.4 | 5.4.1 | 10.70 | 9.06 | 1.18x | 35 | 35 |

## Aggregate

- **cvc5**: old 39.60s, new 41.52s, aggregate speedup **0.95x**, proved 371 -> 371 (delta +0).
- **z3**: old 50.23s, new 49.61s, aggregate speedup **1.01x**, proved 374 -> 373 (delta -1).

## Per-run detail

| benchmark | solver | role | proved | unproved | total | wall (s) | solver sum (s) | max steps |
|---|---|---|---:|---:|---:|---:|---:|---:|
| 01_linear_arith | cvc5-1.3.2 | old | 28 | 3 | 35 | 2.90 | 0.00 | 2 |
| 01_linear_arith | cvc5-1.4.2 | new | 28 | 3 | 35 | 2.99 | 0.00 | 2 |
| 01_linear_arith | z3-4.15.4 | old | 31 | 0 | 35 | 2.74 | 0.00 | 2 |
| 01_linear_arith | z3-4.16.0 | mid | 31 | 0 | 35 | 2.75 | 0.00 | 2 |
| 01_linear_arith | z3-5.4.1 | new | 31 | 0 | 35 | 2.68 | 0.00 | 2 |
| 02_nonlinear_arith | cvc5-1.3.2 | old | 30 | 0 | 38 | 2.83 | 0.00 | 1 |
| 02_nonlinear_arith | cvc5-1.4.2 | new | 30 | 0 | 38 | 2.88 | 0.00 | 1 |
| 02_nonlinear_arith | z3-4.15.4 | old | 30 | 0 | 38 | 5.67 | 1.40 | 1871 |
| 02_nonlinear_arith | z3-4.16.0 | mid | 30 | 0 | 38 | 5.85 | 1.50 | 1859 |
| 02_nonlinear_arith | z3-5.4.1 | new | 30 | 0 | 38 | 3.17 | 0.00 | 1 |
| 03_bitvectors | cvc5-1.3.2 | old | 22 | 0 | 33 | 3.04 | 0.30 | 109 |
| 03_bitvectors | cvc5-1.4.2 | new | 22 | 0 | 33 | 3.06 | 0.40 | 582 |
| 03_bitvectors | z3-4.15.4 | old | 22 | 0 | 33 | 2.72 | 0.10 | 328 |
| 03_bitvectors | z3-4.16.0 | mid | 22 | 0 | 33 | 2.71 | 0.10 | 328 |
| 03_bitvectors | z3-5.4.1 | new | 22 | 0 | 33 | 2.79 | 0.10 | 310 |
| 04_arrays_ghost | cvc5-1.3.2 | old | 58 | 0 | 64 | 5.16 | 0.00 | 2 |
| 04_arrays_ghost | cvc5-1.4.2 | new | 58 | 0 | 64 | 6.92 | 0.00 | 66 |
| 04_arrays_ghost | z3-4.15.4 | old | 58 | 0 | 64 | 4.33 | 0.00 | 2 |
| 04_arrays_ghost | z3-4.16.0 | mid | 58 | 0 | 64 | 4.26 | 0.00 | 2 |
| 04_arrays_ghost | z3-5.4.1 | new | 58 | 0 | 64 | 4.31 | 0.00 | 2 |
| 05_records_variants | cvc5-1.3.2 | old | 49 | 0 | 53 | 3.85 | 0.20 | 173 |
| 05_records_variants | cvc5-1.4.2 | new | 49 | 0 | 53 | 4.04 | 0.20 | 794 |
| 05_records_variants | z3-4.15.4 | old | 49 | 0 | 53 | 3.48 | 0.00 | 1 |
| 05_records_variants | z3-4.16.0 | mid | 49 | 0 | 53 | 3.33 | 0.00 | 1 |
| 05_records_variants | z3-5.4.1 | new | 49 | 0 | 53 | 3.52 | 0.00 | 1 |
| 06_floating_point | cvc5-1.3.2 | old | 19 | 0 | 24 | 2.87 | 0.20 | 888 |
| 06_floating_point | cvc5-1.4.2 | new | 19 | 0 | 24 | 3.05 | 0.20 | 2159 |
| 06_floating_point | z3-4.15.4 | old | 19 | 0 | 24 | 2.96 | 0.30 | 400 |
| 06_floating_point | z3-4.16.0 | mid | 19 | 0 | 24 | 3.77 | 0.90 | 5090 |
| 06_floating_point | z3-5.4.1 | new | 19 | 0 | 24 | 3.23 | 0.30 | 619 |
| 07_quantifiers | cvc5-1.3.2 | old | 47 | 0 | 55 | 4.26 | 0.00 | 1 |
| 07_quantifiers | cvc5-1.4.2 | new | 47 | 0 | 55 | 4.48 | 0.00 | 22 |
| 07_quantifiers | z3-4.15.4 | old | 47 | 0 | 55 | 3.96 | 0.00 | 1 |
| 07_quantifiers | z3-4.16.0 | mid | 47 | 0 | 55 | 4.10 | 0.00 | 1 |
| 07_quantifiers | z3-5.4.1 | new | 47 | 0 | 55 | 4.15 | 0.00 | 1 |
| 08_data_structures | cvc5-1.3.2 | old | 29 | 0 | 37 | 3.09 | 0.00 | 1 |
| 08_data_structures | cvc5-1.4.2 | new | 29 | 0 | 37 | 3.23 | 0.00 | 1 |
| 08_data_structures | z3-4.15.4 | old | 29 | 0 | 37 | 3.33 | 0.00 | 1 |
| 08_data_structures | z3-4.16.0 | mid | 29 | 0 | 37 | 3.14 | 0.00 | 1 |
| 08_data_structures | z3-5.4.1 | new | 29 | 0 | 37 | 3.07 | 0.00 | 1 |
| 09_fp_arithmetic | cvc5-1.3.2 | old | 54 | 0 | 62 | 6.35 | 1.60 | 5071 |
| 09_fp_arithmetic | cvc5-1.4.2 | new | 54 | 0 | 62 | 5.93 | 1.80 | 10196 |
| 09_fp_arithmetic | z3-4.15.4 | old | 54 | 0 | 62 | 10.33 | 5.40 | 10463 |
| 09_fp_arithmetic | z3-4.16.0 | mid | 54 | 0 | 62 | 10.25 | 5.20 | 13439 |
| 09_fp_arithmetic | z3-5.4.1 | new | 53 | 1 | 62 | 13.62 | 5.80 | 11196 |
| 10_fp_quantified | cvc5-1.3.2 | old | 35 | 0 | 39 | 5.27 | 1.50 | 4627 |
| 10_fp_quantified | cvc5-1.4.2 | new | 35 | 0 | 39 | 4.94 | 1.10 | 7924 |
| 10_fp_quantified | z3-4.15.4 | old | 35 | 0 | 39 | 10.70 | 7.10 | 19598 |
| 10_fp_quantified | z3-4.16.0 | mid | 35 | 0 | 39 | 10.76 | 6.00 | 16002 |
| 10_fp_quantified | z3-5.4.1 | new | 35 | 0 | 39 | 9.06 | 5.30 | 17654 |
