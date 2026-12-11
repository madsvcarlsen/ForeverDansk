local _, ns = ...

-- Zone and area names written on the screen and the minimap. Blizzard writes them on these events, and this handler runs after its own.
local TEXTS = { "ZoneTextString", "SubZoneTextString", "MinimapZoneText" }

local frame = CreateFrame("Frame")
for _, event in ipairs({ "PLAYER_ENTERING_WORLD", "ZONE_CHANGED", "ZONE_CHANGED_INDOORS", "ZONE_CHANGED_NEW_AREA" }) do
  frame:RegisterEvent(event)
end
frame:SetScript("OnEvent", function()
  for _, name in ipairs(TEXTS) do
    local region = _G[name]
    if region then ns.translate(region, ns.PLACE_NAMES) end
  end
end)
