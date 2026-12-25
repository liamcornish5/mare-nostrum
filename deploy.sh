#!/bin/bash
# Ship the game to both homes: Base44 and GitHub Pages. Run from this folder.
export PATH=/usr/local/bin:/opt/homebrew/bin:$PATH
set -e
npm run build && npx base44 site deploy -y
git add -A && git commit -q -m "${1:-Update the game}" && git push -q
echo "Live: https://splorbs-1d11a29b.base44.app and https://liamcornish5.github.io/mare-nostrum/"
