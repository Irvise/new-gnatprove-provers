# gnatprove Z3 / CVC5 upgrade benchmarks

## Results at a glance

**Z3 5.4.1 is a clear win on non-linear arithmetic and general control flow;
CVC5 1.4.2 is essentially at parity on these SPARK VCs.**  The table below is
the fast suite (level 1, 10 s / 20k steps per VC).  A speedup above 1 means
the new version was faster; times are end-to-end `gnatprove` wall-clock
seconds with one solver selected.

| Benchmark | Z3 4.15.4 -> 5.4.1 | CVC5 1.3.2 -> 1.4.2 |
|---|---:|---:|
| 01 linear arithmetic | 0.97x (31 -> 31 proved) | 0.96x (28 -> 28) |
| 02 non-linear arithmetic | **1.85x** (30 -> 30) | 0.96x (30 -> 30) |
| 03 bit-vectors | 0.98x (22 -> 22) | 0.95x (22 -> 22) |
| 04 arrays / ghost code | 0.97x (58 -> 58) | 0.97x (58 -> 58) |
| 05 records / variants | 0.93x (49 -> 49) | 0.98x (49 -> 49) |
| 06 floating point | 1.02x (19 -> 19) | 0.96x (19 -> 19) |
| 07 quantifiers | 1.01x (47 -> 47) | 0.98x (47 -> 47) |
| 08 data structures | 0.99x (29 -> 29) | 0.95x (29 -> 29) |
| 09 FP arithmetic | 0.93x (35 -> 35) | 0.98x (35 -> 35) |
| 10 quantified Float arrays | **1.28x** (35 -> 35) | 1.01x (35 -> 35) |
| 11 memory management | 0.99x (47 -> 47) | 1.00x (47 -> 47) |
| 12 control flow | **2.19x** (63 -> 63) | 0.96x (63 -> 63) |
| 13 SPARKlib vectors | 1.00x (86 -> 86) | 0.97x (86 -> 86) |
| **Aggregate** | **1.16x** (551 -> 551) | **0.97x** (548 -> 548) |

Level 4 (30 s / 100k steps) shows the same picture: **Z3 1.15x** aggregate,
**CVC5 0.98x**, with identical proved counts.

Key conclusions:

- **Z3 5.4.1 wins** on non-linear arithmetic (~1.85x), control flow (~2.2x),
  and quantified Float arrays (~1.3x).  It proves all 551 solver checks in
  this suite.
- **CVC5 1.4.2 is at parity**.  Both CVC5 versions still fail the three
  quantified binary-search VCs that Z3 proves (548 vs 551).
- **Memory management and SPARKlib clients are at parity**; their checks are
  mostly flow/resource checks and small value proofs.
- **Floating point is mostly parity**, not a broad speed-up.  A deliberately
  hard optional Horner case regresses with Z3 5.4.1 (20k step limit where
  4.15.4 succeeds); it is kept out of the fast default suite.
- Solver upgrades are not a guaranteed global win: results are
  benchmark-specific.

Full tables: [`results/final-level1-report.md`](results/final-level1-report.md)
and [`results/final-level4-report.md`](results/final-level4-report.md)
(CSV: `results/final-level1-summary.csv`,
`results/final-level4-summary.csv`).

## What this is

A reproducible benchmark suite for comparing the SMT solver versions bundled
with GNATprove 16.1 against current upstream Z3 and CVC5 releases.  It covers
arithmetic, arrays, bit-vectors, records, quantifiers, floating point, memory
management/ownership, general control flow, and SPARKlib clients.

- Bundled with GNATprove 16.1: **Z3 4.15.4**, **CVC5 1.3.2**
- Compared against: **Z3 5.4.1** (and Z3 4.16.0), **CVC5 1.4.2**
- Toolchain used: FSF GNAT/SPARK 16.1, Why3 for gnatprove 1.8.2+git

The default suite is designed to run in seconds per benchmark, not minutes.
Deliberately hard, timeout-prone checks are kept in `benchmarks_optional/`.

## Quick start

```sh
./solvers/fetch_solvers.sh          # download + verify pinned solver binaries
./scripts/run_all.sh fast           # level 1, 10 s / 20k steps per VC
./scripts/summarize.py              # newest run -> CSV + Markdown report
```

Deep run (level 4, 30 s / 100k steps):

```sh
./scripts/run_all.sh deep
./scripts/summarize.py
```

Run a subset, including the optional hard cases:

```sh
./scripts/run_all.sh fast --benchmarks 02_nonlinear_arith,09_fp_arithmetic
./scripts/run_all.sh fast --solvers z3-4.15.4,z3-5.4.1
./scripts/run_all.sh fast --optional --benchmarks fp_horner,bitvector_hard
./scripts/run_benchmarks.py --list
```

Reports are written to `results/<run-id>-report.md` and
`results/<run-id>-summary.csv`.  The published runs are:

- `results/final-level1-report.md` (level 1, 10 s, 20k steps)
- `results/final-level4-report.md` (level 4, 30 s, 100k steps)

## Requirements

- GNAT/SPARK and GNATprove in `PATH`.
- `gprbuild`, `curl`, `unzip`, `sha256sum`, and Python 3.
- For `13_sparklib_vectors`: the SPARKlib sources shipped with GNATprove
  (`<prefix>/include/spark`) and `gprbuild`.  The runner detects
  `<prefix>/include/spark`, sets `SPARKLIB_ROOT`, and runs the benchmark's
  `setup.sh` once to build a local static SPARKlib archive.  No installed file
  is modified.
- For `14_big_reals`: the same installed `SPARKLIB_ROOT` sources are used for
  `SPARK.Big_Reals`; no library build is required (the runner sets
  `SPARKLIB_ROOT` automatically).

## Layout

```
benchmarks/              fast default suite (14 SPARK projects)
  01_linear_arith/       linear arithmetic, arrays, quantified invariants
  02_nonlinear_arith/    multiplication, modulo, non-linear loop arithmetic
  03_bitvectors/         modular types, shifts, masks, popcount
  04_arrays_ghost/       arrays, quantified postconditions, updates
  05_records_variants/   records and discriminated records
  06_floating_point/     scalar FP, clamping, scaling
  07_quantifiers/        quantified contracts and loop invariants
  08_data_structures/    bounded stack, records + arrays + 'Old
  09_fp_arithmetic/      scalar FP arithmetic, division, constant folding
  10_fp_quantified/      quantified Float arrays, element-wise operations
  11_memory_management/  ownership moves, allocators, deallocation, leaks
  12_control_flow/       nested loops, exits, early returns, case/elsif
  13_sparklib_vectors/   SPARKlib formal vectors client + local library build
  14_big_reals/           exact SPARK.Big_Reals mirror of 06 and 09
benchmarks_optional/     deliberately hard cases, not run by default
  README.md              how to run them with --optional
  bitvector_hard/        modular add without wrap
  fp_horner/             Horner overflow VC that regresses with Z3 5.4.1
docs/
  gnatprove-guide.md     distilled GNATprove/SPARK proof guidance
  upstream-changes.md    Z3 4.15.4->5.4.1 / CVC5 1.3.2->1.4.2 changes
  methodology.md         solver wiring, configs, metrics, caveats
solvers/
  fetch_solvers.sh       pinned downloads + SHA-256 checks
  solvers.json           solver matrix
scripts/
  run_benchmarks.py      matrix runner (Python: parses gnatprove output/JSON)
  summarize.py           CSV + Markdown report
  run_all.sh             bash wrapper for fast/deep/quick
results/
  final-level*.md        published reports
  final-level*.csv       published machine-readable data
  README.md              what is published and how to regenerate it
LICENSE                  MIT license for this repository
```

Python is used only where structured parsing/reporting pays off; the normal
entry point is a bash wrapper.

## Where the old/new selection happens

GNATprove runs its bundled solvers by absolute path, so `PATH` cannot redirect
it.  The runner generates a Why3 config with a new prover entry (same
`z3_gnatprove` / `cvc5_gnatprove` driver and same options as the built-in
entries) and passes `--why3-conf` plus `--prover=<shortcut>`.  No installed
file is modified.

## Alternative provers from oss-cad-suite

`solvers/solvers.json` also contains three locally installed alternatives
(`role: "alt"`, not downloaded by `fetch_solvers.sh`):

- **Yices 2.8.0** (`~/bin/oss-cad-suite/bin/yices-smt2`, driver `yices-smt2`)
- **CVC4 1.9-prerelease** (`~/bin/oss-cad-suite/bin/cvc4`, driver `cvc4_17`)
- **Bitwuzla 0.9.1** (`~/bin/oss-cad-suite/bin/bitwuzla`, custom driver
  `solvers/drivers/bitwuzla_gnatprove.drv`)

The runner expands `~` and environment variables in executable paths.  Select
them explicitly, for example:

```sh
./scripts/run_all.sh fast --solvers yices-2.8.0,cvc4-1.9,bitwuzla-0.9.1
```

**Bitwuzla** has no bundled Why3 driver and no `Int`/`Real` theories, so the
custom driver provides a GNATProve-compatible SMT-LIB driver:

- `solvers/drivers/bitwuzla_base.gen` maps Why3 `int` to 64-bit signed
  bit-vectors (including literals, arithmetic, Euclidean division/modulo, and
  comparisons) because Bitwuzla does not implement integer arithmetic.
- `solvers/drivers/bitwuzla_gnatprove.drv` imports the FP/bit-vector/array
  theories, uses GNATprove's transformation pipeline, keeps `RoundingMode`
  algebraic, eliminates algebraic datatypes, and strips unsupported SMT-LIB
  `:pattern` triggers.

With this driver Bitwuzla matches Z3/CVC5 on the scalar FP benchmarks:
`06_floating_point` 19/24 and `09_fp_arithmetic` 35/42 proved, with zero
unproved checks.  It is weaker elsewhere: the 64-bit BV encoding of integers
only partially covers the other benchmarks, GNATProve's abstract array element
types trigger Bitwuzla's "equalities over uninterpreted sorts not yet
supported" limitation in `10_fp_quantified`, and bit-vector conversion
functions (`to_uint`/`of_int`) are not yet wired up for `03_bitvectors`.

**Yices** and **CVC4** are not useful floating-point candidates on this
machine: the oss-cad-suite CVC4 binary was compiled without SymFPU (no FP
theory), and Yices 2.8 does not support SMT-LIB floating point (its SMT-LIB
logic is limited to quantifier-free `QF_AUFLIRA`, while GNATprove also emits
universal axioms).  Yices is strong on quantifier-free nonlinear *real*
arithmetic (`QF_NRA`, via MCSAT/libpoly), which is why it appears in
real-arithmetic benchmarks such as FloatLib's SMT-LIB `QF_NRA` suite; those
benchmarks use `Real` polynomial constraints, not SMT-LIB `Float32`/`fp.*`
terms.  The oss-cad-suite Yices build is additionally missing MCSAT/LibPoly,
so it rejects `QF_NRA`; the official Yices 2.8.0 release supports `QF_NRA`
but still not FP.  Using Yices for IEEE-754 SPARK VCs would require an
external FP-to-real or FP-to-bitvector encoding layer.

GNATprove has no option to reinterpret Ada `Float` as real arithmetic; Ada
`Float` always maps to Why3's IEEE-754 theory.  Exact real arithmetic is
available explicitly through `SPARK.Big_Reals`, which maps to Why3
`real.Real`.  `14_big_reals` is the committed real-arithmetic mirror of
`06_floating_point` and `09_fp_arithmetic`; its pure `Real` VCs were fully
proved by Z3 and CVC4 (168 solver-proved checks plus 11 flow/trivial checks),
but they are a different mathematical problem (no rounding, overflow, NaN or
infinity).  See [`docs/alternative-solvers.md`](docs/alternative-solvers.md)
for all solver findings and reproduction notes.

The other SMT solvers in oss-cad-suite were not added because they are not a
better/newer fit:

- **Boolector 3.2.4** has no bundled Why3 driver and this build rejects FP
  SMT-LIB sorts.
- The oss-cad-suite **CVC5** is 1.0.1-dev (older than the benchmark's 1.3.2)
  and **Z3** is 4.15.5 (older than the 4.16/5.4.1 entries).

## Execution configurations

Fast suite (used for iteration):

```
--mode=prove --level=1 --timeout=10 --steps=20000
--counterexamples=off --proof=per_check --memlimit=2000
```

Deep suite:

```
--mode=prove --level=4 --timeout=30 --steps=100000
--counterexamples=off --proof=per_check --memlimit=2000
```

Both a timeout and a step limit are used.  The step limit stops "gave up" cases
quickly and makes results less sensitive to machine load; the timeout is only a
safety net.  Runs are sequential (no `-j`) so wall-clock times are comparable.

## New benchmark coverage

### Memory management (`11_memory_management`)

Exercises SPARK's ownership policy and explicit deallocation:

- allocator + `Ada.Unchecked_Deallocation`;
- ownership transfer (`Q := P` moves ownership);
- nested access types (`access access Integer`);
- swapping owned pointers through a temporary move;
- two independent allocations and frees;
- a two-node access-type chain with `Free_Node`;
- GNATprove's "absence of resource or memory leak" checks at scope exit.

### General control flow (`12_control_flow`)

Exercises statement-level control flow with contracts:

- `while` loops with `exit when` and early `return`;
- nested `for` loops with an exact postcondition (`N*N`);
- `if`/`elsif`/`else` plus `case`;
- quantified loop invariants for prefix properties;
- Boolean-controlled counting (positive vs negative elements).

### Exact real arithmetic (`14_big_reals`)

- Mirrors the scalar FP functions from `06_floating_point` and
  `09_fp_arithmetic` using `SPARK.Big_Reals` instead of `Float`.
- GNATprove translates `Big_Real` to Why3 `real.Real`, so the VCs use exact
  rational/real arithmetic rather than IEEE-754 `Float32`/`fp.*`.
- Purpose: measure solver behaviour on the real-arithmetic abstraction
  (`QF_NRA` style), especially for Yices/Z3/CVC5.  It is deliberately not an
  IEEE-754 floating-point benchmark: rounding, overflow, NaN and infinity are
  absent.
- Requires `SPARKLIB_ROOT` like `13_sparklib_vectors`; the runner sets it
  automatically from the GNATprove installation.

### SPARKlib (`13_sparklib_vectors`)

- Instantiates `SPARK.Containers.Formal.Vectors`.
- Appends/reads elements and proves `Length`/`Element` assertions.
- Proves a loop that fills a vector to a requested length, using the library's
  contracts and parameter checks.
- Builds a local SPARKlib static archive from the installed sources in
  `setup.sh`; GNATprove then treats it as externally built, so only the client
  code is analyzed.

## Keeping proofs fast

- Every default benchmark is checked with `--timeout=10 --steps=20000`; the
  step limit stops "gave up" cases quickly.
- Contracts use bounded subtypes and exact postconditions so failures are
  about theory reasoning, not missing invariants or unprovable overflow checks.
- The optional hard cases are intentionally not in the default matrix.
- Current worst-case default run is about 14 s; most are 2-9 s.

See `docs/gnatprove-guide.md` for the GNATprove options, proof-level presets,
loop-invariant rules and failure-investigation workflow used here.

## License

The benchmark sources, scripts and documentation in this repository are
released under the MIT license; see `LICENSE`.  GNATprove, SPARKlib, Z3 and
CVC5 are not redistributed here and retain their own licenses.  Solver
binaries are downloaded from their official upstream releases by
`solvers/fetch_solvers.sh`.
