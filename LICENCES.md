# Ressources utilisées et licences

Le dépôt ne contient que du code et de la configuration : les données et
les dépendances ci-dessous sont téléchargées pendant le `docker build`.
Ce fichier liste chaque ressource, où elle est utilisée, sa licence et ce
qu'elle impose quand on publie la carte.

## Ce qui est publié (site gh-pages / image `front`)

Ces ressources sont redistribuées avec la page : leurs conditions
s'appliquent à toute personne qui publie ou reprend la carte.

| Ressource | Usage | Source | Licence |
|-----------|-------|--------|---------|
| Données OpenStreetMap | contenu des tuiles `tiles/{z}/{x}/{y}.pbf` | [Geofabrik](https://download.geofabrik.de/europe/france/) (extraits `*-latest.osm.pbf` des 27 régions) | [ODbL 1.0](https://opendatacommons.org/licenses/odbl/1-0/) — © contributeurs OpenStreetMap |
| Natural Earth `ne_10m_land` (1:10M) | fond mondial terre/mer, tuiles `world/{z}/{x}/{y}.pbf` | [naturalearthdata.com](https://www.naturalearthdata.com/downloads/10m-physical-vectors/10m-land/) (`naciscdn.org`) | [domaine public](https://www.naturalearthdata.com/about/terms-of-use/) — crédit « Natural Earth » apprécié, non obligatoire |
| MapLibre GL JS 5.24.2 | affichage de la carte (`vendor/maplibre-gl/`) | paquet npm [`maplibre-gl`](https://www.npmjs.com/package/maplibre-gl) | [BSD 3 clauses](https://github.com/maplibre/maplibre-gl-js/blob/main/LICENSE.txt) — le `LICENSE.txt` est copié avec les fichiers |
| Police Open Sans Semibold (glyphes `.pbf`) | étiquettes de la carte (`fonts/`) | release [`openmaptiles/fonts` v2.0](https://github.com/openmaptiles/fonts/releases/tag/v2.0) | [Apache 2.0](https://github.com/openmaptiles/fonts/blob/master/open-sans/LICENSE.txt) |

### Obligations

- **ODbL (données OSM)** : afficher l'attribution « © contributeurs
  OpenStreetMap » (la fondation OSM recommande un lien vers
  <https://www.openstreetmap.org/copyright>). La démo (`front/site/app.js`)
  la déclare dans la source MapLibre (`attribution`), affichée en bas de la carte. Les tuiles sont une
  *base de données dérivée* : si on les redistribue, elles restent sous
  ODbL (partage à l'identique) et on doit indiquer comment les
  reproduire — ce dépôt (filtres `osmium/filters.txt`, profil
  `tiles/process.lua`) en est la description.
- **Domaine public (Natural Earth)** : aucune obligation ; la démo le crédite quand même (`attribution: "Natural Earth"`).
- **BSD 3 clauses (MapLibre)** : conserver la notice de copyright et la
  licence avec les fichiers redistribués (`vendor/maplibre-gl/LICENSE.txt`).
- **Apache 2.0 (Open Sans)** : conserver la licence et les notices lors de
  la redistribution des glyphes.

## Outils de construction (non publiés)

Ces outils servent uniquement à produire les tuiles ou à servir le site
en local ; ils ne sont pas copiés dans l'export gh-pages.

| Outil | Usage | Licence |
|-------|-------|---------|
| [osmium-tool](https://osmcode.org/osmium-tool/) (paquet Debian) | filtrage et fusion des PBF (`osmium/`, `tiles/`) | [GPL 3](https://github.com/osmcode/osmium-tool/blob/master/LICENSE.txt) |
| [tilemaker](https://github.com/systemed/tilemaker) (`ghcr.io/systemed/tilemaker`) | génération des tuiles vectorielles | [FTWPL](https://github.com/systemed/tilemaker/blob/master/LICENCE.txt) (domaine quasi public, sans garantie) |
| [GDAL](https://gdal.org/) (`ghcr.io/osgeo/gdal:ubuntu-small-latest`) | découpage du fond mondial en tuiles (`world/`, `ogr2ogr`) | [MIT](https://gdal.org/license.html) |
| [Vite](https://vite.dev/) (paquet npm `vite`) | serveur HTTP local du front | [MIT](https://github.com/vitejs/vite/blob/main/LICENSE) |
| [Debian](https://www.debian.org/) (`debian:bookworm-slim`) | image de base de `osmium` | logiciels libres, [licences par paquet](https://www.debian.org/legal/licenses/) |
| [Alpine Linux](https://alpinelinux.org/) (`alpine:3`) | image de base du front | logiciels libres, licences par paquet |
| [curl](https://curl.se/) | téléchargements au build | [licence curl](https://curl.se/docs/copyright.html) (type MIT) |
| [UnZip (Info-ZIP)](https://infozip.sourceforge.net/) | extraction des glyphes | [licence Info-ZIP](https://infozip.sourceforge.net/license.html) (type BSD) |

L'utilisation d'un outil GPL au build n'a pas d'effet sur la licence des
tuiles produites ni du code de ce dépôt.

## Formats

- **Mapbox Vector Tile** (format des `.pbf`) : spécification ouverte
  publiée sous [CC BY 3.0](https://github.com/mapbox/vector-tile-spec).
- **Protocolbuffer Binary Format (PBF OSM)** : format ouvert d'OpenStreetMap.

## Code de ce dépôt

Le code et la configuration propres au dépôt (Dockerfiles, scripts,
`process.lua`, page de démo) n'ont pas encore de licence déclarée.
