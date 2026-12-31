# guyane : ~13.8 Mo bruts chez Geofabrik, garde-fou 6 Mo
# (la limite réelle, 800 Mo au total, est vérifiée dans tiles/Dockerfile).
# Le PBF brut ne quitte jamais l'étape de build ; l'image finale ne contient
# que le PBF filtré.
FROM osmium AS build
RUN fetch-region guyane 6

FROM scratch
COPY --from=build /data/guyane.osm.pbf /guyane.osm.pbf
