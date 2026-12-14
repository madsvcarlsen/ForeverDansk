local client = dofile("tests/client.lua")

CHARACTER_BUTTON, QUESTLOG_BUTTON = "Character Info", "Quest Log"
FEATURE_BECOMES_AVAILABLE_AT_LEVEL = "This feature becomes available at level %d."
local character, quests = CreateFrame("Button"), CreateFrame("Button")
MicroMenu = { GetChildren = function() return character, quests end }

client.load("Windows/MicroMenu.lua")
client.loadAddOn("Blizzard_MicroMenu")

local function hover(owner, title, line)
  GameTooltip:SetOwner(owner)
  GameTooltipTextLeft1:SetText(title)
  GameTooltip:Show()
  local first = GameTooltipTextLeft1:GetText()
  GameTooltipTextLeft1:SetText(line)
  GameTooltip:Show()
  return first, GameTooltipTextLeft1:GetText()
end

local title, line = hover(character, "Character Info |cffffd200(C)|r", "This feature becomes available at level 10.")
assert(title == "Karakteroplysninger |cffffd200(C)|r", title)
assert(line == "Denne funktion bliver tilgængelig på niveau 10.", line)
assert(hover(quests, "Quest Log") == "Hvervbog")
assert(hover(quests, "Quest Logbook") == "Quest Logbook", "a longer name is not cut")
print("ok micro menu")

-- A secret line (a stat tooltip in combat) is not read or compared.
local shows = GameTooltip.shows
assert(hover(character, client.secret) == client.secret, "secret text is not touched")
assert(GameTooltip.shows == shows + 2, "a secret line does not refit the tooltip")
