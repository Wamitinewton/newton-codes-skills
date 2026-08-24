#!/usr/bin/env bash
# Print inline CSS for the given icons, to paste into a self-contained composition's <style>.
# Emits the .ic base class once, then a .ic-<slug> rule per requested icon.
# Usage:  scripts/icon-css.sh rabbitmq server inbox app-window
# Slugs are filenames (without .svg) in assets/icons/{brand,concept}.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../assets/icons" && pwd)"
[ "$#" -ge 1 ] || { echo "usage: icon-css.sh <slug> [slug...]" >&2; exit 1; }
echo ".ic{-webkit-mask-repeat:no-repeat;mask-repeat:no-repeat;-webkit-mask-position:center;mask-position:center;-webkit-mask-size:contain;mask-size:contain;background-color:#E6E6E6;display:inline-block}"
for slug in "$@"; do
  f=""
  for dir in brand concept; do [ -f "$ROOT/$dir/$slug.svg" ] && f="$ROOT/$dir/$slug.svg" && break; done
  if [ -z "$f" ]; then echo "/* !! icon '$slug' not found in assets/icons */" >&2; continue; fi
  uri="data:image/svg+xml;base64,$(base64 -w0 "$f")"
  echo ".ic-${slug}{-webkit-mask-image:url(\"${uri}\");mask-image:url(\"${uri}\")}"
done
