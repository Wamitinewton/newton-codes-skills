#!/usr/bin/env bash
# tech-animation init — creates brand.json interactively
# Usage: bash scripts/init.sh [path/to/brand.json]

set -e

CONFIG_PATH="${1:-./brand.json}"

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "   Tech Animation — Brand Setup"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "This creates $CONFIG_PATH with your brand."
echo "Press Enter to keep the default shown in [brackets]."
echo ""

prompt() {
  local label="$1" default="$2" varname="$3"
  printf "%-38s" "$label"
  read -r input
  printf -v "$varname" '%s' "${input:-$default}"
}

prompt "Handle (e.g. @acme, @yourname):       " "@yourname"  HANDLE
prompt "Signature text:                         " "</> yourname" SIG

echo ""
echo "── Colors ─────────────────────────────────"
echo "   Use hex codes. Defaults are a dark neon theme."
echo ""
prompt "Background (page bg):      [#07090F]  " "#07090F"  COLOR_BG
prompt "Surface 1  (card bg):      [#0F1119]  " "#0F1119"  COLOR_S1
prompt "Surface 2  (inset panels): [#1A1F2B]  " "#1A1F2B"  COLOR_S2
prompt "Border:                    [#232A3A]  " "#232A3A"  COLOR_BORDER
prompt "Accent (primary color):    [#3B82F6]  " "#3B82F6"  COLOR_ACCENT
prompt "Accent light (hover/glow): [#60A5FA]  " "#60A5FA"  COLOR_ACCENT_LIGHT
prompt "Text title:                [#FFFFFF]  " "#FFFFFF"  COLOR_TITLE
prompt "Text body:                 [#E6E6E6]  " "#E6E6E6"  COLOR_BODY
prompt "Text muted:                [#6B7A99]  " "#6B7A99"  COLOR_MUTED

echo ""
echo "── Fonts ──────────────────────────────────"
echo "   Must be available on Google Fonts."
echo ""
prompt "Heading font:      [Bricolage Grotesque]    " "Bricolage Grotesque"  FONT_HEADING
prompt "Heading weights:   [500;600;700]      " "500;600;700"    FONT_HEADING_W
prompt "Monospace font:    [JetBrains Mono]   " "JetBrains Mono" FONT_MONO
prompt "Mono weights:      [400;500;700]      " "400;500;700"    FONT_MONO_W

echo ""
echo "── Output ─────────────────────────────────"
echo ""
prompt "Output directory:  [~/tech-animations] " "~/tech-animations" OUTPUT_DIR

# Build Google Fonts URL
HEADING_SLUG=$(echo "$FONT_HEADING" | sed 's/ /+/g')
MONO_SLUG=$(echo "$FONT_MONO" | sed 's/ /+/g')
HEADING_W=$(echo "$FONT_HEADING_W" | tr ';' ',')
MONO_W=$(echo "$FONT_MONO_W" | tr ';' ',')
GFONTS_URL="https://fonts.googleapis.com/css2?family=${HEADING_SLUG}:wght@${HEADING_W}&family=${MONO_SLUG}:wght@${MONO_W}&display=swap"

cat > "$CONFIG_PATH" << JSONEOF
{
  "handle": "$HANDLE",
  "signature": "$SIG",
  "colors": {
    "bg":          "$COLOR_BG",
    "surface1":    "$COLOR_S1",
    "surface2":    "$COLOR_S2",
    "border":      "$COLOR_BORDER",
    "accent":      "$COLOR_ACCENT",
    "accentLight": "$COLOR_ACCENT_LIGHT",
    "textTitle":   "$COLOR_TITLE",
    "textBody":    "$COLOR_BODY",
    "textMuted":   "$COLOR_MUTED"
  },
  "fonts": {
    "heading":        "$FONT_HEADING",
    "headingWeights": "$FONT_HEADING_W",
    "mono":           "$FONT_MONO",
    "monoWeights":    "$FONT_MONO_W",
    "_googleFontsUrl": "$GFONTS_URL"
  },
  "output": {
    "dir": "$OUTPUT_DIR"
  }
}
JSONEOF

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "✓  Brand config written to $CONFIG_PATH"
echo ""
echo "Next steps:"
echo "  1. Ask Claude to make a 'how X works' animation"
echo "  2. Claude reads brand.json and authors the composition"
echo "  3. Run: bash scripts/render.sh <project_dir> <output_stem>"
echo ""
