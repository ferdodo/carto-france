#!/usr/bin/env bash
# Affiche le port hôte de `front` pour un environnement : un port dans 30000-39999,
# dérivé du hash court en fin de nom (voir derive-env-name.sh).
# Usage : scripts/derive-port.sh <nom-du-projet>
set -euo pipefail

name="${1:?usage: derive-port.sh <nom-du-projet>}"
echo $(( 30000 + 16#${name##*-} % 10000 ))
