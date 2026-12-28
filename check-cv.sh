#!/usr/bin/env bash
# Check that Alex-Radu-CV.pdf is a sound A4 PDF holding the essential parts of the CV.
# Run it after ./build-cv.sh; nothing is installed system-wide.
set -euo pipefail
cd "$(dirname "$0")"

pdf=Alex-Radu-CV.pdf
[ -s "$pdf" ] || { echo "FAIL: $pdf is missing or empty; run ./build-cv.sh first" >&2; exit 1; }

nix shell nixpkgs#poppler-utils -c bash -s "$pdf" <<'EOF'
set -euo pipefail
pdf=$1
failed=0
fail() { echo "FAIL: $*" >&2; failed=1; }

info=$(pdfinfo "$pdf") || { echo "FAIL: pdfinfo cannot read $pdf; it is not a valid PDF" >&2; exit 1; }
text=$(pdftotext -layout "$pdf" -)
urls=$(pdfinfo -url "$pdf")

grep -q '^Page size:.*(A4)' <<<"$info" || fail "page size is not A4: $(grep '^Page size:' <<<"$info")"

for words in "Alex Radu" Experience Education Certifications "Open Source" \
             Medius Expensya Waters Siemens FuelPlus; do
  grep -qiF "$words" <<<"$text" || fail "the text \"$words\" is missing"
done

for url in https://alexradu.net https://github.com/alexradunet https://www.linkedin.com/in/alexradunet/; do
  grep -qE "[[:space:]]$url\$" <<<"$urls" || fail "the link $url is missing"
done

pages=$(awk '/^Pages:/ { print $2 }' <<<"$info")
bytes=$(stat -c %s "$pdf")
[ "$failed" -eq 0 ] || { echo "$pdf failed validation" >&2; exit 1; }

echo "OK: $pdf is a valid A4 PDF, $pages pages, $bytes bytes"
if [ -n "${GITHUB_OUTPUT:-}" ]; then
  echo "pages=$pages" >> "$GITHUB_OUTPUT"
  echo "bytes=$bytes" >> "$GITHUB_OUTPUT"
fi
EOF
