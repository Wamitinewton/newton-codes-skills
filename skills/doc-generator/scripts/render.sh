#!/usr/bin/env bash
# render.sh <html-file> <output-pdf>
#
# Renders a brand-styled HTML document to a print-quality A4 PDF.
# On first run: installs playwright + Chromium (~120MB, one-time).
#
# Requirements: Node.js ≥ 18
#
# Usage:
#   bash render.sh ./out/mid-level-java.html ./out/mid-level-java.pdf

set -e

HTML="$1"
OUTPUT="$2"

if [[ -z "$HTML" || -z "$OUTPUT" ]]; then
  echo "Usage: render.sh <html-file> <output-pdf>"
  exit 1
fi

if [[ ! -f "$HTML" ]]; then
  echo "Error: $HTML not found"
  exit 1
fi

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

if [[ ! -d "$SCRIPT_DIR/node_modules/playwright" ]]; then
  echo ""
  echo "First run — installing renderer (playwright + Chromium, ~120MB) ..."
  cd "$SCRIPT_DIR" && npm install --silent
  npx playwright install chromium 2>&1 | grep -E '(Downloading|Installing|chromium)' || true
  echo "✓ Renderer ready"
  echo ""
fi

mkdir -p "$(dirname "$OUTPUT")"

ABS_HTML="$(cd "$(dirname "$HTML")" && pwd)/$(basename "$HTML")"
ABS_OUTPUT="$(cd "$(dirname "$OUTPUT")" && pwd)/$(basename "$OUTPUT")"

node "$SCRIPT_DIR/render-pdf.js" "$ABS_HTML" "$ABS_OUTPUT"

SIZE=$(du -sh "$ABS_OUTPUT" 2>/dev/null | cut -f1)
echo "✓ $(basename "$ABS_OUTPUT")  ($SIZE)  — A4 PDF"
