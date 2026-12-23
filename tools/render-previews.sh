#!/usr/bin/env bash
# Render PDF pages to WebP images for the in-page preview on the Research page.
#   tools/render-previews.sh docs/slides.pdf [more.pdf ...]
# Writes docs/previews/<pdf name>/01.webp, 02.webp, ... (longest side 1400 px), replacing any
# earlier images for that PDF, then prints the data-count/data-size values the viewer needs.
# Needs pdftoppm (poppler-utils) and ImageMagick.
set -euo pipefail
cd "$(dirname "$0")/.."
for pdf in "$@"; do
  name=$(basename "$pdf" .pdf)
  out=docs/previews/$name
  tmp=$(mktemp -d)
  pdftoppm -png -scale-to 1400 "$pdf" "$tmp/p"
  rm -rf "$out" && mkdir -p "$out"
  i=0
  for png in "$tmp"/p-*.png; do
    i=$((i + 1))
    magick "$png" -quality 82 "$out/$(printf %02d "$i").webp"
  done
  size=$(magick identify -format '%wx%h' "$out/01.webp")
  rm -rf "$tmp"
  echo "$pdf -> $out: data-count=\"$i\" data-size=\"$size\" ($(du -sh "$out" | cut -f1))"
done
