// node render-cover.js <url> <out.png> <width> <height> <deviceScaleFactor>
const { chromium } = require('playwright');
(async () => {
  const [url, out, w, h, dsf] = process.argv.slice(2);
  const browser = await chromium.launch();
  const p = await browser.newPage({ viewport: { width: +w, height: +h }, deviceScaleFactor: +dsf });
  await p.goto(url);
  await p.waitForSelector('body[data-ready="1"]', { timeout: 120000 });
  await p.waitForTimeout(500);
  await p.screenshot({ path: out, clip: { x: 0, y: 0, width: +w, height: +h } });
  await browser.close();
})();
