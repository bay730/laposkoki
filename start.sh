#!/bin/sh
cd "$(dirname "$0")" || exit 1
command -v node >/dev/null || { echo "Сначала установи Node.js LTS: https://nodejs.org"; exit 1; }
[ -d node_modules ] || npm install || exit 1
npm run online
