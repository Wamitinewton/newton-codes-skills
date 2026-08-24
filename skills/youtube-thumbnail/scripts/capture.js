#!/usr/bin/env node
/**
 * capture.js — screenshot an HTML file to PNG at 1280×720
 * Usage: node capture.js <html-file> <output-png>
 * Requires: playwright (installed by render.sh on first run)
 */
const { chromium } = require('playwright');
const path = require('path');

const [,, htmlFile, outputFile] = process.argv;

if (!htmlFile || !outputFile) {
  console.error('Usage: node capture.js <html-file> <output-png>');
  process.exit(1);
}

(async () => {
  const browser = await chromium.launch({ headless: true });
  const page = await browser.newPage();
  await page.setViewportSize({ width: 1280, height: 720 });

  const url = `file://${path.resolve(htmlFile)}`;
  await page.goto(url, { waitUntil: 'networkidle' });

  // Extra wait for Google Fonts to finish rendering
  await page.waitForTimeout(800);

  await page.screenshot({
    path: outputFile,
    type: 'png',
    clip: { x: 0, y: 0, width: 1280, height: 720 }
  });

  await browser.close();
  console.log(`✓ ${path.basename(outputFile)}`);
})().catch(err => {
  console.error(err.message);
  process.exit(1);
});
