#!/usr/bin/env python3
"""Embed art/icons/*.png into index.html as small WebP data URIs.

Rewrites the block between /* ICONS:start */ and /* ICONS:end */.
Run after regenerating any icon:  python3 art/embed.py && ./build.sh
"""
import base64, pathlib, re, subprocess

ROOT = pathlib.Path(__file__).resolve().parent.parent
SIZE = 144  # shown at up to 68 CSS px, so this stays sharp on 2x screens

parts = []
for png in sorted((ROOT / 'art' / 'icons').glob('*.png')):
    webp = subprocess.run(
        ['magick', str(png), '-resize', f'{SIZE}x{SIZE}', '-define', 'webp:alpha-quality=90', '-quality', '86', 'webp:-'],
        check=True, capture_output=True).stdout
    parts.append(f"{png.stem}:'data:image/webp;base64,{base64.b64encode(webp).decode()}'")

block = '/* ICONS:start */var ICON_IMG={' + ',\n'.join(parts) + '};/* ICONS:end */'
page = ROOT / 'index.html'
html = page.read_text()
new, n = re.subn(r'/\* ICONS:start \*/.*?/\* ICONS:end \*/', lambda m: block, html, flags=re.S)
if n != 1:
    raise SystemExit('ICONS markers not found exactly once in index.html')
page.write_text(new)
print(f'embedded {len(parts)} icons, {len(block)//1024} KB')
