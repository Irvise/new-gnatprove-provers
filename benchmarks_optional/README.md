# Optional hard benchmarks

These projects are deliberately difficult and are **not** part of the fast
default suite.  They can consume the full per-VC timeout on some solver
versions, so they are excluded from normal runs.

| Directory | Why it is optional |
|---|---|
| `bitvector_hard` | Proving that a modular 8-bit add does not wrap is a hard bit-vector VC; older Z3 versions can spend the whole timeout. |
| `fp_horner` | Z3 5.4.1 reaches a 20k step limit on a Horner FP overflow check where 4.15.4 succeeds. |

Run them explicitly with the optional flag:

```sh
./scripts/run_all.sh fast --optional --benchmarks bitvector_hard,fp_horner
```

or directly with the installed solver:

```sh
cd benchmarks_optional/fp_horner
gnatprove -P bench.gpr --mode=prove --level=1 --timeout=30 --steps=20000 \
  --counterexamples=off --prover=cvc5
```

The default reports do not include these cases.  They are useful when
investigating a specific discrepancy between solver versions.
