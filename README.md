# gnatprove Z3 / CVC5 upgrade benchmarks

A reproducible benchmark suite for comparing the SMT solver versions bundled
with GNATprove 16.1 against current upstream Z3 and CVC5 releases.

- Bundled with GNATprove 16.1: **Z3 4.15.4**, **CVC5 1.3.2**
- Compared against: **Z3 5.4.1** (and Z3 4.16.0), **CVC5 1.4.2**
- Toolchain used: FSF GNAT/SPARK 16.1, Why3 for gnatprove 1.8.2+git

The suite is designed to run in seconds per benchmark, not minutes.  Hard,
timeout-prone checks are kept out of the default set.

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

## Layout

```
benchmarks/              fast default suite (10 SPARK projects)
benchmarks_optional/     deliberately hard cases, not run by default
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
results/                 generated reports and raw logs
```

Python is used only where structured parsing/reporting pays off; the normal
entry point is a bash wrapper.

## Where the old/new selection happens

GNATprove runs its bundled solvers by absolute path, so `PATH` cannot redirect
it.  The runner generates a Why3 config with a new prover entry (same
`z3_gnatprove` / `cvc5_gnatprove` driver and same options as the built-in
entries) and passes `--why3-conf` plus `--prover=<shortcut>`.  No installed
file is modified.

## Current findings (fast suite)

Full tables: `results/final-level1-report.md` and
`results/final-level4-report.md`.

- **Z3 5.4.1 vs 4.15.4**: clear win on the non-linear arithmetic benchmark
  (`02_nonlinear_arith`, about **2.3x** at level 1 and **1.7x** at level 4),
  modest win on quantified Float arrays (`10_fp_quantified`, about 1.2x), parity
  elsewhere.  One regression: on `09_fp_arithmetic`, a Horner overflow VC hits
  the 20k step limit with 5.4.1 while 4.15.4 proves it, so 5.4.1 proves one
  fewer check and the run is slower.  Aggregate Z3 speedup over this small
  suite is roughly 1.0x at level 1 and 0.94x at level 4, i.e. the aggregate is
  dominated by gnatprove overhead and should not be read as "Z3 5 is slower".
- **CVC5 1.4.2 vs 1.3.2**: essentially parity on this suite (aggregate about
  0.98x, identical proved counts).  CVC5 still fails the three quantified
  binary-search VCs in `01_linear_arith` that Z3 proves.
- **Floating point**: the release notes describe correctness/rewriting fixes
  (SymFPU divider fix, MPFR constant folding, Z3 FP division and FMA fixes),
  not a general speed-up.  The small scalar FP suite shows parity and the one
  Z3 regression above.  Larger FP-heavy SPARK code may behave differently.
- **Interpretation**: solver upgrades are not a guaranteed global win.  The
  measured differences are benchmark-specific; the repository is set up so a
  new solver release can be added to `solvers/solvers.json` and re-measured.

## Keeping proofs fast

- Every default benchmark is checked with `--timeout=10 --steps=20000`; the
  step limit stops "gave up" cases quickly and makes results less sensitive to
  machine load.
- Contracts use bounded subtypes and exact postconditions so failures are
  about theory reasoning, not missing invariants or unprovable overflow checks.
- The optional `benchmarks_optional/bitvector_hard` case is intentionally not
  in the default matrix; it can consume the full timeout on older solvers.

See `docs/gnatprove-guide.md` for the GNATprove options, proof-level presets,
loop-invariant rules and failure-investigation workflow used here.
