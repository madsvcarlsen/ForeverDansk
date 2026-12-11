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
local territory
frame:SetScript("OnEvent", function()
  for _, name in ipairs(TEXTS) do
    local region = _G[name]
    if region then ns.translate(region, ns.PLACE_NAMES) end
  end
  territory = territory or ns.translator(TERRITORY_KEYS)
  for _, region in ipairs({ PVPInfoTextString, PVPArenaTextString }) do territory(region) end
end)

-- The zone name under the mouse on the world map.
ns.onAddOnLoaded("Blizzard_WorldMap", function()
  for provider in pairs(WorldMapFrame and WorldMapFrame.dataProviders or {}) do
    local label = type(provider) == "table" and provider.Label
    if label and label.EvaluateLabels and label.Name then
      hooksecurefunc(label, "EvaluateLabels", function(self) ns.translate(self.Name, ns.PLACE_NAMES) end)
    end
  end
end)
