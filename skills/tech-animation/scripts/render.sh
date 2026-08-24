#!/usr/bin/env bash
# render.sh <project_dir> <output_stem> [fps]
#
# Renders a tech-animation composition into 4 outputs:
#   <stem>-landscape.mp4   1280×720  — LinkedIn, X, YouTube
#   <stem>-landscape.gif   1280×720  — X, docs, embeds
#   <stem>-square.mp4      1080×1080 — Instagram, LinkedIn square
#   <stem>-square.gif      1080×1080 — Instagram stories
#
# Requirements: npx (Node ≥18), ffmpeg
#
# Usage:
#   bash render.sh ./HowKafkaWorks/  ./output/how-kafka-works
#   bash render.sh ./HowKafkaWorks/  ./output/how-kafka-works 60
#
# The square pillarbox background is read from brand.json (looks in the
# project dir or working dir; defaults to #07090F if not found).

set -e

DIR="$1"
STEM="$2"
FPS="${3:-30}"
GIF_FPS=15

if [[ -z "$DIR" || -z "$STEM" ]]; then
  echo "Usage: render.sh <project_dir> <output_stem> [fps]"
  exit 1
fi

if [[ ! -f "$DIR/index.html" ]]; then
  echo "Error: $DIR/index.html not found"
  exit 1
fi

# Resolve background color from brand.json (checks several locations)
resolve_bg() {
  for cfg in "$DIR/../brand.json" "$(dirname "$STEM")/brand.json" "./brand.json"; do
    if [[ -f "$cfg" ]]; then
      BG=$(python3 -c "
import json, sys
try:
    d = json.load(open('$cfg'))
    print(d.get('colors', {}).get('bg', '#07090F'))
except:
    print('#07090F')
" 2>/dev/null || true)
      [[ -n "$BG" ]] && echo "$BG" && return
    fi
  done
  echo "#07090F"
}

SQUARE_BG=$(resolve_bg)
mkdir -p "$(dirname "$STEM")"

echo ""
echo "━━━ [1/4] Landscape MP4 (1280×720) ━━━"
npx --yes hyperframes render "$DIR" \
  --output "${STEM}-landscape.mp4" \
  --fps "$FPS" \
  --quality high

echo ""
echo "━━━ [2/4] Landscape GIF (${GIF_FPS}fps, two-pass palette) ━━━"
PALETTE_L="/tmp/palette-landscape-$$.png"
ffmpeg -y -i "${STEM}-landscape.mp4" \
  -vf "fps=${GIF_FPS},scale=1280:-1:flags=lanczos,palettegen=max_colors=256:stats_mode=diff" \
  "$PALETTE_L" 2>/dev/null

ffmpeg -y -i "${STEM}-landscape.mp4" -i "$PALETTE_L" \
  -filter_complex "fps=${GIF_FPS},scale=1280:-1:flags=lanczos[x];[x][1:v]paletteuse=dither=bayer:bayer_scale=5" \
  "${STEM}-landscape.gif"

echo ""
echo "━━━ [3/4] Square MP4 (1080×1080, bg: $SQUARE_BG) ━━━"
ffmpeg -y -i "${STEM}-landscape.mp4" \
  -vf "scale=1080:1080:force_original_aspect_ratio=decrease,pad=1080:1080:(ow-iw)/2:(oh-ih)/2:color=${SQUARE_BG}" \
  -c:v libx264 -crf 18 -preset fast -pix_fmt yuv420p \
  "${STEM}-square.mp4"

echo ""
echo "━━━ [4/4] Square GIF (${GIF_FPS}fps, two-pass palette) ━━━"
PALETTE_S="/tmp/palette-square-$$.png"
ffmpeg -y -i "${STEM}-square.mp4" \
  -vf "fps=${GIF_FPS},scale=1080:1080:flags=lanczos,palettegen=max_colors=256:stats_mode=diff" \
  "$PALETTE_S" 2>/dev/null

ffmpeg -y -i "${STEM}-square.mp4" -i "$PALETTE_S" \
  -filter_complex "fps=${GIF_FPS},scale=1080:1080:flags=lanczos[x];[x][1:v]paletteuse=dither=bayer:bayer_scale=5" \
  "${STEM}-square.gif"

rm -f "$PALETTE_L" "$PALETTE_S"

echo ""
echo "━━━ Done ━━━"
echo ""
for f in "${STEM}-landscape.mp4" "${STEM}-landscape.gif" "${STEM}-square.mp4" "${STEM}-square.gif"; do
  if [[ -f "$f" ]]; then
    SIZE=$(du -sh "$f" | cut -f1)
    echo "  ✓ $(basename "$f")  ($SIZE)"
  fi
done
echo ""
