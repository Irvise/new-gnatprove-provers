# gnatprove Z3 / CVC5 upgrade benchmarks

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

Run a subset:

```sh
./scripts/run_all.sh fast --benchmarks 02_nonlinear_arith,09_fp_arithmetic
./scripts/run_all.sh fast --solvers z3-4.15.4,z3-5.4.1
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

## Layout

```
benchmarks/              fast default suite (13 SPARK projects)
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
benchmarks_optional/     deliberately hard cases, not run by default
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
results/                 published reports and raw logs
```

Python is used only where structured parsing/reporting pays off; the normal
entry point is a bash wrapper.

## Where the old/new selection happens

GNATprove runs its bundled solvers by absolute path, so `PATH` cannot redirect
it.  The runner generates a Why3 config with a new prover entry (same
`z3_gnatprove` / `cvc5_gnatprove` driver and same options as the built-in
entries) and passes `--why3-conf` plus `--prover=<shortcut>`.  No installed
file is modified.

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

## Current findings (fast suite)

Full tables: `results/final-level1-report.md` and
`results/final-level4-report.md`.

- **Z3 5.4.1 vs 4.15.4**:
  - non-linear arithmetic (`02_nonlinear_arith`, about **1.85x** at level 1
    and **~1.9x** at level 4);
  - general control flow (`12_control_flow`, about **2.2x**);
  - quantified Float arrays (`10_fp_quantified`, about **1.28x**);
  - aggregate over the 13-benchmark suite: **1.16x** at level 1 and **1.15x**
    at level 4, with the same proved count.
  - Parity or small regressions on the remaining benchmarks, including memory
    management and SPARKlib clients.
- **CVC5 1.4.2 vs 1.3.2**: essentially parity on this suite (aggregate about
  **0.97-0.98x**, identical proved counts).  CVC5 still fails the three
  quantified binary-search VCs in `01_linear_arith` that Z3 proves.
- **Floating point**: the release notes describe correctness/rewriting fixes
  (SymFPU divider fix, MPFR constant folding, Z3 FP division and FMA fixes),
  not a general speed-up.  The small scalar FP suite shows parity.  The
  optional `benchmarks_optional/fp_horner` case shows a Z3 5.4.1 regression:
  it hits the 20k step limit on a Horner overflow VC where 4.15.4 succeeds.
- **Memory management**: allocator/ownership/deallocation/leak checks are at
  parity.  This is expected: most of these are flow/resource checks and small
  value proofs, not hard search problems.
- **SPARKlib**: the formal-vector client benchmark is at parity.  It also
  demonstrates that SPARKlib can be built locally and used without modifying
  the GNATprove installation.
- **Interpretation**: solver upgrades are not a guaranteed global win.  The
  measured differences are benchmark-specific; the repository is set up so a
  new solver release can be added to `solvers/solvers.json` and re-measured.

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
