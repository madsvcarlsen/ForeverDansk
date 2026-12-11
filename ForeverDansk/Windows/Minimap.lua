local _, ns = ...

-- Tooltips of the minimap zone button (zone, area, territory, "World Map (M)") and of the mail icon ("Unread mail from:").
local KEYS = {
  "HAVE_MAIL", "HAVE_MAIL_FROM", "FACTION_CONTROLLED_TERRITORY", "CONTESTED_TERRITORY", "SANCTUARY_TERRITORY",
  "FREE_FOR_ALL_TERRITORY", "COMBAT_ZONE", "WORLDMAP_BUTTON", "FACTION_ALLIANCE", "FACTION_HORDE",
}

ns.onAddOnLoaded("Blizzard_Minimap", function()
  local cluster = MinimapCluster
  if not cluster then return end
  local translateKey = ns.translator(KEYS, function(text) return ns.PLACE_NAMES[text] end)
  local worldMap = ns.L.WORLDMAP_BUTTON
  local map = ns.lookup(KEYS)
  local function line(text) return map[text] or ns.PLACE_NAMES[text] or ns.PAGE_TEXT[text] or text end
  local function translate(region)
    if translateKey(region) or ns.translate(region, ns.PLACE_NAMES) then return end
    local text = region:GetText()
    -- The mail tooltip is one text: the header and a sender on each line.
    if text and text:find("\n", 1, true) then
      region:SetText((text:gsub("[^\n]+", line)))
      return
    end
    -- "World Map (M)": the binding key follows the name.
    if text and worldMap and text:sub(1, #worldMap.en + 1) == worldMap.en .. " " then
      region:SetText(worldMap.da .. text:sub(#worldMap.en + 1))
    end
  end
  if cluster.ZoneTextButton then ns.tooltipOwner(cluster.ZoneTextButton, translate) end
  local mail = cluster.IndicatorFrame and cluster.IndicatorFrame.MailFrame or MiniMapMailFrame
  if mail then ns.tooltipOwner(mail, translate) end
end)
