local pokemon_headers = require("config.pokemon_art")
local splash_names = {
  "aiface",
  "attackontitan",
  "aurora",
  "badge",
  "blackhole",
  "cactus",
  "catwoman",
  "chrome",
  "finger",
  "fire",
  "flyingcat",
  "flyingdragon",
  "ididnot",
  "lighningtornado",
  "lights",
  "retrocircle",
  "robot",
  "shader",
  "shadertwo",
  "skeleton",
  "skullthree",
  "skulltwo",
  "spaceship",
  "spinner",
  "vibecat",
  "vibecattwo",
}

-- Only pick splashes that are actually available (bundled or :MilliInstall'd).
-- milli.nvim trimmed its bundled set, so the static list above is just a wishlist;
-- missing names can be fetched with :MilliInstall <name>.
local ok, milli = pcall(require, "milli")
local available = ok and milli.list() or {}
local available_set = {}
for _, name in ipairs(available) do
  available_set[name] = true
end
local usable = {}
for _, name in ipairs(splash_names) do
  if available_set[name] then
    table.insert(usable, name)
  end
end
if #usable == 0 then
  usable = available
end

math.randomseed(tonumber(tostring(vim.uv.hrtime()):sub(-8)))
local pick = math.random(#pokemon_headers + #usable)

if pick <= #pokemon_headers then
  return { kind = "pokemon", pokemon = pokemon_headers[pick] }
else
  return { kind = "milli", splash = usable[pick - #pokemon_headers] }
end
