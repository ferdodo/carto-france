# languedoc-roussillon : ~260 Mo bruts chez Geofabrik, garde-fou 104 Mo
# (la limite réelle, 800 Mo au total, est vérifiée dans tiles/Dockerfile).
# Le PBF brut ne quitte jamais l'étape de build ; l'image finale ne contient
# que le PBF filtré.
FROM osmium AS build
RUN fetch-region languedoc-roussillon 104

FROM scratch
COPY --from=build /data/languedoc-roussillon.osm.pbf /languedoc-roussillon.osm.pbf
