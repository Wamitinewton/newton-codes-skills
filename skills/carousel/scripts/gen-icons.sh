#!/usr/bin/env bash
# Regenerate assets/tech_icons/icons.css from the SVGs in that folder.
# Each icon is embedded as a base64 data-URI mask so it works from file://
# and inside sandboxed renders (a separate file:// mask-image is dropped by
# Chromium as cross-origin). Run after adding or removing icons. To add one:
#   curl -s "https://cdn.jsdelivr.net/npm/simple-icons@latest/icons/<slug>.svg" \
#     > assets/tech_icons/<slug>.svg && scripts/gen-icons.sh
set -euo pipefail
DIR="$(cd "$(dirname "$0")/../assets/tech_icons" && pwd)"
OUT="$DIR/icons.css"
{
  echo "/* Auto-generated. One class per SVG, embedded as a base64 data-URI mask."
  echo "   Use with .ticon:  <i class=\"ticon i-docker\"></i>"
  echo "   Recolour:         .ticon.blue / .green / .muted / .white"
  echo "   Regenerate:       skills/carousel/scripts/gen-icons.sh */"
  for f in $(cd "$DIR" && ls *.svg | sort); do
    slug="${f%.svg}"
    b64=$(base64 -w0 "$DIR/$f")
    uri="data:image/svg+xml;base64,${b64}"
    echo ".i-${slug}{-webkit-mask-image:url(\"${uri}\");mask-image:url(\"${uri}\")}"
  done
} > "$OUT"
echo "icons.css: $(grep -c '^.i-' "$OUT") classes ($(wc -c < "$OUT") bytes)"
