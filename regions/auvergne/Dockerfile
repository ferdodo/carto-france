# auvergne : ~150 Mo bruts chez Geofabrik, garde-fou 60 Mo
# (la limite réelle, 800 Mo au total, est vérifiée dans tiles/Dockerfile).
# Le PBF brut ne quitte jamais l'étape de build ; l'image finale ne contient
# que le PBF filtré.
FROM osmium AS build
RUN fetch-region auvergne 60

FROM scratch
COPY --from=build /data/auvergne.osm.pbf /auvergne.osm.pbf
