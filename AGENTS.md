# Working notes for future agents

## Non-negotiable rules for this repo

1. **Do not leave timeout-prone checks in the default suite.**  A default
   benchmark must finish quickly for every solver.  Put deliberately hard VCs
   under `benchmarks_optional/` (not discovered by the runner).
2. Before adding a benchmark, run it once with the old bundled CVC5 and Z3
   using `--timeout=10 --steps=20000`.  If it takes more than ~15 s or has
   many `[TIMEOUT]` failures, fix the contracts or move it to the optional set.
3. Prefer `--steps` plus a timeout.  The step limit keeps "gave up" cases fast
   and reproducible; the timeout is only a safety net.
4. Use bounded subtypes (`subtype Index is Positive range 1 .. 1_000`) and
   bounded value subtypes.  Unbounded `Natural`/`Positive` arithmetic creates
   overflow checks that are often unprovable and look like solver failures.
5. At call sites GNATprove uses contracts, not bodies.  If a test asserts an
   exact value, the function's postcondition must state that exact value.
6. Initialize `out` array parameters with an aggregate before loops, otherwise
   "might not be initialized" noise appears.
7. Loop invariants must satisfy [INIT], [INSIDE], [AFTER], [PRESERVE]; see
   `docs/gnatprove-guide.md`.  `pragma Loop_Variant (Increases => X)` is only
   for a value that grows; use `Decreases` for a shrinking interval.

## Standard workflow

```sh
./solvers/fetch_solvers.sh
./scripts/run_all.sh fast                 # level 1, 10 s / 20k steps
./scripts/summarize.py
./scripts/run_all.sh deep                 # level 4, 30 s / 100k steps
./scripts/summarize.py
```

Add a solver by editing `solvers/solvers.json` and adding its pinned download
to `solvers/fetch_solvers.sh`.  The runner derives the `--why3-conf` entry
automatically.

## Key facts

- GNATprove ignores `PATH` for its bundled solvers.  Use `--why3-conf` with a
  custom prover entry pointing at the new binary.
- Bundled versions for GNATprove 16.1: Z3 4.15.4, CVC5 1.3.2.
- Current compared versions: Z3 5.4.1 (plus 4.16.0), CVC5 1.4.2.
- Proof levels: 0 = 1 s/cvc5, 1 = 1 s/cvc5+z3+alt-ergo, 2 = 5 s + CE,
  3 = 20 s, 4 = 60 s.  Explicit `--timeout`/`--steps` override the preset.
- `--report=statistics` gives step counts and per-check times (0.1 s
  resolution).  `-d` keeps the generated SMT files in `obj/gnatprove/`.

## Known observations from the current runs

- Z3 5.4.1 is notably faster on `02_nonlinear_arith` (about 1.9x),
  `12_control_flow` (about 2.2x) and `10_fp_quantified` (about 1.3x).
- The optional `benchmarks_optional/fp_horner` case regresses with Z3 5.4.1:
  it reaches a 20k-step limit on a Horner overflow VC where 4.15.4 succeeds.
  It is deliberately outside the fast default suite.
- Memory management (`11_memory_management`) and SPARKlib
  (`13_sparklib_vectors`) are at parity.
- CVC5 1.4.2 is at parity; CVC5 (both versions) still fails three quantified
  binary-search VCs that Z3 proves.
- `13_sparklib_vectors` needs `<prefix>/include/spark` and `gprbuild`; the
  runner sets `SPARKLIB_ROOT` and runs its `setup.sh` once.
- Aggregate wall-time changes are small because gnatprove/Why3 overhead and
  the small suite dominate.  Report per-benchmark results, not just aggregates.
