# rhone-alpes : ~512 Mo bruts chez Geofabrik, garde-fou 205 Mo
# (la limite réelle, 800 Mo au total, est vérifiée dans tiles/Dockerfile).
# Le PBF brut ne quitte jamais l'étape de build ; l'image finale ne contient
# que le PBF filtré.
FROM osmium AS build
RUN fetch-region rhone-alpes 205

FROM scratch
COPY --from=build /data/rhone-alpes.osm.pbf /rhone-alpes.osm.pbf
