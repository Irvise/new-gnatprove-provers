# Benchmark report: `final3-fast-l1`

Times are end-to-end `gnatprove` wall-clock seconds with one solver selected. `proved` counts solver-proved checks; flow/trivial checks are separate columns in the CSV. A speedup greater than 1 means the new version was faster.

Configuration: level=1, timeout=10s, step limit=20000, counterexamples=off, gnatprove `FSF 16.1.0 Why3 for gnatprove version 1.8.2+git /home/fernando/bin/gnatprove-x86_64-linux-16.1.0-1/libexec/spark/bin/alt-ergo: Alt-Ergo version 2.6.1 /home/fernando/bin/gnatprove-x86_64-linux-16.1.0-1/libexec/spark/bin/cvc5: This is cvc5 version 1.3.2 [git 86cecd8 on branch HEAD] /home/fernando/bin/gnatprove-x86_64-linux-16.1.0-1/libexec/spark/bin/z3: Z3 version 4.15.4 - 64 bit`.

## Old vs new

| benchmark | tool | old | new | old wall (s) | new wall (s) | speedup | old proved | new proved |
|---|---|---|---|---:|---:|---:|---:|---:|
| 01_linear_arith | cvc5 | 1.3.2 | 1.4.2 | 2.48 | 2.58 | 0.96x | 28 | 28 |
| 01_linear_arith | z3 | 4.15.4 | 5.4.1 | 2.34 | 2.40 | 0.97x | 31 | 31 |
| 02_nonlinear_arith | cvc5 | 1.3.2 | 1.4.2 | 2.45 | 2.55 | 0.96x | 30 | 30 |
| 02_nonlinear_arith | z3 | 4.15.4 | 5.4.1 | 4.87 | 2.64 | 1.85x | 30 | 30 |
| 03_bitvectors | cvc5 | 1.3.2 | 1.4.2 | 2.59 | 2.72 | 0.95x | 22 | 22 |
| 03_bitvectors | z3 | 4.15.4 | 5.4.1 | 2.36 | 2.42 | 0.98x | 22 | 22 |
| 04_arrays_ghost | cvc5 | 1.3.2 | 1.4.2 | 4.47 | 4.63 | 0.97x | 58 | 58 |
| 04_arrays_ghost | z3 | 4.15.4 | 5.4.1 | 3.89 | 4.02 | 0.97x | 58 | 58 |
| 05_records_variants | cvc5 | 1.3.2 | 1.4.2 | 3.45 | 3.53 | 0.98x | 49 | 49 |
| 05_records_variants | z3 | 4.15.4 | 5.4.1 | 3.08 | 3.31 | 0.93x | 49 | 49 |
| 06_floating_point | cvc5 | 1.3.2 | 1.4.2 | 2.50 | 2.62 | 0.96x | 19 | 19 |
| 06_floating_point | z3 | 4.15.4 | 5.4.1 | 2.67 | 2.61 | 1.02x | 19 | 19 |
| 07_quantifiers | cvc5 | 1.3.2 | 1.4.2 | 3.67 | 3.73 | 0.98x | 47 | 47 |
| 07_quantifiers | z3 | 4.15.4 | 5.4.1 | 3.64 | 3.58 | 1.01x | 47 | 47 |
| 08_data_structures | cvc5 | 1.3.2 | 1.4.2 | 2.68 | 2.83 | 0.95x | 29 | 29 |
| 08_data_structures | z3 | 4.15.4 | 5.4.1 | 2.58 | 2.61 | 0.99x | 29 | 29 |
| 09_fp_arithmetic | cvc5 | 1.3.2 | 1.4.2 | 4.12 | 4.22 | 0.98x | 35 | 35 |
| 09_fp_arithmetic | z3 | 4.15.4 | 5.4.1 | 5.33 | 5.76 | 0.93x | 35 | 35 |
| 10_fp_quantified | cvc5 | 1.3.2 | 1.4.2 | 4.50 | 4.46 | 1.01x | 35 | 35 |
| 10_fp_quantified | z3 | 4.15.4 | 5.4.1 | 9.69 | 7.58 | 1.28x | 35 | 35 |
| 11_memory_management | cvc5 | 1.3.2 | 1.4.2 | 3.35 | 3.36 | 1.00x | 47 | 47 |
| 11_memory_management | z3 | 4.15.4 | 5.4.1 | 3.27 | 3.31 | 0.99x | 47 | 47 |
| 12_control_flow | cvc5 | 1.3.2 | 1.4.2 | 4.25 | 4.41 | 0.96x | 63 | 63 |
| 12_control_flow | z3 | 4.15.4 | 5.4.1 | 9.36 | 4.26 | 2.19x | 63 | 63 |
| 13_sparklib_vectors | cvc5 | 1.3.2 | 1.4.2 | 8.62 | 8.84 | 0.97x | 86 | 86 |
| 13_sparklib_vectors | z3 | 4.15.4 | 5.4.1 | 8.45 | 8.47 | 1.00x | 86 | 86 |

## Aggregate

- **cvc5**: old 49.13s, new 50.47s, aggregate speedup **0.97x**, proved 548 -> 548 (delta +0).
- **z3**: old 61.53s, new 52.98s, aggregate speedup **1.16x**, proved 551 -> 551 (delta +0).

## Per-run detail

| benchmark | solver | role | proved | unproved | total | wall (s) | solver sum (s) | max steps |
|---|---|---|---:|---:|---:|---:|---:|---:|
| 01_linear_arith | cvc5-1.3.2 | old | 28 | 3 | 35 | 2.48 | 0.00 | 2 |
| 01_linear_arith | cvc5-1.4.2 | new | 28 | 3 | 35 | 2.58 | 0.00 | 2 |
| 01_linear_arith | z3-4.15.4 | old | 31 | 0 | 35 | 2.34 | 0.00 | 2 |
| 01_linear_arith | z3-4.16.0 | mid | 31 | 0 | 35 | 2.33 | 0.00 | 2 |
| 01_linear_arith | z3-5.4.1 | new | 31 | 0 | 35 | 2.40 | 0.00 | 2 |
| 02_nonlinear_arith | cvc5-1.3.2 | old | 30 | 0 | 38 | 2.45 | 0.00 | 1 |
| 02_nonlinear_arith | cvc5-1.4.2 | new | 30 | 0 | 38 | 2.55 | 0.00 | 1 |
| 02_nonlinear_arith | z3-4.15.4 | old | 30 | 0 | 38 | 4.87 | 1.40 | 1871 |
| 02_nonlinear_arith | z3-4.16.0 | mid | 30 | 0 | 38 | 4.82 | 1.40 | 1859 |
| 02_nonlinear_arith | z3-5.4.1 | new | 30 | 0 | 38 | 2.64 | 0.00 | 1 |
| 03_bitvectors | cvc5-1.3.2 | old | 22 | 0 | 33 | 2.59 | 0.10 | 109 |
| 03_bitvectors | cvc5-1.4.2 | new | 22 | 0 | 33 | 2.72 | 0.10 | 582 |
| 03_bitvectors | z3-4.15.4 | old | 22 | 0 | 33 | 2.36 | 0.10 | 328 |
| 03_bitvectors | z3-4.16.0 | mid | 22 | 0 | 33 | 2.43 | 0.10 | 328 |
| 03_bitvectors | z3-5.4.1 | new | 22 | 0 | 33 | 2.42 | 0.10 | 310 |
| 04_arrays_ghost | cvc5-1.3.2 | old | 58 | 0 | 64 | 4.47 | 0.00 | 2 |
| 04_arrays_ghost | cvc5-1.4.2 | new | 58 | 0 | 64 | 4.63 | 0.00 | 66 |
| 04_arrays_ghost | z3-4.15.4 | old | 58 | 0 | 64 | 3.89 | 0.00 | 2 |
| 04_arrays_ghost | z3-4.16.0 | mid | 58 | 0 | 64 | 3.95 | 0.00 | 2 |
| 04_arrays_ghost | z3-5.4.1 | new | 58 | 0 | 64 | 4.02 | 0.00 | 2 |
| 05_records_variants | cvc5-1.3.2 | old | 49 | 0 | 53 | 3.45 | 0.10 | 173 |
| 05_records_variants | cvc5-1.4.2 | new | 49 | 0 | 53 | 3.53 | 0.10 | 794 |
| 05_records_variants | z3-4.15.4 | old | 49 | 0 | 53 | 3.08 | 0.00 | 1 |
| 05_records_variants | z3-4.16.0 | mid | 49 | 0 | 53 | 3.15 | 0.00 | 1 |
| 05_records_variants | z3-5.4.1 | new | 49 | 0 | 53 | 3.31 | 0.00 | 1 |
| 06_floating_point | cvc5-1.3.2 | old | 19 | 0 | 24 | 2.50 | 0.10 | 888 |
| 06_floating_point | cvc5-1.4.2 | new | 19 | 0 | 24 | 2.62 | 0.20 | 2159 |
| 06_floating_point | z3-4.15.4 | old | 19 | 0 | 24 | 2.67 | 0.30 | 400 |
| 06_floating_point | z3-4.16.0 | mid | 19 | 0 | 24 | 2.99 | 0.70 | 5090 |
| 06_floating_point | z3-5.4.1 | new | 19 | 0 | 24 | 2.61 | 0.30 | 619 |
| 07_quantifiers | cvc5-1.3.2 | old | 47 | 0 | 55 | 3.67 | 0.00 | 1 |
| 07_quantifiers | cvc5-1.4.2 | new | 47 | 0 | 55 | 3.73 | 0.00 | 22 |
| 07_quantifiers | z3-4.15.4 | old | 47 | 0 | 55 | 3.64 | 0.00 | 1 |
| 07_quantifiers | z3-4.16.0 | mid | 47 | 0 | 55 | 3.60 | 0.00 | 1 |
| 07_quantifiers | z3-5.4.1 | new | 47 | 0 | 55 | 3.58 | 0.00 | 1 |
| 08_data_structures | cvc5-1.3.2 | old | 29 | 0 | 37 | 2.68 | 0.00 | 1 |
| 08_data_structures | cvc5-1.4.2 | new | 29 | 0 | 37 | 2.83 | 0.00 | 1 |
| 08_data_structures | z3-4.15.4 | old | 29 | 0 | 37 | 2.58 | 0.00 | 1 |
| 08_data_structures | z3-4.16.0 | mid | 29 | 0 | 37 | 2.59 | 0.00 | 1 |
| 08_data_structures | z3-5.4.1 | new | 29 | 0 | 37 | 2.61 | 0.00 | 1 |
| 09_fp_arithmetic | cvc5-1.3.2 | old | 35 | 0 | 42 | 4.12 | 0.70 | 4065 |
| 09_fp_arithmetic | cvc5-1.4.2 | new | 35 | 0 | 42 | 4.22 | 0.90 | 8478 |
| 09_fp_arithmetic | z3-4.15.4 | old | 35 | 0 | 42 | 5.33 | 1.60 | 1353 |
| 09_fp_arithmetic | z3-4.16.0 | mid | 35 | 0 | 42 | 5.33 | 1.70 | 1355 |
| 09_fp_arithmetic | z3-5.4.1 | new | 35 | 0 | 42 | 5.76 | 2.20 | 6751 |
| 10_fp_quantified | cvc5-1.3.2 | old | 35 | 0 | 39 | 4.50 | 1.10 | 4627 |
| 10_fp_quantified | cvc5-1.4.2 | new | 35 | 0 | 39 | 4.46 | 1.00 | 7924 |
| 10_fp_quantified | z3-4.15.4 | old | 35 | 0 | 39 | 9.69 | 6.30 | 19598 |
| 10_fp_quantified | z3-4.16.0 | mid | 35 | 0 | 39 | 8.23 | 4.10 | 16002 |
| 10_fp_quantified | z3-5.4.1 | new | 35 | 0 | 39 | 7.58 | 3.90 | 17654 |
| 11_memory_management | cvc5-1.3.2 | old | 47 | 0 | 57 | 3.35 | 0.00 | 2 |
| 11_memory_management | cvc5-1.4.2 | new | 47 | 0 | 57 | 3.36 | 0.00 | 2 |
| 11_memory_management | z3-4.15.4 | old | 47 | 0 | 57 | 3.27 | 0.00 | 2 |
| 11_memory_management | z3-4.16.0 | mid | 47 | 0 | 57 | 3.31 | 0.00 | 2 |
| 11_memory_management | z3-5.4.1 | new | 47 | 0 | 57 | 3.31 | 0.00 | 2 |
| 12_control_flow | cvc5-1.3.2 | old | 63 | 0 | 70 | 4.25 | 0.00 | 1 |
| 12_control_flow | cvc5-1.4.2 | new | 63 | 0 | 70 | 4.41 | 0.00 | 1 |
| 12_control_flow | z3-4.15.4 | old | 63 | 0 | 70 | 9.36 | 4.60 | 3167 |
| 12_control_flow | z3-4.16.0 | mid | 63 | 0 | 70 | 14.37 | 9.50 | 4027 |
| 12_control_flow | z3-5.4.1 | new | 63 | 0 | 70 | 4.26 | 0.00 | 1 |
| 13_sparklib_vectors | cvc5-1.3.2 | old | 86 | 0 | 128 | 8.62 | 0.00 | 2 |
| 13_sparklib_vectors | cvc5-1.4.2 | new | 86 | 0 | 128 | 8.84 | 0.00 | 2 |
| 13_sparklib_vectors | z3-4.15.4 | old | 86 | 0 | 128 | 8.45 | 0.00 | 2 |
| 13_sparklib_vectors | z3-4.16.0 | mid | 86 | 0 | 128 | 8.36 | 0.00 | 2 |
| 13_sparklib_vectors | z3-5.4.1 | new | 86 | 0 | 128 | 8.47 | 0.00 | 2 |
