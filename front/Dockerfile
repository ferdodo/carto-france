
FROM node

RUN apt-get update \
 && apt-get install -y --no-install-recommends git ca-certificates tar curl unzip \
 && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci --no-fund \
 && npm audit --audit-level=critical

COPY site/ ./site/
RUN touch site/.nojekyll

# Nom du projet Compose (carto-france par défaut, carto-france_<branche>-<hash> en test)
ARG ENV_NAME=carto-france
RUN sed -i "s|__ENV_NAME__|${ENV_NAME}|g" site/index.html
COPY --from=tiles /tiles/ ./site/tiles/
COPY --from=world /world/ ./site/world/

COPY scripts/fetch-fonts.sh scripts/check-site.sh ./scripts/
RUN npm run build

COPY scripts/publish.sh /app/scripts/publish.sh
RUN chmod 755 /app/scripts/publish.sh

EXPOSE 80
CMD ["./node_modules/.bin/vite", "site", "--host", "0.0.0.0", "--port", "80", "--strictPort", "--cors"]
