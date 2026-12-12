local _, ns = ...

local KEYS = {
  "TRADE_SKILLS", "PROFESSIONS_FIRST_PROFESSION", "PROFESSIONS_SECOND_PROFESSION", "PROFESSIONS_MISSING_PROFESSION",
  "PROFESSIONS_COOKING", "PROFESSIONS_COOKING_MISSING", "PROFESSIONS_FIRST_AID", "PROFESSIONS_FIRST_AID_MISSING",
  "PROFESSIONS_FISHING", "PROFESSIONS_FISHING_MISSING", "PROFESSIONS_HELP_1", "PROFESSIONS_HELP_2",
  "UNLEARN_SKILL_TOOLTIP", "CAP_REACHED_TRIAL",
  "APPRENTICE", "JOURNEYMAN", "EXPERT", "ARTISAN", "MASTER", "GRAND_MASTER",
  "TRADESKILL_NAME_RANK", "TRADESKILL_NAME_RANK_WITH_MODIFIER",
}

local CRAFT_KEYS = {
  "CREATE_PROFESSION", "CREATE_PROFESSION_ENCHANT", "CREATE_ALL", "PROFESSIONS_ENCHANT_ALL", "PROFESSIONS_CRAFTING_RECRAFT",
  "PROFESSIONS_CREATE_ALL_FORMAT",
}

-- A recipe, its output or a reagent ("0/2 Dream Dust"), with or without a colour code; the name is a spell or an item.
local function craftName(region)
  local text = region and region:GetText()
  if not text or (issecretvalue and issecretvalue(text)) then return end
  local pre, body, post = text:match("^(|c%x%x%x%x%x%x%x%x)(.-)(|r)$")
  if not pre then pre, body, post = "", text, "" end
  local count, name = body:match("^(%d+/%d+ )(.+)$")
  name = name or body
  local da = ns.SPELL_NAMES[name] or ns.ITEM_NAMES[name]
  if da then region:SetText(pre .. (count or "") .. da .. post) end
end

ns.onAddOnLoaded("Blizzard_Professions", function()
  local frame = ProfessionsFrame
  if not frame then return end
  local translateKey = ns.translator(KEYS, function(text) return ns.PAGE_TEXT[text] end)
  -- Profession names on the cards ("First Aid") come from the SkillLine data in PAGE_TEXT.
  local function translate(region)
    if not translateKey(region) then ns.translate(region, ns.PAGE_TEXT) end
  end
  local function sweep(self) ns.sweep(self, translate) end

  -- Blizzard writes the craft buttons again on every refresh, so they are translated right after each write instead of by the timed sweep, which would make "Lav" and "Create" alternate.
  local page = frame.CraftingPage
  if page and page.ValidateControls then
    local translateButton = ns.translator(CRAFT_KEYS, function(text) return ns.lookup(CRAFT_KEYS)[text] end)
    hooksecurefunc(page, "ValidateControls", function(self)
      if self.CreateButton then translateButton(self.CreateButton) end
      if self.CreateAllButton then translateButton(self.CreateAllButton) end
    end)
  end

  local list = page and page.RecipeList and page.RecipeList.ScrollBox
  if list then
    ScrollUtil.AddInitializedFrameCallback(list, function(_, row) craftName(row.Label) end, ns, true)
  end
  local form = page and page.SchematicForm
  if form and form.OutputText then
    hooksecurefunc(form.OutputText, "SetText", craftName)
    if form.OnReagentSlotCreated then
      hooksecurefunc(form, "OnReagentSlotCreated", function(_, slot)
        if slot.Update then hooksecurefunc(slot, "Update", function(self) craftName(self.Name) end) end
      end)
    end
  end

  frame:HookScript("OnShow", sweep)
  if frame.SelectBookPage then hooksecurefunc(frame, "SelectBookPage", sweep) end
  local book = frame.BookPage
  if book and book.FormatProfession then
    hooksecurefunc(book, "FormatProfession", function(_, card) if card then sweep(card) end end)
  end
  if book and book.UpdateRankBar then
    hooksecurefunc(book, "UpdateRankBar", function(_, card) if card and card.StatusBar then sweep(card.StatusBar) end end)
  end
  -- The spell buttons are secure, so the sweep skips them; Blizzard never reads their text back, so their two labels are translated on each write.
  local ranks = ns.lookup(KEYS)
  local function spellText(text) return ns.SPELL_NAMES[text] or ns.PAGE_TEXT[text] or ranks[text] end
  for _, key in ipairs({ "PrimaryProfession1", "PrimaryProfession2", "SecondaryProfession1", "SecondaryProfession2", "SecondaryProfession3" }) do
    local card = book and book[key]
    for _, button in ipairs(card and card.spellButtons or {}) do
      for _, label in ipairs({ button.spellString, button.subSpellString }) do
        local function relabel(self, text)
          local da = text and spellText(text)
          if da then self:SetText(da) end
        end
        hooksecurefunc(label, "SetText", relabel)
        relabel(label, label:GetText())
      end
    end
  end
  for _, card in ipairs(book and { book.PrimaryProfession1, book.PrimaryProfession2 } or {}) do
    if card.UnlearnButton then
      ns.tooltipOwner(card.UnlearnButton, ns.lookup(KEYS))
    end
  end
end)
