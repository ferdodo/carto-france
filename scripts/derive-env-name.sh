#!/usr/bin/env bash
# Affiche le nom du projet Compose d'une branche : carto-france_<branche>-<hash>.
# Le nom est en minuscules, les caractères non alphanumériques deviennent `-`,
# le slug est tronqué à 30 caractères, et un hash court garantit l'unicité.
# Usage : scripts/derive-env-name.sh <branche>
set -euo pipefail

branch="${1:?usage: derive-env-name.sh <branche>}"
slug="$(printf '%s' "$branch" | tr '[:upper:]' '[:lower:]' \
  | sed -E 's/[^a-z0-9]+/-/g; s/^-+//; s/-+$//' | cut -c1-30 | sed -E 's/-+$//')"
hash="$(printf '%s' "$branch" | sha256sum | cut -c1-5)"
echo "carto-france_${slug}-${hash}"
