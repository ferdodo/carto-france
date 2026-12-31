# franche-comte : ~120 Mo bruts chez Geofabrik, garde-fou 48 Mo
# (la limite réelle, 800 Mo au total, est vérifiée dans tiles/Dockerfile).
# Le PBF brut ne quitte jamais l'étape de build ; l'image finale ne contient
# que le PBF filtré.
FROM osmium AS build
RUN fetch-region franche-comte 48

FROM scratch
COPY --from=build /data/franche-comte.osm.pbf /franche-comte.osm.pbf
