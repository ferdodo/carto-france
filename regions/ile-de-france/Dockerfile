# ile-de-france : ~326 Mo bruts chez Geofabrik, garde-fou 131 Mo
# (la limite réelle, 800 Mo au total, est vérifiée dans tiles/Dockerfile).
# Le PBF brut ne quitte jamais l'étape de build ; l'image finale ne contient
# que le PBF filtré.
FROM osmium AS build
RUN fetch-region ile-de-france 131

FROM scratch
COPY --from=build /data/ile-de-france.osm.pbf /ile-de-france.osm.pbf
