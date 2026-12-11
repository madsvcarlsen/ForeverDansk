local _, ns = ...

local TOOLTIP_KEYS = {
  "TALENT_BUTTON_TOOLTIP_RANK_FORMAT", "TALENT_BUTTON_TOOLTIP_RANK_NO_MAX_FORMAT", "TALENT_BUTTON_TOOLTIP_NEXT_RANK",
  "TALENT_BUTTON_TOOLTIP_PURCHASE_INSTRUCTIONS", "TALENT_BUTTON_TOOLTIP_REFUND_INSTRUCTIONS",
  "TALENT_BUTTON_TOOLTIP_SELECTION_INSTRUCTIONS", "TALENT_BUTTON_TOOLTIP_SELECTION_CURRENT_INSTRUCTIONS",
  "TALENT_BUTTON_TOOLTIP_SELECTION_COST_ERROR", "TALENT_BUTTON_TOOLTIP_SELECTION_CHOICE_ERROR",
  "TALENT_BUTTON_TOOLTIP_SELECTION_ERROR", "TALENT_BUTTON_TOOLTIP_SELECT_TITLE", "TALENT_BUTTON_TOOLTIP_REPLACED_BY_FORMAT",
  "TALENT_BUTTON_TOOLTIP_SELECT_INSTRUCTIONS", "TALENT_BUTTON_TOOLTIP_SELECT_CHANGE_INSTRUCTIONS",
  "TALENT_BUTTON_TOOLTIP_NOT_ON_ACTION_BAR", "TALENT_BUTTON_TOOLTIP_COST_FORMAT",
  "GENERIC_TRAIT_FRAME_EDGE_REQUIREMENTS_BUTTON_TOOLTIP",
}
local STATIC_KEYS = { "UNSPENT_POINTS", "TALENT_SPEC_ACTIVE", "TALENT_SPEC_ACTIVATE", "TALENT_FRAME_APPLY_BUTTON_TEXT" }
local TAB_KEYS = { "DUAL_SPEC_PRIMARY", "DUAL_SPEC_SECONDARY" }
local TITLE_KEYS = { "TALENTS", "SPELLBOOK", "SPECIALIZATION" }
local BUTTON_TOOLTIP_KEYS = { "TALENT_FRAME_DISCARD_CHANGES_BUTTON_TOOLTIP", "TALENT_FRAME_RESET_BUTTON_TOOLTIP", "TALENT_SPEC_LOCKED" }

local translateTooltipLine = ns.translator(TOOLTIP_KEYS)

-- A requirement line ("Spend 5 more |4point:points; in Arcane |4Talent:Talents;") comes from the TraitCond table; the font string resolves the |4 plurals when drawn. Returns true when the line was translated.
local spendText = "Brug %s point mere på talenter i %s"
if ns.dialectWord then spendText = ns.dialectWord(spendText) end

local function translateLine(region)
  local text = region:GetText()
  if not text or (issecretvalue and issecretvalue(text)) then return end
  local n, tree = text:gsub("|4[^:]*:([^;]*);", "%1"):match("^Spend (%d+) more points? in (.+) Talents?$")
  if n and ns.TREE_NAMES[tree] then
    region:SetText(spendText:format(n, ns.TREE_NAMES[tree]))
    return true
  end
  return translateTooltipLine(region)
end

local function translateTab(tab)
  local text = tab.Text and tab.Text:GetText()
  if not text then return end
  for en, da in pairs(ns.lookup(TAB_KEYS)) do
    if text:sub(1, #en) == en then tab.Text:SetText(da .. text:sub(#en + 1)) return end
  end
end

-- The talent buttons are pooled, so their tooltips are reached through the event the talent window sends after building one.
EventRegistry:RegisterCallback("TalentDisplay.TooltipCreated", function(_, _, tooltip)
  ns.translateSpellTooltip(tooltip, translateLine)
  tooltip:Show()
end, ns)

ns.onAddOnLoaded("Blizzard_PlayerSpells", function()
  local window = PlayerSpellsFrame
  local frame = window and window.TalentsFrame
  if not frame then return end

  local static = ns.lookup(STATIC_KEYS)
  local currency, spec = frame.ClassCurrencyDisplay or {}, frame.ActiveSpec or {}
  for _, region in pairs({ currency.UnspentLabel, spec.ActiveLabel, spec.ActivateButton, frame.ApplyButton }) do
    ns.translate(region, static)
  end

  local buttonTips = ns.lookup(BUTTON_TOOLTIP_KEYS)
  for _, button in ipairs({ frame.UndoButton, frame.ResetButton }) do
    ns.tooltipOwner(button, buttonTips)
  end
  for _, tab in ipairs(frame.TabSystem and frame.TabSystem.tabs or {}) do
    hooksecurefunc(tab, "UpdateTabText", translateTab)
    translateTab(tab)
    ns.tooltipOwner(tab, buttonTips)
  end

  hooksecurefunc(frame, "RefreshTreeHeaders", function(self)
    for _, header in ipairs(self.treeHeaders or {}) do
      local name = header.Name and header.Name:GetText()
      if name and ns.TREE_NAMES[name] then header.Name:SetText(ns.TREE_NAMES[name]) end
    end
  end)

  local titles = ns.lookup(TITLE_KEYS)
  hooksecurefunc(window, "UpdateFrameTitle", function(self)
    local title = self.GetTitleText and self:GetTitleText()
    if title then ns.translate(title, titles) end
  end)
end)
