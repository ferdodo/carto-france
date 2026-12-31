# champagne-ardenne : ~101 Mo bruts chez Geofabrik, garde-fou 41 Mo
# (la limite réelle, 800 Mo au total, est vérifiée dans tiles/Dockerfile).
# Le PBF brut ne quitte jamais l'étape de build ; l'image finale ne contient
# que le PBF filtré.
FROM osmium AS build
RUN fetch-region champagne-ardenne 41

FROM scratch
COPY --from=build /data/champagne-ardenne.osm.pbf /champagne-ardenne.osm.pbf
