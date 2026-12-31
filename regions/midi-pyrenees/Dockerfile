# midi-pyrenees : ~350 Mo bruts chez Geofabrik, garde-fou 140 Mo
# (la limite réelle, 800 Mo au total, est vérifiée dans tiles/Dockerfile).
# Le PBF brut ne quitte jamais l'étape de build ; l'image finale ne contient
# que le PBF filtré.
FROM osmium AS build
RUN fetch-region midi-pyrenees 140

FROM scratch
COPY --from=build /data/midi-pyrenees.osm.pbf /midi-pyrenees.osm.pbf
