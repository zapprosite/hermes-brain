#!/usr/bin/env bash
set -euo pipefail

repo_root="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
cd "$repo_root"

mkdir -p audits
ts="$(date -u +%Y%m%d-%H%M%S)"
out_file="audits/generated-$ts.md"

{
  echo "# Readonly Audit $ts"
  echo
  echo "## Pwd"
  echo
  echo '```'
  pwd
  echo '```'
  echo
  echo "## Git Status"
  echo
  echo '```'
  git status --short 2>&1 || true
  echo '```'
  echo
  echo "## Git Log"
  echo
  echo '```'
  git log --oneline -3 2>&1 || true
  echo '```'
  echo
  echo "## Tree"
  echo
  echo '```'
  find . -maxdepth 3 -not -path './.git/*' | sort
  echo '```'
} >"$out_file"

printf '%s\n' "$out_file"
