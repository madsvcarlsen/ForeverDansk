local _, ns = ...

local HEADER_KEYS = {
  "STAT_CATEGORY_GENERAL", "STAT_CATEGORY_PRIMARY_ATTRIBUTES", "STAT_CATEGORY_WEAPONS", "STAT_CATEGORY_MODIFIERS",
  "STAT_CATEGORY_DEFENSE", "STAT_CATEGORY_COMBAT", "STAT_CATEGORY_RESISTANCE",
}

local LABEL_KEYS = {
  "HEALTH", "MANA", "RAGE", "ENERGY", "FOCUS", "STAT_MOVEMENT_SPEED",
  "SPELL_STAT1_NAME", "SPELL_STAT2_NAME", "SPELL_STAT3_NAME", "SPELL_STAT4_NAME", "SPELL_STAT5_NAME",
  "INVTYPE_WEAPONMAINHAND", "INVTYPE_WEAPONOFFHAND", "INVTYPE_RANGED", "DAMAGE",
  "STAT_ATTACK_POWER", "RANGED_ATTACK_POWER", "STAT_HIT_CHANCE", "STAT_CRITICAL_STRIKE", "STAT_HASTE",
  "STAT_EXPERTISE", "STAT_ARMOR_PENETRATION", "STAT_SPELLPOWER", "STAT_SPELLHEALING", "STAT_SPELL_PENETRATION", "MANA_REGEN",
  "DEFENSE", "STAT_DODGE", "STAT_BLOCK", "STAT_PARRY", "STAT_ARMOR",
  "DAMAGE_SCHOOL3", "DAMAGE_SCHOOL4", "DAMAGE_SCHOOL5", "DAMAGE_SCHOOL6", "DAMAGE_SCHOOL7",
}

-- Tooltip lines besides the stat names: descriptions, many of them formats with values.
local TOOLTIP_KEYS = {
  "ARMOR_MAX_EFFECTIVENESS_TOOLTIP", "ARMOR_PENETRATION_TOOLTIP", "BLOCK_CHANCE", "CR_DODGE_BASE_STAT_TOOLTIP",
  "CR_PARRY_BASE_STAT_TOOLTIP", "CR_PET_DODGE_BASE_STAT_TOOLTIP", "DEFAULT_AGILITY_TOOLTIP",
  "DEFAULT_INTELLECT_TOOLTIP", "DEFAULT_SPIRIT_TOOLTIP", "DEFAULT_STAMINA_TOOLTIP", "DEFAULT_STATDEFENSE_TOOLTIP",
  "DEFAULT_STRENGTH_TOOLTIP", "DODGE_CHANCE", "DRUID_AGILITY_TOOLTIP", "HUNTER_AGILITY_TOOLTIP",
  "MANA_REGEN_TOOLTIP", "MELEE_ATTACK_POWER", "MELEE_ATTACK_POWER_SPELL_POWER_TOOLTIP",
  "MELEE_ATTACK_POWER_TOOLTIP", "PALADIN_STRENGTH_TOOLTIP", "PARRY_CHANCE", "RESISTANCE_EXCELLENT",
  "RESISTANCE_FAIR", "RESISTANCE_GOOD", "RESISTANCE_NONE", "RESISTANCE_POOR", "RESISTANCE_TOOLTIP_SUBTEXT",
  "RESISTANCE_VERYGOOD", "ROGUE_AGILITY_TOOLTIP", "ROGUE_INTELLECT_TOOLTIP", "ROGUE_SPIRIT_TOOLTIP",
  "SHAMAN_STRENGTH_TOOLTIP", "SPELL_PENETRATION_TOOLTIP", "STAT_ARMOR_PET_TOOLTIP", "STAT_ARMOR_TARGET_TOOLTIP",
  "STAT_ARMOR_TOOLTIP", "STAT_BLOCK_VALUE_FLAT_TOOLTIP", "STAT_HEALTH_PET_TOOLTIP", "STAT_HEALTH_TOOLTIP",
  "STAT_PET_HIT_TOOLTIP", "STAT_SPELLHEALING_TOOLTIP", "STAT_SPELLPOWER_PET_TOOLTIP", "STAT_SPELLPOWER_TOOLTIP",
  "STAT_WARLOCK_HEALTH_PET_TOOLTIP", "STAT_WARLOCK_PET_MANA_REGEN_TOOLTIP", "STAT_WARLOCK_PET_MANA_TOOLTIP",
  "WARRIOR_AGILITY_TOOLTIP", "WARRIOR_INTELLECT_TOOLTIP", "WARRIOR_SPIRIT_TOOLTIP", "WARRIOR_STRENGTH_TOOLTIP",
  "CR_DEFAULT_HIT_CAP_TOOLTIP", "CR_EXPERTISE_TOOLTIP", "CR_HASTE_MELEE_TOOLTIP", "CR_HASTE_RANGED_TOOLTIP",
  "CR_HASTE_SPELL_TOOLTIP", "CR_HIT_MELEE_TOOLTIP", "CR_HIT_OFFHAND_TOOLTIP", "CR_HIT_RANGED_TOOLTIP",
  "CR_HIT_SPELL_TOOLTIP", "CR_PET_EXPERTISE_TOOLTIP", "CR_RANGED_EXPERTISE_TOOLTIP", "SPIRIT_STANDING_WARNING",
  "STAT_ATTACKER_LEVEL", "STAT_CRIT_BONUS", "STAT_CRIT_MELEE", "STAT_CRIT_RANGED", "STAT_CRIT_SPELL", "MELEE",
  "RANGED", "PET", "RESISTANCE_TYPE2", "RESISTANCE_TYPE3", "RESISTANCE_TYPE4", "RESISTANCE_TYPE5",
  "RESISTANCE_TYPE6", "ATTACK_SPEED_SECONDS", "STAT_DPS_SHORT",
  "STAT_MANA_TOOLTIP", "STAT_ENERGY_TOOLTIP", "STAT_RAGE_TOOLTIP", "STAT_FOCUS_TOOLTIP",
  "STAT_MOVEMENT_GROUND_TOOLTIP", "STAT_MOVEMENT_SWIM_TOOLTIP", "STAT_MOVEMENT_FLIGHT_TOOLTIP", "CR_SPEED_TOOLTIP",
  "ROGUE_MELEE_ATTACK_POWER_TOOLTIP", "HUNTER_MELEE_ATTACK_POWER_TOOLTIP", "DRUID_MELEE_ATTACK_POWER_TOOLTIP",
}

-- Rows are pooled and re-initialized by the scroll box; stat updates also rewrite labels through PaperDollFrame_SetLabelAndText.
ns.onAddOnLoaded("Blizzard_UIPanels_Game", function()
  local headers = ns.lookup(HEADER_KEYS)
  local labels = {}
  for en, da in pairs(ns.lookup(LABEL_KEYS)) do
    labels[STAT_FORMAT:format(en)] = STAT_FORMAT:format(da)
  end

  -- A tooltip's first line is HIGHLIGHT_FONT_COLOR_CODE, the stat name, a space and the value; the name is swapped.
  local names = {}
  for en, da in pairs(ns.lookup(LABEL_KEYS)) do names[#names + 1] = { en = en .. " ", da = da .. " " } end
  for en, da in pairs(ns.lookup(TOOLTIP_KEYS)) do
    if not en:find("[%%|\n]") then names[#names + 1] = { en = en .. " ", da = da .. " " } end
  end
  table.sort(names, function(a, b) return #a.en > #b.en end)
  local describe = ns.translator(TOOLTIP_KEYS)
  -- "Main Hand" (a tooltip title), "DPS:" and "Daggers:" (weapon lines: a stat or weapon skill and a colon).
  local words = ns.lookup(LABEL_KEYS)
  for en, da in pairs(ns.lookup(TOOLTIP_KEYS)) do words[en] = da end
  local function word(text) return words[text] or (ns.PAGE_TEXT and ns.PAGE_TEXT[text]) end
  local function translateTooltipLine(region)
    local text = region:GetText()
    if text == nil or (issecretvalue and issecretvalue(text)) then return end
    local prefix = HIGHLIGHT_FONT_COLOR_CODE
    if text:sub(1, #prefix) == prefix then
      for _, name in ipairs(names) do
        if text:sub(#prefix + 1, #prefix + #name.en) == name.en then
          region:SetText(prefix .. name.da .. ns.number(text:sub(#prefix + #name.en + 1)))
          return
        end
      end
    end
    if labels[text] then
      region:SetText(labels[text])
    elseif not describe(region) then
      local name = text:match("^(.-):$")
      local da = word(name or text)
      if da then region:SetText(name and STAT_FORMAT:format(da) or da) end
    end
  end

  local function onRow(_, frame)
    if frame.Title then ns.translate(frame.Title, headers) end
    if frame.Label then
      ns.translate(frame.Label, labels)
      ns.tooltipOwner(frame, translateTooltipLine)
    end
  end
  for _, pane in ipairs({ CharacterStatsPaneScrollBox, CharacterStatsPanePetScrollBox }) do
    ScrollUtil.AddInitializedFrameCallback(pane.ScrollBox, onRow, ns)
  end
  hooksecurefunc("PaperDollFrame_SetLabelAndText", function(statFrame)
    if statFrame.Label then ns.translate(statFrame.Label, labels) end
  end)
end)
