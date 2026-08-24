#!/usr/bin/env bash
# mux-audio.sh <video.mp4> <audio.(mp3|wav|m4a)> <out.mp4> [gain_dB]
#
# Mixes a voiceover or licensed music bed onto a silent render.
#
# Only use this for audio the user owns or has licensed. Platform in-app audio
# is licensed for on-platform use; a track burned into an uploaded file is not,
# and can still be Content-ID flagged. Default output for IG/TikTok is silent.
#
#   gain_dB  optional, negative to duck a music bed under a voiceover.
#            0 for voiceover (default), -18 to -12 for music behind speech.
#
# Video is stream-copied, so there is no second-generation quality loss.
# Audio is trimmed to the video length, faded in 0.5s and out 1.0s.

set -e

VIDEO="$1"
AUDIO="$2"
OUT="$3"
GAIN="${4:-0}"

if [[ -z "$VIDEO" || -z "$AUDIO" || -z "$OUT" ]]; then
  echo "Usage: mux-audio.sh <video.mp4> <audio.(mp3|wav|m4a)> <out.mp4> [gain_dB]"
  exit 1
fi
for f in "$VIDEO" "$AUDIO"; do
  if [[ ! -f "$f" ]]; then echo "Error: $f not found"; exit 1; fi
done

DUR=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$VIDEO")
if [[ -z "$DUR" ]]; then echo "Error: could not read duration of $VIDEO"; exit 1; fi

# Fade out over the last second; clamp so very short clips still work.
FADE_OUT_START=$(awk -v d="$DUR" 'BEGIN { s = d - 1.0; print (s < 0) ? 0 : s }')

ffmpeg -loglevel error -y \
  -i "$VIDEO" -i "$AUDIO" \
  -filter_complex "[1:a]volume=${GAIN}dB,afade=t=in:st=0:d=0.5,afade=t=out:st=${FADE_OUT_START}:d=1.0,apad[a]" \
  -map 0:v -map "[a]" \
  -c:v copy -c:a aac -b:a 192k \
  -shortest \
  "$OUT"

OUT_DUR=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$OUT")
SIZE=$(du -h "$OUT" | cut -f1)

echo ""
echo "  ✓ $(basename "$OUT")  ($SIZE, ${OUT_DUR}s, gain ${GAIN}dB)"
echo "    video stream-copied · audio AAC 192k · fade 0.5s in / 1.0s out"
echo ""
