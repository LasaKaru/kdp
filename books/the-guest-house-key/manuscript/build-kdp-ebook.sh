#!/usr/bin/env bash
# Rebuilds the-guest-house-key-KDP-ebook.docx (the file to upload to KDP) from the Markdown sources.
set -euo pipefail
cd "$(dirname "$0")"
{ cat 00-front-matter.md; for f in chapter-*.md 99-back-matter.md; do echo; cat "$f"; done; } > the-guest-house-key-manuscript.md
tmp=$(mktemp -d)
pandoc -o "$tmp/default-ref.docx" --print-default-data-file reference.docx
python3 make-kdp-reference.py "$tmp/default-ref.docx" kdp-reference.docx
pandoc the-guest-house-key-manuscript.md -f markdown -t docx --reference-doc=kdp-reference.docx \
  --lua-filter=kdp-ebook.lua -o the-guest-house-key-KDP-ebook.docx
python3 - <<'PY'
from docx import Document
p = 'the-guest-house-key-KDP-ebook.docx'
d = Document(p); cp = d.core_properties
cp.title, cp.author, cp.subject = 'The Guest House Key', 'L.K. Vale', 'A Psychological Thriller'
cp.last_modified_by, cp.comments, cp.keywords = 'HELAO2 (PVT) LTD', '', ''
d.save(p)
PY
rm -rf "$tmp"
echo "built the-guest-house-key-KDP-ebook.docx"
