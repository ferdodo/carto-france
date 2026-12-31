# pays-de-la-loire : ~358 Mo bruts chez Geofabrik, garde-fou 144 Mo
# (la limite réelle, 800 Mo au total, est vérifiée dans tiles/Dockerfile).
# Le PBF brut ne quitte jamais l'étape de build ; l'image finale ne contient
# que le PBF filtré.
FROM osmium AS build
RUN fetch-region pays-de-la-loire 144

FROM scratch
COPY --from=build /data/pays-de-la-loire.osm.pbf /pays-de-la-loire.osm.pbf
