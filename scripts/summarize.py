#!/usr/bin/env python3
"""Summarize results/runs.jsonl into CSV and Markdown.

Python is used here (rather than shell) because the source is structured
JSONL produced by run_benchmarks.py and the report needs per-benchmark
joins between old/new solver versions.

Usage:
    ./scripts/summarize.py --list-runs
    ./scripts/summarize.py                    # newest run id
    ./scripts/summarize.py --run-id 2026...   # a specific run
    ./scripts/summarize.py --all-runs
"""

from __future__ import annotations

import argparse
import csv
import json
import sys
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RUNS = ROOT / "results" / "runs.jsonl"


def load_records() -> list[dict]:
    if not RUNS.is_file():
        print(f"no results at {RUNS}; run scripts/run_benchmarks.py first", file=sys.stderr)
        return []
    out = []
    for line in RUNS.read_text().splitlines():
        line = line.strip()
        if line:
            try:
                out.append(json.loads(line))
            except json.JSONDecodeError:
                pass
    return out


def run_ids(records: list[dict]) -> list[str]:
    seen = []
    for r in records:
        rid = r["run_id"]
        if rid not in seen:
            seen.append(rid)
    return seen


def metric(rec: dict) -> dict:
    s = rec.get("summary", {})
    total = s.get("total", {})
    checks = rec.get("checks", {})
    return {
        "proved": total.get("provers", 0),
        "flow": total.get("flow", 0),
        "justified": total.get("justified", 0),
        "unproved": total.get("unproved", 0),
        "total": total.get("total", 0),
        "wall": rec.get("wall_seconds", 0.0),
        "solver_sum": checks.get("prover_seconds_sum", 0.0),
        "max_steps": checks.get("prover_steps_max", 0),
        "returncode": rec.get("returncode", 0),
    }


def clean_version(text: str) -> str:
    """Drop absolute installation paths from recorded version strings."""
    parts = [p.strip() for p in (text or "").split(" /")]
    keep = [p for p in parts if not p.startswith(("home/", "usr/", "opt/", "tmp/"))]
    return " | ".join(keep)


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--run-id")
    ap.add_argument("--all-runs", action="store_true")
    ap.add_argument("--list-runs", action="store_true")
    ap.add_argument("--csv", help="output CSV path (default results/<run>-summary.csv)")
    ap.add_argument("--md", help="output Markdown path (default results/<run>-report.md)")
    ap.add_argument("--label", help="human-readable title for the report")
    args = ap.parse_args()

    records = load_records()
    if not records:
        return 2
    ids = run_ids(records)
    if args.list_runs:
        for rid in ids:
            n = sum(1 for r in records if r["run_id"] == rid)
            print(f"{rid}  ({n} runs)")
        return 0

    if args.run_id:
        selected_ids = [args.run_id]
    elif args.all_runs:
        selected_ids = ids
    else:
        selected_ids = ids[-1:]

    selected = [r for r in records if r["run_id"] in selected_ids]
    if not selected:
        print("no matching runs", file=sys.stderr)
        return 2

    run_name = selected_ids[0] if len(selected_ids) == 1 else "all-runs"
    csv_path = Path(args.csv) if args.csv else ROOT / "results" / f"{run_name}-summary.csv"
    md_path = Path(args.md) if args.md else ROOT / "results" / f"{run_name}-report.md"

    rows = []
    for r in selected:
        m = metric(r)
        rows.append(
            {
                "run_id": r["run_id"],
                "benchmark": r["benchmark"],
                "solver": r["solver_id"],
                "tool": r["tool"],
                "version": r["version"],
                "role": r["role"],
                "repeat": r["repeat"],
                "level": r["level"],
                "timeout": r["timeout"],
                "step_limit": r["steps"],
                "proved": m["proved"],
                "flow": m["flow"],
                "justified": m["justified"],
                "unproved": m["unproved"],
                "total": m["total"],
                "wall_seconds": m["wall"],
                "solver_seconds_sum": m["solver_sum"],
                "max_solver_steps": m["max_steps"],
                "returncode": m["returncode"],
            }
        )

    csv_path.parent.mkdir(parents=True, exist_ok=True)
    with csv_path.open("w", newline="") as fh:
        w = csv.DictWriter(fh, fieldnames=list(rows[0].keys()))
        w.writeheader()
        w.writerows(rows)

    # Group by benchmark/tool and compare old vs new.  If there are
    # multiple repeats, use the median wall time and max proved count.
    grouped: dict[tuple[str, str, str], list[dict]] = defaultdict(list)
    for row in rows:
        grouped[(row["benchmark"], row["tool"], row["role"])].append(row)

    def median(vals: list[float]) -> float:
        vals = sorted(vals)
        n = len(vals)
        if n == 0:
            return 0.0
        mid = n // 2
        return vals[mid] if n % 2 else (vals[mid - 1] + vals[mid]) / 2.0

    comparisons = []
    for bench in sorted({r["benchmark"] for r in rows}):
        for tool in sorted({r["tool"] for r in rows}):
            old = grouped.get((bench, tool, "old"), [])
            new = grouped.get((bench, tool, "new"), [])
            if not old or not new:
                continue
            old_wall = median([r["wall_seconds"] for r in old])
            new_wall = median([r["wall_seconds"] for r in new])
            old_proved = max(r["proved"] for r in old)
            new_proved = max(r["proved"] for r in new)
            old_unproved = min(r["unproved"] for r in old)
            new_unproved = min(r["unproved"] for r in new)
            speedup = old_wall / new_wall if new_wall else 0.0
            comparisons.append(
                {
                    "benchmark": bench,
                    "tool": tool,
                    "old_version": old[0]["version"],
                    "new_version": new[0]["version"],
                    "old_wall": old_wall,
                    "new_wall": new_wall,
                    "speedup": speedup,
                    "old_proved": old_proved,
                    "new_proved": new_proved,
                    "proved_delta": new_proved - old_proved,
                    "old_unproved": old_unproved,
                    "new_unproved": new_unproved,
                }
            )

    lines = []
    title = args.label or run_name
    lines.append(f"# Benchmark report: {title}\n")
    lines.append(
        "Times are end-to-end `gnatprove` wall-clock seconds with one solver "
        "selected. `proved` counts solver-proved checks; flow/trivial checks "
        "are separate columns in the CSV. A speedup greater than 1 means the "
        "new version was faster.\n"
    )
    if len(selected_ids) == 1:
        sample = selected[0]
        lines.append(
            f"Configuration: level={sample['level']}, timeout={sample['timeout']}s, "
            f"step limit={sample['steps']}, counterexamples={sample.get('counterexamples', 'off')}, "
            f"gnatprove `{clean_version(sample.get('gnatprove_version', 'unknown'))}`.\n"
        )

    lines.append("## Old vs new\n")
    lines.append(
        "| benchmark | tool | old | new | old wall (s) | new wall (s) | speedup | "
        "old proved | new proved |"
    )
    lines.append("|---|---|---|---|---:|---:|---:|---:|---:|")
    for c in comparisons:
        lines.append(
            f"| {c['benchmark']} | {c['tool']} | {c['old_version']} | {c['new_version']} | "
            f"{c['old_wall']:.2f} | {c['new_wall']:.2f} | {c['speedup']:.2f}x | "
            f"{c['old_proved']} | {c['new_proved']} |"
        )

    lines.append("\n## Aggregate\n")
    for tool in sorted({c["tool"] for c in comparisons}):
        cs = [c for c in comparisons if c["tool"] == tool]
        old_wall = sum(c["old_wall"] for c in cs)
        new_wall = sum(c["new_wall"] for c in cs)
        speedup = old_wall / new_wall if new_wall else 0.0
        old_proved = sum(c["old_proved"] for c in cs)
        new_proved = sum(c["new_proved"] for c in cs)
        lines.append(
            f"- **{tool}**: old {old_wall:.2f}s, new {new_wall:.2f}s, "
            f"aggregate speedup **{speedup:.2f}x**, proved {old_proved} -> {new_proved} "
            f"(delta {new_proved - old_proved:+d})."
        )

    alt_rows = sorted(
        [r for r in rows if r["role"] not in ("old", "mid", "new")],
        key=lambda x: (x["benchmark"], x["solver"], x["repeat"]),
    )
    if alt_rows:
        lines.append("\n## Alternative solvers\n")
        lines.append(
            "| benchmark | solver | version | proved | unproved | total | wall (s) | solver sum (s) |"
        )
        lines.append("|---|---|---|---:|---:|---:|---:|---:|")
        for r in alt_rows:
            lines.append(
                f"| {r['benchmark']} | {r['tool']} | {r['version']} | "
                f"{r['proved']} | {r['unproved']} | {r['total']} | "
                f"{r['wall_seconds']:.2f} | {r['solver_seconds_sum']:.2f} |"
            )

    lines.append("\n## Per-run detail\n")
    lines.append(
        "| benchmark | solver | role | proved | unproved | total | wall (s) | solver sum (s) | max steps |"
    )
    lines.append("|---|---|---|---:|---:|---:|---:|---:|---:|")
    for r in sorted(rows, key=lambda x: (x["benchmark"], x["solver"], x["repeat"])):
        lines.append(
            f"| {r['benchmark']} | {r['solver']} | {r['role']} | {r['proved']} | "
            f"{r['unproved']} | {r['total']} | {r['wall_seconds']:.2f} | "
            f"{r['solver_seconds_sum']:.2f} | {r['max_solver_steps']} |"
        )

    md_path.write_text("\n".join(lines) + "\n")
    print(f"wrote {csv_path}")
    print(f"wrote {md_path}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
