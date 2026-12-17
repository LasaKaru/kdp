// Renders the paperback full-wrap cover to ../final, sized from ../../print/page-count.txt.
// Usage: node render-wrap.js [white|cream]   (default white; must match the paper you pick in KDP)
const { chromium } = require('playwright');
const fs = require('fs');
const path = require('path');
const src = __dirname, out = path.join(__dirname, '..', 'final');
const pages = parseInt(fs.readFileSync(path.join(src, '..', '..', 'print', 'page-count.txt'), 'utf8'), 10);
const paper = process.argv[2] || 'white';
const base = `cover-PAPERBACK-wrap-${pages}p-${paper}`;

(async () => {
  const browser = await chromium.launch();
  const load = async (guides, scale) => {
    const p = await browser.newPage({ viewport: { width: 1200, height: 900 }, deviceScaleFactor: scale });
    await p.goto(`file://${path.join(src, 'cover-wrap.html')}?pages=${pages}&paper=${paper}&guides=${guides}`);
    await p.waitForSelector('body[data-ready="1"]', { timeout: 30000 });
    const c = await p.evaluate(() => window.COVER);
    await p.setViewportSize({ width: Math.ceil(c.width * 96), height: Math.ceil(c.height * 96) });
    await p.waitForTimeout(300);
    return [p, c];
  };

  // 1. print PDF at the exact wrap size
  const [pdfPage, c] = await load(0, 1);
  await pdfPage.pdf({ path: path.join(out, base + '.pdf'), width: c.width + 'in', height: c.height + 'in',
    printBackground: true, preferCSSPageSize: true, pageRanges: '1' });
  // Chromium rounds the page to whole CSS pixels; set the exact KDP size (points) on the page boxes.
  // The art is anchored top-left, so this only trims a sliver of bleed off the right edge.
  const { execFileSync } = require('child_process');
  execFileSync('python3', ['-c', `
import sys, pypdf
r = pypdf.PdfReader(sys.argv[1]); w = pypdf.PdfWriter()
pg = r.pages[0]; W, H = float(sys.argv[2]) * 72, float(sys.argv[3]) * 72
top = float(pg.mediabox.top)
box = pypdf.generic.RectangleObject([0, top - H, W, top])
pg.mediabox = box; pg.cropbox = box; pg.trimbox = box; pg.bleedbox = box
w.add_page(pg); w.add_metadata({'/Title': 'The Millionaire Forward Line: paperback cover', '/Author': 'Lasantha Karunarathne'})
w.write(sys.argv[1])
`, path.join(out, base + '.pdf'), String(c.width), String(c.height)]);

  // 2. layout checks against KDP's rules
  const BLEED = 0.125, spineX = BLEED + 6, frontX = spineX + c.spine;
  const barcodeTop = BLEED + 9 - 0.25 - 1.2, barcodeLeft = spineX - 0.25 - 2;
  const checks = [
    ['back copy ends above barcode area', c.backBox[3] < barcodeTop - 0.05],
    ['publisher line clear of barcode area', c.pubBox[2] < barcodeLeft - 0.05],
    ['back copy inside safe area', c.backBox[0] >= BLEED + 0.125 && c.backBox[2] <= spineX - 0.125 && c.backBox[1] >= BLEED + 0.125],
  ];
  if (c.spineBox) checks.push(
    ['spine text 0.0625 in clear of folds', c.spineBox[0] >= spineX + 0.0625 && c.spineBox[2] <= frontX - 0.0625],
    ['spine text inside top/bottom safe area', c.spineBox[1] >= BLEED + 0.125 && c.spineBox[3] <= BLEED + 9 - 0.125]);
  console.log(`pages ${pages}, paper ${paper}, spine ${c.spine.toFixed(4)} in, wrap ${c.width.toFixed(4)} x ${c.height} in`);
  for (const [name, ok] of checks) console.log((ok ? 'PASS ' : 'FAIL ') + name);

  // 3. 300 dpi preview PNG and a guides PNG for checking
  const [png] = await load(0, 300 / 96);
  await png.screenshot({ path: path.join(out, base + '-preview.png') });
  const [g] = await load(1, 1);
  await g.screenshot({ path: path.join(out, base + '-GUIDES-do-not-upload.png') });
  console.log('rendered', base + '.pdf', base + '-preview.png', base + '-GUIDES-do-not-upload.png');
  await browser.close();
  if (checks.some(([, ok]) => !ok)) process.exit(1);
})();
