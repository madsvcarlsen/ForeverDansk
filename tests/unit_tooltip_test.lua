local client = dofile("tests/client.lua")
local region = client.region

TOOLTIP_UNIT_LEVEL_RACE_TYPE, UNIT_TYPE_PLUS_LEVEL_TEMPLATE = "Level %s %s (%s)", "Level %d Elite %s"
CORPSE_TOOLTIP, UNITNAME_TITLE_PET, PLAYER, PVP_ENABLED, CORPSE = "Corpse of %s", "%s's Pet", "Player", "PvP", "Corpse"
UNITNAME_TITLE_CHARM = "%s's Minion"
LOCKED_WITH_SPELL = "Requires %s"

local postCall
local objectCall
Enum = { TooltipDataType = { Unit = 2, Object = 4 } }
TooltipDataProcessor = { AddTooltipPostCall = function(kind, fn)
  if kind == Enum.TooltipDataType.Unit then postCall = fn elseif kind == Enum.TooltipDataType.Object then objectCall = fn end
end }

C_PlayerInfo = { GUIDIsPlayer = function(guid) return guid:find("^Player") ~= nil end }
local players = { player = true }
function UnitIsPlayer(unit) return players[unit] or false end
function UnitFrame_Update(frame) frame.name:SetText(frame.english) end
function CompactUnitFrame_UpdateName(frame) frame.name:SetText(frame.english) end
DEAD, UNCONSCIOUS = "Dead", "Unconscious"
local bars = { DeadText = region("Dead"), UnconsciousText = region("Unconscious") }
TargetFrame = { TargetFrameContent = { TargetFrameContentMain = { HealthBarsContainer = bars } }, totFrame = { HealthBar = { DeadText = region("Dead") } } }
client.loaded.Blizzard_UnitFrame = true
client.load("Windows/UnitTooltip.lua")
assert(bars.DeadText.text == "Død" and bars.UnconsciousText.text == "Bevidstløs", bars.DeadText.text)
assert(TargetFrame.totFrame.HealthBar.DeadText.text == "Død")

local target = client.frame({ unit = "target", name = region(nil), english = "Courier Hammerfall" })
UnitFrame_Update(target)
assert(target.name.text == "Kurer Hammerfald", "target frame: " .. tostring(target.name.text))
local altEvent = client.lastEvent
local alt = false
function IsAltKeyDown() return alt end
alt = true
altEvent(nil, "MODIFIER_STATE_CHANGED", "LALT")
assert(target.name.text == "Courier Hammerfall", "Alt shows the English name: " .. target.name.text)
alt = false
altEvent(nil, "MODIFIER_STATE_CHANGED", "LALT")
assert(target.name.text == "Kurer Hammerfald", "releasing Alt shows the Danish name")
local plate = client.frame({ unit = "nameplate1", name = region(nil), english = "Winter Wolf" })
CompactUnitFrame_UpdateName(plate)
assert(plate.name.text == "Vinterulv", "nameplate: " .. tostring(plate.name.text))
local hidden = client.frame({ unit = "nameplate2", name = region(nil), english = "Winter Wolf", forbidden = true })
hidden.name.GetText = function() error("forbidden") end
CompactUnitFrame_UpdateName(hidden)
assert(hidden.name.text == "Winter Wolf", "a forbidden nameplate is left alone")
function IsInInstance() return true, "raid" end
client.onEvent(nil, "PLAYER_ENTERING_WORLD")
client.onEvent(nil, "PLAYER_REGEN_DISABLED")
local raidPlate = client.frame({ unit = "nameplate3", name = region(nil), english = "Winter Wolf" })
CompactUnitFrame_UpdateName(raidPlate)
assert(raidPlate.name.text == "Winter Wolf", "names stay English in combat in a raid")
client.onEvent(nil, "PLAYER_REGEN_ENABLED")
CompactUnitFrame_UpdateName(raidPlate)
assert(raidPlate.name.text == "Vinterulv", "names are Danish again after combat")
local units = {}
function UnitName(unit) return units[unit] end
local stuck = client.frame({ unit = "nameplate4", name = region(nil), english = "Winter Wolf" })
stuck.name.GetText = function() return client.secret end
units.nameplate4 = client.secret
CompactUnitFrame_UpdateName(stuck)
assert(stuck.name.text == "Winter Wolf", "a secret name in an instance is left alone")
units.nameplate4 = "Winter Wolf"
CompactUnitFrame_UpdateName(stuck)
assert(stuck.name.text == "Vinterulv", "a nameplate that kept a secret text is translated from the unit name after the instance")
local me = client.frame({ unit = "player", name = region(nil), english = "Courier Hammerfall" })
UnitFrame_Update(me)
assert(me.name.text == "Courier Hammerfall", "a player's frame name is untouched")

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
assert(lines[1].text == "Kurer Hammerfald", lines[1].text)
lines = show("Ironforge Mountaineer")
assert(lines[1].text == "Jernsmedje Fjeldmand", lines[1].text)
lines = show("Elder Crag Boar")
assert(lines[1].text == "Ældre Fjeldvildsvin", lines[1].text)
lines = show("Elder Testname")
assert(lines[1].text == "Gamle Testname", lines[1].text)
lines = show("Rabbit")
assert(lines[1].text == "Kanin", lines[1].text)
guid = "Player-1"
lines = show("Courier Hammerfall")
assert(lines[1].text == "Courier Hammerfall", "a player's name is untouched")
guid = "Creature-1"
guid = client.secret
lines = show("Courier Hammerfall", "<Fruit Vendor>")
assert(lines[1].text == "Kurer Hammerfald" and lines[2].text == "<Frugtsælger>", lines[2].text)
lines = show("Lord Rexxar", "<Fruit Vendor>", "Level 18 Human Mage (Player)")
assert(lines[1].text == "Lord Rexxar" and lines[2].text == "<Fruit Vendor>", "a player's guild stays")
lines = show("Bimble Longberry", "Fruit Vendor", "Level 30", "Gnomeregan Exiles", "PvP")
assert(lines[2].text == "Frugtsælger" and lines[4].text == "Gnomregan-eksilerne", lines[2].text)
lines = show("Thief Catcher Testname", "Level 60 (Elite)", "Ironforge")
assert(lines[1].text == "Tyvefanger Testname", lines[1].text)
lines = show("Ironforge Guard", "Level 55", "Ironforge", "PvP")
assert(lines[1].text == "Jernsmedje Vagt", lines[1].text)
assert(lines[3].text == "Jernsmedje", lines[3].text)
lines = show("Theramore Emissary")
assert(lines[1].text == "Teramor Udsending", lines[1].text)
lines = show("Stormwind Crier")
assert(lines[1].text == "Stormvind Udråber", lines[1].text)
lines = show("Prospector Testname")
assert(lines[1].text == "Malmsøger Testname", lines[1].text)
lines = show("Auctioneer Testname")
assert(lines[1].text == "Auktionarius Testname", lines[1].text)
guid = "Creature-1"
lines = show("Defias Thug", "Klaus's Minion")
assert(lines[2].text == "Klaus' lakaj", lines[2].text)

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

TipTextLeft1.text = "Ironforge"
objectCall({ GetName = function() return "Tip" end }, {})
assert(TipTextLeft1.text == "Jernsmedje", TipTextLeft1.text)
TipTextLeft1.text = "Stormwind Gate"
objectCall({ GetName = function() return "Tip" end }, {})
assert(TipTextLeft1.text == "Stormvinds Port", TipTextLeft1.text)
TipTextLeft2 = TipTextLeft2 or region(nil)
TipTextLeft1.text, TipTextLeft2.text = "Copper Vein", "Requires Mining"
objectCall({ GetName = function() return "Tip" end, NumLines = function() return 2 end }, {})
assert(TipTextLeft2.text == "Kræver Minedrift", TipTextLeft2.text)
