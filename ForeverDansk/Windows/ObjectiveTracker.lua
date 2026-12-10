local _, ns = ...

local KEYS = {
  "TRACKER_ALL_OBJECTIVES", "TRACKER_HEADER_QUESTS", "TRACKER_HEADER_ACHIEVEMENTS", "TRACKER_HEADER_OBJECTIVE",
  "TRACKER_HEADER_DUNGEON", "TRACKER_HEADER_BONUS_OBJECTIVES",
}
-- Each tracker section is a module frame with its own header; quest titles and objectives are quest text and stay English.
local MODULES = {
  "QuestObjectiveTracker", "AchievementObjectiveTracker", "BonusObjectiveTracker", "ScenarioObjectiveTracker",
  "ProfessionsRecipeTracker", "CampaignQuestObjectiveTracker",
}

ns.onAddOnLoaded("Blizzard_ObjectiveTracker", function()
  local map = ns.lookup(KEYS)
  local function header(frame) if frame.Header and frame.Header.Text then ns.translate(frame.Header.Text, map) end end
  if ObjectiveTrackerFrame then
    header(ObjectiveTrackerFrame)
    if ObjectiveTrackerFrame.Init then hooksecurefunc(ObjectiveTrackerFrame, "Init", header) end
  end
  for _, name in ipairs(MODULES) do
    local module = _G[name]
    if module and module.SetHeader then
      header(module)
      hooksecurefunc(module, "SetHeader", header)
    end
  end
end)
