#!/usr/bin/env bash
# Build the uploadable PDF from the canonical CV.md; nothing is installed system-wide.
set -euo pipefail
cd "$(dirname "$0")"

nix shell nixpkgs#pandoc nixpkgs#python3Packages.weasyprint -c bash -c '
  set -e
  pandoc CV.md \
    --from=markdown-citations --to=html5 \
    --lua-filter=cv/filter.lua \
    --template=cv/template.html \
    --output=.cv-print.html
  weasyprint .cv-print.html Alex-Radu-CV.pdf
'
