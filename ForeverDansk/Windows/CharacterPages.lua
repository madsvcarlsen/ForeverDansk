local _, ns = ...

local TITLE_KEYS = { "REPUTATION", "CURRENCY", "PVP", "SKILLS", "STATISTICS" }
local TAB_KEYS = {
  "CHARACTER_FRAME_TAB_CHARACTER", "CHARACTER_FRAME_TAB_REPUTATION", "CHARACTER_FRAME_TAB_SKILLS",
  "CHARACTER_FRAME_TAB_PVP", "CHARACTER_FRAME_TAB_CURRENCY", "CHARACTER_FRAME_TAB_STATISTICS",
}
-- Fixed texts of the four side pages: standings, checkboxes, empty prompts, detail rows.
local PAGE_KEYS = {
  "FACTION_STANDING_LABEL1", "FACTION_STANDING_LABEL2", "FACTION_STANDING_LABEL3", "FACTION_STANDING_LABEL4",
  "FACTION_STANDING_LABEL5", "FACTION_STANDING_LABEL6", "FACTION_STANDING_LABEL7", "FACTION_STANDING_LABEL8",
  "AT_WAR", "MOVE_TO_INACTIVE", "SHOW_FACTION_ON_MAINSCREEN", "FACTION_OTHER", "FACTION_INACTIVE",
  "REPUTATION_DETAIL_SELECT_PROMPT", "REPUTATION_AT_WAR_DESCRIPTION", "REPUTATION_MOVE_TO_INACTIVE",
  "REPUTATION_SHOW_AS_XP", "REPUTATION_TOOLTIP_ACCOUNT_WIDE_LABEL", "SKILL_DETAIL_SELECT_PROMPT",
  "WEAPON_SKILL_DETAIL_SAME_LEVEL_HEADER", "WEAPON_SKILL_DETAIL_BOSS_HEADER", "WEAPON_SKILL_DETAIL_SAME_LEVEL",
  "WEAPON_SKILL_DETAIL_SAME_LEVEL_RANGED", "WEAPON_SKILL_DETAIL_BOSS_RANGED", "WEAPON_SKILL_DETAIL_BOSS",
  "TOKEN_DETAIL_SELECT_PROMPT", "CURRENCY_DETAIL_TOTAL_CAP_LABEL", "CURRENCY_DETAIL_WEEKLY_CAP_LABEL", "UNUSED",
  "SHOW_ON_BACKPACK", "TOKEN_MOVE_TO_UNUSED", "TOKEN_SHOW_ON_BACKPACK",
}

ns.onAddOnLoaded("Blizzard_UIPanels_Game", function()
  local titles = ns.lookup(TITLE_KEYS)
  -- The paperdoll page shows the player's name, which may equal one of these words, so only other pages are translated.
  hooksecurefunc(CharacterFrame, "UpdateTitle", function(frame)
    if frame.activeSubframe ~= "PaperDollFrame" and characterFrameDisplayInfo[frame.activeSubframe] then
      ns.translate(frame:GetTitleText(), titles)
    end
  end)

  local tabs = ns.lookup(TAB_KEYS)
  for _, tab in ipairs(CharacterFrame.ModeTabs.Tabs) do
    ns.tooltipOwner(tab, tabs)
  end
end)

-- Fixed texts (exact or written with a format), then names from the client's data (skills, statistics, currency categories).
local fixed = ns.translator(PAGE_KEYS)
local function translate(region)
  if not region then return end
  local text = region:GetText()
  if not text or (issecretvalue and issecretvalue(text)) then return end
  local da = ns.PAGE_TEXT[text]
  if da then region:SetText(da) else fixed(region) end
end

-- City factions (Everlook, Booty Bay) are named after their place.
local function faction(region)
  local text = region and region:GetText()
  if not text or (issecretvalue and issecretvalue(text)) then return end
  local da = not ns.PAGE_TEXT[text] and (ns.FACTION_NAMES[text] or ns.PLACE_NAMES[text])
  if da then region:SetText(da) else translate(region) end
end

-- Numbers written with the client's separators ("4,401 / 12,000").
local function number(region)
  local text = region and region:GetText()
  if text and not (issecretvalue and issecretvalue(text)) then region:SetText(ns.number(text)) end
end

local function rows(scrollBox, fn)
  ScrollUtil.AddInitializedFrameCallback(scrollBox, function(_, frame) fn(frame) end, ns, true)
end

-- A side pane writes its title, description, empty prompt and rows through these methods; each is post-hooked on the pane itself.
local function sidePane(pane, subtitle)
  hooksecurefunc(pane, "SetPaneTitle", function(self)
    translate(self.Title)
    subtitle(self.Subtitle)
  end)
  hooksecurefunc(pane, "SetDescription", function(self, description)
    local da = description and ns.PAGE_TEXT[(description:gsub("\r\n", "\n"))]
    if da then self.Description:SetText(da) end
  end)
  hooksecurefunc(pane, "SetEmpty", function(self) translate(self.EmptyText) end)
  hooksecurefunc(pane, "LayoutRows", function(self)
    local resized = false
    for row in self.rowPools:EnumerateActive() do
      translate(row.Label)
      number(row.Value)
      -- Wrapped rows take the height of their text, measured before it was translated.
      if row.Label and not row.Value and not row.Icon then
        row:SetHeight(math.max(1, row.Label:GetStringHeight()))
        resized = true
      end
    end
    if resized then self.Content:Layout() end
  end)
end

local function checkbox(box)
  translate(box.Label)
  ns.tooltipOwner(box, translate)
end

-- A reputation bar shows its standing, or its progress on mouseover; both texts are stored on the bar.
local standings = ns.lookup({
  "FACTION_STANDING_LABEL1", "FACTION_STANDING_LABEL2", "FACTION_STANDING_LABEL3", "FACTION_STANDING_LABEL4",
  "FACTION_STANDING_LABEL5", "FACTION_STANDING_LABEL6", "FACTION_STANDING_LABEL7", "FACTION_STANDING_LABEL8",
})
local function reputationBar(bar)
  if not bar then return end
  local standing = bar.reputationStandingText
  if standing and not (issecretvalue and issecretvalue(standing)) and standings[standing] then
    bar.reputationStandingText = standings[standing]
  end
  if bar.barProgressText then bar.barProgressText = ns.number(bar.barProgressText) end
  local text = bar.Text and bar.Text:GetText()
  if text and not (issecretvalue and issecretvalue(text)) then
    translate(bar.Text)
    number(bar.Text)
  end
end

ns.onAddOnLoaded("Blizzard_UIPanels_Game", function()
  if SkillsFrame then
    rows(SkillsFrame.ScrollBox, function(frame)
      translate(frame.Name)
      translate(frame.Content and frame.Content.Name)
    end)
    sidePane(SkillsFrame.SkillDetailFrame, translate)
  end

  if ReputationFrame then
    rows(ReputationFrame.ScrollBox, function(frame)
      faction(frame.Name)
      if frame.Content then
        faction(frame.Content.Name)
        reputationBar(frame.Content.ReputationBar)
      end
    end)
    local pane = ReputationFrame.ReputationDetailFrame
    sidePane(pane, faction)
    hooksecurefunc(pane, "SetPaneTitle", function(self) reputationBar(self.StandingBar) end)
    checkbox(pane.AtWarCheckbox)
    checkbox(pane.MakeInactiveCheckbox)
    checkbox(pane.WatchFactionCheckbox)
  end
end)

ns.onAddOnLoaded("Blizzard_TokenUI", function()
  if not TokenFrame then return end
  -- A currency's name stays English: clicking a row compares the shown name with the API's English name.
  rows(TokenFrame.ScrollBox, function(frame)
    translate(frame.Name)
    translate(frame.Text)
    number(frame.Content and frame.Content.Count)
  end)
  local pane = TokenFrame.DetailFrame
  sidePane(pane, number)
  checkbox(pane.InactiveCheckbox)
  checkbox(pane.BackpackCheckbox)
end)

ns.onAddOnLoaded("Blizzard_Statistics", function()
  if not StatisticsFrame then return end
  rows(StatisticsFrame.ScrollBox, function(frame)
    translate(frame.Name)
    if frame.Content then
      translate(frame.Content.Name)
      number(frame.Content.Value)
    end
  end)
end)
