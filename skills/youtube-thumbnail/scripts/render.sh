#!/usr/bin/env bash
# render.sh <html-file> <output-png>
#
# Screenshots an HTML thumbnail to a 1280×720 PNG.
# On first run: installs playwright npm package + downloads Chromium (~120MB, one-time).
#
# Requirements: Node.js ≥ 18
#
# Usage:
#   bash render.sh ./out/HowKafkaWorks/thumbnail.html ./out/HowKafkaWorks/thumbnail.png

set -e

HTML="$1"
OUTPUT="$2"

if [[ -z "$HTML" || -z "$OUTPUT" ]]; then
  echo "Usage: render.sh <html-file> <output-png>"
  exit 1
fi

if [[ ! -f "$HTML" ]]; then
  echo "Error: $HTML not found"
  exit 1
fi

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# ── First-run: install playwright + browser ──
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

node "$SCRIPT_DIR/capture.js" "$ABS_HTML" "$ABS_OUTPUT"

SIZE=$(du -sh "$ABS_OUTPUT" 2>/dev/null | cut -f1)
echo "✓ $(basename "$ABS_OUTPUT")  ($SIZE)  — 1280×720 PNG"
