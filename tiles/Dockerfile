# 1) Fusion de toutes les régions filtrées en un seul PBF France (<= 800 Mo)
FROM osmium AS merge
ARG MAX_TOTAL_MB=800
COPY --from=alsace /alsace.osm.pbf ./regions/
COPY --from=aquitaine /aquitaine.osm.pbf ./regions/
COPY --from=auvergne /auvergne.osm.pbf ./regions/
COPY --from=basse-normandie /basse-normandie.osm.pbf ./regions/
COPY --from=bourgogne /bourgogne.osm.pbf ./regions/
COPY --from=bretagne /bretagne.osm.pbf ./regions/
COPY --from=centre /centre.osm.pbf ./regions/
COPY --from=champagne-ardenne /champagne-ardenne.osm.pbf ./regions/
COPY --from=corse /corse.osm.pbf ./regions/
COPY --from=franche-comte /franche-comte.osm.pbf ./regions/
COPY --from=guadeloupe /guadeloupe.osm.pbf ./regions/
COPY --from=guyane /guyane.osm.pbf ./regions/
COPY --from=haute-normandie /haute-normandie.osm.pbf ./regions/
COPY --from=ile-de-france /ile-de-france.osm.pbf ./regions/
COPY --from=languedoc-roussillon /languedoc-roussillon.osm.pbf ./regions/
COPY --from=limousin /limousin.osm.pbf ./regions/
COPY --from=lorraine /lorraine.osm.pbf ./regions/
COPY --from=martinique /martinique.osm.pbf ./regions/
COPY --from=mayotte /mayotte.osm.pbf ./regions/
COPY --from=midi-pyrenees /midi-pyrenees.osm.pbf ./regions/
COPY --from=nord-pas-de-calais /nord-pas-de-calais.osm.pbf ./regions/
COPY --from=pays-de-la-loire /pays-de-la-loire.osm.pbf ./regions/
COPY --from=picardie /picardie.osm.pbf ./regions/
COPY --from=poitou-charentes /poitou-charentes.osm.pbf ./regions/
COPY --from=provence-alpes-cote-d-azur /provence-alpes-cote-d-azur.osm.pbf ./regions/
COPY --from=reunion /reunion.osm.pbf ./regions/
COPY --from=rhone-alpes /rhone-alpes.osm.pbf ./regions/
RUN total=$(du -cb regions/*.osm.pbf | tail -1 | cut -f1) \
 && echo ">> Total PBF régions : $((total / 1000 / 1000)) Mo (max ${MAX_TOTAL_MB} Mo)" \
 && { [ "$total" -le $((MAX_TOTAL_MB * 1000 * 1000)) ] || { echo "!! Total > ${MAX_TOTAL_MB} Mo : resserrer osmium/filters.txt" >&2; exit 1; }; } \
 && osmium merge regions/*.osm.pbf -o france.osm.pbf -f pbf,add_metainfo=false \
 && rm -rf regions

# 2) Génération des tuiles vectorielles (couches + zooms 0-14) : une tuile
#    Mapbox Vector Tile par fichier, arborescence {z}/{x}/{y}.pbf
FROM ghcr.io/systemed/tilemaker:master AS tiles
WORKDIR /work
COPY --from=merge /data/france.osm.pbf ./
COPY config.json process.lua ./
RUN mkdir tiles \
 && /usr/src/app/tilemaker --input france.osm.pbf --output tiles \
      --config config.json --process process.lua --store /tmp/store \
 && rm -rf /tmp/store france.osm.pbf \
 && echo ">> $(find tiles -name '*.pbf' | wc -l) tuiles .pbf"

# 3) Image finale : uniquement l'arborescence /tiles/{z}/{x}/{y}.pbf, servie
#    telle quelle par le front (fichiers statiques, aucun serveur de tuiles).
FROM scratch
COPY --from=tiles /work/tiles/ /tiles/
