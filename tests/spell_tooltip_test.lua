local client = dofile("tests/client.lua")
local region = client.region

RANK, SPELL_CAST_TIME_SEC, SPELL_RANGE, SPELL_REAGENTS = "Rank", "%.2g sec cast", "%s yd range", "Reagents: |n"
RAGE_COST, SPELL_REQUIRED_FORM = "%s Rage", "Requires %s"
MANA_COST, SPELL_ON_NEXT_RANGED, SPELL_RECAST_TIME_DAYS = "%s Mana", "Attack speed", "%.2g day cooldown"

local postCall, auraCall, macroCall
Enum = { TooltipDataType = { Spell = 1, UnitAura = 7, Macro = 25 } }
TooltipDataProcessor = { AddTooltipPostCall = function(kind, fn)
  if kind == Enum.TooltipDataType.Spell then postCall = fn elseif kind == Enum.TooltipDataType.UnitAura then auraCall = fn
  elseif kind == Enum.TooltipDataType.Macro then macroCall = fn end
end }
client.load("Windows/SpellTooltip.lua")

local function show(rows, call)
  local tip = { NumLines = function() return #rows end, GetName = function() return "Tip" end }
  local out = {}
  for i, row in ipairs(rows) do
    -- A tooltip keeps its line regions, as in the client.
    _G["TipTextLeft" .. i] = _G["TipTextLeft" .. i] or region(nil)
    _G["TipTextRight" .. i] = _G["TipTextRight" .. i] or region(nil)
    out[i] = { _G["TipTextLeft" .. i], _G["TipTextRight" .. i] }
    out[i][1].text, out[i][2].text = row[1], row[2]
  end
  (call or postCall)(tip)
  return function(i, side) return out[i][side or 1].text end
end

local get = show({
  { "Fireball", "Rank 3" }, { "3.5 sec cast", "35 yd range" },
  { "Hurls a fiery ball that causes 53 to 68 Fire damage and an additional 6 Fire damage over 6 sec." },
  { "Reagents: Arcane Powder" },
})
assert(get(1) == "Ildkugle" and get(1, 2) == "Rang 3", get(1, 2))
assert(get(2) == "3,5 sek kastetid" and get(2, 2) == "35 m rækkevidde", get(2, 2))
assert(get(3) == "Slynger en brændende kugle, der gør 53 til 68 Ildskade og yderligere 6 Ildskade over 6 sek.", get(3))
assert(get(4) == "Reagenser: Arcane Powder", get(4))

get = show({ { "Polymorph" }, { "Transforms the enemy into a sheep, forcing it to wander around for up to 20 sec.  While wandering, the sheep cannot attack or cast spells but will regenerate very quickly.  Any damage will transform the target back into its normal form.  Only one target can be polymorphed at a time.  Only works on Beasts, Humanoids and Critters." } })
assert(get(1) == "Forheksning", get(1))
assert(get(2):find("^Forhekser fjenden til et får, der må vandre omkring i op til 20 sek%.  Imens kan fåret"), get(2))

get = show({ { "Fireball" }, { "Fireball" } })
assert(get(2) == "Fireball", "a spell name is only swapped on line 1")
get = show({ { "Frost Armor" }, { "Increases Armor by 30 and may slow attackers." }, { "29 minutes remaining" } }, auraCall)
assert(get(1) == "Frostrustning", get(1))
assert(get(2) == "Øger Rustning med 30 og kan bremse angribere.", get(2))
assert(get(3) == "29 minutter tilbage", get(3))
get = show({ { "Travel Form", "Shapeshift" }, { "Shapeshift into Travel Form, increasing movement speed by 40%.  Also protects the caster from Polymorph effects.  Only useable outdoors.\r\n\r\nThe act of shapeshifting frees the caster of Polymorph and Movement Impairing effects." } })
assert(get(1) == "Rejseham" and get(1, 2) == "Hamskifte", get(1, 2))
assert(get(2):find("^Skifter til Rejseham, så bevægelsesfarten øges med 40%%"), get(2))
get = show({ { "Mark of the Wild" }, { "Increases the friendly target's armor by 1,385, all attributes by 16 and all resistances by 27 for 1 hours." } })
assert(get(2) == "Øger det venlige måls rustning med 1.385, alle attributter med 16 og al modstand med 27 i 1 time.", get(2))
get = show({ { "Bash" }, { "10 Rage" }, { "Requires Bear Form, Dire Bear Form" }, { "Requires Moon Form" } })
assert(get(1) == "Dask", get(1))
assert(get(2) == "10 Raseri", get(2))
assert(get(3) == "Kræver Bjørneham, Urbjørneham", get(3))
get = show({ { "Shred" }, { "Shred the target, causing 225% damage plus 180 to the target.  Must be behind the target.  Awards 1 combo point." } }, macroCall)
assert(get(1) == "Flænsning" and get(2):find("^Flænser målet"), get(2))
get = show({ { "Auto Shot" }, { "1,240 Mana", "Attack speed" }, { "2 day cooldown" } })
assert(get(2) == "1.240 Mana" and get(2, 2) == "Angrebstempo", get(2, 2))
assert(get(3) == "2 dages nedkøling", get(3))
function IsAltKeyDown() return true end
get = show({ { "Fireball", "Rank 3" } })
assert(get(1) == "Fireball" and get(1, 2) == "Rank 3", get(1))
IsAltKeyDown = nil
get = show({ { "Stealth", "Magic" } })
assert(get(1) == "Snigen" and get(1, 2) == "Magi", get(1, 2))
-- Alt switches a shown tooltip to its English text and back.
local left, right = region("Stealth"), region("Magic")
GameTooltipTextLeft1, GameTooltipTextRight1 = left, right
GameTooltip.GetTooltipData = function() return { type = Enum.TooltipDataType.UnitAura, lines = { { leftText = "Stealth", rightText = "Magic", lineIndex = 1 } } } end
GameTooltip.IsShown = function() return true end
GameTooltip.NumLines = function() return 1 end
GameTooltip.GetName = function() return "GameTooltip" end
postCall(GameTooltip)
assert(left.text == "Snigen", left.text)
function IsAltKeyDown() return true end
client.onEvent(nil, "MODIFIER_STATE_CHANGED", "LALT")
assert(left.text == "Stealth" and right.text == "Magic", left.text)
function IsAltKeyDown() return false end
client.onEvent(nil, "MODIFIER_STATE_CHANGED", "LALT")
assert(left.text == "Snigen" and right.text == "Magi", left.text)
IsAltKeyDown = nil
print("ok spell tooltip")
