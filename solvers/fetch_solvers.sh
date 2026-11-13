#!/usr/bin/env bash
# Download and unpack the SMT solvers used by the benchmark suite.
#
# All binaries are pinned by version and SHA-256 so that results can be
# reproduced on another machine.  Nothing large is stored in git: this
# script populates solvers/<tool>-<version>/.
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DL="$HERE/downloads"
mkdir -p "$DL"

FORCE=0
if [[ "${1:-}" == "--force" ]]; then
   FORCE=1
fi

# name|url|sha256
MANIFEST='
z3-4.15.4|https://github.com/Z3Prover/z3/releases/download/z3-4.15.4/z3-4.15.4-x64-glibc-2.39.zip|a41b690e89c343931471506cdc6d957b6044a200fd2d240cc017432afdff7d3e
z3-4.16.0|https://github.com/Z3Prover/z3/releases/download/z3-4.16.0/z3-4.16.0-x64-glibc-2.39.zip|7288c49a5bd6dbafd7b0b0d1f65956b91672da24b08f09242919af159be3418e
z3-5.4.1|https://github.com/Z3Prover/z3/releases/download/z3-5.4.1/z3-5.4.1-x64-glibc-2.39.zip|b548bac48ef2452b4e09ea2945cf4b011d5f43fcf39e4799df268ee7e0769d85
cvc5-1.3.2|https://github.com/cvc5/cvc5/releases/download/cvc5-1.3.2/cvc5-Linux-x86_64-static.zip|1060daaf507edef9d0a68e399cfc0e9038150bccb9e2d34d081d50a7687544d2
cvc5-1.4.2|https://github.com/cvc5/cvc5/releases/download/cvc5-1.4.2/cvc5-Linux-x86_64-static.zip|7eb18f8c814c36a46c5a7d003983e9cfbc4b0a9828d6dd596239291bd4cc61d8
'

check_sha() {
   local file="$1" want="$2" got
   got="$(sha256sum "$file" | cut -d' ' -f1)"
   if [[ "$got" != "$want" ]]; then
      echo "SHA-256 mismatch for $file" >&2
      echo "  expected: $want" >&2
      echo "  got:      $got" >&2
      exit 1
   fi
}

while IFS='|' read -r name url sha; do
   [[ -z "$name" ]] && continue
   tool="${name%%-*}"
   dest="$HERE/$name"
   exe="$dest/bin/$tool"

   if [[ -x "$exe" && $FORCE -eq 0 ]]; then
      echo "already present: $name ($($exe --version 2>&1 | head -1))"
      continue
   fi

   zip="$DL/$name.zip"
   if [[ ! -f "$zip" ]]; then
      echo "downloading $name ..."
      curl -fL --retry 3 --progress-bar -o "$zip.part" "$url"
      mv "$zip.part" "$zip"
   fi
   check_sha "$zip" "$sha"

   rm -rf "$dest"
   tmp="$(mktemp -d "$DL/extract.XXXXXX")"
   unzip -q "$zip" -d "$tmp"

   found="$(find "$tmp" -type f -name "$tool" -perm -u+x | head -1)"
   if [[ -z "$found" ]]; then
      echo "could not find '$tool' in $zip" >&2
      exit 1
   fi

   mkdir -p "$dest/bin"
   cp "$found" "$exe"
   # Keep the rest of the distribution (headers, libs, licences) for
   # completeness, but the executable above is what the suite uses.
   src_dir="$(dirname "$(dirname "$found")")"
   cp -a "$src_dir/." "$dest/"
   cp "$found" "$exe"   # cp -a may have replaced bin/
   chmod +x "$exe"
   rm -rf "$tmp"

   echo "installed $name: $($exe --version 2>&1 | head -1)"
done <<< "$MANIFEST"

echo
echo "Solver inventory:"
for d in "$HERE"/z3-* "$HERE"/cvc5-*; do
   [[ -d "$d" ]] || continue
   exe="$d/bin/$(basename "$d" | sed 's/-[0-9].*//')"
   [[ -x "$exe" ]] && printf '  %-28s %s\n' "$(basename "$d")" "$($exe --version 2>&1 | head -1)"
done
