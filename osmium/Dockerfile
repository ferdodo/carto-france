# Image outil partagée par toutes les régions :
# osmium-tool + script de téléchargement / filtrage.
FROM debian:bookworm-slim

RUN apt-get update \
 && apt-get install -y --no-install-recommends osmium-tool curl ca-certificates \
 && rm -rf /var/lib/apt/lists/*

COPY filters.txt /opt/carto/filters.txt
COPY fetch-region.sh /usr/local/bin/fetch-region
RUN chmod +x /usr/local/bin/fetch-region

WORKDIR /data
