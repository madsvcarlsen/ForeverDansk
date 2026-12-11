local _, ns = ...

local KEYS = {
  "TRADE_SKILLS", "PROFESSIONS_FIRST_PROFESSION", "PROFESSIONS_SECOND_PROFESSION", "PROFESSIONS_MISSING_PROFESSION",
  "PROFESSIONS_COOKING", "PROFESSIONS_COOKING_MISSING", "PROFESSIONS_FIRST_AID", "PROFESSIONS_FIRST_AID_MISSING",
  "PROFESSIONS_FISHING", "PROFESSIONS_FISHING_MISSING", "PROFESSIONS_HELP_1", "PROFESSIONS_HELP_2",
  "UNLEARN_SKILL_TOOLTIP", "CAP_REACHED_TRIAL",
  "APPRENTICE", "JOURNEYMAN", "EXPERT", "ARTISAN", "MASTER", "GRAND_MASTER",
}

ns.onAddOnLoaded("Blizzard_Professions", function()
  local frame = ProfessionsFrame
  if not frame then return end
  local translateKey = ns.translator(KEYS)
  -- Profession names on the cards ("First Aid") come from the SkillLine data in PAGE_TEXT.
  local function translate(region)
    if not translateKey(region) then ns.translate(region, ns.PAGE_TEXT) end
  end
  local function sweep(self) ns.sweep(self, translate) end

  frame:HookScript("OnShow", sweep)
  if frame.SelectBookPage then hooksecurefunc(frame, "SelectBookPage", sweep) end
  local book = frame.BookPage
  if book and book.FormatProfession then
    hooksecurefunc(book, "FormatProfession", function(_, card) if card then sweep(card) end end)
  end
  if book and book.UpdateRankBar then
    hooksecurefunc(book, "UpdateRankBar", function(_, card) if card and card.StatusBar then sweep(card.StatusBar) end end)
  end
  for _, card in ipairs(book and { book.PrimaryProfession1, book.PrimaryProfession2 } or {}) do
    if card.UnlearnButton then
      ns.tooltipOwner(card.UnlearnButton, ns.lookup(KEYS))
    end
  end
end)
