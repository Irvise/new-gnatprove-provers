#!/usr/bin/env bash
# Thin wrapper around the Python driver, so common runs are one shell command.
#
#   ./scripts/run_all.sh fast     # level 1, 10 s / 20k steps
#   ./scripts/run_all.sh deep     # level 4, 30 s / 100k steps
#   ./scripts/run_all.sh quick    # level 0, 5 s / 10k steps (smoke test)
#
# Extra arguments are passed to run_benchmarks.py, e.g.
#   ./scripts/run_all.sh fast --benchmarks 01_linear_arith,03_bitvectors
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
MODE="${1:-fast}"
shift || true

PY="${PYTHON:-python3}"
if ! command -v "$PY" >/dev/null 2>&1; then
   echo "python3 is required by the parser/driver" >&2
   exit 1
fi

cd "$ROOT"
case "$MODE" in
   fast)
      exec "$PY" scripts/run_benchmarks.py --level 1 --timeout 10 --steps 20000 --tag fast-l1 "$@"
      ;;
   deep)
      exec "$PY" scripts/run_benchmarks.py --level 4 --timeout 30 --steps 100000 --tag deep-l4 "$@"
      ;;
   quick)
      exec "$PY" scripts/run_benchmarks.py --level 0 --timeout 5 --steps 10000 --tag quick "$@"
      ;;
   *)
      echo "usage: $0 {fast|deep|quick} [run_benchmarks.py options]" >&2
      exit 2
      ;;
esac
