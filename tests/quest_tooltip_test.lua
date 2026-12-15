local client = dofile("tests/client.lua")

Enum = { TooltipDataType = { Unit = 2, Object = 4, Item = 0 } }
function UnitName() return "Mads" end
function UnitClass() return "Warrior", "WARRIOR" end
function UnitRace() return "Dwarf" end
function UnitSex() return 2 end
TooltipDataProcessor = { AddTooltipPostCall = function() end }
local lines = {}
for i = 1, 4 do _G["GameTooltipTextLeft" .. i] = client.region(nil) lines[i] = _G["GameTooltipTextLeft" .. i] end
local data = { type = Enum.TooltipDataType.Unit }
function GameTooltip:GetTooltipData() return data end
function GameTooltip:NumLines() return 4 end
local ns = client.load("Windows/UnitTooltip.lua", "Windows/Quest.lua")

local function show(...)
  for i, text in ipairs({ ... }) do lines[i].text = text end
  GameTooltip.shows = 0
  GameTooltip:Show()
  return lines
end

show("Forslidt Ung Ulv", "Niveau 1", "|cFFFFD100[1] Dwarven Outfitters|r", "   |cFFEEEEEE3/8 Tough Wolf Meat  |cFF999999[80%]|r")
assert(lines[3].text == "|cFFFFD100[1] Dværgeudstyrshandlere|r", lines[3].text)
assert(lines[4].text == "   |cFFEEEEEE3/8 Sejt Ulvekød  |cFF999999[80%]|r", lines[4].text)
assert(lines[2].text == "Niveau 1", "other lines are untouched")
assert(GameTooltip.shows == 2, "the tooltip is fitted once to the Danish text")

show("X", "Y", "|TInterface\\Addons\\Questie\\Icons\\tooltip_complete.png:14|t[1+] Dwarven Outfitters (1234)", "Dwarven Outfitters")
assert(lines[3].text == "|TInterface\\Addons\\Questie\\Icons\\tooltip_complete.png:14|t[1+] Dværgeudstyrshandlere (1234)", lines[3].text)
assert(lines[4].text == "Dværgeudstyrshandlere", "the game's own quest title row")

data = { type = Enum.TooltipDataType.Item }
show("X", "Y", "Dwarven Outfitters", "")
assert(lines[3].text == "Dwarven Outfitters", "item tooltips are left alone")
data = client.secret
show("X", "Y", "Dwarven Outfitters", "")
assert(lines[3].text == "Dwarven Outfitters", "secret tooltip data is left alone")
print("ok quest tooltip")
