# Fond de carte mondial terre/mer, basse précision : terres émergées de
# Natural Earth (1:10M, domaine public) découpées en tuiles vectorielles
# statiques /world/{z}/{x}/{y}.pbf (non compressées, zooms 0 à 6 ; au-delà
# MapLibre agrandit les tuiles du zoom 6). Couche unique `land`.
# Indépendant des régions : se reconstruit en quelques secondes.
FROM ghcr.io/osgeo/gdal:ubuntu-small-latest AS build
ARG NE_URL=https://naciscdn.org/naturalearth/10m/physical/ne_10m_land.zip
ARG NE_SHA256=e547d749445eaa0964aba76738090ec88f5e63c4585122170f98c67a7ea922dc
ARG MAXZOOM=6
WORKDIR /work
# Téléchargement vérifié (SHA-256 figé) par BuildKit
ADD --checksum=sha256:${NE_SHA256} ${NE_URL} land.zip
RUN ogr2ogr -f MVT world /vsizip/land.zip/ne_10m_land.shp \
      -nln land -select featurecla \
      -dsco FORMAT=DIRECTORY -dsco COMPRESS=NO -dsco TILE_EXTENSION=pbf \
      -dsco MINZOOM=0 -dsco MAXZOOM=${MAXZOOM} \
 && rm -f land.zip world/metadata.json \
 && echo ">> $(find world -name '*.pbf' | wc -l) tuiles .pbf, $(du -sh world | cut -f1)"

# Image finale : uniquement l'arborescence /world/{z}/{x}/{y}.pbf
FROM scratch
COPY --from=build /work/world/ /world/
