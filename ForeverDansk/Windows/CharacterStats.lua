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

-- Rows are pooled and re-initialized by the scroll box; stat updates also rewrite labels through PaperDollFrame_SetLabelAndText.
ns.onAddOnLoaded("Blizzard_UIPanels_Game", function()
  local headers = ns.lookup(HEADER_KEYS)
  local labels = {}
  for en, da in pairs(ns.lookup(LABEL_KEYS)) do
    labels[STAT_FORMAT:format(en)] = STAT_FORMAT:format(da)
  end

  local function onRow(_, frame)
    if frame.Title then ns.translate(frame.Title, headers) end
    if frame.Label then ns.translate(frame.Label, labels) end
  end
  for _, pane in ipairs({ CharacterStatsPaneScrollBox, CharacterStatsPanePetScrollBox }) do
    ScrollUtil.AddInitializedFrameCallback(pane.ScrollBox, onRow, ns)
  end
  hooksecurefunc("PaperDollFrame_SetLabelAndText", function(statFrame)
    if statFrame.Label then ns.translate(statFrame.Label, labels) end
  end)
end)
