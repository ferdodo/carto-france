# picardie : ~128 Mo bruts chez Geofabrik, garde-fou 52 Mo
# (la limite réelle, 800 Mo au total, est vérifiée dans tiles/Dockerfile).
# Le PBF brut ne quitte jamais l'étape de build ; l'image finale ne contient
# que le PBF filtré.
FROM osmium AS build
RUN fetch-region picardie 52

FROM scratch
COPY --from=build /data/picardie.osm.pbf /picardie.osm.pbf
