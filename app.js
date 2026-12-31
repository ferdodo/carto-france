// Démo carto-france : style MapLibre complet sur les couches générées par tilemaker.
// Les tuiles sont des fichiers .pbf statiques (tiles/{z}/{x}/{y}.pbf) servis
// à côté de cette page.
const params = new URLSearchParams(location.search);
// URL absolue (MapLibre ne résout pas les chemins relatifs des `tiles`) ;
// on n'y passe pas le gabarit, `new URL` encoderait les accolades.
const TILES_URL = params.get("tiles")
  || new URL("tiles/", location.href).href + "{z}/{x}/{y}.pbf";
const MAXZOOM = 14;
// Fond mondial terre/mer (Natural Earth, zooms 0 à 6, agrandi au-delà).
const WORLD_URL = new URL("world/", location.href).href + "{z}/{x}/{y}.pbf";
// Glyphes servis par le site (fonts/<police>/<plage>.pbf), même contrainte d'URL absolue.
const GLYPHS = new URL("fonts/", location.href).href + "{fontstack}/{range}.pbf";
const FONT = ["Open Sans Semibold"];

const roadColor = ["match", ["get", "class"],
  "motorway", "#e8a33d", "trunk", "#f0be5a", "primary", "#f7d98b", "#ffffff"];
const roadWidth = ["interpolate", ["linear"], ["zoom"],
  5, ["match", ["get", "class"], "motorway", 1, "trunk", 0.8, 0.5],
  14, ["match", ["get", "class"], "motorway", 8, "trunk", 7, "primary", 6, "secondary", 5, 3]];

const style = {
  version: 8,
  glyphs: GLYPHS,
  sources: {
    world: { type: "vector", tiles: [WORLD_URL], maxzoom: 6,
      attribution: "Natural Earth" },
    france: { type: "vector", tiles: [TILES_URL], minzoom: 0, maxzoom: MAXZOOM,
      attribution: "© contributeurs OpenStreetMap" },
  },
  layers: [
    // Mer = fond, terres émergées du monde par-dessus (basse précision)
    { id: "background", type: "background", paint: { "background-color": "#a8cde8" } },
    { id: "land", type: "fill", source: "world", "source-layer": "land",
      paint: { "fill-color": "#f2efe9" } },
    { id: "landuse", type: "fill", source: "france", "source-layer": "landuse",
      paint: { "fill-color": "#e4dfd7" } },
    { id: "landcover", type: "fill", source: "france", "source-layer": "landcover",
      paint: { "fill-color": ["match", ["get", "class"],
        "wood", "#cde3bf", "sand", "#f5e9c6", "ice", "#ffffff", "#dde8d2"] } },
    { id: "water", type: "fill", source: "france", "source-layer": "water",
      paint: { "fill-color": "#a8cde8" } },
    { id: "waterway", type: "line", source: "france", "source-layer": "waterway",
      filter: ["!=", ["get", "class"], "coastline"],
      paint: { "line-color": "#a8cde8",
        "line-width": ["interpolate", ["linear"], ["zoom"], 8, 0.6, 14, 3] } },
    { id: "coastline", type: "line", source: "france", "source-layer": "waterway",
      filter: ["==", ["get", "class"], "coastline"],
      paint: { "line-color": "#7fb2d6", "line-width": 1 } },
    { id: "boundary", type: "line", source: "france", "source-layer": "boundary",
      filter: ["!=", ["get", "maritime"], 1],
      paint: {
        "line-color": "#9b7fa8",
        "line-dasharray": [3, 2],
        "line-width": ["match", ["get", "admin_level"], 2, 1.6, 4, 1.2, 6, 0.8, 0.5],
      } },
    { id: "rail", type: "line", source: "france", "source-layer": "transportation",
      filter: ["==", ["get", "class"], "rail"],
      paint: { "line-color": "#999", "line-width": 1, "line-dasharray": [4, 2] } },
    { id: "roads", type: "line", source: "france", "source-layer": "transportation",
      filter: ["!=", ["get", "class"], "rail"],
      layout: { "line-cap": "round", "line-join": "round" },
      paint: { "line-color": roadColor, "line-width": roadWidth } },
    { id: "place", type: "symbol", source: "france", "source-layer": "place",
      layout: {
        "text-field": ["get", "name"],
        "text-font": FONT,
        "text-size": ["match", ["get", "class"], "city", 15, "town", 13, "village", 11, 10],
        "symbol-sort-key": ["-", 0, ["coalesce", ["get", "population"], 0]],
      },
      paint: { "text-color": "#333", "text-halo-color": "#fff", "text-halo-width": 1.5 } },
  ],
};

const map = new maplibregl.Map({
  container: "map",
  style,
  center: [2.4, 46.6],
  zoom: 5,
  hash: true,
});
map.addControl(new maplibregl.NavigationControl());
map.addControl(new maplibregl.ScaleControl());

document.getElementById("tiles-url").textContent = TILES_URL;
document.querySelectorAll(".tiles-url").forEach((el) => (el.textContent = TILES_URL));
document.querySelectorAll("#jump button").forEach((btn) => {
  btn.addEventListener("click", () => {
    const [lng, lat, zoom] = btn.dataset.view.split(",").map(Number);
    map.flyTo({ center: [lng, lat], zoom });
  });
});

