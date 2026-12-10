local _, ns = ...

local KEYS = { "ABANDON_QUEST_ABBREV", "TRACK_QUEST_ABBREV", "UNTRACK_QUEST_ABBREV", "SHARE_QUEST_ABBREV", "BACK", "REWARDS" }

-- The quest log's detail buttons, in the map's side panel and in the popup window; the quest text stays English.
ns.onAddOnLoaded("Blizzard_UIPanels_Game", function()
  local details = QuestMapFrame and QuestMapFrame.DetailsFrame
  if not details then return end
  local translate = ns.translator(KEYS)
  local popup = QuestLogPopupDetailFrame or {}
  local back = details.BackFrame or {}
  local rewards = details.RewardsFrameContainer and details.RewardsFrameContainer.RewardsFrame or {}

  for _, region in pairs({
    details.AbandonButton, details.ShareButton, details.TrackButton, popup.AbandonButton, popup.ShareButton,
    popup.TrackButton, back.BackButton, rewards.Label,
  }) do
    translate(region)
  end

  -- Track and Untrack swap with the selected quest.
  hooksecurefunc("QuestMapFrame_UpdateQuestDetailsButtons", function()
    for _, button in pairs({ details.TrackButton, popup.TrackButton }) do translate(button) end
  end)
end)
