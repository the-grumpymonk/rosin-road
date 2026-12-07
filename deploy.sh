#!/usr/bin/env bash
# Self-checks, builds, and publishes dist/rosin-road.html to the gh-pages branch (GitHub Pages).
set -euo pipefail
cd "$(dirname "$0")"
node selfcheck.js index.html >/dev/null
./build.sh
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
cp dist/rosin-road.html "$tmp/index.html"; touch "$tmp/.nojekyll"
git -C "$tmp" init -q -b gh-pages
git -C "$tmp" add -A
git -C "$tmp" commit -qm "Deploy $(git rev-parse --short HEAD)"
git -C "$tmp" push -qf "$(git remote get-url origin)" gh-pages
echo "deployed: https://the-grumpymonk.github.io/rosin-road/"
