#!/usr/bin/env bash
# formats.sh <dir-or-file> [<dir-or-file> ...]
#
# Reports which platform slots are filled and which are empty, classifying by
# PROBED DIMENSIONS rather than filename — a file called "-square" that renders
# 16:9 is reported as landscape.
#
# A missing slot is authored, never padded. Padding a 1:1 into a 9:16 slot
# renders it at ~56% width, taking body text below the readable floor.

set -e

if [[ $# -eq 0 ]]; then
  echo "Usage: formats.sh <dir-or-file> [<dir-or-file> ...]"
  exit 1
fi

# Collect candidate files
FILES=()
for arg in "$@"; do
  if [[ -d "$arg" ]]; then
    # -phone.png is an artifact this skill generates; never a deliverable.
    while IFS= read -r f; do FILES+=("$f"); done < <(
      find "$arg" -maxdepth 1 -type f \( -iname '*.mp4' -o -iname '*.mov' -o -iname '*.gif' -o -iname '*.png' -o -iname '*.jpg' \) \
        ! -iname '*-phone.png' | sort
    )
  elif [[ -f "$arg" ]]; then
    FILES+=("$arg")
  fi
done

if [[ ${#FILES[@]} -eq 0 ]]; then
  echo "No media found."
  exit 1
fi

has_landscape=0; has_square=0; has_vertical=0

printf "\n  %-38s %-11s %-10s %s\n" "FILE" "SIZE" "CLASS" "SLOT"
printf "  %s\n" "$(printf '─%.0s' {1..84})"

for f in "${FILES[@]}"; do
  W=$(ffprobe -v error -select_streams v:0 -show_entries stream=width  -of csv=p=0 "$f" 2>/dev/null | tr -d '\r\n ')
  H=$(ffprobe -v error -select_streams v:0 -show_entries stream=height -of csv=p=0 "$f" 2>/dev/null | tr -d '\r\n ')
  [[ -z "$W" || -z "$H" ]] && continue

  RATIO=$(awk -v w="$W" -v h="$H" 'BEGIN { printf "%.3f", w / h }')
  CLASS=$(awk -v r="$RATIO" 'BEGIN { print (r > 1.2) ? "landscape" : (r < 0.8) ? "vertical" : "square" }')

  case "$CLASS" in
    landscape) SLOT="LinkedIn, X";              has_landscape=1 ;;
    square)    SLOT="IG feed carousel";         has_square=1 ;;
    vertical)  SLOT="TikTok, IG Reels/Stories"; has_vertical=1 ;;
  esac

  # Flag anything narrower than the readable floor implies
  NOTE=""
  [[ "$CLASS" != "landscape" && "$W" -lt 1080 ]] && NOTE="  (under 1080 wide)"

  printf "  %-38s %-11s %-10s %s%s\n" "$(basename "$f")" "${W}x${H}" "$CLASS" "$SLOT" "$NOTE"
done

echo ""
echo "  Slots"
[[ $has_landscape -eq 1 ]] && echo "    16:9  ✓  LinkedIn, X"        || echo "    16:9  ✗  LinkedIn, X               — author 1280x720"
[[ $has_square    -eq 1 ]] && echo "    1:1   ✓  IG feed carousel"   || echo "    1:1   ✗  IG feed carousel          — author 1080x1080"
[[ $has_vertical  -eq 1 ]] && echo "    9:16  ✓  TikTok, IG Reels"   || echo "    9:16  ✗  TikTok, IG Reels          — author 1080x1920"
echo ""
echo "  Author missing cuts — never pad one aspect into another."
echo "  Then phone-test every cut before staging:"
echo "    bash \$SKILL_DIR/scripts/phone-test.sh <video.mp4>"
echo ""
