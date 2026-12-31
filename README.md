# carto-france

Tuiles vectorielles de la France (métropole + outre-mer) à partir des PBF
OpenStreetMap de [Geofabrik](https://download.geofabrik.de/europe/france/),
sur un fond de carte mondial terre/mer basse précision
([Natural Earth](https://www.naturalearthdata.com/)).

Le dépôt ne contient **aucune donnée** : tout est téléchargé pendant le
`docker build`. Le code source reste léger.

## Licence des données

Sources cartographiques :

- Données OpenStreetMap, via [Geofabrik](https://download.geofabrik.de/europe/france/) :
  © contributeurs OpenStreetMap, licence [ODbL 1.0](https://opendatacommons.org/licenses/odbl/1-0/).
- Fond mondial terre/mer, [Natural Earth](https://www.naturalearthdata.com/) (`ne_10m_land`) :
  domaine public.
