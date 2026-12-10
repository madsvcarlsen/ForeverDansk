local client = dofile("tests/client.lua")
local region = client.region

INVTYPE_CHEST, ITEM_BIND_ON_EQUIP, ARMOR_TEMPLATE = "Chest", "Binds when equipped", "%s Armor"
ITEM_MOD_STAMINA, ITEM_RESIST_SINGLE, DAMAGE_SCHOOL3 = "%c%s Stamina", "%c%d %s Resistance", "Fire"
DAMAGE_TEMPLATE, DPS_TEMPLATE, SPEED = "%s - %s Damage", "(%s damage per second)", "Speed"
ITEM_SPELL_TRIGGER_ONEQUIP, ITEM_MIN_LEVEL = "Equip:", "Requires Level %d"
ITEM_MOD_SPELL_DAMAGE_DONE = "Increases damage done by magical spells and effects by up to %s."
TOOLTIP_ITEM_STAT_SPELL_POWER_INCREASE = "Equip: Increases damage and healing done by magical spells and effects by up to %1$d."
TOOLTIP_ITEM_STAT_CRIT_PERCENT_INCREASE = "Equip: Improves your chance to get a critical strike by %1$.1f%%."

local postCall
Enum = { TooltipDataType = { Item = 0 } }
TooltipDataProcessor = { AddTooltipPostCall = function(kind, fn) if kind == Enum.TooltipDataType.Item then postCall = fn end end }
client.load("Windows/ItemTooltip.lua")

local function show(rows)
  local tip = { NumLines = function() return #rows end, GetName = function() return "Tip" end }
  local out = {}
  for i, row in ipairs(rows) do
    out[i] = { region(row[1]), region(row[2]) }
    _G["TipTextLeft" .. i], _G["TipTextRight" .. i] = out[i][1], out[i][2]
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
assert(get(1, 1) == "Chest", "the item name is untouched")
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
print("ok item tooltip")
