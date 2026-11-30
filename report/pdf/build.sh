#!/usr/bin/env bash
# Builds report/pdf/out/report.pdf from the section files in report/sections, in file-name order.
# Needs pandoc and typst.
set -euo pipefail

cd "$(git rev-parse --show-toplevel)"
here=report/pdf
out=$here/out
rm -rf "$out"
mkdir -p "$out"

: > "$out/body.typ"
for section in report/sections/[0-9]*.md; do
  pandoc "$section" --from markdown --to typst --lua-filter "$here/report.lua" --wrap none --columns 100000 >> "$out/body.typ"
  printf '\n' >> "$out/body.typ"
done

typst compile --root . --ignore-system-fonts "$here/report.typ" "$out/report.pdf"
echo "Built $out/report.pdf"
