# lorraine : ~165 Mo bruts chez Geofabrik, garde-fou 66 Mo
# (la limite réelle, 800 Mo au total, est vérifiée dans tiles/Dockerfile).
# Le PBF brut ne quitte jamais l'étape de build ; l'image finale ne contient
# que le PBF filtré.
FROM osmium AS build
RUN fetch-region lorraine 66

FROM scratch
COPY --from=build /data/lorraine.osm.pbf /lorraine.osm.pbf
