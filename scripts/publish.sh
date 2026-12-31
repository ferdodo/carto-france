#!/usr/bin/env bash
# Lance la publication depuis l'hôte : construit l'image front et exécute
# scripts/publish.sh (dans front/) dans le conteneur.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
scripts/build-regions.sh
exec docker compose run --build --rm front ./scripts/publish.sh "$@"
