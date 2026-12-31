#!/usr/bin/env bash
# Télécharge la police de glyphes (release GitHub openmaptiles/fonts) dans site/fonts/,
# après contrôle SHA-256. Appelé par `npm run build` (front/package.json).
set -euo pipefail

# Release openmaptiles/fonts v2.0 (licence Apache 2.0, voir LICENCES.md).
FONTS_VERSION="v2.0"
FONTS_SHA256="3a7a6c2dcd940a840aa6ffac8f39758252a667a0b329945b071fb44bf00e7f47"
FONT_NAME="Open Sans Semibold"

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

url="https://github.com/openmaptiles/fonts/releases/download/${FONTS_VERSION}/${FONTS_VERSION}.zip"
curl -fsSL -o "$work/fonts.zip" "$url"
echo "${FONTS_SHA256}  $work/fonts.zip" | sha256sum -c -
unzip -q "$work/fonts.zip" "${FONT_NAME}/*" -d "$work"

count="$(ls "$work/${FONT_NAME}" | wc -l)"
[ "$count" -eq 256 ] || { echo "!! ${count} fichiers de glyphes au lieu de 256" >&2; exit 1; }

mkdir -p site/fonts
rm -rf "site/fonts/${FONT_NAME}"
mv "$work/${FONT_NAME}" site/fonts/
echo ">> ${count} fichiers de glyphes dans site/fonts/${FONT_NAME}"
