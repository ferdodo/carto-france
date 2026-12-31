#!/bin/sh
# Usage : fetch-region <region-geofabrik> <budget-Mo>
# Télécharge le PBF Geofabrik de la région, vérifie le MD5, ne garde que
# les objets utiles à la carte (filters.txt), retire les métadonnées
# et échoue si le résultat dépasse le budget.
# Sortie : /data/<region>.osm.pbf
set -eu

REGION="$1"
BUDGET_MB="$2"
BASE_URL="${GEOFABRIK_URL:-https://download.geofabrik.de/europe/france}"
URL="$BASE_URL/$REGION/$REGION-latest.osm.pbf"
RAW="/tmp/$REGION-raw.osm.pbf"
OUT="/data/$REGION.osm.pbf"

echo ">> Téléchargement $URL"
curl -fsSL --retry 5 --retry-delay 10 -o "$RAW" "$URL"
curl -fsSL --retry 5 -o "$RAW.md5" "$URL.md5"
echo "$(cut -d' ' -f1 "$RAW.md5")  $RAW" | md5sum -c -

echo ">> Filtrage"
grep -vE '^\s*(#|$)' /opt/carto/filters.txt > /tmp/filters.clean
osmium tags-filter "$RAW" -e /tmp/filters.clean -o /tmp/filtered.osm.pbf --overwrite
# add_metainfo=false : supprime version/timestamp/user -> fichier plus léger
osmium cat /tmp/filtered.osm.pbf -o "$OUT" \
  --output-format pbf,add_metainfo=false --overwrite
rm -f "$RAW" "$RAW.md5" /tmp/filtered.osm.pbf /tmp/filters.clean

SIZE=$(stat -c %s "$OUT")
LIMIT=$((BUDGET_MB * 1000 * 1000))
echo ">> $REGION : $((SIZE / 1000 / 1000)) Mo (budget ${BUDGET_MB} Mo)"
if [ "$SIZE" -gt "$LIMIT" ]; then
  echo "!! $REGION dépasse son budget" >&2
  exit 1
fi
