#!/bin/bash
# Renders the link-preview card (scripts/og-image/card.html) to Content/Assets/images/og/kitway-<lang>.png,
# 1200 x 630, one image for each language of the site. Run it on a Mac with Google Chrome after you change
# the card, its text, the fox or the screenshots. Commit the PNG files: the deploy does not run this script.
#
#   scripts/render-og-images.sh            # every language
#   scripts/render-og-images.sh en uk      # the named languages
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
chrome="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
card="$root/scripts/og-image/card.html"
out="$root/Content/Assets/images/og"
languages=("$@")
[ ${#languages[@]} -gt 0 ] || languages=(en uk de fr es it pl pt-BR)

[ -x "$chrome" ] || { echo "error: Google Chrome not found at $chrome (set CHROME)" >&2; exit 1; }
profile="$(mktemp -d)"
trap 'rm -rf "$profile"' EXIT
mkdir -p "$out"

for lang in "${languages[@]}"; do
   [ -f "$root/Content/Assets/images/screens/$lang-light-plan.jpg" ] \
      || { echo "error: no screenshot $lang-light-plan.jpg for language $lang" >&2; exit 1; }
   target="$out/kitway-$lang.png"
   "$chrome" --headless=new --disable-gpu --hide-scrollbars --allow-file-access-from-files \
      --user-data-dir="$profile" --window-size=1200,630 --virtual-time-budget=3000 \
      --screenshot="$target" "file://$card?lang=$lang" 2>/dev/null
   size="$(sips -g pixelWidth -g pixelHeight "$target" | awk '/pixel/ {printf "%s ", $2}')"
   [ "$size" = "1200 630 " ] || { echo "error: $target is $size, expected 1200 630" >&2; exit 1; }
   echo "wrote $target"
done
