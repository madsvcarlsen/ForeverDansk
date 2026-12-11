local client = dofile("tests/client.lua")
local region = client.region

TOOLTIP_UNIT_LEVEL_RACE_TYPE, UNIT_TYPE_PLUS_LEVEL_TEMPLATE = "Level %s %s (%s)", "Level %d Elite %s"
CORPSE_TOOLTIP, UNITNAME_TITLE_PET, PLAYER, PVP_ENABLED, CORPSE = "Corpse of %s", "%s's Pet", "Player", "PvP", "Corpse"
UNITNAME_TITLE_CHARM = "%s's Minion"

local postCall
Enum = { TooltipDataType = { Unit = 2 } }
TooltipDataProcessor = { AddTooltipPostCall = function(kind, fn) if kind == Enum.TooltipDataType.Unit then postCall = fn end end }

C_PlayerInfo = { GUIDIsPlayer = function(guid) return guid:find("^Player") ~= nil end }
client.load("Windows/UnitTooltip.lua")

local guid = "Creature-1"
local function show(...)
  local count = select("#", ...)
  local tip = { NumLines = function() return count end, GetName = function() return "Tip" end }
  local lines = {}
  for i = 1, select("#", ...) do
    _G["TipTextLeft" .. i] = _G["TipTextLeft" .. i] or region(nil)
    lines[i] = _G["TipTextLeft" .. i]
    lines[i].text = (select(i, ...))
  end
  postCall(tip, { guid = guid })
  return lines
end

local lines = show("Rexxar", "Level 18 Night Elf Mage (Player)", "PvP")
assert(lines[1].text == "Rexxar", "the name line is untouched")
assert(lines[2].text == "Niveau 18 Natelver Magiker (Spiller)", lines[2].text)
assert(lines[3].text == "PvP")
lines = show("Courier Hammerfall")
assert(lines[1].text == "Kurer Hammerfall", lines[1].text)
guid = "Player-1"
lines = show("Courier Hammerfall")
assert(lines[1].text == "Courier Hammerfall", "a player's name is untouched")
guid = "Creature-1"
guid = client.secret
lines = show("Courier Hammerfall", "<Fruit Vendor>")
assert(lines[1].text == "Kurer Hammerfall" and lines[2].text == "<Frugtsælger>", lines[2].text)
lines = show("Lord Rexxar", "<Fruit Vendor>", "Level 18 Human Mage (Player)")
assert(lines[1].text == "Lord Rexxar" and lines[2].text == "<Fruit Vendor>", "a player's guild stays")
lines = show("Bimble Longberry", "Fruit Vendor", "Level 30", "Gnomeregan Exiles", "PvP")
assert(lines[2].text == "Frugtsælger" and lines[4].text == "Gnomeregan-eksilerne", lines[2].text)
lines = show("Thief Catcher Shadowdelve", "Level 60 (Elite)", "Ironforge")
assert(lines[1].text == "Tyvefanger Shadowdelve", lines[1].text)
lines = show("Ironforge Guard", "Level 55", "Ironforge", "PvP")
assert(lines[1].text == "Jernsmedjevagt", lines[1].text)
assert(lines[3].text == "Jernsmedje", lines[3].text)
lines = show("Theramore Emissary")
assert(lines[1].text == "Theramore-udsending", lines[1].text)
lines = show("Stormwind Crier")
assert(lines[1].text == "Stormvindudråber", lines[1].text)
lines = show("Prospector Ironband")
assert(lines[1].text == "Malmsøger Ironband", lines[1].text)
lines = show("Auctioneer Beardo")
assert(lines[1].text == "Auktionarius Beardo", lines[1].text)
guid = "Creature-1"
lines = show("Defias Thug", "Klaus's Minion")
assert(lines[2].text == "Klaus' tjener", lines[2].text)

lines = show("Defias Pillager", "Level 14 Elite Humanoid")
assert(lines[2].text == "Niveau 14 Elite Menneskelignende", lines[2].text)

lines = show("Wolf", "Rexxar's Pet", "Level 12 Beast")
assert(lines[2].text == "Rexxars kæledyr", lines[2].text)

lines = show("Klaus", "Klaus's Pet")
assert(lines[2].text == "Klaus' kæledyr", lines[2].text)

lines = show("Corpse of Max", "Corpse of Max")
assert(lines[1].text == "Max' lig" and lines[2].text == "Max' lig", lines[1].text)

lines = show("Rexxar", "<Undead Mage Guild>", "Level 18 Human |cff3fc7ebMage|r (Player)", "|cff3fc7ebMage|r")
assert(lines[2].text == "<Undead Mage Guild>", "a guild line is untouched")
assert(lines[3].text == "Niveau 18 Menneske |cff3fc7ebMagiker|r (Spiller)", lines[3].text)
assert(lines[4].text == "|cff3fc7ebMagiker|r", lines[4].text)

lines = show("Rexxar", "Night Elf Mage")
assert(lines[2].text == "Natelver Magiker", lines[2].text)

lines = show("Rexxar", "Level 18 Windshaper Skyborne Mage (Player)")
assert(lines[2].text == "Niveau 18 Vindformer-Himmelbåren Magiker (Spiller)", lines[2].text)

lines = show("Player", "Player")
assert(lines[1].text == "Player" and lines[2].text == "Spiller", "a unit named Player keeps its name")
lines = show("Thomas Miller", "<Banker>")
assert(lines[2].text == "<Bankmand>", lines[2].text)

guid = "Player-1"
lines = show("Rexxar", "<Banker>")
assert(lines[2].text == "<Banker>", "a player's guild named Banker is untouched")
print("ok unit tooltip")
