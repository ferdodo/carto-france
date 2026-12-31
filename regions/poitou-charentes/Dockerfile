# poitou-charentes : ~221 Mo bruts chez Geofabrik, garde-fou 89 Mo
# (la limite réelle, 800 Mo au total, est vérifiée dans tiles/Dockerfile).
# Le PBF brut ne quitte jamais l'étape de build ; l'image finale ne contient
# que le PBF filtré.
FROM osmium AS build
RUN fetch-region poitou-charentes 89

FROM scratch
COPY --from=build /data/poitou-charentes.osm.pbf /poitou-charentes.osm.pbf
