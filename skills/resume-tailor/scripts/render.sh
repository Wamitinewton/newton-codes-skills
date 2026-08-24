#!/usr/bin/env bash
# render.sh <tex-file> <output-pdf>
#
# Compiles a resume .tex to PDF with tectonic (self-contained; downloads only the
# packages the document needs). On first run, if tectonic isn't on PATH, drops a
# self-contained tectonic binary into this script's directory — no sudo, no global
# install, no full TeX Live. If that download can't run, prints an Overleaf fallback.
#
# Usage:
#   bash render.sh ./out/resume.tex ./out/resume.pdf

set -e

TEX="$1"
OUTPUT="$2"

if [[ -z "$TEX" || -z "$OUTPUT" ]]; then
  echo "Usage: render.sh <tex-file> <output-pdf>"
  exit 1
fi

if [[ ! -f "$TEX" ]]; then
  echo "Error: $TEX not found"
  exit 1
fi

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# Resolve tectonic: PATH first, then a locally-dropped binary, else install locally.
if command -v tectonic >/dev/null 2>&1; then
  TECTONIC="tectonic"
elif [[ -x "$SCRIPT_DIR/tectonic" ]]; then
  TECTONIC="$SCRIPT_DIR/tectonic"
else
  echo ""
  echo "First run — installing the LaTeX engine (tectonic, self-contained) ..."
  if ( cd "$SCRIPT_DIR" && curl --proto '=https' --tlsv1.2 -fsSL https://drop-sh.fullyjustified.net | sh ) >/dev/null 2>&1 && [[ -x "$SCRIPT_DIR/tectonic" ]]; then
    TECTONIC="$SCRIPT_DIR/tectonic"
    echo "✓ Engine ready"
    echo ""
  else
    cat <<'EOF'

Could not install tectonic automatically (no network or blocked download).
Your .tex is ready — compile it either way:

  • Overleaf:  upload the .tex, it compiles in-browser (no install).
  • Local:     install a LaTeX engine, then:
                 tectonic <file>.tex
               or  pdflatex <file>.tex   (run twice)

EOF
    exit 2
  fi
fi

mkdir -p "$(dirname "$OUTPUT")"

ABS_TEX="$(cd "$(dirname "$TEX")" && pwd)/$(basename "$TEX")"
ABS_OUT_DIR="$(cd "$(dirname "$OUTPUT")" && pwd)"
OUT_BASENAME="$(basename "$OUTPUT")"

# tectonic writes <texname>.pdf into --outdir; compile there then move to requested name.
"$TECTONIC" --chatter minimal --outdir "$ABS_OUT_DIR" "$ABS_TEX"

TEX_PDF="$ABS_OUT_DIR/$(basename "${ABS_TEX%.tex}").pdf"
if [[ "$TEX_PDF" != "$ABS_OUT_DIR/$OUT_BASENAME" ]]; then
  mv -f "$TEX_PDF" "$ABS_OUT_DIR/$OUT_BASENAME"
fi

SIZE=$(du -sh "$ABS_OUT_DIR/$OUT_BASENAME" 2>/dev/null | cut -f1)
echo "✓ $OUT_BASENAME  ($SIZE)  — PDF"
