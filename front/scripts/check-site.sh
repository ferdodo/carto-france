#!/usr/bin/env bash
# Vérifie que le site (site/, tuiles et fond mondial inclus) respecte les limites de
# GitHub Pages ; échoue sinon. Appelé par `npm run build` (front/package.json).
set -euo pipefail

MAX_FILE_MB=100    # GitHub refuse un fichier de plus de 100 Mo
MAX_SITE_MB=1000   # limite GitHub Pages pour un site

[ -n "$(find site/world -name '*.pbf' | head -1)" ] || { echo "!! aucune tuile .pbf dans site/world" >&2; exit 1; }
count="$(find site/tiles -name '*.pbf' | wc -l)"
biggest="$(find site -type f -exec du -b {} + | sort -n | tail -1 | cut -f1)"
total="$(du -cb site | tail -1 | cut -f1)"
echo ">> ${count} tuiles .pbf, plus gros fichier : $((biggest / 1000)) ko (max ${MAX_FILE_MB} Mo), site : $((total / 1000 / 1000)) Mo (max ${MAX_SITE_MB} Mo)"
[ "$count" -gt 0 ] || { echo "!! aucune tuile .pbf dans site/tiles" >&2; exit 1; }
[ "$biggest" -le $((MAX_FILE_MB * 1000 * 1000)) ] || { echo "!! fichier > ${MAX_FILE_MB} Mo : refusé par GitHub (limite par fichier)" >&2; exit 1; }
[ "$total" -le $((MAX_SITE_MB * 1000 * 1000)) ] || { echo "!! site > ${MAX_SITE_MB} Mo : au-delà de la limite GitHub Pages" >&2; exit 1; }
