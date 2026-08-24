/* ============================================================
   Slide renderer — Playwright + ImageMagick.
   Usage:
     node render.mjs <slides.html> <out-dir>
   Renders every slide (content + auto outro) to
   <out-dir>/slide-NN.png @2x, then bundles a PDF.
   Canvas defaults to a 1080x1350 carousel; a 16:9 session deck
   overrides it with <body data-w="1920" data-h="1080" data-pdf="deck.pdf">.
   ============================================================ */
import { chromium } from 'playwright';
import { pathToFileURL } from 'node:url';
import { spawnSync } from 'node:child_process';
import { mkdirSync, readdirSync } from 'node:fs';
import { resolve, join } from 'node:path';

const [, , slidesArg, outArg] = process.argv;
if (!slidesArg || !outArg) {
  console.error('usage: node render.mjs <slides.html> <out-dir>');
  process.exit(1);
}
const slidesPath = resolve(slidesArg);
const outDir = resolve(outArg);
mkdirSync(outDir, { recursive: true });
const baseUrl = pathToFileURL(slidesPath).href;

const browser = await chromium.launch();
const probe = await browser.newPage();
await probe.goto(baseUrl, { waitUntil: 'domcontentloaded' });
const canvas = await probe.evaluate(() => ({
  w: parseInt(document.body.dataset.w, 10) || 1080,
  h: parseInt(document.body.dataset.h, 10) || 1350,
  pdf: document.body.dataset.pdf || 'carousel.pdf',
}));
await probe.close();

const page = await browser.newPage({
  viewport: { width: canvas.w, height: canvas.h },
  deviceScaleFactor: 2,
});

await page.goto(`${baseUrl}?s=1`, { waitUntil: 'networkidle' });
const total = await page.evaluate(() => window.__slideCount || document.querySelectorAll('.slide').length);

for (let i = 1; i <= total; i++) {
  await page.goto(`${baseUrl}?s=${i}`, { waitUntil: 'networkidle' });
  await page.evaluate(() => document.fonts.ready);
  const nn = String(i).padStart(2, '0');
  await page.screenshot({ path: join(outDir, `slide-${nn}.png`) });
}
await browser.close();

// bundle PDF (LinkedIn carousels upload as a document)
const pngs = readdirSync(outDir).filter((f) => /^slide-\d+\.png$/.test(f)).sort();
const pdf = join(outDir, canvas.pdf);
const magick = spawnSync('convert', [...pngs.map((f) => join(outDir, f)), pdf], { stdio: 'ignore' });
const pdfOk = magick.status === 0;

console.log(`Rendered ${total} slides -> ${outDir}`);
console.log(pdfOk ? `PDF: ${pdf}` : 'PDF skipped (ImageMagick `convert` not found)');
