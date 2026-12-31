# nord-pas-de-calais : ~232 Mo bruts chez Geofabrik, garde-fou 93 Mo
# (la limite réelle, 800 Mo au total, est vérifiée dans tiles/Dockerfile).
# Le PBF brut ne quitte jamais l'étape de build ; l'image finale ne contient
# que le PBF filtré.
FROM osmium AS build
RUN fetch-region nord-pas-de-calais 93

FROM scratch
COPY --from=build /data/nord-pas-de-calais.osm.pbf /nord-pas-de-calais.osm.pbf
