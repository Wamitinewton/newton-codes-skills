#!/usr/bin/env node
/**
 * render-pdf.js — render an HTML file to a print-quality PDF.
 * Usage: node render-pdf.js <html-file> <output-pdf>
 * Uses the page's @page CSS for size and margins (preferCSSPageSize).
 */
const { chromium } = require('playwright');
const path = require('path');

const [, , htmlFile, outputFile] = process.argv;

if (!htmlFile || !outputFile) {
  console.error('Usage: node render-pdf.js <html-file> <output-pdf>');
  process.exit(1);
}

(async () => {
  const browser = await chromium.launch({ headless: true });
  const page = await browser.newPage();

  const url = `file://${path.resolve(htmlFile)}`;
  await page.goto(url, { waitUntil: 'networkidle' });

  // Let Google Fonts settle before laying out for print.
  await page.waitForTimeout(800);
  await page.emulateMedia({ media: 'print' });

  await page.pdf({
    path: outputFile,
    printBackground: true,
    preferCSSPageSize: true,
  });

  await browser.close();
  console.log(`✓ ${path.basename(outputFile)}`);
})().catch((err) => {
  console.error(err.message);
  process.exit(1);
});
