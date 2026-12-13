local _, ns = ...

-- Zone and area names written on the screen and the minimap. Blizzard writes them on these events, and this handler runs after its own.
local TEXTS = { "ZoneTextString", "SubZoneTextString", "MinimapZoneText" }

local frame = CreateFrame("Frame")
for _, event in ipairs({ "PLAYER_ENTERING_WORLD", "ZONE_CHANGED", "ZONE_CHANGED_INDOORS", "ZONE_CHANGED_NEW_AREA" }) do
  frame:RegisterEvent(event)
end
-- The line under the zone name when it is shown: "(Alliance Territory)", "(Sanctuary)" and the like.
local TERRITORY_KEYS = { "FACTION_CONTROLLED_TERRITORY", "CONTESTED_TERRITORY", "SANCTUARY_TERRITORY", "FREE_FOR_ALL_TERRITORY",
  "COMBAT_ZONE", "FACTION_ALLIANCE", "FACTION_HORDE" }
frame:RegisterEvent("MODIFIER_STATE_CHANGED")
local territory
frame:SetScript("OnEvent", function(_, event, key)
  -- Alt shows the English name on the minimap and switches back when released.
  if event == "MODIFIER_STATE_CHANGED" then
    if key ~= "LALT" and key ~= "RALT" or not MinimapZoneText or not GetMinimapZoneText then return end
    local en = GetMinimapZoneText()
    if not en or (issecretvalue and issecretvalue(en)) then return end
    MinimapZoneText:SetText(ns.showEnglish() and en or ns.PLACE_NAMES[en] or en)
    return
  end
  for _, name in ipairs(TEXTS) do
    local region = _G[name]
    if region then ns.translate(region, ns.PLACE_NAMES) end
  end
  territory = territory or ns.translator(TERRITORY_KEYS)
  for _, region in ipairs({ PVPInfoTextString, PVPArenaTextString }) do territory(region) end
end)

-- The zone name under the mouse on the world map. On a continent Blizzard adds the zone's levels in colour: "Elwynn Forest|cff..(1-10)|r".
local function areaName(region)
  local text = region:GetText()
  if not text or (issecretvalue and issecretvalue(text)) then return end
  local name, levels = text:match("^(.-)(|c.*)$")
  if not name then name, levels = text, "" end
  local da = ns.PLACE_NAMES[name]
  if da then region:SetText(da .. levels) end
end

ns.onAddOnLoaded("Blizzard_WorldMap", function()
  for provider in pairs(WorldMapFrame and WorldMapFrame.dataProviders or {}) do
    local label = type(provider) == "table" and provider.Label
    if label and label.EvaluateLabels and label.Name then
      hooksecurefunc(label, "EvaluateLabels", function(self) areaName(self.Name) end)
    end
  end
end)

-- Flight point names on the flight map tooltip are "Place, Zone"; each part is looked up as a place name.
local function flightName(text)
  local da = ns.PLACE_NAMES[text]
  if da then return da end
  local place, zone = text:match("^(.-), (.+)$")
  if not place then return end
  local dp, dz = ns.PLACE_NAMES[place], ns.PLACE_NAMES[zone]
  if dp or dz then return (dp or place) .. ", " .. (dz or zone) end
end
ns.flightName = flightName

local function flightTooltip()
  if ns.showEnglish() then return end
  local line = GameTooltipTextLeft1
  local text = line and line:GetText()
  if not text or (issecretvalue and issecretvalue(text)) then return end
  local da = flightName(text)
  if da then
    line:SetText(da)
    GameTooltip:Show()
  end
end

if TaxiNodeOnButtonEnter then hooksecurefunc("TaxiNodeOnButtonEnter", flightTooltip) end
ns.onAddOnLoaded("Blizzard_FlightMap", function()
  if FlightMap_FlightPointPinMixin then hooksecurefunc(FlightMap_FlightPointPinMixin, "OnMouseEnter", flightTooltip) end
end)

-- Dropdown menus that list zones (the world map's zone list): place names in an open menu.
if EventRegistry then
  local function place(region)
    local text = region:GetText()
    local da = text and not (issecretvalue and issecretvalue(text)) and ns.PLACE_NAMES[text]
    if da then region:SetText(da) end
  end
  EventRegistry:RegisterCallback("MenuProxy.OnShow", function(_, menu)
    if not ns.showEnglish() then ns.sweep(menu, place) end
  end, ns)
end
