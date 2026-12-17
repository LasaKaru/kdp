// Renders every cover asset to ../final. Usage: node render.js [filter...]
const { chromium } = require('playwright');
const path = require('path');
const src = __dirname, out = path.join(__dirname, '..', 'final');
// [page, output file, width, height, format]
const jobs = [
  ['cover.html?concept=a&text=1', 'cover-A-forward-line-ebook.png', 1600, 2560, 'png'],
  ['cover.html?concept=a&text=0', 'cover-A-forward-line-art-textfree.png', 1600, 2560, 'png'],
  ['cover.html?concept=b&text=1', 'cover-B-ledger-ebook.png', 1600, 2560, 'png'],
  ['cover.html?concept=b&text=0', 'cover-B-ledger-art-textfree.png', 1600, 2560, 'png'],
  ['cover.html?concept=a&text=1', 'cover-FINAL-ebook.jpg', 1600, 2560, 'jpeg'],
];
const only = process.argv.slice(2);
(async () => {
  const browser = await chromium.launch();
  for (const [page, file, w, h, type] of jobs) {
    if (only.length && !only.some(e => file.includes(e))) continue;
    const p = await browser.newPage({ viewport: { width: w, height: h }, deviceScaleFactor: 1 });
    await p.goto('file://' + path.join(src, page));
    await p.waitForSelector('body[data-ready="1"]', { timeout: 30000 });
    await p.waitForTimeout(300);
    const opts = { path: path.join(out, file), type };
    if (type === 'jpeg') opts.quality = 95;
    await p.screenshot(opts);
    console.log('rendered', file);
    await p.close();
  }
  await browser.close();
})();
