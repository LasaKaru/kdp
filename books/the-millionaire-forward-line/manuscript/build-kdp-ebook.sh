#!/usr/bin/env bash
# Rebuilds the-millionaire-forward-line-KDP-ebook.docx (the file to upload to KDP) from the Markdown sources.
set -euo pipefail
cd "$(dirname "$0")"
{ cat 00-front-matter.md; for f in chapter-*.md 99-back-matter.md; do echo; cat "$f"; done; } > the-millionaire-forward-line-manuscript.md
tmp=$(mktemp -d)
pandoc -o "$tmp/default-ref.docx" --print-default-data-file reference.docx
python3 make-kdp-reference.py "$tmp/default-ref.docx" kdp-reference.docx
pandoc the-millionaire-forward-line-manuscript.md -f markdown -t docx --reference-doc=kdp-reference.docx \
  --lua-filter=kdp-ebook.lua -o the-millionaire-forward-line-KDP-ebook.docx
python3 - <<'PY'
from docx import Document
p = 'the-millionaire-forward-line-KDP-ebook.docx'
d = Document(p); cp = d.core_properties
cp.title, cp.author = 'The Millionaire Forward Line', 'Lasantha Karunarathne'
cp.subject = "A Small Business Owner's Field Guide to Building Real Wealth"
cp.last_modified_by, cp.comments, cp.keywords = 'HELAO2 (PVT) LTD', '', ''
d.save(p)
PY
rm -rf "$tmp"
echo "built the-millionaire-forward-line-KDP-ebook.docx"
