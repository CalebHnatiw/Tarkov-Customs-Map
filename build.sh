#!/bin/sh
# Cloudflare build: puts the site under dist/Tarkov-Customs-Map so it is served at calebhnatiw.com/Tarkov-Customs-Map/
set -e
rm -rf dist && mkdir -p dist/Tarkov-Customs-Map
for f in *; do case "$f" in dist|build.sh|wrangler.jsonc|README.md|node_modules) ;; *) cp -r "$f" dist/Tarkov-Customs-Map/ ;; esac; done
