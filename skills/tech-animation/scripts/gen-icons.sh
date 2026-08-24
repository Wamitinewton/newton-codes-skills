#!/usr/bin/env bash
# Regenerate assets/icons/icons.css from every SVG in assets/icons/{brand,concept}.
# Each icon becomes a base64 data-URI mask class: .ic-<slug>
# (a separate file:// mask-image is dropped by Chromium as cross-origin, so we embed).
# This icons.css is the full reference/preview; for a self-contained composition,
# inline only the icons you use with:  scripts/icon-css.sh <slug> [slug...]
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../assets/icons" && pwd)"
OUT="$ROOT/icons.css"
{
  echo "/* Auto-generated tech-animation icon masks. Class: .ic-<slug>"
  echo "   Base class .ic sets size/position; .ic-<slug> sets the mask."
  echo "   Recolour via background-color; glow via filter:drop-shadow(...). */"
  echo ".ic{-webkit-mask-repeat:no-repeat;mask-repeat:no-repeat;-webkit-mask-position:center;mask-position:center;-webkit-mask-size:contain;mask-size:contain;background-color:#E6E6E6;display:inline-block}"
  for dir in brand concept; do
    for f in $(cd "$ROOT/$dir" 2>/dev/null && ls *.svg 2>/dev/null | sort); do
      slug="${f%.svg}"
      uri="data:image/svg+xml;base64,$(base64 -w0 "$ROOT/$dir/$f")"
      echo ".ic-${slug}{-webkit-mask-image:url(\"${uri}\");mask-image:url(\"${uri}\")}"
    done
  done
} > "$OUT"
echo "icons.css: $(grep -c '^.ic-' "$OUT") icons ($(wc -c < "$OUT") bytes)"
