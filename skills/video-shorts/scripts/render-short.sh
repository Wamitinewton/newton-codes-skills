#!/usr/bin/env bash
# render-short.sh <video> <start> <end> <master.srt> <out.mp4> [hook] [crop]
#
# Cuts one 9:16 short from a 16:9 screencast. By default the source frame is not
# cropped: it is scaled to 1080 wide and padded into a 1080x1920 canvas on the
# brand background, with the hook line above it and burned captions below.
#
#   y=0     brand bg + hook line
#   y=560   16:9 frame (1080x608)
#   y=1168  brand bg + burned captions
#   y=1920  signature bottom-right
#
# `crop` is optional, in ffmpeg's `w:h:x:y` order. A 1280-wide screencast scaled
# to 1080 SHRINKS the code to 0.84x, which is unreadable on a phone. Cropping to
# the region that carries the code (dropping the project tree and empty gutters)
# scales it back up and fills more of the canvas. Nothing that matters is lost,
# but the region is per-video: look at a frame before choosing it.
#
# start/end accept seconds, MM:SS, or HH:MM:SS.
# Requirements: ffmpeg, python3, fontconfig

set -euo pipefail

VIDEO="${1:-}"
START="${2:-}"
END="${3:-}"
MASTER_SRT="${4:-}"
OUT="${5:-}"
HOOK="${6:-}"
CROP="${7:-}"

if [[ -z "$VIDEO" || -z "$START" || -z "$END" || -z "$MASTER_SRT" || -z "$OUT" ]]; then
  echo "Usage: render-short.sh <video> <start> <end> <master.srt> <out.mp4> [hook] [crop w:h:x:y]" >&2
  exit 2
fi

if [[ -n "$CROP" && ! "$CROP" =~ ^[0-9]+:[0-9]+:[0-9]+:[0-9]+$ ]]; then
  echo "crop must be w:h:x:y (integers), got: $CROP" >&2
  exit 2
fi

for f in "$VIDEO" "$MASTER_SRT"; do
  if [[ ! -f "$f" ]]; then
    echo "Missing input: $f" >&2
    echo "Next: run transcribe.py first to produce the .srt" >&2
    exit 1
  fi
done

SKILL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# ── brand config ──────────────────────────────────────────────────────────────
read_brand() {
  local key="$1" fallback="$2" cfg
  for cfg in "./brand.json" "$HOME/.config/tech-animation/brand.json"; do
    [[ -f "$cfg" ]] || continue
    python3 - "$cfg" "$key" "$fallback" <<'PY' && return
import json, sys
cfg, key, fallback = sys.argv[1], sys.argv[2], sys.argv[3]
try:
    data = json.load(open(cfg))
except Exception:
    print(fallback); sys.exit(0)
node = data
for part in key.split("."):
    if not isinstance(node, dict) or part not in node:
        print(fallback); sys.exit(0)
    node = node[part]
print(node if isinstance(node, str) else fallback)
PY
  done
  echo "$fallback"
}

BG=$(read_brand colors.bg "#12121f")
ACCENT=$(read_brand colors.accent "#2563eb")
SIGNATURE=$(read_brand signature "</> newton_codes")
HEADING_FONT=$(read_brand fonts.heading "DejaVu Sans")

hex_to_ass() { local h="${1#\#}"; echo "\&H00${h:4:2}${h:2:2}${h:0:2}"; }
hex_to_ff()  { local h="${1#\#}"; echo "0x${h}"; }

# ── font resolution ───────────────────────────────────────────────────────────
# fc-match silently substitutes: asking for "Bricolage Grotesque" on a box that
# lacks it returns Noto Sans with a zero exit code. Compare the resolved family
# to what we asked for, and pick the fallback deliberately instead.
resolve_font() {
  local want got
  for want in "$HEADING_FONT" "JetBrains Mono" "DejaVu Sans"; do
    [[ -n "$want" ]] || continue
    got=$(fc-match "$want" family 2>/dev/null | head -1 | sed 's/,.*//' | tr -d '\n')
    if [[ "${got,,}" == "${want,,}" ]]; then
      echo "$want"
      return
    fi
  done
  echo "DejaVu Sans"
}

FONT=$(resolve_font)
if [[ "$FONT" != "$HEADING_FONT" ]]; then
  echo "warn: '$HEADING_FONT' not installed; using '$FONT'. Install it for exact brand type." >&2
fi
FONTFILE=$(fc-match -f '%{file}' "${FONT}:bold" 2>/dev/null)
[[ -f "$FONTFILE" ]] || FONTFILE=$(fc-match -f '%{file}' "$FONT")

DUR=$(python3 -c "
import sys
def t(v):
    if ':' not in v: return float(v)
    s = 0.0
    for p in v.split(':'): s = s * 60 + float(p)
    return s
d = t(sys.argv[2]) - t(sys.argv[1])
if d <= 0: sys.exit('end must be after start')
print(f'{d:.3f}')
" "$START" "$END")

TMP=$(mktemp -d /tmp/vshort-XXXXXX)
trap 'rm -rf "$TMP"' EXIT

# The hook rides in the ASS file too, so libass wraps it inside its margins
# instead of letting a long line run off the canvas.
python3 "$SKILL_DIR/scripts/make_captions.py" \
  "$MASTER_SRT" "$START" "$END" "$TMP/clip.ass" \
  --hook "$HOOK" --font "$FONT" --accent "$ACCENT" >/dev/null

# textfile avoids escaping the signature's `</>`
printf '%s' "$SIGNATURE" > "$TMP/sig.txt"

mkdir -p "$(dirname "$OUT")"

# Fit inside 1080x860 rather than forcing width: an arbitrary crop aspect must not
# grow tall enough to collide with the caption band. Un-cropped 1280x720 still
# lands at exactly 1080x608 placed at y=560, so the default layout is unchanged.
FILTERS=""
[[ -n "$CROP" ]] && FILTERS="crop=${CROP},"
FILTERS="${FILTERS}scale=1080:860:force_original_aspect_ratio=decrease:flags=lanczos"
FILTERS="${FILTERS},pad=1080:1920:(ow-iw)/2:max(0\,(oh-ih)/2-96):color=$(hex_to_ff "$BG")"
FILTERS="${FILTERS},ass=${TMP}/clip.ass"
FILTERS="${FILTERS},drawtext=fontfile=${FONTFILE}:textfile=${TMP}/sig.txt"
FILTERS="${FILTERS}:fontcolor=$(hex_to_ff "$ACCENT"):fontsize=30:x=w-tw-40:y=h-th-40"

ffmpeg -y -v error -stats \
  -accurate_seek -ss "$START" -t "$DUR" -i "$VIDEO" \
  -vf "$FILTERS" \
  -c:v libx264 -crf 20 -preset medium -pix_fmt yuv420p \
  -c:a aac -b:a 128k -movflags +faststart \
  "$OUT"

SIZE=$(du -h "$OUT" | cut -f1)
DIMS=$(ffprobe -v error -select_streams v:0 -show_entries stream=width,height -of csv=p=0 "$OUT")
echo ""
echo "✓ $OUT  (${DIMS//,/x}, ${DUR}s, $SIZE)"
