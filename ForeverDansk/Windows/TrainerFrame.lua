local _, ns = ...

local KEYS = { "TRAIN", "FILTERS", "SETTINGS", "TRAINING_POINTS" }

local rankEn, rankDa = RANK, ns.lookup({ "RANK" })[RANK]

-- A row shows the spell's name, from client data, and its rank as "(Rank 3)".
local function translateService(button)
  local name, sub = button.name and button.name:GetText(), button.nameSubText and button.nameSubText:GetText()
  if name and not (issecretvalue and issecretvalue(name)) and ns.SPELL_NAMES[name] then
    button.name:SetText(ns.SPELL_NAMES[name])
  end
  local n = rankDa and sub and not (issecretvalue and issecretvalue(sub)) and sub:match("^%(" .. rankEn .. " (%d+)%)$")
  if n then button.nameSubText:SetText(("(%s %s)"):format(rankDa, n)) end
  -- Blizzard sized the name to the English text before this post-hook ran.
  if button.UpdateNameWidth then button:UpdateNameWidth() end
end

ns.onAddOnLoaded("Blizzard_TrainerUI", function()
  if not ClassTrainerFrame then return end
  local translate = ns.translator(KEYS)
  translate(ClassTrainerFrame.TrainButton)

  -- The title is the trainer's name and stays. The dropdown's label is written to its font string, not through the
  -- dropdown's SetText, which would store our text in a field Blizzard owns.
  local filter = ClassTrainerFrame.FilterDropdown
  hooksecurefunc("ClassTrainerFrame_Update", function() if filter and filter.Text then translate(filter.Text) end end)
  hooksecurefunc("ClassTrainerFrame_UpdateTrainingPoints", function() translate(ClassTrainerFrame.trainingPoints.text) end)
  hooksecurefunc("ClassTrainerFrame_InitServiceButton", translateService)
end)
