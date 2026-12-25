# Alternative SMT provers from oss-cad-suite

This note records what was learned while adding the extra SMT solvers available
under `~/bin/oss-cad-suite` to the GNATprove/Why3 benchmark.  The entries are
marked `role: "alt"` in `solvers/solvers.json`; they are not downloaded by
`solvers/fetch_solvers.sh`.

## Solver capability summary

| solver | oss-cad-suite binary | SMT-LIB FP theory? | Why3 support | useful for this suite? |
|---|---|---|---|---|
| Yices 2.8.0 | `yices-smt2` | **No** | bundled `yices-smt2` driver | no: quantifier-free only, and this build lacks MCSAT/LibPoly |
| CVC4 1.9-prerelease | `cvc4` | **No** (built without SymFPU) | bundled `cvc4_17` driver | not for FP; decent on non-FP checks |
| Bitwuzla 0.9.1 | `bitwuzla` | **Yes** | custom driver in `solvers/drivers/` | yes for scalar FP; partial elsewhere |
| Boolector 3.2.4 | `boolector` | **No** in this build | no bundled Why3 driver | no |
| Z3 4.15.5 | `z3` | Yes | built-in driver | older than benchmarked Z3 4.16/5.4.1 |
| CVC5 1.0.1-dev | `cvc5` | Yes | built-in driver | older than benchmarked CVC5 1.3.2/1.4.2 |

### Yices has no floating-point theory

The installed Yices 2.8.0 binary reports its upstream revision as
`0bbc7930df25bf123361abdf3473aedc94f2afaf`.  A fresh clone of
`https://github.com/SRI-CSL/yices2.git` on 2026-12-25 had the same `HEAD`;
the latest tag is `yices-2.8.0`.  There is no newer release, branch, or build
option with SMT-LIB floating point:

- no `QF_FP` / `QF_BVFP` / `Float32` / `fp.add` support in the source;
- supported logic codes contain no FP logic;
- `(set-logic QF_FP)` gives `unknown logic: QF_FP`;
- `Float32` is an undefined sort.

The “Yices proves floating-point benchmarks” observation from FloatLib's
[`smtlib-qf-nra`](https://robertboy18.github.io/TorchLean-Verified-Examples/week-09-floatlib-benchmarks/smtlib-qf-nra/)
page is about **`QF_NRA` (nonlinear real arithmetic)**, not SMT-LIB FP.  Those
benchmarks use `Real` polynomial constraints; the “float” connection is the
FloatLib `interval` tactic, not IEEE-754 `fp.*` terms.  Yices is strong on
quantifier-free nonlinear real arithmetic (MCSAT/LibPoly), which is a
different logic from `QF_FP`.

The oss-cad-suite Yices build also reports:

```
(error "logic QF_NRA is not supported since yices was not built with mcsat support")
```

so it cannot even run the `QF_NRA` benchmarks.  The official upstream
`yices-2.8.0-x86_64-pc-linux-gnu-static-gmp.tar.gz` release includes LibPoly /
MCSAT and does support `QF_NRA`, but still does not support SMT-LIB FP.

### CVC4 build

The oss-cad-suite CVC4 1.9-prerelease binary was compiled without SymFPU.  It
rejects floating-point sorts with `Expected CVC4 to be compiled with SymFPU
support`.  It does work on non-FP VCs through the bundled `cvc4_17` driver.

### Bitwuzla custom driver

Bitwuzla has no bundled driver in the GNATprove Why3 installation and has no
`Int`/`Real` theories.  The custom driver under `solvers/drivers/` adapts the
GNATprove VCs:

- `bitwuzla_base.gen` maps Why3 `int` to signed 64-bit bit-vectors, including
  literals (`#x%16x`), arithmetic, Euclidean `div`/`mod`, comparisons and
  `abs`.
- `bitwuzla_gnatprove.drv` imports GNATprove/FP theories, preserves
  `RoundingMode` with `meta "algebraic:kept"`, runs GNATprove's transformation
  pipeline, eliminates algebraic datatypes, and removes `:pattern` triggers
  (Bitwuzla rejects them).

Results from the fast suite (`level=1`, 10 s, 20k steps, run
`20261225T183709Z-alt-fast2`):

| benchmark | Bitwuzla 0.9.1 proved | CVC4 1.9 proved | Yices 2.8 proved | Z3/CVC5 baseline |
|---|---:|---:|---:|---:|
| 01 linear arith | 25/35 | 31/35 | 1/35 | 31 / 28 |
| 02 nonlinear arith | 30/38 | 30/38 | 2/38 | 30 / 30 |
| 03 bitvectors | 2/33 | 19/33 | 1/33 | 22 / 22 |
| 04 arrays ghost | 13/64 | 58/64 | 1/64 | 58 / 58 |
| 05 records variants | 12/53 | 43/53 | 2/53 | 49 / 49 |
| 06 floating point | **19/24** | 2/24 | 2/24 | 19 / 19 |
| 07 quantifiers | 25/55 | 47/55 | 1/55 | 47 / 47 |
| 08 data structures | 4/37 | 29/37 | 0/37 | 29 / 29 |
| 09 FP arithmetic | **35/42** | 0/42 | 0/42 | 35 / 35 |
| 10 FP quantified | 10/39 | 6/39 | 6/39 | 35 / 35 |
| 11 memory management | 7/57 | 47/57 | 1/57 | 47 / 47 |
| 12 control flow | 52/70 | 63/70 | 4/70 | 63 / 63 |
| 13 SPARKlib vectors | 60/128 | 86/128 | 47/128 | 86 / 86 |

Bitwuzla matches Z3/CVC5 on both scalar FP benchmarks (`06`, `09`) with zero
unproved checks.  Its remaining gaps are:

- GNATprove's abstract array element types/uninterpreted-sort equalities hit
  Bitwuzla's `Equalities over uninterpreted sorts not yet supported`
  limitation (`10_fp_quantified` and record/array benchmarks);
- BV conversion functions (`to_uint`/`of_int`) are not wired into the custom
  driver yet (`03_bitvectors`);
- the 64-bit BV encoding of Why3 integers is an approximation for this
  solver-only experiment and is not intended as a replacement for an
  integer-capable SMT solver.

## Real-arithmetic version of the FP benchmarks

GNATprove has **no switch to reinterpret Ada `Float` as mathematical real
arithmetic**.  Ada `Float` always translates to Why3 `ieee_float.Float32` /
`fp.*` with IEEE-754 rounding, overflow, NaN and infinity semantics.

SPARK does support exact real/rational arithmetic explicitly through
`SPARK.Big_Reals` (Ada 2022 `Big_Reals`), which GNATprove translates to Why3
`real.Real`.  The committed benchmark `benchmarks/14_big_reals` mirrors the
scalar functions from `06_floating_point` and `09_fp_arithmetic` using
`Big_Real` instead of `Float`.  Its VCs are pure `Real` arithmetic with no
`Int`, no `fp.*` and no quantifiers for the scalar contracts:

- bundled Z3 4.15.4: **168 solver-proved** checks plus 11 flow/trivial (179
  total), all proved;
- bundled CVC5 1.3.2: **168 solver-proved** checks plus 11 flow/trivial,
  all proved (real arithmetic does not need SymFPU);
- CVC4 1.9: 168 solver-proved, all proved;
- Bitwuzla 0.9.1: 132/179 (its `Real` sort is unsupported by the custom
  driver, so only flow/trivial/Int-free parts are counted);
- Yices 2.8.0 (oss-cad-suite): 132/179 because the build rejects `QF_NRA`.

The generated SMT contains only `Real` arithmetic (`QF_NRA` style), so this
is a different mathematical problem: rounding, overflow, NaN, infinity and
signed zero are gone.  Run it directly with:

```sh
./scripts/run_all.sh fast --benchmarks 14_big_reals
```

Using Yices on the real variant requires the official LibPoly/MCSAT build
(the oss-cad-suite build rejects `QF_NRA`).  Even then, GNATprove introduces
universal quantifiers and uninterpreted function symbols around function
calls, so a simple `QF_NRA` Yices driver proves only the quantifier-free
contract checks unless those constructs are eliminated.

## Reproducing

```sh
./scripts/run_all.sh fast --solvers yices-2.8.0,cvc4-1.9,bitwuzla-0.9.1
./scripts/summarize.py --run-id <run-id>
```

The committed documentation is independent of local raw logs; the runner
generates workspace-local `results/runs.jsonl` and reports.
