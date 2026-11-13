# Benchmark report: `20261113T130343Z-deep-l4`

Times are end-to-end `gnatprove` wall-clock seconds with one solver selected. `proved` counts solver-proved checks; flow/trivial checks are separate columns in the CSV. A speedup greater than 1 means the new version was faster.

Configuration: level=4, timeout=30s, step limit=100000, counterexamples=off, gnatprove `FSF 16.1.0 Why3 for gnatprove version 1.8.2+git /home/fernando/bin/gnatprove-x86_64-linux-16.1.0-1/libexec/spark/bin/alt-ergo: Alt-Ergo version 2.6.1 /home/fernando/bin/gnatprove-x86_64-linux-16.1.0-1/libexec/spark/bin/cvc5: This is cvc5 version 1.3.2 [git 86cecd8 on branch HEAD] /home/fernando/bin/gnatprove-x86_64-linux-16.1.0-1/libexec/spark/bin/z3: Z3 version 4.15.4 - 64 bit`.

## Old vs new

| benchmark | tool | old | new | old wall (s) | new wall (s) | speedup | old proved | new proved |
|---|---|---|---|---:|---:|---:|---:|---:|
| 01_linear_arith | cvc5 | 1.3.2 | 1.4.2 | 2.73 | 2.85 | 0.96x | 28 | 28 |
| 01_linear_arith | z3 | 4.15.4 | 5.4.1 | 2.53 | 2.56 | 0.99x | 31 | 31 |
| 02_nonlinear_arith | cvc5 | 1.3.2 | 1.4.2 | 2.76 | 2.84 | 0.97x | 30 | 30 |
| 02_nonlinear_arith | z3 | 4.15.4 | 5.4.1 | 5.17 | 2.97 | 1.74x | 30 | 30 |
| 03_bitvectors | cvc5 | 1.3.2 | 1.4.2 | 2.90 | 2.97 | 0.98x | 22 | 22 |
| 03_bitvectors | z3 | 4.15.4 | 5.4.1 | 2.57 | 2.65 | 0.97x | 22 | 22 |
| 04_arrays_ghost | cvc5 | 1.3.2 | 1.4.2 | 4.65 | 4.72 | 0.99x | 58 | 58 |
| 04_arrays_ghost | z3 | 4.15.4 | 5.4.1 | 4.25 | 4.13 | 1.03x | 58 | 58 |
| 05_records_variants | cvc5 | 1.3.2 | 1.4.2 | 3.51 | 3.86 | 0.91x | 49 | 49 |
| 05_records_variants | z3 | 4.15.4 | 5.4.1 | 3.00 | 2.86 | 1.05x | 49 | 49 |
| 06_floating_point | cvc5 | 1.3.2 | 1.4.2 | 2.85 | 2.80 | 1.02x | 19 | 19 |
| 06_floating_point | z3 | 4.15.4 | 5.4.1 | 2.80 | 2.83 | 0.99x | 19 | 19 |
| 07_quantifiers | cvc5 | 1.3.2 | 1.4.2 | 4.02 | 4.17 | 0.96x | 47 | 47 |
| 07_quantifiers | z3 | 4.15.4 | 5.4.1 | 3.77 | 3.74 | 1.01x | 47 | 47 |
| 08_data_structures | cvc5 | 1.3.2 | 1.4.2 | 2.96 | 3.00 | 0.99x | 29 | 29 |
| 08_data_structures | z3 | 4.15.4 | 5.4.1 | 2.76 | 2.78 | 0.99x | 29 | 29 |
| 09_fp_arithmetic | cvc5 | 1.3.2 | 1.4.2 | 6.95 | 6.91 | 1.01x | 72 | 72 |
| 09_fp_arithmetic | z3 | 4.15.4 | 5.4.1 | 11.28 | 18.07 | 0.62x | 72 | 71 |
| 10_fp_quantified | cvc5 | 1.3.2 | 1.4.2 | 5.88 | 5.76 | 1.02x | 49 | 49 |
| 10_fp_quantified | z3 | 4.15.4 | 5.4.1 | 10.62 | 9.06 | 1.17x | 49 | 49 |

## Aggregate

- **cvc5**: old 39.23s, new 39.87s, aggregate speedup **0.98x**, proved 403 -> 403 (delta +0).
- **z3**: old 48.75s, new 51.64s, aggregate speedup **0.94x**, proved 406 -> 405 (delta -1).

## Per-run detail

| benchmark | solver | role | proved | unproved | total | wall (s) | solver sum (s) | max steps |
|---|---|---|---:|---:|---:|---:|---:|---:|
| 01_linear_arith | cvc5-1.3.2 | old | 28 | 3 | 35 | 2.73 | 0.00 | 2 |
| 01_linear_arith | cvc5-1.4.2 | new | 28 | 3 | 35 | 2.85 | 0.00 | 2 |
| 01_linear_arith | z3-4.15.4 | old | 31 | 0 | 35 | 2.53 | 0.00 | 2 |
| 01_linear_arith | z3-4.16.0 | mid | 31 | 0 | 35 | 2.65 | 0.00 | 2 |
| 01_linear_arith | z3-5.4.1 | new | 31 | 0 | 35 | 2.56 | 0.00 | 2 |
| 02_nonlinear_arith | cvc5-1.3.2 | old | 30 | 0 | 38 | 2.76 | 0.00 | 1 |
| 02_nonlinear_arith | cvc5-1.4.2 | new | 30 | 0 | 38 | 2.84 | 0.00 | 1 |
| 02_nonlinear_arith | z3-4.15.4 | old | 30 | 0 | 38 | 5.17 | 1.40 | 1871 |
| 02_nonlinear_arith | z3-4.16.0 | mid | 30 | 0 | 38 | 5.27 | 1.40 | 1859 |
| 02_nonlinear_arith | z3-5.4.1 | new | 30 | 0 | 38 | 2.97 | 0.00 | 1 |
| 03_bitvectors | cvc5-1.3.2 | old | 22 | 0 | 33 | 2.90 | 0.20 | 109 |
| 03_bitvectors | cvc5-1.4.2 | new | 22 | 0 | 33 | 2.97 | 0.30 | 582 |
| 03_bitvectors | z3-4.15.4 | old | 22 | 0 | 33 | 2.57 | 0.10 | 328 |
| 03_bitvectors | z3-4.16.0 | mid | 22 | 0 | 33 | 2.61 | 0.10 | 328 |
| 03_bitvectors | z3-5.4.1 | new | 22 | 0 | 33 | 2.65 | 0.10 | 310 |
| 04_arrays_ghost | cvc5-1.3.2 | old | 58 | 0 | 64 | 4.65 | 0.00 | 2 |
| 04_arrays_ghost | cvc5-1.4.2 | new | 58 | 0 | 64 | 4.72 | 0.00 | 66 |
| 04_arrays_ghost | z3-4.15.4 | old | 58 | 0 | 64 | 4.25 | 0.00 | 2 |
| 04_arrays_ghost | z3-4.16.0 | mid | 58 | 0 | 64 | 4.32 | 0.00 | 2 |
| 04_arrays_ghost | z3-5.4.1 | new | 58 | 0 | 64 | 4.13 | 0.00 | 2 |
| 05_records_variants | cvc5-1.3.2 | old | 49 | 0 | 53 | 3.51 | 0.10 | 173 |
| 05_records_variants | cvc5-1.4.2 | new | 49 | 0 | 53 | 3.86 | 0.20 | 794 |
| 05_records_variants | z3-4.15.4 | old | 49 | 0 | 53 | 3.00 | 0.00 | 1 |
| 05_records_variants | z3-4.16.0 | mid | 49 | 0 | 53 | 2.84 | 0.00 | 1 |
| 05_records_variants | z3-5.4.1 | new | 49 | 0 | 53 | 2.86 | 0.00 | 1 |
| 06_floating_point | cvc5-1.3.2 | old | 19 | 0 | 24 | 2.85 | 0.20 | 888 |
| 06_floating_point | cvc5-1.4.2 | new | 19 | 0 | 24 | 2.80 | 0.20 | 2159 |
| 06_floating_point | z3-4.15.4 | old | 19 | 0 | 24 | 2.80 | 0.30 | 400 |
| 06_floating_point | z3-4.16.0 | mid | 19 | 0 | 24 | 3.20 | 0.70 | 5090 |
| 06_floating_point | z3-5.4.1 | new | 19 | 0 | 24 | 2.83 | 0.30 | 619 |
| 07_quantifiers | cvc5-1.3.2 | old | 47 | 0 | 55 | 4.02 | 0.00 | 1 |
| 07_quantifiers | cvc5-1.4.2 | new | 47 | 0 | 55 | 4.17 | 0.00 | 22 |
| 07_quantifiers | z3-4.15.4 | old | 47 | 0 | 55 | 3.77 | 0.00 | 1 |
| 07_quantifiers | z3-4.16.0 | mid | 47 | 0 | 55 | 3.71 | 0.00 | 1 |
| 07_quantifiers | z3-5.4.1 | new | 47 | 0 | 55 | 3.74 | 0.00 | 1 |
| 08_data_structures | cvc5-1.3.2 | old | 29 | 0 | 37 | 2.96 | 0.00 | 1 |
| 08_data_structures | cvc5-1.4.2 | new | 29 | 0 | 37 | 3.00 | 0.00 | 1 |
| 08_data_structures | z3-4.15.4 | old | 29 | 0 | 37 | 2.76 | 0.00 | 1 |
| 08_data_structures | z3-4.16.0 | mid | 29 | 0 | 37 | 2.84 | 0.00 | 1 |
| 08_data_structures | z3-5.4.1 | new | 29 | 0 | 37 | 2.78 | 0.00 | 1 |
| 09_fp_arithmetic | cvc5-1.3.2 | old | 72 | 0 | 82 | 6.95 | 2.20 | 5071 |
| 09_fp_arithmetic | cvc5-1.4.2 | new | 72 | 0 | 82 | 6.91 | 2.20 | 10196 |
| 09_fp_arithmetic | z3-4.15.4 | old | 72 | 0 | 82 | 11.28 | 5.50 | 10463 |
| 09_fp_arithmetic | z3-4.16.0 | mid | 72 | 0 | 82 | 11.30 | 5.60 | 13439 |
| 09_fp_arithmetic | z3-5.4.1 | new | 71 | 1 | 82 | 18.07 | 5.20 | 11196 |
| 10_fp_quantified | cvc5-1.3.2 | old | 49 | 0 | 54 | 5.88 | 1.50 | 4627 |
| 10_fp_quantified | cvc5-1.4.2 | new | 49 | 0 | 54 | 5.76 | 1.40 | 7924 |
| 10_fp_quantified | z3-4.15.4 | old | 49 | 0 | 54 | 10.62 | 6.20 | 19598 |
| 10_fp_quantified | z3-4.16.0 | mid | 49 | 0 | 54 | 9.26 | 4.60 | 16002 |
| 10_fp_quantified | z3-5.4.1 | new | 49 | 0 | 54 | 9.06 | 4.70 | 17654 |
