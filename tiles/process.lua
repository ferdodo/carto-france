-- Profil tilemaker : répartit les objets OSM filtrés en couches
-- et fixe le zoom minimal d'apparition de chaque objet.

node_keys = { "place" }

-- Zoom minimal par type de lieu
local place_zoom = { city = 4, town = 7, village = 10, suburb = 11 }

-- Zoom minimal par type de route
local road_zoom = {
  motorway = 5, trunk = 6, primary = 7, secondary = 9, tertiary = 11,
  motorway_link = 10, trunk_link = 11, primary_link = 12,
  secondary_link = 13, tertiary_link = 13,
}

-- Zoom minimal par niveau administratif (2 pays, 4 région, 6 département, 8 commune)
local admin_zoom = { [2] = 0, [4] = 3, [6] = 6, [8] = 10 }

local landcover = {
  forest = "wood", wood = "wood", beach = "sand", glacier = "ice",
}
local landuse = {
  residential = "residential",
}

-- Polygones : apparition progressive selon la surface (m²)
local function area_zoom(area, z_min)
  local z
  if     area > 50000000 then z = 5
  elseif area > 10000000 then z = 7
  elseif area > 1000000  then z = 9
  elseif area > 100000   then z = 11
  elseif area > 10000    then z = 12
  else                        z = 13 end
  return math.max(z, z_min)
end

function node_function()
  local place = Find("place")
  local z = place_zoom[place]
  if z then
    Layer("place", false)
    Attribute("class", place)
    Attribute("name", Find("name"))
    local pop = tonumber(Find("population"))
    if pop then AttributeNumeric("population", pop) end
    -- grandes villes visibles plus tôt
    if place == "city" and pop and pop > 200000 then z = 3 end
    MinZoom(z)
  end
end

function relation_scan_function()
  if Find("type") == "boundary" and Find("boundary") == "administrative" then
    Accept()
  end
end

local function boundary()
  local best = nil
  while true do
    local rel = NextRelation()
    if not rel then break end
    local lvl = tonumber(FindInRelation("admin_level"))
    if lvl and admin_zoom[lvl] and (best == nil or lvl < best) then best = lvl end
  end
  if best then
    Layer("boundary", false)
    AttributeNumeric("admin_level", best)
    if Find("maritime") == "yes" then AttributeNumeric("maritime", 1) end
    MinZoom(admin_zoom[best])
  end
end

function way_function()
  boundary()

  local highway = Find("highway")
  local railway = Find("railway")
  local waterway = Find("waterway")
  local natural = Find("natural")
  local lu = Find("landuse")
  local closed = IsClosed()

  if road_zoom[highway] then
    Layer("transportation", false)
    Attribute("class", (highway:gsub("_link$", "")))
    if highway:find("_link$") then AttributeNumeric("ramp", 1) end
    local ref = Find("ref")
    if ref ~= "" then Attribute("ref", ref) end
    local name = Find("name")
    if name ~= "" then Attribute("name", name) end
    MinZoom(road_zoom[highway])
    return
  end

  if railway == "rail" then
    Layer("transportation", false)
    Attribute("class", "rail")
    MinZoom(Find("usage") == "main" and 8 or 10)
    return
  end

  if waterway == "river" or waterway == "canal" then
    Layer("waterway", false)
    Attribute("class", waterway)
    local name = Find("name")
    if name ~= "" then Attribute("name", name) end
    MinZoom(waterway == "river" and 8 or 10)
    return
  end

  if natural == "coastline" then
    Layer("waterway", false)
    Attribute("class", "coastline")
    MinZoom(5)
    return
  end

  if not closed then return end

  if natural == "water" or natural == "bay" or Holds("water") then
    Layer("water", true)
    Attribute("class", natural == "bay" and "bay" or "lake")
    MinZoom(area_zoom(Area(), 5))
    return
  end

  local lc = landcover[natural] or landcover[lu]
  if lc then
    Layer("landcover", true)
    Attribute("class", lc)
    MinZoom(area_zoom(Area(), 7))
    return
  end

  if landuse[lu] then
    Layer("landuse", true)
    Attribute("class", landuse[lu])
    MinZoom(area_zoom(Area(), 9))
  end
end
-- Les multipolygones (lacs, forêts, …) passent aussi par way_function.
