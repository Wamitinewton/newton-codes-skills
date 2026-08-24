#!/usr/bin/env bash
# phone-test.sh <video.mp4|image.png> [timestamp]
#
# Renders a frame at the size a phone actually gives the post (390pt logical
# width) so legibility can be judged before staging, not after posting.
#
# Text below roughly 8pt at this size is decoration. In a 1080-wide canvas that
# means body copy must be >= 22px in the source composition.
#
# Writes <name>-phone.png next to the source and prints the point-size that a
# given source px height maps to, for the common sizes.

set -e

SRC="$1"
TS="${2:-}"

if [[ -z "$SRC" ]]; then
  echo "Usage: phone-test.sh <video.mp4|image.png> [timestamp]"
  exit 1
fi
if [[ ! -f "$SRC" ]]; then
  echo "Error: $SRC not found"
  exit 1
fi

DIR="$(dirname "$SRC")"
BASE="$(basename "${SRC%.*}")"
OUT="${DIR}/${BASE}-phone.png"

W=$(ffprobe -v error -select_streams v:0 -show_entries stream=width -of csv=p=0 "$SRC" | tr -d '\r\n ')
H=$(ffprobe -v error -select_streams v:0 -show_entries stream=height -of csv=p=0 "$SRC" | tr -d '\r\n ')

# Default to a late frame — the final held state is the one that must read.
if [[ -z "$TS" ]]; then
  DUR=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$SRC" 2>/dev/null | cut -d. -f1)
  if [[ -n "$DUR" && "$DUR" -gt 1 ]]; then
    TS=$((DUR - 1))
  else
    TS=0
  fi
fi

ffmpeg -loglevel error -y -ss "$TS" -i "$SRC" -frames:v 1 -vf "scale=390:-1" "$OUT"

# 390pt is the logical width a phone gives a full-bleed post.
SCALE=$(awk -v w="$W" 'BEGIN { printf "%.4f", 390 / w }')

echo ""
echo "  source     ${W}x${H}  @ t=${TS}s"
echo "  phone view 390pt wide  ->  ${OUT}"
echo ""
echo "  source px  ->  phone pt"
for PX in 10 12 16 22 26 30 48; do
  PT=$(awk -v p="$PX" -v s="$SCALE" 'BEGIN { printf "%.1f", p * s }')
  # 22px in a 1080 canvas lands at 7.94pt — that is the floor, so it must pass.
  FLAG=$(awk -v v="$PT" 'BEGIN { print (v < 7.9) ? "  <-- below the readable floor" : "" }')
  printf "  %6spx   ->  %5spt%s\n" "$PX" "$PT" "$FLAG"
done
echo ""
echo "  Open the PNG and read it. If body copy is not comfortably readable,"
echo "  fix the composition — do not stage it."
echo ""
