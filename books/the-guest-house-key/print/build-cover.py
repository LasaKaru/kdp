#!/usr/bin/env python3
"""Builds the KDP paperback full-wrap cover PDF.

  python3 print/build-cover.py <page_count> [cream|white]
Spine width = pages x 0.0025 in (cream) or 0.002252 in (white), as in KDP's cover calculator.
Writes print/the-guest-house-key-paperback-cover.pdf (600 dpi, exact size, no guides)
and print/the-guest-house-key-paperback-cover-GUIDES.png (preview with trim/spine/barcode guides).
"""
import os
import subprocess
import sys

from PIL import Image

Image.MAX_IMAGE_PIXELS = None
HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(os.path.dirname(HERE), 'art', 'src')
pages = int(sys.argv[1])
paper = sys.argv[2] if len(sys.argv) > 2 else 'cream'
spine = pages * (0.0025 if paper == 'cream' else 0.002252)
DPI = 600
W_IN, H_IN = 0.125 * 2 + 5.5 * 2 + spine, 8.5 + 0.25
W, H = round(W_IN * DPI), round(H_IN * DPI)
front_w = round((0.125 + 5.5) * DPI)
print(f'pages={pages} paper={paper} spine={spine:.4f}in  cover={W_IN:.4f} x {H_IN} in  = {W} x {H} px @ {DPI} dpi')


def render(url, out, w, h, dsf):
    subprocess.run(['node', os.path.join(HERE, 'render-cover.js'), url, out, str(w), str(h), str(dsf)], check=True)


# 1. front panel: the eBook design at 2x, cropped from 1:1.6 to the 5.625 x 8.75 in front panel
full = os.path.join(SRC, 'front-print-full.png')
render(f'file://{SRC}/cover.html?concept=b&text=1', full, 1600, 2560, 2)
im = Image.open(full).convert('RGB')
crop_h = round(im.width * H_IN / (0.125 + 5.5))
top = (im.height - crop_h) // 2
im.crop((0, top, im.width, top + crop_h)).resize((front_w, H), Image.LANCZOS).save(os.path.join(SRC, 'front-print.png'))

# 2. full wrap at 600 dpi (page laid out at 300 px/in, rendered at 2x)
vw, vh = -(-W // 2), H // 2
wrap_png = os.path.join(HERE, 'cover-wrap-600dpi.png')
render(f'file://{SRC}/cover-wrap.html?spine={spine:.5f}', wrap_png, vw, vh, 2)
wrap = Image.open(wrap_png).convert('RGB').crop((0, 0, W, H))
pdf = os.path.join(HERE, 'the-guest-house-key-paperback-cover.pdf')
wrap.save(pdf, 'PDF', resolution=DPI, quality=95)
wrap.resize((W // 4, H // 4), Image.LANCZOS).save(os.path.join(HERE, 'the-guest-house-key-paperback-cover-preview.jpg'), quality=90)
os.remove(wrap_png)

# 3. guides preview (never upload this one)
g = os.path.join(HERE, 'the-guest-house-key-paperback-cover-GUIDES.png')
render(f'file://{SRC}/cover-wrap.html?spine={spine:.5f}&guides=1', g, vw, vh, 0.5)
print('wrote', pdf)
