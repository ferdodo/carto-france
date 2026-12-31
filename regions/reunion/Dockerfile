# reunion : ~33.1 Mo bruts chez Geofabrik, garde-fou 14 Mo
# (la limite réelle, 800 Mo au total, est vérifiée dans tiles/Dockerfile).
# Le PBF brut ne quitte jamais l'étape de build ; l'image finale ne contient
# que le PBF filtré.
FROM osmium AS build
RUN fetch-region reunion 14

FROM scratch
COPY --from=build /data/reunion.osm.pbf /reunion.osm.pbf
