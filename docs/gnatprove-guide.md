# GNATprove / SPARK proof-execution guide (working notes)

This is a distilled reference for running and tuning GNATprove proofs.  It is
based on the SPARK User's Guide (release 28.0w, 2026-11-12) and the GNATprove
16.1 command-line help installed in this environment.  It is committed here so
that future benchmark work does not have to rediscover the flags and common
pitfalls.

## 1. Analysis modes

`--mode=` selects the analysis:

| mode | what it does |
|---|---|
| `check` | fast partial SPARK legality check |
| `check_all` / `stone` | full SPARK legality check |
| `flow` / `bronze` | flow analysis + initialization |
| `prove` | proof of run-time checks and contracts (includes flow) |
| `all` (default) | flow analysis and proof |

For solver benchmarking use `--mode=prove`: this is the part that invokes the
SMT solvers.  Flow and initialization checks are not prover checks and appear
in different columns of `gnatprove.out`.

## 2. Proof levels

`--level` is a preset for several lower-level switches:

| level | provers | timeout | memlimit | counterexamples |
|---|---|---|---|---|
| 0 | cvc5 | 1 s | 1000 MB | off |
| 1 | cvc5, z3, altergo | 1 s | 1000 MB | off |
| 2 | cvc5, z3, altergo | 5 s | 1000 MB | on |
| 3 | cvc5, z3, altergo | 20 s | 2000 MB | on |
| 4 | cvc5, z3, altergo | 60 s | 2000 MB | on |

Explicit `--prover`, `--timeout`, `--steps`, `--proof`, `--memlimit` and
`--counterexamples` override the level preset.  Command-line switches override
project-file switches; file-specific switches override project-wide switches.

Important: levels 3 and 4 are not "better defaults".  The guide recommends
raising the level only when a failure message says a limit was reached.
Levels 3/4 without user guidance mostly waste wall-clock time.

## 3. Resource limits

- `--timeout=N` is a **per-VC** timeout in seconds, not a global limit.
- `--steps=N` is a **per-VC** prover step limit (0 means unlimited).
- `--steps` is preferable for reproducible results across machines and load.
- If neither `--steps` nor `--timeout` is set (directly or through `--level`),
  a default of 100 steps is used.
- For benchmarking, use both: a modest timeout as a safety net and a step limit
  to stop heuristic dead ends quickly.

## 4. Proof modes (`--proof`)

- `per_check` (default): one VC per source check.
- `per_path`: one VC per path to the check; usually much more expensive but can
  help difficult checks.
- `progressive`: try the whole VC first, then split into paths for the
  unproved parts.

The qualifier `:all` or `:lazy` controls whether proof stops at the first
unproved formula (`lazy`, default) or continues to identify all unproved
formulas (`all`, useful for manual proof).  Example: `--proof=progressive:all`.

## 5. Parallelism and speed

- `-j N` runs compilation/proof in parallel; `-j0` uses all cores.  This affects
  wall time, not proof results.
- `--no-loop-unrolling` avoids expensive unrolling of simple `for` loops.
- `--no-inlining` avoids contextual analysis of local subprograms without
  contracts.
- `--counterexamples=off` is worthwhile unless investigating a failed proof.
- `--replay` reuses stored successful proofs (with slightly higher limits) and
  is much faster re-verification; it ignores user limits.
- `--function-sandboxing=off` removes guards for infeasible contracts when all
  relevant code is in SPARK (use with care).
- `--memcached-server` shares proof results through a cache.

## 6. Writing loop invariants

A good invariant satisfies four properties:

1. **INIT** - provable in the first iteration.
2. **INSIDE** - strong enough to prove checks inside the loop.
3. **AFTER** - strong enough to prove checks and the postcondition after the loop.
4. **PRESERVE** - provable for an arbitrary iteration, assuming it held before.

Practical rules from the guide:

- Put the invariant at the end of the loop body when possible; it then sits next
  to the implicit exit test and is easier to relate to the postcondition.
- Quantify over the prefix the loop has already processed, e.g.
  `for all K in A'First .. Pos => A (K) /= I`.
- State an explicit property rather than relying on the prover to derive it from
  a stronger but indirect invariant.  The binary-search example in the guide
  replaces "A is sorted + bounds" by the direct prefix properties:
  `for all Index in A'First .. Left - 1 => A (Index) < I` and
  `for all Index in A'Range => (if Index > Right then I < A (Index))`.
- For loops that modify composites, also describe the parts that are not
  modified, otherwise the prover assumes they may change.
- Use `pragma Loop_Variant` to prove termination; an incorrect direction
  (`Increases` versus `Decreases`) produces a "loop variant might fail".
- Use `Loop_Entry` and delta aggregates for "unchanged since loop entry"
  properties.
- For array component/element iterators (`for ... of ...`), rewrite to an index
  loop; the implicit cursor cannot be mentioned in invariants.

## 7. Investigating unproved checks

The suffix on the failure message matters:

- `provers reached time limit` - the resource limit was reached.  Raising the
  timeout/level may help.
- `provers gave up` - an internal heuristic stopped; raising limits usually
  will not help.  Try a different prover, splitting (`--proof`), or a stronger
  contract/invariant.

Known automatic-prover limitations called out by the guide:

- floating-point arithmetic, especially with many operations or non-linear
  operations (multiplication, division, exponentiation);
- non-linear arithmetic (multiplication, division, modulo, exponentiation);
- properties requiring mathematical induction (e.g. recursive sums).

Useful diagnostics:

- `--report=statistics` shows steps and the most difficult proved checks.
- `-d` keeps generated proof files; they are written under
  `obj/gnatprove/<file>_<line>_<col>_<check>_<n>.smt2` (for cvc5/z3).
- `-v` logs which proof files are produced.
- `--limit-line=file:line`, `--limit-subp=file:line`, `--limit-region` and
  `--limit-name` narrow a run to one check or subprogram.
- `.spark` files in `obj/gnatprove/` are machine-readable (JSON) results, and
  `why3session`/session files can be replayed.

## 8. Contracts and annotations that keep proofs fast

- Bound scalar parameters with subtypes or preconditions.  Unbounded
  `Natural`/`Positive` arithmetic creates overflow checks that are often
  unprovable and make the prover look slow.
- Make postconditions exact where practical, e.g.
  `Post => F'Result = X + Y` instead of only a range bound.  At call sites
  GNATprove uses the contract, not the body, so a weak postcondition makes
  later assertions unprovable.
- Avoid unconstrained array bounds in index arithmetic.  Use a bounded index
  subtype (`subtype Index is Positive range 1 .. 1_000`) when the benchmark is
  about arithmetic rather than about arbitrary bounds.
- Initialize `out` array parameters with an aggregate (`A := (others => 0)`)
  before a loop that assigns every element; this removes "might not be
  initialized" noise.
- Split a genuinely hard property into a separate optional benchmark; do not
  leave it in the default suite where it consumes the full timeout on every
  solver.

## 9. Recommended benchmark configuration

For this repository:

- fast suite: `--level=1 --timeout=10 --steps=20000 --counterexamples=off
  --proof=per_check`, one solver at a time.
- deep suite: `--level=4 --timeout=30 --steps=100000 --counterexamples=off`.
- sequential execution (no `-j`) for comparable timings; use `-j` only for
  interactive iteration.

## 9. Memory management and SPARKlib

SPARK supports access types, allocators and explicit deallocation, but under an
ownership policy:

- An access value has exactly one owner.  Assignment moves ownership; the
  source becomes inaccessible.  Borrowing is temporary and cannot be stored in
  a data structure.
- Pointer structures must be trees/lists: no cycles and no sharing.  For
  sharing or cycles, use array indices or `SPARK.Pointers` from SPARKlib.
- `Ada.Unchecked_Deallocation` is supported.  GNATprove checks pointer
  dereferences and reports "absence of resource or memory leak" (and
  "resource or memory leak might occur") for scope exits, assignments over
  owned values, and deallocations.
- Avoid `'Old` applied through an access dereference in contracts
  (`Y.all'Old`); SPARK rejects this as introducing aliasing.  Instead take a
  value snapshot before the operation or return values through ordinary
  parameters.
- The `ug__access*` examples in the GNATprove installation are a compact
  reference for legal moves, deallocation and leak diagnostics.

SPARKlib is shipped as sources plus project templates, not as a ready-built
library.  To analyze a client:

- build a local `sparklib.gpr` (or copy `sparklib.gpr.templ`) with a local
  `Object_Dir`/`Library_Dir`;
- for GNATprove, mark the library `Externally_Built` so only the client is
  analyzed;
- make the sources available through `SPARKLIB_ROOT` (this repository's
  `13_sparklib_vectors` does exactly that).

## 10. Sources

- SPARK User's Guide 28.0w, "How to Run GNATprove", "How to Speed Up a Run of
  GNATprove", "How to Write Loop Invariants", "How to Investigate Unproved
  Checks", "Understanding Proof Strategies":
  <https://docs.adacore.com/spark2014-docs/html/ug/en/source/how_to_run_gnatprove.html>
- Command-line invocation reference:
  <https://docs.adacore.com/spark2014-docs/html/ug/en/appendix/command_line_invocation.html>
- Project attributes:
  <https://docs.adacore.com/spark2014-docs/html/ug/en/appendix/project_attributes.html>
- Full PDF (release 28.0w, 2026-11-12):
  <https://docs.adacore.com/spark2014-docs/pdf/spark2014_ug.pdf>
- Installed help: `gnatprove --help` (FSF 16.1.0).
