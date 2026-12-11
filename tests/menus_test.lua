local client = dofile("tests/client.lua")
local region = client.region

DAMAGE_METER_OPEN_SETTINGS = "Settings"
local function element(text)
  local e = { text = text, initializers = {}, children = {} }
  function e:AddInitializer(fn) table.insert(self.initializers, fn) end
  function e:EnumerateElementDescriptions() return ipairs(self.children) end
  return e
end
local root = element()
local settings, unknown, continent = element(DAMAGE_METER_OPEN_SETTINGS), element("Zap Nerazim"), element("Eastern Kingdoms")
root.children = { settings, unknown, continent }
Menu = { PopulateDescription = function() end }

client.load("Windows/Menus.lua")
client.loadAddOn("Blizzard_Menu")
Menu.PopulateDescription(nil, nil, root)

local function show(e)
  local label = region(e.text)
  local button = { GetRegions = function() return label end, GetChildren = function() end }
  for _, fn in ipairs(e.initializers) do fn(button) end
  return label.text
end
assert(show(settings) ~= "Settings", show(settings))
assert(show(unknown) == "Zap Nerazim", "names stay")
assert(show(continent) == "Østlige Kongeriger", show(continent))
print("ok menus")
