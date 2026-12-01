#!/usr/bin/env bash
# Can Diversió — font pipeline
#
# Downloads the two web fonts the theme needs, subsets them to only what the
# site actually renders, and writes woff2 files into the child theme. The fonts
# are SELF-HOSTED: no Google Fonts request is ever made from a visitor's
# browser, so no visitor IP reaches a third party and nothing breaks offline.
#
#   Fredoka     — rounded display face for the menu (SIL Open Font License 1.1)
#   Noto Emoji  — monochrome outline emoji (SIL Open Font License 1.1)
#
# Noto Emoji is what gives the emoji that black line-art look; it is the same
# style as a monochrome emoji sprite sheet, but as real vector glyphs.
#
# Requires: curl, and a python venv with fonttools + brotli:
#   python3 -m venv /tmp/fontenv && /tmp/fontenv/bin/pip install fonttools brotli
#
# Re-run after adding a new emoji to the site, and add its codepoint to
# EMOJI_CODEPOINTS below — a glyph that is not in the subset silently falls
# back to the system emoji font.

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT="$ROOT/prestashop/themes/can-diversio/assets/fonts"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

PYBIN="${PYBIN:-/tmp/fontenv/bin/python}"
if [ ! -x "$PYBIN" ]; then
  echo "fonttools venv not found at $PYBIN" >&2
  echo "  python3 -m venv /tmp/fontenv && /tmp/fontenv/bin/pip install fonttools brotli" >&2
  exit 1
fi

mkdir -p "$OUT"

# ---------------------------------------------------------------------------
# Every emoji rendered anywhere in the theme. Keep this list in sync with the
# templates; grep for `cd-emoji` to find them all.
#   👋 qui som      🪐 planeta màgic   ✉ contacte       🎳 bolera
#   🎠 parc         🕹 arcade          🎂 festes        🐘 inflables
#   🫧 piscina boles 🏠 interior       ☕ cafeteria
# U+FE0F is the variation selector some of these carry.
# ---------------------------------------------------------------------------
EMOJI_CODEPOINTS="U+1F44B,U+1FA90,U+2709,U+FE0F,U+1F3B3,U+1F3A0,U+1F579,U+1F382,U+1F418,U+1FAE7,U+1F3E0,U+2615"

# Latin + Latin Extended-A covers Catalan and Spanish (à è í ò ú ï ü ç ñ ·).
TEXT_UNICODES="U+0000-00FF,U+0131,U+0152-0153,U+02BB-02BC,U+02C6,U+02DA,U+02DC,U+0100-017F,U+2000-206F,U+20AC,U+2122,U+2192,U+2212,U+00B7,U+FEFF,U+FFFD"

UA_LEGACY="Mozilla/5.0 (Windows NT 6.1)"   # plain UA makes Google serve ttf

fetch_ttf() {
  local family="$1" axis="$2" dest="$3"
  local css="$WORK/$family.css"
  curl -sS -m 60 -A "$UA_LEGACY" \
    "https://fonts.googleapis.com/css2?family=${family}${axis}" -o "$css"
  local url
  url="$(grep -oE 'https://[^)]+\.ttf' "$css" | head -1)"
  if [ -z "$url" ]; then
    echo "could not find a ttf url for $family" >&2
    exit 1
  fi
  curl -sS -m 120 -o "$dest" "$url"
  echo "  downloaded $(basename "$dest") ($(wc -c < "$dest" | tr -d ' ') bytes)"
}

subset() {
  local src="$1" dest="$2" unicodes="$3" extra="${4:-}"
  # shellcheck disable=SC2086
  "$PYBIN" -m fontTools.subset "$src" \
    --unicodes="$unicodes" \
    --output-file="$dest" \
    --flavor=woff2 \
    --layout-features='*' \
    --no-hinting \
    --desubroutinize \
    --drop-tables+=DSIG \
    --name-IDs='*' \
    $extra
  echo "  subset $(basename "$dest") -> $(wc -c < "$dest" | tr -d ' ') bytes"
}

echo "== Fredoka (menu display face) =="
fetch_ttf "Fredoka" ":wght@500" "$WORK/fredoka-500.ttf"
fetch_ttf "Fredoka" ":wght@600" "$WORK/fredoka-600.ttf"
subset "$WORK/fredoka-500.ttf" "$OUT/fredoka-500.woff2" "$TEXT_UNICODES"
subset "$WORK/fredoka-600.ttf" "$OUT/fredoka-600.woff2" "$TEXT_UNICODES"

echo "== Noto Emoji (monochrome outline emoji) =="
fetch_ttf "Noto+Emoji" ":wght@500" "$WORK/noto-emoji.ttf"
# Emoji fonts need the glyphs the variation selector maps to, so keep GSUB.
subset "$WORK/noto-emoji.ttf" "$OUT/noto-emoji.woff2" "$EMOJI_CODEPOINTS"

echo
echo "Done:"
ls -la "$OUT"
