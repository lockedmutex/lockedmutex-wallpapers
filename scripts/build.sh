#!/usr/bin/env zsh
set -euo pipefail

root=${0:a:h:h}
cd "$root"

if ! command -v rsvg-convert >/dev/null; then
  print -u2 "rsvg-convert is required (install librsvg)"
  exit 1
fi

typeset -a variants
variants=(flat glossy)

typeset -a resolutions
resolutions=(
  "1080p 16x10 1920 1200"
  "1080p 16x9 1920 1080"
  "1440p 16x10 2560 1600"
  "1440p 16x9 2560 1440"
  "4k 16x10 3840 2400"
  "4k 16x9 3840 2160"
  "8k 16x10 7680 4800"
  "8k 16x9 7680 4320"
)

mkdir -p freebsd

for variant in $variants; do
  for spec in $resolutions; do
    parts=(${=spec})
    label=$parts[1]
    ratio=$parts[2]
    width=$parts[3]
    height=$parts[4]

    for theme in dark light; do
      if [[ $ratio == 16x9 ]]; then
        source="src/freebsd/${variant}/wallpaper-${theme}-16x9.svg"
      else
        source="src/freebsd/${variant}/wallpaper-${theme}.svg"
      fi

      output="freebsd/freebsd-${variant}-${theme}-${label}-${ratio}.png"
      rsvg-convert -w "$width" -h "$height" "$source" -o "$output"
      print "$output  (${width}x${height})"
    done
  done
done
