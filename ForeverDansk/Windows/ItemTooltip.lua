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
  "ITEM_BIND_TO_BNETACCOUNT", "ITEM_BNETACCOUNTBOUND", "ITEM_CAN_BE_READ", "ITEM_COOLDOWN_TIME_DAYS",
  "ITEM_COOLDOWN_TIME_HOURS", "ITEM_DISENCHANT_ANY_SKILL", "ITEM_DISENCHANT_MIN_SKILL",
  "ITEM_DISENCHANT_NOT_DISENCHANTABLE", "ITEM_DURATION_DAYS", "ITEM_DURATION_HOURS", "ITEM_ENCHANT_TIME_LEFT_DAYS",
  "ITEM_ENCHANT_TIME_LEFT_HOURS", "ITEM_ENCHANT_TIME_LEFT_MIN", "ITEM_ENCHANT_TIME_LEFT_SEC", "ITEM_LEVEL_RANGE_CURRENT",
  "ITEM_LIMIT_CATEGORY", "ITEM_LIMIT_CATEGORY_MULTIPLE", "ITEM_MIN_SKILL", "ITEM_RANDOM_ENCHANT", "ITEM_REQ_ALLIANCE",
  "ITEM_REQ_HORDE", "ITEM_SIGNABLE", "ITEM_SPELL_CHARGES", "ITEM_SPELL_KNOWN", "ITEM_VENDOR_STACK_BUY",
}
-- A "Use:" line ends with the item's cooldown, "(2 Min Cooldown)".
-- Forever writes "(1 Hr Cooldown)": ITEM_COOLDOWN_TOTAL with an abbreviated time.
local COOLDOWN_KEYS = { "ITEM_COOLDOWN_TOTAL_DAYS", "ITEM_COOLDOWN_TOTAL_HOURS", "ITEM_COOLDOWN_TOTAL_MIN",
  "ITEM_COOLDOWN_TOTAL_SEC", "ITEM_COOLDOWN_TOTAL" }
local ABBR_KEYS = { "DAYS_ABBR", "HOURS_ABBR", "MINUTES_ABBR", "SECONDS_ABBR" }
for _, key in ipairs(COOLDOWN_KEYS) do KEYS[#KEYS + 1] = key end
-- A line that starts with one of these is followed by a stat line or by spell text, which is client data.
local PREFIX_KEYS = { "ITEM_SPELL_TRIGGER_ONEQUIP", "ITEM_SPELL_TRIGGER_ONUSE", "ITEM_SPELL_TRIGGER_ONPROC" }

local STAT_KEYS = {
  "ITEM_MOD_MANA", "ITEM_MOD_HEALTH", "ITEM_MOD_DEFENSE_SKILL_RATING", "ITEM_MOD_DODGE_RATING", "ITEM_MOD_PARRY_RATING",
  "ITEM_MOD_BLOCK_RATING", "ITEM_MOD_HIT_MELEE_RATING", "ITEM_MOD_HIT_RANGED_RATING", "ITEM_MOD_HIT_SPELL_RATING",
  "ITEM_MOD_CRIT_MELEE_RATING", "ITEM_MOD_CRIT_RANGED_RATING", "ITEM_MOD_CRIT_SPELL_RATING", "ITEM_MOD_HIT_RATING",
  "ITEM_MOD_CRIT_RATING", "ITEM_MOD_HASTE_RATING", "ITEM_MOD_EXPERTISE_RATING", "ITEM_MOD_SPELL_HEALING_DONE",
  "ITEM_MOD_SPELL_DAMAGE_DONE", "ITEM_MOD_ATTACK_POWER", "ITEM_MOD_RANGED_ATTACK_POWER", "ITEM_MOD_MANA_REGENERATION",
  "ITEM_MOD_FERAL_ATTACK_POWER", "ITEM_MOD_ARMOR_PENETRATION_RATING", "ITEM_MOD_SPELL_POWER",
  "ITEM_MOD_HEALTH_REGENERATION", "ITEM_MOD_HEALTH_REGEN", "ITEM_MOD_SPELL_PENETRATION", "ITEM_MOD_BLOCK_VALUE",
  "ITEM_MOD_EXTRA_ARMOR", "ITEM_MOD_PHYSICAL_DAMAGE_DONE", "ITEM_MOD_HOLY_DAMAGE_DONE", "ITEM_MOD_FIRE_DAMAGE_DONE",
  "ITEM_MOD_NATURE_DAMAGE_DONE", "ITEM_MOD_FROST_DAMAGE_DONE", "ITEM_MOD_SHADOW_DAMAGE_DONE",
  "ITEM_MOD_ARCANE_DAMAGE_DONE", "ITEM_MOD_ARCANE_PENETRATION", "ITEM_MOD_FIRE_PENETRATION", "ITEM_MOD_FROST_PENETRATION",
  "ITEM_MOD_NATURE_PENETRATION", "ITEM_MOD_SHADOW_PENETRATION", "ITEM_MOD_SPELL_RESISTANCE_ALL_SCHOOLS", "ITEM_MOD_AXES",
  "ITEM_MOD_BOWS", "ITEM_MOD_CROSSBOWS", "ITEM_MOD_DAGGERS", "ITEM_MOD_DUAL_WIELD", "ITEM_MOD_FIST_WEAPONS",
  "ITEM_MOD_GUNS", "ITEM_MOD_MACES", "ITEM_MOD_POLEARMS", "ITEM_MOD_STAVES", "ITEM_MOD_SWORDS", "ITEM_MOD_THROWN",
  "ITEM_MOD_TWOHANDED_AXES", "ITEM_MOD_TWOHANDED_MACES", "ITEM_MOD_TWOHANDED_SWORDS", "ITEM_MOD_WANDS",
  "ITEM_MOD_ALCHEMY", "ITEM_MOD_BLACKSMITHING", "ITEM_MOD_COOKING", "ITEM_MOD_ENCHANTING", "ITEM_MOD_ENGINEERING",
  "ITEM_MOD_FIRST_AID", "ITEM_MOD_FISHING", "ITEM_MOD_HERBALISM", "ITEM_MOD_LEATHERWORKING", "ITEM_MOD_MINING",
  "ITEM_MOD_SKINNING", "ITEM_MOD_TAILORING",
}
for _, key in ipairs(STAT_KEYS) do KEYS[#KEYS + 1] = key end
-- Whole stat lines, "Equip:" included (TOOLTIP_ITEM_STAT_*).
for key in pairs(ns.L) do
  if key:find("^TOOLTIP_ITEM_STAT_") then KEYS[#KEYS + 1] = key end
end

local function words(value)
  return ns.ITEM_WORDS[value] or ns.UNIT_WORDS[value]
end

local translate = ns.translator(KEYS, words)
local map, formats = ns.lookup(KEYS), ns.formats(KEYS)
local prefixes = ns.lookup(PREFIX_KEYS)
local cooldowns, abbreviations = ns.formats(COOLDOWN_KEYS), ns.formats(ABBR_KEYS)
local function duration(value) return ns.reformat(value, abbreviations) end
local speed = ns.lookup({ "SPEED" })[SPEED]
-- The sell price line is "Sell Price: " followed by coin icons.
local sellPrice = ns.lookup({ "SELL_PRICE" })[SELL_PRICE]
local sellPrefix = SELL_PRICE and SELL_PRICE .. ":"

-- The yellow flavour text: the item's description in quotes, usually inside a colour code.
local function flavour(text)
  local pre, body, post = text:match('^(|c%x%x%x%x%x%x%x%x)"(.*)"(|r)$')
  if not pre then pre, body, post = "", text:match('^"(.*)"$'), "" end
  local da = body and ns.ITEM_DESCRIPTIONS[body]
  return da and (pre .. '"' .. da .. '"' .. post)
end

local function translateUncached(region)
  local text = region:GetText()
  if not text or (issecretvalue and issecretvalue(text)) then return end
  local quoted = flavour(text)
  if quoted then
    region:SetText(quoted)
    return
  end
  local whole = map[text] or ns.reformat(text, formats, function(v) return map[v] or words(v) end)
  for en, da in pairs(prefixes) do
    -- A whole-line format such as "%s (%d sec)" must not take a "Use:" line and leave "Use:" in English.
    if whole and text:sub(1, #en) == en and whole:sub(1, #da) ~= da then whole = nil end
  end
  if whole then
    region:SetText(whole)
    return
  end
  for en, da in pairs(prefixes) do
    if text:sub(1, #en) == en then
      local rest = text:sub(#en + 1)
      local space, body = rest:match("^(%s*)(.*)$")
      local head, cooldown = body:match("^(.*) (%([^()]*%))$")
      cooldown = cooldown and ns.reformat(cooldown, cooldowns, duration)
      if cooldown then body = head end
      body = map[body] or ns.reformat(body, formats, words) or (ns.describeSpell and ns.describeSpell(body)) or body
      region:SetText(da .. space .. body .. (cooldown and " " .. cooldown or ""))
      return
    end
  end
  if ns.ITEM_WORDS[text] then
    region:SetText(ns.ITEM_WORDS[text])
    return
  end
  if sellPrice and text:sub(1, #sellPrefix) == sellPrefix then
    region:SetText(sellPrice .. text:sub(#SELL_PRICE + 1))
    return
  end
  if speed and text:sub(1, #SPEED + 1) == SPEED .. " " then
    region:SetText(speed .. ns.number(text:sub(#SPEED + 1)))
    return
  end
  translate(region)
end

-- Item tooltips are rebuilt often (every 0.2 seconds while an item is hovered), so each line's result is remembered by its English text.
local translateLine = ns.cachedLine(translateUncached)

if Enum and Enum.TooltipDataType then
  ns.tooltipPostCall(Enum.TooltipDataType.Item, function(tooltip)
    local name = tooltip:GetName()
    if not name or ns.showEnglish() then return end
    local title = _G[name .. "TextLeft1"]
    local text = title and title:GetText()
    if text and not (issecretvalue and issecretvalue(text)) and ns.ITEM_NAMES[text] then
      title:SetText(ns.ITEM_NAMES[text])
    end
    local left, right = ns.tooltipLines(name)
    for i = 2, tooltip:NumLines() do
      if left[i] then translateLine(left[i]) end
      if right[i] then translateLine(right[i]) end
    end
  end)
end
