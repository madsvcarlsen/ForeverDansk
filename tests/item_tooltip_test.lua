local client = dofile("tests/client.lua")
local region = client.region

INVTYPE_CHEST, ITEM_BIND_ON_EQUIP, ARMOR_TEMPLATE = "Chest", "Binds when equipped", "%s Armor"
ITEM_MOD_STAMINA, ITEM_RESIST_SINGLE, DAMAGE_SCHOOL3 = "%c%s Stamina", "%c%d %s Resistance", "Fire"
DAMAGE_TEMPLATE, DPS_TEMPLATE, SPEED = "%s - %s Damage", "(%s damage per second)", "Speed"
SELL_PRICE = "Sell Price"
ITEM_SPELL_TRIGGER_ONEQUIP, ITEM_MIN_LEVEL = "Equip:", "Requires Level %d"
ITEM_MOD_SPELL_DAMAGE_DONE = "Increases damage done by magical spells and effects by up to %s."
TOOLTIP_ITEM_STAT_SPELL_POWER_INCREASE = "Equip: Increases damage and healing done by magical spells and effects by up to %1$d."
TOOLTIP_ITEM_STAT_CRIT_PERCENT_INCREASE = "Equip: Improves your chance to get a critical strike by %1$.1f%%."
ITEM_SPELL_TRIGGER_ONUSE, ITEM_COOLDOWN_TOTAL_MIN = "Use:", "(%d Min Cooldown)"
ITEM_COOLDOWN_TOTAL_HOURS, ITEM_DURATION_DAYS = "(%d |4Hour:Hours; Cooldown)", "Duration: %d |4day:days;"
ITEM_COOLDOWN_TOTAL, HOURS_ABBR = "(%s Cooldown)", "%d |4Hr:Hr;"
ITEM_SPELL_CHARGES, ITEM_MIN_SKILL, ITEM_SPELL_KNOWN = "%d |4Charge:Charges;", "Requires %s (%d)", "Already known"
ITEM_MOD_AXES, ITEM_MOD_FIRE_PENETRATION = "Increases axes skill by %s.", "Increases fire piercing by %s."

local postCall
Enum = { TooltipDataType = { Item = 0 } }
TooltipDataProcessor = { AddTooltipPostCall = function(kind, fn) if kind == Enum.TooltipDataType.Item then postCall = fn end end }
local ns = client.load("Windows/ItemTooltip.lua")
ns.ITEM_NAMES["Minor Healing Potion"] = "Ringe Helbredende Drik"

local function show(rows)
  local tip = { NumLines = function() return #rows end, GetName = function() return "Tip" end }
  local out = {}
  for i, row in ipairs(rows) do
    -- A tooltip keeps its line regions, as in the client.
    _G["TipTextLeft" .. i] = _G["TipTextLeft" .. i] or region(nil)
    _G["TipTextRight" .. i] = _G["TipTextRight" .. i] or region(nil)
    out[i] = { _G["TipTextLeft" .. i], _G["TipTextRight" .. i] }
    out[i][1].text, out[i][2].text = row[1], row[2]
  end
  postCall(tip)
  return function(i, side) return out[i][side].text end
end

local get = show({
  { "Chest", "" }, { "Binds when equipped" }, { "Chest", "Leather" }, { "120 Armor" }, { "+5 Stamina" },
  { "+10 Fire Resistance" }, { "12 - 23 Damage", "Speed 2.60" }, { "(6.7 damage per second)" },
  { "Equip: Improves your chance to hit by 1%." }, { "Requires Level 20" },
  { "Equip: Increases damage done by magical spells and effects by up to 12." },
  { "Equip: Increases damage and healing done by magical spells and effects by up to 2." },
  { "Equip: Improves your chance to get a critical strike by 1.0%." },
})
assert(get(1, 1) == "Chest", "an unknown item name is untouched")
assert(get(2, 1) == "Bindes, når den tages på", get(2, 1))
assert(get(3, 1) == "Bryst" and get(3, 2) == "Læder", get(3, 2))
assert(get(4, 1) == "120 Rustning", get(4, 1))
assert(get(5, 1) == "+5 Udholdenhed", get(5, 1))
assert(get(6, 1) == "+10 Ildmodstand", get(6, 1))
assert(get(7, 1) == "12 - 23 Skade" and get(7, 2) == "Hastighed 2,60", get(7, 2))
assert(get(8, 1) == "(6,7 skade pr. sekund)", get(8, 1))
assert(get(9, 1) == "Påtaget: Improves your chance to hit by 1%.", get(9, 1))
assert(get(10, 1) == "Kræver Niveau 20", get(10, 1))
assert(get(11, 1) == "Påtaget: Øger skade fra trolddomme og magiske effekter med op til 12.", get(11, 1))
assert(get(12, 1) == "Påtaget: Øger skade og helbredelse fra trolddomme og magiske effekter med op til 2.", get(12, 1))
assert(get(13, 1) == "Påtaget: Øger din chance for kritisk slag med 1,0%.", get(13, 1))

get = show({
  { "Potion" }, { "Use: Does something new. (2 Min Cooldown)" }, { "Use: Does something new. (1 Hour Cooldown)" },
  { "Use: Does something new. (3 Hours Cooldown)" }, { "Duration: 1 day" }, { "Duration: 3 days" }, { "1 Charge" },
  { "5 Charges" }, { "Requires Tailoring (150)" }, { "Already known" }, { "Equip: Increases axes skill by 5." },
  { "Equip: Increases fire piercing by 10." }, { "Use: Does something new. (1 Hr Cooldown)" },
})
assert(get(13, 1) == "Brug: Does something new. (1 t nedkøling)", get(13, 1))
assert(get(2, 1) == "Brug: Does something new. (2 Min Nedkøling)", get(2, 1))
assert(get(3, 1) == "Brug: Does something new. (1 Times Nedkøling)", get(3, 1))
assert(get(4, 1) == "Brug: Does something new. (3 Timers Nedkøling)", get(4, 1))
assert(get(5, 1) == "Varighed: 1 dag" and get(6, 1) == "Varighed: 3 dage", get(6, 1))
assert(get(7, 1) == "1 Anvendelse" and get(8, 1) == "5 Anvendelser", get(8, 1))
assert(get(9, 1) == "Kræver Tailoring (150)", get(9, 1))
assert(get(10, 1) == "Allerede lært", get(10, 1))
assert(get(11, 1) == "Påtaget: Øger øksefærdighed med 5.", get(11, 1))
assert(get(12, 1) == "Påtaget: Øger ildgennemboring med 10.", get(12, 1))

get = show({
  { "Potion" }, { "Duration: 3 |4day:days;" }, { "Large Seaforium Charge" }, { "Use: Something. (5 sec)" },
})
assert(get(2, 1) == "Varighed: 3 |4dag:dage;", get(2, 1))
assert(get(3, 1) == "Large Seaforium Charge", get(3, 1))
assert(get(4, 1):sub(1, 6) == "Brug: ", get(4, 1))
get = show({ { "Potion" }, { "Sell Price: 2 43" } })
assert(get(2, 1) == "Salgspris: 2 43", get(2, 1))
get = show({ { "Minor Healing Potion" } })
assert(get(1, 1) == "Ringe Helbredende Drik", get(1, 1))
ns.ITEM_DESCRIPTIONS["A dusty letter."] = "Et støvet brev."
get = show({ { "Potion" }, { '|cffffd100"A dusty letter."|r' }, { '"A dusty letter."' }, { '|cffffd100"Unknown words."|r' } })
assert(get(2, 1) == '|cffffd100"Et støvet brev."|r', get(2, 1))
assert(get(3, 1) == '"Et støvet brev."', get(3, 1))
assert(get(4, 1) == '|cffffd100"Unknown words."|r', get(4, 1))
print("ok item tooltip")
