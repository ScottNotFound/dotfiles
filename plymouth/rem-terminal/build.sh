#!/usr/bin/env bash
set -euo pipefail

gif=${1:-"$HOME/Downloads/sumi.rembestgirl/contents/splash/images/rem.gif"}
src=$(dirname "$(realpath "$0")")
font=/usr/share/fonts/noto/NotoSansMono-Regular.ttf

if [[ ! -r $gif || ! -r $font ]]; then
    echo "Need a readable GIF ($gif) and Noto Sans Mono ($font)." >&2
    exit 1
fi

out=$(mktemp -d "${TMPDIR:-/tmp}/rem-terminal.XXXXXXXX")
cp "$src"/rem-terminal.{script,plymouth} "$out/"
magick "$gif" -coalesce -background black -alpha remove -alpha off \
    -resize 256x256 +repage -scene 0 "$out/frame-%d.png"
frames=("$out"/frame-*.png)
if (( ${#frames[@]} != 14 )); then
    echo "Expected 14 frames, got ${#frames[@]}." >&2
    rm -r -- "$out"
    exit 1
fi

text=(-background black -font "$font" -pointsize 20)
magick "${text[@]}" -fill '#97d9ff' 'label:> disk password:' "$out/prompt.png"
magick "${text[@]}" -fill '#97d9ff' 'label:_' "$out/cursor.png"
magick "${text[@]}" -fill white 'label:*' "$out/star.png"
printf '%s\n' "$out"
