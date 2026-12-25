# Benchmark methodology

## Goals

1. Measure whether upgrading the SMT solver binaries shipped with GNATprove
   changes proof success or wall-clock time.
2. Keep every benchmark fast enough for iterative use.  A benchmark that
   spends the full timeout on every solver is not useful for this task.
3. Separate solver effects from contract quality.  If a check is unprovable
   because of a missing invariant or an unbounded type, fix the annotation or
   move the check to the optional hard suite.

## Solver matrix

| id | tool | role | release |
|---|---|---|---|
| `z3-4.15.4` | Z3 | old (bundled with GNATprove 16.1) | 2025-10-29 |
| `z3-4.16.0` | Z3 | intermediate (last 4.x) | 2026-02-19 |
| `z3-5.4.1` | Z3 | new | 2026-11-11 |
| `cvc5-1.3.2` | CVC5 | old (bundled with GNATprove 16.1) | 2025-12-12 |
| `cvc5-1.4.2` | CVC5 | new | 2026-10-08 |
| `yices-2.8.0` | Yices | alt (local oss-cad-suite) | 2026-12-24 |
| `cvc4-1.9` | CVC4 | alt (local oss-cad-suite) | 1.9-prerelease |
| `bitwuzla-0.9.1` | Bitwuzla | alt (local oss-cad-suite, custom driver) | 0.9.1 |

`solvers/fetch_solvers.sh` downloads official release binaries and verifies
their SHA-256 sums.  `solvers/solvers.json` defines the prover entries.  The
`alt` entries point at `~/bin/oss-cad-suite` and are not downloaded; they are
intended for local comparisons and appear under "Alternative solvers" in the
summarizer report.  CVC4's oss-cad-suite build lacks SymFPU and Yices 2.8 has
no SMT-LIB FP support (upstream supports quantifier-free nonlinear real
arithmetic via MCSAT/LibPoly, but the oss-cad-suite build lacks MCSAT and
rejects `QF_NRA`), so they are not FP-prover candidates on this machine.
Bitwuzla uses the custom driver under `solvers/drivers/`, which maps Why3
integers to 64-bit bit-vectors and adapts GNATprove's SMT encoding; it proves
the full scalar FP benchmark VCs (`06_floating_point`, `09_fp_arithmetic`) but
remains limited on quantified/uninterpreted-sort and bit-vector-conversion
VCs.  Boolector is not usable through the bundled Why3 drivers.  See
`docs/alternative-solvers.md` for the detailed capability matrix, results,
`QF_NRA`/float clarification, and `SPARK.Big_Reals` real-arithmetic experiment.

## How the alternate binaries are selected

GNATprove normally runs the executables bundled under
`gnatprove-.../libexec/spark/bin`.  It does not consult `PATH` for those
provers, so placing a new binary first in `PATH` has no effect.

`scripts/run_benchmarks.py` therefore generates a small Why3 configuration per
solver:

```ini
[prover]
name = "z3-5.4.1"
shortcut = "z3_5_4_1"
command = "/abs/path/z3 -smt2 -st smt.arith.solver=6 %f"
command_steps = "/abs/path/z3 rlimit=%S -smt2 -st smt.arith.solver=6 %f"
driver = "z3_gnatprove"
version = "5.4.1"
```

and passes it with `--why3-conf=...` plus `--prover=<shortcut>`.  The driver and
options are identical to GNATprove's built-in entries, so the comparison is
between solver binaries, not between different encodings.

## Benchmark suite

All benchmarks live in `benchmarks/<name>/` with a `bench.gpr` project and
`src/`.  They are deliberately small and annotated so that the result is not
dominated by missing invariants.

| benchmark | theory / feature | notes |
|---|---|---|
| `01_linear_arith` | linear integer arithmetic, arrays, quantified invariants | binary search; CVC5 fails 3 quantified VCs, Z3 proves all |
| `02_nonlinear_arith` | multiplication, modulo, non-linear loop arithmetic | bounded subtypes keep overflow checks provable |
| `03_bitvectors` | modular types, shifts, masks, popcount | bit-vector reasoning without wrap-around proof |
| `04_arrays_ghost` | arrays, quantified postconditions, in-place updates | reverse, copy, max, zero |
| `05_records_variants` | records and discriminated records | bounded dimensions; variant-record case analysis |
| `06_floating_point` | scalar FP, clamping, scaling | small exact-value checks |
| `07_quantifiers` | quantified contracts and loop invariants | count/find/sort |
| `08_data_structures` | records + arrays + `'Old` | bounded stack |
| `09_fp_arithmetic` | scalar FP arithmetic, division, constant folding | no loops; exact postconditions |
| `10_fp_quantified` | quantified Float arrays, element-wise ops | targets Z3 Float32-array fixes and CVC5 MPFR folding |
| `11_memory_management` | access types, ownership moves, allocators, deallocation | resource/memory-leak checks |
| `12_control_flow` | nested loops, exits, early returns, case/elsif | statement-level control flow |
| `13_sparklib_vectors` | SPARKlib formal vectors client | local SPARKlib build in `setup.sh` |
| `14_big_reals` | exact real arithmetic mirror of `06` and `09` | `SPARK.Big_Reals` -> Why3 `real.Real`; not IEEE-754 FP |

`13_sparklib_vectors` is special: the runner detects
`<gnatprove-prefix>/include/spark`, exports `SPARKLIB_ROOT`, and runs the
benchmark's `setup.sh` once to build a local static archive from the installed
SPARKlib sources.  GNATprove then sees SPARKlib as externally built, so only
the client code is analyzed.  No installed file is modified.
`14_big_reals` also uses `SPARKLIB_ROOT` to reach `SPARK.Big_Reals`, but needs
no local library build; it maps the scalar `06`/`09` functions to exact
`real.Real` arithmetic rather than IEEE-754 FP.

`benchmarks_optional/bitvector_hard` is a deliberately difficult VC (modular
add without wrap) that can consume the full timeout on some versions.
`benchmarks_optional/fp_horner` contains a Horner overflow VC that regresses
with Z3 5.4.1 at a 20k-step limit.  Both are excluded from the default runner
and can be used when investigating a specific solver difference.

## Execution configurations

The runner records every parameter in `results/runs.jsonl`.

Fast suite (used for iteration):

```
--mode=prove --level=1 --timeout=10 --steps=20000
--counterexamples=off --proof=per_check --memlimit=2000
```

Deep suite (requested level-4 runs):

```
--mode=prove --level=4 --timeout=30 --steps=100000
--counterexamples=off --proof=per_check --memlimit=2000
```

Why both `--timeout` and `--steps`?  The timeout bounds pathological cases, but
a step limit makes "gave up" cases finish quickly and makes results less
sensitive to machine load.  The fast suite is intentionally capped so that a
new solver regression cannot stall an entire experiment.

Each run starts from a clean `obj/` directory.  Runs are sequential (no `-j`)
so that wall-clock times are comparable.

## Metrics

- **proved / unproved**: counts from the `gnatprove.out` summary table.
  `proved` is the `Provers` column (solver-proved checks); flow/trivial checks
  are separate and are included in the CSV.
- **wall seconds**: end-to-end GNATprove process time, including VC generation.
- **solver seconds sum**: sum of the per-check "max seconds" values printed by
  `--report=statistics`.  Resolution is 0.1 s, so short proofs show as 0.0.
  Use wall time for aggregate comparisons and the CSV for per-check detail.
- **max solver steps**: maximum steps reported for a successful proof.

## Caveats

- GNATprove's per-check timing is rounded to 0.1 s; the end-to-end wall time is
  more useful for solver-to-solver comparison.
- Wall time includes a fixed GNATprove/Why3 overhead of roughly 2 s per run.
- The `Per_check` mode and the 20k step limit mean that a solver which would
  eventually prove a VC may report a step-limit failure.  This is intentional:
  it keeps the suite fast and exposes differences at a realistic budget.
- Results are single-machine and not statistically robust with one repeat.
  Use `--repeats N` when a difference is close to noise.
- The new solvers are not necessarily compatible with every feature in the
  GNATprove driver; the release notes describe upstream capabilities, not a
  guarantee that SPARK uses them.

## Reproducing

```sh
./solvers/fetch_solvers.sh
./scripts/run_all.sh fast
./scripts/summarize.py --run-id <id>
```

See `README.md` for details.
