#!/usr/bin/env bash
set -euo pipefail

test -s dist/index.html
for page in docs/index.html docs/start/index.html docs/docs/index.html; do
  test -s "$page"
  grep -Eiq '<title[>[:space:]]' "$page"
done
for asset in docs/assets/site.css docs/assets/site.js; do
  test -s "$asset"
done
