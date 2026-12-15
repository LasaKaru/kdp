// Renders every art asset to ../final. Usage: node render.js
const { chromium } = require('playwright');
const path = require('path');
const src = __dirname, out = path.join(__dirname, '..', 'final');
const jobs = [
  ['cover.html?concept=a&text=1', 'cover-A-waterline-ebook.png', 1600, 2560],
  ['cover.html?concept=a&text=0', 'cover-A-waterline-art-textfree.png', 1600, 2560],
  ['cover.html?concept=b&text=1', 'cover-B-keyhole-lens-ebook.png', 1600, 2560],
  ['cover.html?concept=b&text=0', 'cover-B-keyhole-lens-art-textfree.png', 1600, 2560],
];
const extra = process.argv.slice(2);
(async () => {
  const browser = await chromium.launch();
  for (const [page, file, w, h, transparent] of jobs.concat(require('./extra-jobs.js'))) {
    if (extra.length && !extra.some(e => file.includes(e))) continue;
    const p = await browser.newPage({ viewport: { width: w, height: h }, deviceScaleFactor: 1 });
    await p.goto('file://' + path.join(src, page));
    await p.waitForSelector('body[data-ready="1"]', { timeout: 30000 });
    await p.waitForTimeout(300);
    await p.screenshot({ path: path.join(out, file), omitBackground: !!transparent });
    console.log('rendered', file);
    await p.close();
  }
  await browser.close();
})();
