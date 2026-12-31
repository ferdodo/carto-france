# haute-normandie : ~103 Mo bruts chez Geofabrik, garde-fou 42 Mo
# (la limite réelle, 800 Mo au total, est vérifiée dans tiles/Dockerfile).
# Le PBF brut ne quitte jamais l'étape de build ; l'image finale ne contient
# que le PBF filtré.
FROM osmium AS build
RUN fetch-region haute-normandie 42

FROM scratch
COPY --from=build /data/haute-normandie.osm.pbf /haute-normandie.osm.pbf
