#!/usr/bin/env bash
# Build the local SPARKlib static library used by the client benchmark.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
: "${SPARKLIB_ROOT:?SPARKLIB_ROOT must point at <gnatprove>/include/spark}"
gprbuild -P sparklib.gpr -j0 -p -q
