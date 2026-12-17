#!/usr/bin/env python3
"""Builds the KDP paperback interior PDF for The Guest House Key.

Trim 5.5 x 8.5 in, no bleed, cream paper, black & white. Fonts are embedded.
  python3 print/build-paperback.py
Writes print/the-guest-house-key-paperback-interior.pdf and prints the page count
(the cover's spine width comes from that number: see print/build-cover.js).
"""
import glob
import html
import os
import re
import subprocess

from weasyprint import HTML

ISBN = '9798153111254'
HERE = os.path.dirname(os.path.abspath(__file__))
BOOK = os.path.dirname(HERE)
MS = os.path.join(BOOK, 'manuscript')
OUT = os.path.join(HERE, 'the-guest-house-key-paperback-interior.pdf')
ORN = os.path.join(HERE, 'img')          # ornaments flattened to grayscale on white for print


def md(text):
    """Markdown -> HTML fragment (pandoc, smart quotes already in the source)."""
    return subprocess.run(['pandoc', '-f', 'markdown', '-t', 'html', '--wrap=none'],
                          input=text, capture_output=True, text=True, check=True).stdout


def sections(path):
    """Split a Markdown file on '## ' headings -> [(title, body)]."""
    parts = re.split(r'^## (.+)$', open(path, encoding='utf-8').read(), flags=re.M)
    return [(parts[i].strip(), parts[i + 1].strip()) for i in range(1, len(parts), 2)]


def body_html(text):
    h = md(text)
    # scene breaks
    h = h.replace('<hr />', f'<div class="scene"><img src="file://{ORN}/interior-scene-break-600x150.png" alt=""></div>')
    # the camera status line that opens each chapter / the teaser
    h = re.sub(r'^<p><em>([^<]*· (?:CAM|RECORDING)[^<]*)</em></p>', r'<p class="cam">\1</p>', h, count=1, flags=re.M)
    return h


def chapter_number(title):
    m = re.match(r'Chapter (\d+): (.+)', title)
    return (m.group(1), m.group(2)) if m else (None, title)


front = dict(sections(os.path.join(MS, '00-front-matter.md')))
chapters = []
for f in sorted(glob.glob(os.path.join(MS, 'chapter-*.md'))):
    (title, text), = sections(f)
    chapters.append((title, text))
back = sections(os.path.join(MS, '99-back-matter.md'))

opener = f'<div class="ornament"><img src="file://{ORN}/interior-chapter-ornament-1500x300.png" alt=""></div>'
toc, parts = [], []

for i, (title, text) in enumerate(chapters, 1):
    num, name = chapter_number(title)
    sid = f'ch{i}'
    toc.append((sid, f'<span class="tn">{num}</span>{html.escape(name)}'))
    parts.append(f'<section class="chapter{" first" if i == 1 else ""}" id="{sid}">{opener}'
                 f'<p class="chnum">Chapter {num}</p><h1>{html.escape(name)}</h1>{body_html(text)}</section>')

for j, (title, text) in enumerate(back, 1):
    sid = f'bm{j}'
    name_html = md(title).strip()[3:-4]          # keep italics in "Sneak Peek: *The Boathouse Light*"
    toc.append((sid, name_html))
    kind = 'teaser' if title.startswith('Sneak Peek') else 'back'
    parts.append(f'<section class="chapter {kind}" id="{sid}">{opener}<h1>{name_html}</h1>{body_html(text)}</section>')

toc_html = ''.join(f'<li><a href="#{sid}">{label}</a></li>' for sid, label in toc)

dedication = body_html(front['Dedication'])
note = body_html(front['A Note Before You Begin'])

doc = f'''<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8">
<title>The Guest House Key</title>
<meta name="author" content="L.K. Vale">
<link rel="stylesheet" href="file://{HERE}/fonts/print-fonts.css">
<link rel="stylesheet" href="file://{HERE}/paperback.css">
</head><body>

<section class="front title-page">
  <p class="tp-title">The Guest<br>House Key</p>
  <p class="tp-sub">A Psychological Thriller</p>
  <div class="tp-orn">{opener}</div>
  <p class="tp-author">L.K. VALE</p>
  <p class="tp-series">The Wrackline Files · Book One</p>
</section>

<section class="front copyright">
  <p>© 2026 HELAO2 (PVT) LTD. All rights reserved.</p>
  <p>No part of this book may be reproduced, stored in a retrieval system, or transmitted in any form or by any
  means, whether electronic, mechanical, photocopying, recording, or otherwise, without the prior written
  permission of the copyright holder, except for brief quotations in a book review.</p>
  <p>This is a work of fiction. Names, characters, businesses, places, events, and incidents are either the
  products of the author’s imagination or used in a fictitious manner. Calder Harbor, Calder Ledge, and
  Wrackline House do not exist. Any resemblance to actual persons, living or dead, or to actual events is
  purely coincidental.</p>
  <p>ISBN: {ISBN}</p>
  <p>Independently published</p>
  <p>Cover design and interior ornaments by HELAO2 (PVT) LTD.</p>
  <p>First Edition</p>
</section>

<section class="front dedication">{dedication}</section>

<section class="front note"><h2>A Note Before You Begin</h2>{note}</section>

<section class="front contents"><h2>Contents</h2><ul>{toc_html}</ul></section>

{''.join(parts)}
</body></html>'''

open(os.path.join(HERE, 'paperback.html'), 'w', encoding='utf-8').write(doc)
pdf = HTML(string=doc, base_url=HERE).render()
pages = len(pdf.pages)
if pages % 2:                       # KDP prints in sheets: end on an even page count
    doc = doc.replace('</body>', '<section class="front endblank"></section></body>')
    pdf = HTML(string=doc, base_url=HERE).render()
    pages = len(pdf.pages)
pdf.write_pdf(OUT, pdf_variant=None)
print(f'pages={pages}')
print(f'wrote {OUT}')
