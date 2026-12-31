# bourgogne : ~193 Mo bruts chez Geofabrik, garde-fou 78 Mo
# (la limite réelle, 800 Mo au total, est vérifiée dans tiles/Dockerfile).
# Le PBF brut ne quitte jamais l'étape de build ; l'image finale ne contient
# que le PBF filtré.
FROM osmium AS build
RUN fetch-region bourgogne 78

FROM scratch
COPY --from=build /data/bourgogne.osm.pbf /bourgogne.osm.pbf
