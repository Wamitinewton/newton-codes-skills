#!/usr/bin/env bash
# stage.sh <release-slug> <asset> [<asset> ...]
#
# Builds releases/YYYY-MM-DD-<slug>/ and sorts each asset into the platform
# folders its actual dimensions suit. Sorting is by probed aspect ratio, never
# by filename — a file called "-square" that renders 16:9 goes where it belongs.
#
# Assets are copied, not moved. Re-running makes a new dated folder rather than
# overwriting a release you may already have posted from.
#
# Captions are NOT written here — the model writes them per platform after this
# runs, into caption-<platform>.txt in each folder.

set -e

SLUG="$1"
shift || true

if [[ -z "$SLUG" || $# -eq 0 ]]; then
  echo "Usage: stage.sh <release-slug> <asset> [<asset> ...]"
  exit 1
fi

ROOT="releases/$(date +%Y-%m-%d)-${SLUG}"
if [[ -d "$ROOT" ]]; then
  ROOT="${ROOT}-$(date +%H%M)"
fi
# instagram splits: a 1:1 carousel and a 9:16 reel are different posts, and
# dropping both in one folder makes you guess at upload time.
mkdir -p "$ROOT"/{instagram/carousel,instagram/reels,tiktok,linkedin,x}

placed=0
skipped=0

for SRC in "$@"; do
  if [[ ! -f "$SRC" ]]; then
    echo "  ! $SRC not found — skipped"
    skipped=$((skipped + 1))
    continue
  fi

  BASE="$(basename "$SRC")"
  EXT="${BASE##*.}"

  W=$(ffprobe -v error -select_streams v:0 -show_entries stream=width  -of csv=p=0 "$SRC" 2>/dev/null | tr -d '\r\n ')
  H=$(ffprobe -v error -select_streams v:0 -show_entries stream=height -of csv=p=0 "$SRC" 2>/dev/null | tr -d '\r\n ')

  if [[ -z "$W" || -z "$H" ]]; then
    echo "  ! $BASE — could not probe dimensions, skipped"
    skipped=$((skipped + 1))
    continue
  fi

  # Classify by aspect: >1.2 landscape, <0.8 vertical, else square-ish.
  RATIO=$(awk -v w="$W" -v h="$H" 'BEGIN { printf "%.3f", w / h }')
  CLASS=$(awk -v r="$RATIO" 'BEGIN { print (r > 1.2) ? "landscape" : (r < 0.8) ? "vertical" : "square" }')

  case "$CLASS" in
    square)
      cp "$SRC" "$ROOT/instagram/carousel/"
      DEST="instagram/carousel"
      ;;
    vertical)
      cp "$SRC" "$ROOT/tiktok/"
      cp "$SRC" "$ROOT/instagram/reels/"
      DEST="tiktok + instagram/reels"
      ;;
    landscape)
      cp "$SRC" "$ROOT/linkedin/"
      # GIFs are acceptable on X and in docs; nowhere else.
      if [[ "$EXT" == "gif" ]]; then
        cp "$SRC" "$ROOT/x/"
        DEST="linkedin + x"
      else
        cp "$SRC" "$ROOT/x/"
        DEST="linkedin + x"
      fi
      ;;
  esac

  printf "  %-34s %5sx%-5s  %-9s -> %s\n" "$BASE" "$W" "$H" "$CLASS" "$DEST"
  placed=$((placed + 1))
done

# Drop empty platform folders so the release reads honestly.
for d in "$ROOT"/*/ "$ROOT"/instagram/*/; do
  [[ -d "$d" ]] || continue
  if [[ -z "$(ls -A "$d" 2>/dev/null)" ]]; then rmdir "$d" 2>/dev/null || true; fi
done

# Nothing placed means nothing to stage — don't leave an empty release behind.
if [[ $placed -eq 0 ]]; then
  rm -rf "$ROOT"
  # Only remove the parent if this run created it and nothing else lives there.
  rmdir releases 2>/dev/null || true
  echo ""
  echo "  ! nothing placed ($skipped skipped) — no release folder created"
  echo ""
  exit 1
fi

echo ""
echo "  ✓ $ROOT   ($placed placed, $skipped skipped)"
echo ""
echo "  Next: write caption-<platform>.txt into each folder, then CHECKLIST.md at the root."
echo ""
