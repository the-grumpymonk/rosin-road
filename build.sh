#!/usr/bin/env bash
# Wraps index.html (an Artifact page fragment) into a full standalone document.
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p dist
out=dist/rosin-road.html
marker='<!-- /head -->'
grep -q "$marker" index.html || { echo "marker '$marker' missing from index.html" >&2; exit 1; }
{
  printf '%s\n' '<!doctype html>' '<html lang="en">' '<head>' \
    '<meta charset="utf-8">' \
    '<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">' \
    '<style>:root{padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px)}body{margin:0}img{max-width:100%}[hidden]{display:none!important}</style>'
  [[ -f art/icons/rosie.png ]] && printf '<link rel="icon" href="data:image/png;base64,%s">\n' "$(magick art/icons/rosie.png -resize 64x64 png:- | base64 -w0)"
  awk -v m="$marker" 'index($0,m){exit} {print}' index.html
  printf '%s\n' '</head>' '<body>'
  awk -v m="$marker" 'f{print} index($0,m){f=1}' index.html
  printf '%s\n' '</body>' '</html>'
} > "$out"
echo "built $out ($(wc -c < "$out") bytes)"
