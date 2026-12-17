#!/usr/bin/env bash
# Builds the 6 x 9 in paperback interior PDF from the Markdown manuscript.
# Usage:  print/build-print.sh                      (no ISBN line on the copyright page)
#         ISBN=979-8-XXXXXXXXX print/build-print.sh  (prints "ISBN: ..." on the copyright page)
set -euo pipefail
cd "$(dirname "$0")"
M=../manuscript
{ cat $M/00-front-matter.md; for f in $M/chapter-*.md $M/99-back-matter.md; do echo; cat "$f"; done; } > $M/the-millionaire-forward-line-manuscript.md
pandoc $M/the-millionaire-forward-line-manuscript.md -f markdown -t html5 -s \
  --lua-filter=print.lua --css=print.css --metadata pagetitle='The Millionaire Forward Line' \
  --metadata lang=en -o interior.html
python3 - <<'PY'
import weasyprint
html = open('interior.html').read()
doc = weasyprint.HTML(string=html, base_url='.').render()
if len(doc.pages) % 2:   # KDP prints in pairs: end on an even page with a blank verso
    html = html.replace('</body>', '<div style="break-before: page; page: front"></div></body>')
    doc = weasyprint.HTML(string=html, base_url='.').render()
doc.write_pdf('the-millionaire-forward-line-paperback-interior.pdf')
n = len(doc.pages)
open('page-count.txt', 'w').write(f'{n}\n')
print(f'built the-millionaire-forward-line-paperback-interior.pdf: {n} pages, 6 x 9 in')
PY
[ -z "${ISBN:-}" ] && echo "note: no ISBN given, so the copyright page has no ISBN line. Rebuild with ISBN=... once KDP assigns one."
true
