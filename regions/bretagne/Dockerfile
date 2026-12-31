# bretagne : ~317 Mo bruts chez Geofabrik, garde-fou 127 Mo
# (la limite réelle, 800 Mo au total, est vérifiée dans tiles/Dockerfile).
# Le PBF brut ne quitte jamais l'étape de build ; l'image finale ne contient
# que le PBF filtré.
FROM osmium AS build
RUN fetch-region bretagne 127

FROM scratch
COPY --from=build /data/bretagne.osm.pbf /bretagne.osm.pbf
