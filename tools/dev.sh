#!/usr/bin/env bash
# Bilingual local preview: builds EN into _site/ and PT into _site/pt/,
# then serves the merged result. Re-run after editing to refresh.
# For live-reload while writing in EN only: bundle exec jekyll serve --livereload
set -euo pipefail
cd "$(dirname "$0")/.."

bundle exec jekyll build --destination _site
bundle exec jekyll build --config _config.yml,_config_pt.yml --destination _site/pt

echo "EN: http://localhost:4000/   PT: http://localhost:4000/pt/"
python3 -m http.server 4000 --directory _site
