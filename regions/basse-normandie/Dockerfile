# basse-normandie : ~138 Mo bruts chez Geofabrik, garde-fou 56 Mo
# (la limite réelle, 800 Mo au total, est vérifiée dans tiles/Dockerfile).
# Le PBF brut ne quitte jamais l'étape de build ; l'image finale ne contient
# que le PBF filtré.
FROM osmium AS build
RUN fetch-region basse-normandie 56

FROM scratch
COPY --from=build /data/basse-normandie.osm.pbf /basse-normandie.osm.pbf
