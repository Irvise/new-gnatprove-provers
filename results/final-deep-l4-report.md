# Benchmark report: `final-deep-l4`

Times are end-to-end `gnatprove` wall-clock seconds with one solver selected. `proved` counts solver-proved checks; flow/trivial checks are separate columns in the CSV. A speedup greater than 1 means the new version was faster.

Configuration: level=4, timeout=30s, step limit=100000, counterexamples=off, gnatprove `FSF 16.1.0 Why3 for gnatprove version 1.8.2+git /home/fernando/bin/gnatprove-x86_64-linux-16.1.0-1/libexec/spark/bin/alt-ergo: Alt-Ergo version 2.6.1 /home/fernando/bin/gnatprove-x86_64-linux-16.1.0-1/libexec/spark/bin/cvc5: This is cvc5 version 1.3.2 [git 86cecd8 on branch HEAD] /home/fernando/bin/gnatprove-x86_64-linux-16.1.0-1/libexec/spark/bin/z3: Z3 version 4.15.4 - 64 bit`.

## Old vs new

| benchmark | tool | old | new | old wall (s) | new wall (s) | speedup | old proved | new proved |
|---|---|---|---|---:|---:|---:|---:|---:|
| 01_linear_arith | cvc5 | 1.3.2 | 1.4.2 | 2.60 | 2.64 | 0.99x | 28 | 28 |
| 01_linear_arith | z3 | 4.15.4 | 5.4.1 | 2.23 | 2.10 | 1.06x | 31 | 31 |
| 02_nonlinear_arith | cvc5 | 1.3.2 | 1.4.2 | 2.62 | 2.67 | 0.98x | 30 | 30 |
| 02_nonlinear_arith | z3 | 4.15.4 | 5.4.1 | 4.74 | 2.54 | 1.87x | 30 | 30 |
| 03_bitvectors | cvc5 | 1.3.2 | 1.4.2 | 3.05 | 3.10 | 0.98x | 22 | 22 |
| 03_bitvectors | z3 | 4.15.4 | 5.4.1 | 2.47 | 2.64 | 0.94x | 22 | 22 |
| 04_arrays_ghost | cvc5 | 1.3.2 | 1.4.2 | 4.95 | 5.18 | 0.95x | 58 | 58 |
| 04_arrays_ghost | z3 | 4.15.4 | 5.4.1 | 3.80 | 4.05 | 0.94x | 58 | 58 |
| 05_records_variants | cvc5 | 1.3.2 | 1.4.2 | 3.82 | 3.89 | 0.98x | 49 | 49 |
| 05_records_variants | z3 | 4.15.4 | 5.4.1 | 3.25 | 3.12 | 1.04x | 49 | 49 |
| 06_floating_point | cvc5 | 1.3.2 | 1.4.2 | 2.78 | 2.84 | 0.98x | 19 | 19 |
| 06_floating_point | z3 | 4.15.4 | 5.4.1 | 2.72 | 2.88 | 0.94x | 19 | 19 |
| 07_quantifiers | cvc5 | 1.3.2 | 1.4.2 | 3.80 | 3.73 | 1.02x | 47 | 47 |
| 07_quantifiers | z3 | 4.15.4 | 5.4.1 | 3.38 | 3.65 | 0.93x | 47 | 47 |
| 08_data_structures | cvc5 | 1.3.2 | 1.4.2 | 2.65 | 2.71 | 0.98x | 29 | 29 |
| 08_data_structures | z3 | 4.15.4 | 5.4.1 | 2.32 | 2.32 | 1.00x | 29 | 29 |
| 09_fp_arithmetic | cvc5 | 1.3.2 | 1.4.2 | 5.56 | 5.86 | 0.95x | 54 | 54 |
| 09_fp_arithmetic | z3 | 4.15.4 | 5.4.1 | 7.88 | 17.34 | 0.45x | 54 | 53 |
| 10_fp_quantified | cvc5 | 1.3.2 | 1.4.2 | 5.11 | 4.88 | 1.05x | 35 | 35 |
| 10_fp_quantified | z3 | 4.15.4 | 5.4.1 | 8.90 | 8.78 | 1.01x | 35 | 35 |

## Aggregate

- **cvc5**: old 36.93s, new 37.50s, aggregate speedup **0.98x**, proved 371 -> 371 (delta +0).
- **z3**: old 41.70s, new 49.40s, aggregate speedup **0.84x**, proved 374 -> 373 (delta -1).

## Per-run detail

| benchmark | solver | role | proved | unproved | total | wall (s) | solver sum (s) | max steps |
|---|---|---|---:|---:|---:|---:|---:|---:|
| 01_linear_arith | cvc5-1.3.2 | old | 28 | 3 | 35 | 2.60 | 0.00 | 2 |
| 01_linear_arith | cvc5-1.4.2 | new | 28 | 3 | 35 | 2.64 | 0.00 | 2 |
| 01_linear_arith | z3-4.15.4 | old | 31 | 0 | 35 | 2.23 | 0.00 | 2 |
| 01_linear_arith | z3-4.16.0 | mid | 31 | 0 | 35 | 2.07 | 0.00 | 2 |
| 01_linear_arith | z3-5.4.1 | new | 31 | 0 | 35 | 2.10 | 0.00 | 2 |
| 02_nonlinear_arith | cvc5-1.3.2 | old | 30 | 0 | 38 | 2.62 | 0.00 | 1 |
| 02_nonlinear_arith | cvc5-1.4.2 | new | 30 | 0 | 38 | 2.67 | 0.00 | 1 |
| 02_nonlinear_arith | z3-4.15.4 | old | 30 | 0 | 38 | 4.74 | 1.40 | 1871 |
| 02_nonlinear_arith | z3-4.16.0 | mid | 30 | 0 | 38 | 4.92 | 1.40 | 1859 |
| 02_nonlinear_arith | z3-5.4.1 | new | 30 | 0 | 38 | 2.54 | 0.00 | 1 |
| 03_bitvectors | cvc5-1.3.2 | old | 22 | 0 | 33 | 3.05 | 0.40 | 109 |
| 03_bitvectors | cvc5-1.4.2 | new | 22 | 0 | 33 | 3.10 | 0.40 | 582 |
| 03_bitvectors | z3-4.15.4 | old | 22 | 0 | 33 | 2.47 | 0.10 | 328 |
| 03_bitvectors | z3-4.16.0 | mid | 22 | 0 | 33 | 2.61 | 0.10 | 328 |
| 03_bitvectors | z3-5.4.1 | new | 22 | 0 | 33 | 2.64 | 0.10 | 310 |
| 04_arrays_ghost | cvc5-1.3.2 | old | 58 | 0 | 64 | 4.95 | 0.00 | 2 |
| 04_arrays_ghost | cvc5-1.4.2 | new | 58 | 0 | 64 | 5.18 | 0.00 | 66 |
| 04_arrays_ghost | z3-4.15.4 | old | 58 | 0 | 64 | 3.80 | 0.00 | 2 |
| 04_arrays_ghost | z3-4.16.0 | mid | 58 | 0 | 64 | 4.11 | 0.00 | 2 |
| 04_arrays_ghost | z3-5.4.1 | new | 58 | 0 | 64 | 4.05 | 0.00 | 2 |
| 05_records_variants | cvc5-1.3.2 | old | 49 | 0 | 53 | 3.82 | 0.20 | 173 |
| 05_records_variants | cvc5-1.4.2 | new | 49 | 0 | 53 | 3.89 | 0.20 | 794 |
| 05_records_variants | z3-4.15.4 | old | 49 | 0 | 53 | 3.25 | 0.00 | 1 |
| 05_records_variants | z3-4.16.0 | mid | 49 | 0 | 53 | 3.12 | 0.00 | 1 |
| 05_records_variants | z3-5.4.1 | new | 49 | 0 | 53 | 3.12 | 0.00 | 1 |
| 06_floating_point | cvc5-1.3.2 | old | 19 | 0 | 24 | 2.78 | 0.20 | 888 |
| 06_floating_point | cvc5-1.4.2 | new | 19 | 0 | 24 | 2.84 | 0.20 | 2159 |
| 06_floating_point | z3-4.15.4 | old | 19 | 0 | 24 | 2.72 | 0.30 | 400 |
| 06_floating_point | z3-4.16.0 | mid | 19 | 0 | 24 | 3.33 | 0.80 | 5090 |
| 06_floating_point | z3-5.4.1 | new | 19 | 0 | 24 | 2.88 | 0.30 | 619 |
| 07_quantifiers | cvc5-1.3.2 | old | 47 | 0 | 55 | 3.80 | 0.00 | 1 |
| 07_quantifiers | cvc5-1.4.2 | new | 47 | 0 | 55 | 3.73 | 0.00 | 22 |
| 07_quantifiers | z3-4.15.4 | old | 47 | 0 | 55 | 3.38 | 0.00 | 1 |
| 07_quantifiers | z3-4.16.0 | mid | 47 | 0 | 55 | 3.54 | 0.00 | 1 |
| 07_quantifiers | z3-5.4.1 | new | 47 | 0 | 55 | 3.65 | 0.00 | 1 |
| 08_data_structures | cvc5-1.3.2 | old | 29 | 0 | 37 | 2.65 | 0.00 | 1 |
| 08_data_structures | cvc5-1.4.2 | new | 29 | 0 | 37 | 2.71 | 0.00 | 1 |
| 08_data_structures | z3-4.15.4 | old | 29 | 0 | 37 | 2.32 | 0.00 | 1 |
| 08_data_structures | z3-4.16.0 | mid | 29 | 0 | 37 | 2.30 | 0.00 | 1 |
| 08_data_structures | z3-5.4.1 | new | 29 | 0 | 37 | 2.32 | 0.00 | 1 |
| 09_fp_arithmetic | cvc5-1.3.2 | old | 54 | 0 | 62 | 5.56 | 1.50 | 5071 |
| 09_fp_arithmetic | cvc5-1.4.2 | new | 54 | 0 | 62 | 5.86 | 1.80 | 10196 |
| 09_fp_arithmetic | z3-4.15.4 | old | 54 | 0 | 62 | 7.88 | 4.10 | 10463 |
| 09_fp_arithmetic | z3-4.16.0 | mid | 54 | 0 | 62 | 7.81 | 4.10 | 13439 |
| 09_fp_arithmetic | z3-5.4.1 | new | 53 | 1 | 62 | 17.34 | 4.70 | 11196 |
| 10_fp_quantified | cvc5-1.3.2 | old | 35 | 0 | 39 | 5.11 | 1.50 | 4627 |
| 10_fp_quantified | cvc5-1.4.2 | new | 35 | 0 | 39 | 4.88 | 1.20 | 7924 |
| 10_fp_quantified | z3-4.15.4 | old | 35 | 0 | 39 | 8.90 | 5.70 | 19598 |
| 10_fp_quantified | z3-4.16.0 | mid | 35 | 0 | 39 | 9.37 | 5.30 | 16002 |
| 10_fp_quantified | z3-5.4.1 | new | 35 | 0 | 39 | 8.78 | 5.10 | 17654 |
