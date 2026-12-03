#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

python3 scripts-prep.py
for file in public/examples/*.lean; do
  printf 'Checking %s\n' "$file"
  lean -DwarningAsError=true "$file"
done
