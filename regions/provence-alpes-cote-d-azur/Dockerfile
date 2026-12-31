# provence-alpes-cote-d-azur : ~376 Mo bruts chez Geofabrik, garde-fou 151 Mo
# (la limite réelle, 800 Mo au total, est vérifiée dans tiles/Dockerfile).
# Le PBF brut ne quitte jamais l'étape de build ; l'image finale ne contient
# que le PBF filtré.
FROM osmium AS build
RUN fetch-region provence-alpes-cote-d-azur 151

FROM scratch
COPY --from=build /data/provence-alpes-cote-d-azur.osm.pbf /provence-alpes-cote-d-azur.osm.pbf
