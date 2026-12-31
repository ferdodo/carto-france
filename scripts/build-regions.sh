#!/usr/bin/env bash
# Construit les régions une à une, dans l'ordre, pour limiter la RAM.
# Usage : scripts/build-regions.sh [région...]   (sans argument : toutes les régions)
# À lancer avant `docker compose build` / `docker compose up --build` : les images
# déjà construites sont réutilisées, les régions ne sont pas reconstruites en parallèle.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

regions=(
  alsace aquitaine auvergne basse-normandie bourgogne bretagne centre
  champagne-ardenne corse franche-comte guadeloupe guyane haute-normandie
  ile-de-france languedoc-roussillon limousin lorraine martinique mayotte
  midi-pyrenees nord-pas-de-calais pays-de-la-loire picardie poitou-charentes
  provence-alpes-cote-d-azur reunion rhone-alpes
)
if [ "$#" -gt 0 ]; then
  regions=("$@")
fi

for region in "${regions[@]}"; do
  echo ">> région : $region"
  docker compose build "$region"
done
