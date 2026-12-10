local _, ns = ...

local KEYS = {
  "INVTYPE_HEAD", "INVTYPE_NECK", "INVTYPE_SHOULDER", "INVTYPE_BODY", "INVTYPE_CHEST", "INVTYPE_ROBE", "INVTYPE_WAIST",
  "INVTYPE_LEGS", "INVTYPE_FEET", "INVTYPE_WRIST", "INVTYPE_HAND", "INVTYPE_FINGER", "INVTYPE_TRINKET", "INVTYPE_CLOAK",
  "INVTYPE_WEAPON", "INVTYPE_SHIELD", "INVTYPE_2HWEAPON", "INVTYPE_WEAPONMAINHAND", "INVTYPE_WEAPONOFFHAND",
  "INVTYPE_HOLDABLE", "INVTYPE_RANGED", "INVTYPE_RANGEDRIGHT", "INVTYPE_THROWN", "INVTYPE_RELIC", "INVTYPE_TABARD",
  "INVTYPE_BAG", "INVTYPE_QUIVER", "INVTYPE_AMMO",
  "ITEM_BIND_ON_EQUIP", "ITEM_BIND_ON_USE", "ITEM_BIND_ON_PICKUP", "ITEM_BIND_QUEST", "ITEM_SOULBOUND",
  "ITEM_ACCOUNTBOUND", "ITEM_BIND_TO_ACCOUNT", "ITEM_UNIQUE", "ITEM_UNIQUE_MULTIPLE", "ITEM_UNIQUE_EQUIPPABLE",
  "ITEM_CONJURED", "ITEM_STARTS_QUEST", "ITEM_READABLE", "ITEM_OPENABLE", "ITEM_UNSELLABLE", "ITEM_CREATED_BY",
  "ITEM_WRAPPED_BY", "ITEM_MIN_LEVEL", "ITEM_LEVEL", "ITEM_LEVEL_RANGE", "ITEM_REQ_SKILL", "ITEM_REQ_REPUTATION",
  "ITEM_CLASSES_ALLOWED", "ITEM_RACES_ALLOWED", "ITEM_MOD_STRENGTH", "ITEM_MOD_AGILITY", "ITEM_MOD_STAMINA",
  "ITEM_MOD_INTELLECT", "ITEM_MOD_SPIRIT", "ITEM_RESIST_SINGLE", "ITEM_RESIST_ALL", "ARMOR_TEMPLATE",
  "SHIELD_BLOCK_TEMPLATE", "DAMAGE_TEMPLATE", "DAMAGE_TEMPLATE_WITH_SCHOOL", "SINGLE_DAMAGE_TEMPLATE",
  "SINGLE_DAMAGE_TEMPLATE_WITH_SCHOOL", "PLUS_DAMAGE_TEMPLATE", "PLUS_DAMAGE_TEMPLATE_WITH_SCHOOL", "DPS_TEMPLATE",
  "DURABILITY_TEMPLATE", "ITEM_DURATION_MIN", "ITEM_DURATION_SEC", "ITEM_COOLDOWN_TIME", "ITEM_COOLDOWN_TIME_MIN",
  "ITEM_COOLDOWN_TIME_SEC", "ITEM_SPELL_CHARGES_NONE", "ITEM_SET_BONUS", "ITEM_SET_BONUS_GRAY", "ITEM_PROPOSED_ENCHANT",
  "ITEM_ENCHANT_DISCLAIMER", "CONTAINER_SLOTS", "CURRENTLY_EQUIPPED", "EQUIPPED", "IF_EQUIPPED_TOGETHER",
  "DAMAGE_SCHOOL2", "DAMAGE_SCHOOL3", "DAMAGE_SCHOOL4", "DAMAGE_SCHOOL5", "DAMAGE_SCHOOL6", "DAMAGE_SCHOOL7",
  "RESISTANCE_TYPE1", "RESISTANCE_TYPE2", "RESISTANCE_TYPE3", "RESISTANCE_TYPE4", "RESISTANCE_TYPE5", "RESISTANCE_TYPE6",
}
-- A line that starts with one of these keeps the rest as written: the spell text after it is client data.
local PREFIX_KEYS = { "ITEM_SPELL_TRIGGER_ONEQUIP", "ITEM_SPELL_TRIGGER_ONUSE", "ITEM_SPELL_TRIGGER_ONPROC" }

local function words(value)
  return ns.ITEM_WORDS[value] or ns.UNIT_WORDS[value]
end

local translate = ns.translator(KEYS, words)
local prefixes = ns.lookup(PREFIX_KEYS)
local speed = ns.lookup({ "SPEED" })[SPEED]

local function translateLine(region)
  local text = region:GetText()
  if not text or (issecretvalue and issecretvalue(text)) then return end
  for en, da in pairs(prefixes) do
    if text:sub(1, #en) == en then
      region:SetText(da .. text:sub(#en + 1))
      return
    end
  end
  if ns.ITEM_WORDS[text] then
    region:SetText(ns.ITEM_WORDS[text])
    return
  end
  if speed and text:sub(1, #SPEED + 1) == SPEED .. " " then
    region:SetText(speed .. text:sub(#SPEED + 1))
    return
  end
  translate(region)
end

if TooltipDataProcessor and Enum.TooltipDataType then
  TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Item, function(tooltip)
    local name = tooltip:GetName()
    if not name then return end
    -- Line 1 is the item's name.
    for i = 2, tooltip:NumLines() do
      for _, side in ipairs({ "Left", "Right" }) do
        local line = _G[name .. "Text" .. side .. i]
        if line then translateLine(line) end
      end
    end
  end)
end
