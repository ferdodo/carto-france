# guadeloupe : ~23.8 Mo bruts chez Geofabrik, garde-fou 10 Mo
# (la limite réelle, 800 Mo au total, est vérifiée dans tiles/Dockerfile).
# Le PBF brut ne quitte jamais l'étape de build ; l'image finale ne contient
# que le PBF filtré.
FROM osmium AS build
RUN fetch-region guadeloupe 10

FROM scratch
COPY --from=build /data/guadeloupe.osm.pbf /guadeloupe.osm.pbf
