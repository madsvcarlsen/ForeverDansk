local client = dofile("tests/client.lua")

HAVE_MAIL_FROM, FACTION_CONTROLLED_TERRITORY, WORLDMAP_BUTTON = "Unread mail from:", "(%s Territory)", "World Map"
FACTION_ALLIANCE = "Alliance"
local zone, mail = {}, {}
MinimapCluster = { ZoneTextButton = zone, IndicatorFrame = { MailFrame = mail } }

client.load("Windows/Minimap.lua")
client.loadAddOn("Blizzard_Minimap")

local function show(owner, text)
  GameTooltip:SetOwner(owner)
  GameTooltipTextLeft1:SetText(text)
  GameTooltip:Show()
  return GameTooltipTextLeft1:GetText()
end

assert(show(mail, "Unread mail from:") == "Ulæst post fra:")
assert(show(mail, "Unread mail from:\nAlliance Auction House") == "Ulæst post fra:\nAlliancens Auktionshus", "each line is translated")
assert(show(zone, "Ironforge") == "Jernsmedje")
assert(show(zone, "(Alliance Territory)") == "(Alliancens territorium)", show(zone, "(Alliance Territory)"))
assert(show(zone, "World Map |cffffd200(M)|r") == "Verdenskort |cffffd200(M)|r")
assert(show({}, "Ironforge") == "Ironforge", "other tooltips are not touched")
print("ok minimap")
