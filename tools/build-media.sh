#!/usr/bin/env bash
# Can Diversió — media pipeline
# Reads the raw originals from img/ and produces web-optimised derivatives
# inside the child theme (themes/can-diversio/assets/{img,video}).
#
# Requires: ffmpeg, ffprobe, cwebp  (brew install ffmpeg webp)
# Re-run this script after dropping new originals into img/.

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC="$ROOT/img"
THEME="$ROOT/prestashop/themes/can-diversio"
OUT_IMG="$THEME/assets/img"
OUT_VID="$THEME/assets/video"

mkdir -p "$OUT_IMG" "$OUT_VID"

# ---- source originals (do not rename these, they are the real filenames) ----
SRC_LOGO="$SRC/WhatsApp Image 2026-09-19 at 13.01.29.jpeg"
SRC_JUNGLE="$SRC/planeta-magic-les-preses-3.jpg"
SRC_BALLPIT="$SRC/planeta-magic-olot-lespreses-www.cercatot.com-11.jpg"
SRC_ENTRADA="$SRC/planeta-magic-olot-lespreses-www.cercatot.com-21.jpg"
SRC_SALA="$SRC/planeta-magic-olot-lespreses-www.cercatot.com-34.jpg"
SRC_FESTA="$SRC/WhatsApp Image 2026-09-19 at 13.03.06.jpeg"
SRC_VIDEO_PARC="$SRC/WhatsApp Video 2026-09-19 at 13.03.37.mp4"

for f in "$SRC_LOGO" "$SRC_JUNGLE" "$SRC_BALLPIT" "$SRC_ENTRADA" "$SRC_SALA" "$SRC_FESTA" "$SRC_VIDEO_PARC"; do
  [ -f "$f" ] || { echo "MISSING SOURCE: $f" >&2; exit 1; }
done

# ---------------------------------------------------------------------------
# derive <source> <basename> <width1,width2,...>
# Never upscales: a requested width larger than the source is skipped.
# Emits <basename>-<w>.jpg and <basename>-<w>.webp for every kept width.
# ---------------------------------------------------------------------------
derive() {
  local src="$1" base="$2" widths="$3"
  local srcw
  srcw="$(ffprobe -v error -select_streams v:0 -show_entries stream=width -of csv=p=0 "$src")"
  local emitted=""
  IFS=',' read -ra WS <<< "$widths"
  for w in "${WS[@]}"; do
    if [ "$w" -gt "$srcw" ]; then continue; fi
    ffmpeg -v error -y -i "$src" \
      -vf "scale=${w}:-2:flags=lanczos,unsharp=5:5:0.35:5:5:0.0" \
      -q:v 4 "$OUT_IMG/${base}-${w}.jpg"
    cwebp -quiet -q 80 -m 6 "$OUT_IMG/${base}-${w}.jpg" -o "$OUT_IMG/${base}-${w}.webp"
    emitted="$emitted $w"
  done
  # Always emit the native width if no requested width fitted.
  if [ -z "$emitted" ]; then
    ffmpeg -v error -y -i "$src" -q:v 4 "$OUT_IMG/${base}-${srcw}.jpg"
    cwebp -quiet -q 80 -m 6 "$OUT_IMG/${base}-${srcw}.jpg" -o "$OUT_IMG/${base}-${srcw}.webp"
    emitted=" $srcw"
  fi
  echo "  $base ->$emitted (source ${srcw}px)"
}

# ---------------------------------------------------------------------------
# still <video> <timestamp> <basename> <widths>
# ---------------------------------------------------------------------------
still() {
  local vid="$1" ts="$2" base="$3" widths="$4"
  local tmp="$OUT_IMG/.tmp-$base.png"
  ffmpeg -v error -y -ss "$ts" -i "$vid" -frames:v 1 "$tmp"
  derive "$tmp" "$base" "$widths"
  rm -f "$tmp"
}

echo "== photos =="
derive "$SRC_JUNGLE"  "parc-jungla"   "1600,1200,1000,720,480"
derive "$SRC_BALLPIT" "parc-boles"    "1600,1200,1000,720,480"
derive "$SRC_ENTRADA" "entrada"       "1600,1200,1000,700,480"
derive "$SRC_SALA"    "festes-sala"   "1600,1200,1000,720,480"
derive "$SRC_FESTA"   "festes-taula"  "1600,1200,1000,720,480"

echo "== logo (whitespace trimmed: bounding box measured on the original) =="
LOGO_TRIM="$OUT_IMG/.tmp-logo.png"
ffmpeg -v error -y -i "$SRC_LOGO" -vf "crop=1116:1348:240:124" "$LOGO_TRIM"
derive "$LOGO_TRIM" "logo" "512,256,128"
rm -f "$LOGO_TRIM"

echo "== stills pulled from the park video (face-free range only) =="
still "$SRC_VIDEO_PARC" 1.2 "parc-still-1" "800,480"
still "$SRC_VIDEO_PARC" 3.4 "parc-still-2" "800,480"

# PRIVACY: from about 4.8s the camera pans into the cafeteria, where adults and
# children are identifiable. The clip is cut before that point, so no face ever
# reaches the website. Do not extend the range without re-checking the frames.
echo "== hero video (parc interior pan, 0.5s -> 4.6s, no audio, no faces) =="
# h264 baseline-friendly, faststart so it starts playing before full download.
# hqdn3d removes the handheld sensor noise that was eating most of the bitrate.
# VP9 was tested here and came out LARGER than h264 at this resolution, so mp4 only.
ffmpeg -v error -y -ss 0.5 -to 4.6 -i "$SRC_VIDEO_PARC" \
  -an -c:v libx264 -profile:v high -pix_fmt yuv420p \
  -crf 31 -preset veryslow -g 60 -movflags +faststart \
  -vf "hqdn3d=3:3:6:6,scale=464:-2:flags=lanczos" \
  "$OUT_VID/hero-parc.mp4"

echo "== hero video poster =="
still "$SRC_VIDEO_PARC" 0.5 "hero-parc-poster" "800,480"

echo
echo "Done. Output:"
du -sh "$OUT_IMG" "$OUT_VID"
ls -la "$OUT_VID"
