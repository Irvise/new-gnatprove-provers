#!/usr/bin/env python3
"""Run the gnatprove benchmark matrix against multiple Z3/CVC5 versions.

Each (benchmark, solver, repeat) run is executed in a clean object directory
and the full gnatprove output is kept under results/raw/<run-id>/.
A machine-readable record is appended to results/runs.jsonl.

Examples:
    ./scripts/run_benchmarks.py --list
    ./scripts/run_benchmarks.py --repeats 3
    ./scripts/run_benchmarks.py --benchmarks 01_linear_arith,03_bitvectors
    ./scripts/run_benchmarks.py --solvers z3-4.15.4,z3-5.4.1
"""

from __future__ import annotations

import argparse
import json
import os
import re
import shutil
import subprocess
import sys
import time
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
BENCH_ROOT = ROOT / "benchmarks"
SOLVERS_JSON = ROOT / "solvers" / "solvers.json"
RESULTS = ROOT / "results"


# ---------------------------------------------------------------------------
# Output parsing
# ---------------------------------------------------------------------------

SUMMARY_HEADER = "SPARK Analysis results"
CATEGORY_NAMES = {
    "Data Dependencies",
    "Flow Dependencies",
    "Initialization",
    "Non-Aliasing",
    "Run-time Checks",
    "Assertions",
    "Functional Contracts",
    "LSP Verification",
    "Termination",
    "Concurrency",
    "Total",
}

CHECK_RE = re.compile(
    r"\((?P<prover>[^():]+): (?P<vcs>\d+) VC in max "
    r"(?P<seconds>[\d.]+) seconds and (?P<steps>\d+) step"
)
ISSUE_RE = re.compile(r"^(?P<level>medium|high|low|warning): ")
MAX_STEPS_RE = re.compile(r"max steps used for successful proof:\s*(\d+)")


def _cell_int(cell: str) -> int:
    cell = cell.strip()
    if cell == "." or cell == "":
        return 0
    m = re.search(r"\d+", cell)
    return int(m.group(0)) if m else 0


def parse_summary(out_text: str) -> dict:
    """Parse the summary table printed by gnatprove --report=statistics."""
    categories: dict[str, dict[str, int]] = {}
    max_steps = 0
    in_table = False

    for raw in out_text.splitlines():
        line = raw.rstrip()
        if SUMMARY_HEADER in line:
            in_table = True
            continue
        if in_table:
            stripped = line.strip()
            if not stripped:
                if categories:
                    in_table = False
                continue
            if set(stripped) <= {"-"}:
                continue
            parts = re.split(r"\s{2,}", stripped)
            if len(parts) == 6 and parts[0] in CATEGORY_NAMES:
                name, total, flow, provers, justified, unproved = parts
                categories[name] = {
                    "total": _cell_int(total),
                    "flow": _cell_int(flow),
                    "provers": _cell_int(provers),
                    "justified": _cell_int(justified),
                    "unproved": _cell_int(unproved),
                }
                continue
            # The header row and prose after the table end the table.
            if categories:
                in_table = False

    m = MAX_STEPS_RE.search(out_text)
    if m:
        max_steps = int(m.group(1))

    return {
        "categories": categories,
        "total": categories.get("Total", {}),
        "max_steps": max_steps,
    }


def parse_checks(log_text: str) -> dict:
    """Aggregate the per-check prover statistics printed on stdout."""
    entries = []
    for line in log_text.splitlines():
        m = CHECK_RE.search(line)
        if not m:
            continue
        entries.append(
            {
                "prover": m.group("prover").strip(),
                "vcs": int(m.group("vcs")),
                "seconds": float(m.group("seconds")),
                "steps": int(m.group("steps")),
            }
        )

    issues = [line for line in log_text.splitlines() if ISSUE_RE.match(line)]
    by_prover: dict[str, dict[str, float]] = {}
    for e in entries:
        b = by_prover.setdefault(
            e["prover"], {"vcs": 0, "seconds": 0.0, "steps": 0, "calls": 0}
        )
        b["vcs"] += e["vcs"]
        b["seconds"] += e["seconds"]
        b["steps"] = max(b["steps"], e["steps"])
        b["calls"] += 1

    return {
        "prover_calls": len(entries),
        "prover_vcs": sum(e["vcs"] for e in entries),
        "prover_seconds_sum": round(sum(e["seconds"] for e in entries), 3),
        "prover_steps_max": max((e["steps"] for e in entries), default=0),
        "issue_lines": len(issues),
        "by_prover": by_prover,
    }


# ---------------------------------------------------------------------------
# Setup helpers
# ---------------------------------------------------------------------------

def load_solvers() -> list[dict]:
    data = json.loads(SOLVERS_JSON.read_text())
    solvers = data["solvers"]
    for s in solvers:
        exe = Path(os.path.expandvars(s["executable"])).expanduser()
        if not exe.is_absolute():
            exe = ROOT / exe
        s["path"] = exe.resolve()
        s["shortcut"] = re.sub(r"[^A-Za-z0-9_]", "_", s["id"])
    return solvers


def discover_benchmarks(include_optional: bool = False) -> list[Path]:
    found = sorted(p for p in BENCH_ROOT.glob("*/bench.gpr") if p.is_file())
    if include_optional:
        opt_root = ROOT / "benchmarks_optional"
        found += sorted(p for p in opt_root.glob("*/bench.gpr") if p.is_file())
    return found


def write_why3_conf(solver: dict, dest: Path) -> None:
    exe = str(solver["path"])
    args = " ".join(solver["args"])
    step_prefix = " ".join(solver["steps_prefix"])
    cmd = " ".join(p for p in (exe, args, "%f") if p)
    cmd_steps = " ".join(p for p in (exe, step_prefix, args, "%f") if p)
    driver = solver.get("driver_path") or solver["driver"]
    if solver.get("driver_path"):
        driver = str((ROOT / driver).resolve())
    content = (
        "# Generated by scripts/run_benchmarks.py -- do not edit.\n"
        "[prover]\n"
        f'name = "{solver["id"]}"\n'
        f'shortcut = "{solver["shortcut"]}"\n'
        f'command = "{cmd}"\n'
        f'command_steps = "{cmd_steps}"\n'
        f'driver = "{driver}"\n'
        f'version = "{solver["version"]}"\n'
    )
    dest.write_text(content)


def get_gnatprove_version() -> str:
    try:
        out = subprocess.run(
            ["gnatprove", "--version"],
            capture_output=True, text=True, timeout=30,
        )
        # Keep the human-readable version lines; drop solver inventory lines
        # that start with absolute installation paths.
        lines = [line.strip() for line in out.stdout.splitlines() if line.strip()]
        keep = [line for line in lines if not line.startswith("/")]
        return " | ".join(keep) or "unknown"
    except Exception:
        return "unknown"


def find_sparklib_root() -> Path | None:
    """Locate include/spark inside the GNATprove installation."""
    override = os.environ.get("SPARKLIB_ROOT")
    if override:
        path = Path(override).expanduser()
        if path.is_dir():
            return path.resolve()
    exe = shutil.which("gnatprove")
    if not exe:
        return None
    prefix = Path(exe).resolve().parent.parent
    candidate = prefix / "include" / "spark"
    return candidate if candidate.is_dir() else None


# ---------------------------------------------------------------------------
# Main
# ---------------------------------------------------------------------------

def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--benchmarks", default="all",
                    help="comma-separated benchmark directory names, or 'all'")
    ap.add_argument("--solvers", default="all",
                    help="comma-separated solver ids, or 'all'")
    ap.add_argument("--repeats", type=int, default=1)
    ap.add_argument("--level", type=int, default=1,
                    help="gnatprove proof level (default: 1)")
    ap.add_argument("--timeout", type=int, default=10,
                    help="per-VC timeout in seconds (default: 10)")
    ap.add_argument("--steps", type=int, default=20_000,
                    help="per-VC step limit, 0 = unlimited (default: 20000)")
    ap.add_argument("--memlimit", type=int, default=2000,
                    help="prover memory limit in MB (default: 2000)")
    ap.add_argument("--proof", default="per_check",
                    choices=["per_check", "per_path", "progressive"])
    ap.add_argument("--counterexamples", default="off",
                    choices=["on", "off"])
    ap.add_argument("--run-id", default=None)
    ap.add_argument("--tag", default="")
    ap.add_argument("--list", action="store_true",
                    help="list available benchmarks and solvers")
    ap.add_argument("--optional", action="store_true",
                    help="also include benchmarks_optional/* in --list and the matrix")
    args = ap.parse_args()

    benchmarks = discover_benchmarks(include_optional=args.optional)
    solvers = load_solvers()

    if args.list:
        print("Benchmarks:")
        for p in benchmarks:
            print(f"  {p.parent.name}")
        print("Solvers:")
        for s in solvers:
            ok = "ok" if s["path"].is_file() else "MISSING"
            print(f"  {s['id']:<14} {s['role']:<4} {s['path']}  [{ok}]")
        return 0

    if args.benchmarks != "all":
        wanted = set(args.benchmarks.split(","))
        benchmarks = [p for p in benchmarks if p.parent.name in wanted]
        missing = wanted - {p.parent.name for p in benchmarks}
        if missing:
            print(f"unknown benchmarks: {', '.join(sorted(missing))}", file=sys.stderr)
            return 2

    if args.solvers != "all":
        wanted = set(args.solvers.split(","))
        solvers = [s for s in solvers if s["id"] in wanted]
        missing = wanted - {s["id"] for s in solvers}
        if missing:
            print(f"unknown solvers: {', '.join(sorted(missing))}", file=sys.stderr)
            return 2

    for s in solvers:
        if not s["path"].is_file():
            print(f"missing solver {s['id']} at {s['path']}", file=sys.stderr)
            print("run solvers/fetch_solvers.sh first", file=sys.stderr)
            return 2

    run_id = args.run_id or (
        datetime.now(timezone.utc).strftime("%Y%m%dT%H%M%SZ")
        + (f"-{args.tag}" if args.tag else "")
    )
    raw_dir = RESULTS / "raw" / run_id
    work_dir = RESULTS / "work" / run_id
    raw_dir.mkdir(parents=True, exist_ok=True)
    work_dir.mkdir(parents=True, exist_ok=True)
    RESULTS.mkdir(parents=True, exist_ok=True)

    confs = {}
    for s in solvers:
        conf = work_dir / f"why3-{s['shortcut']}.conf"
        write_why3_conf(s, conf)
        confs[s["id"]] = conf

    gnatprove_version = get_gnatprove_version()
    sparklib_root = find_sparklib_root()
    run_env = os.environ.copy()
    if sparklib_root is not None:
        run_env.setdefault("SPARKLIB_ROOT", str(sparklib_root))

    # Optional per-benchmark setup (e.g. building a local SPARKlib archive).
    for bench in benchmarks:
        setup = bench.parent / "setup.sh"
        if setup.is_file():
            if sparklib_root is None:
                print(
                    f"{bench.parent.name}: cannot find SPARKlib sources "
                    "(set SPARKLIB_ROOT to <gnatprove>/include/spark)",
                    file=sys.stderr,
                )
                return 2
            print(f"setup: {bench.parent.name} ... ", end="", flush=True)
            try:
                proc = subprocess.run(
                    ["bash", str(setup)], cwd=bench.parent, env=run_env,
                    capture_output=True, text=True,
                )
            except Exception as exc:  # noqa: BLE001
                print(f"failed ({exc})")
                return 2
            if proc.returncode != 0:
                print("failed")
                print(proc.stdout + proc.stderr, file=sys.stderr)
                return 2
            print("ok")

    runs_path = RESULTS / "runs.jsonl"
    total_runs = len(benchmarks) * len(solvers) * args.repeats
    n = 0

    print(f"run id: {run_id}")
    print(f"gnatprove: {gnatprove_version}")
    print(f"matrix: {len(benchmarks)} benchmarks x {len(solvers)} solvers "
          f"x {args.repeats} repeats = {total_runs} runs")
    print(f"budget: level={args.level} timeout={args.timeout}s "
          f"steps={args.steps} memlimit={args.memlimit}MB "
          f"counterexamples={args.counterexamples}")
    print()

    for repeat in range(1, args.repeats + 1):
        for bench in benchmarks:
            bench_name = bench.parent.name
            bench_dir = bench.parent
            for s in solvers:
                n += 1
                tag = f"{bench_name}__{s['id']}__r{repeat}"
                log_path = raw_dir / f"{tag}.log"
                out_path = raw_dir / f"{tag}.out"

                obj = bench_dir / "obj"
                if obj.exists():
                    shutil.rmtree(obj)

                cmd = [
                    "gnatprove",
                    "-P", "bench.gpr",
                    "--mode=prove",
                    f"--level={args.level}",
                    f"--timeout={args.timeout}",
                    f"--steps={args.steps}",
                    f"--memlimit={args.memlimit}",
                    f"--proof={args.proof}",
                    f"--counterexamples={args.counterexamples}",
                    f"--prover={s['shortcut']}",
                    f"--why3-conf={confs[s['id']]}",
                    "--report=statistics",
                ]

                print(f"[{n}/{total_runs}] {tag} ... ", end="", flush=True)
                t0 = time.monotonic()
                try:
                    proc = subprocess.run(
                        cmd, cwd=bench_dir, capture_output=True, text=True,
                        env=run_env, timeout=None,
                    )
                    stdout, stderr = proc.stdout, proc.stderr
                    rc = proc.returncode
                except KeyboardInterrupt:
                    raise
                except Exception as exc:  # noqa: BLE001
                    stdout, stderr = "", f"runner exception: {exc}\n"
                    rc = -1
                wall = time.monotonic() - t0

                log_text = stdout + ("\n" + stderr if stderr else "")
                log_path.write_text(log_text)

                out_text = ""
                gp_out = bench_dir / "obj" / "gnatprove" / "gnatprove.out"
                if gp_out.is_file():
                    out_text = gp_out.read_text(errors="replace")
                    out_path.write_text(out_text)

                summary = parse_summary(out_text)
                checks = parse_checks(log_text)
                rec = {
                    "run_id": run_id,
                    "timestamp": datetime.now(timezone.utc).isoformat(),
                    "gnatprove_version": gnatprove_version,
                    "benchmark": bench_name,
                    "solver_id": s["id"],
                    "tool": s["tool"],
                    "version": s["version"],
                    "role": s["role"],
                    "repeat": repeat,
                    "level": args.level,
                    "timeout": args.timeout,
                    "steps": args.steps,
                    "memlimit": args.memlimit,
                    "proof": args.proof,
                    "counterexamples": args.counterexamples,
                    "wall_seconds": round(wall, 3),
                    "returncode": rc,
                    "summary": summary,
                    "checks": checks,
                    "log": str(log_path.relative_to(ROOT)),
                    "out": str(out_path.relative_to(ROOT)) if out_text else None,
                    "why3_conf": str(confs[s["id"]].relative_to(ROOT)),
                }
                with runs_path.open("a") as fh:
                    fh.write(json.dumps(rec) + "\n")

                tot = summary["total"]
                print(
                    f"{tot.get('provers', 0)}/{tot.get('total', 0)} proved, "
                    f"{tot.get('unproved', 0)} unproved, "
                    f"wall {wall:.2f}s, "
                    f"solver-sum {checks['prover_seconds_sum']:.2f}s, "
                    f"steps {checks['prover_steps_max']}"
                )

    print()
    print(f"records appended to {runs_path}")
    print(f"raw logs in {raw_dir}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
