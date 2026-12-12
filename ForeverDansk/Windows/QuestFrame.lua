local _, ns = ...

local KEYS = {
  "COMPLETE_QUEST", "CANCEL", "CONTINUE", "TURN_IN_ITEMS", "REQUIRED_MONEY", "DECLINE", "ACCEPT", "GOODBYE",
  "CURRENT_QUESTS", "AVAILABLE_QUESTS", "QUEST_REWARDS", "REWARD_CHOICES", "REWARD_CHOOSE", "REWARD_ITEMS_ONLY",
  "REWARD_ITEMS", "REWARD_TITLE", "EXPERIENCE_COLON", "QUEST_DESCRIPTION", "QUEST_OBJECTIVES", "LEARN_SPELL_OBJECTIVE",
}

-- The quest and gossip windows' buttons and headers; quest text is in Windows/Quest.lua.
ns.onAddOnLoaded("Blizzard_UIPanels_Game", function()
  local map = ns.lookup(KEYS)
  local function translate(region)
    if region then ns.translate(region, map) end
  end

  local rewards, mapRewards = QuestInfoRewardsFrame or {}, MapQuestInfoRewardsFrame or {}
  local gossip = GossipFrame and GossipFrame.GreetingPanel or {}
  for _, region in pairs({
    QuestFrameCompleteQuestButton, QuestFrameGoodbyeButton, QuestFrameCompleteButton, QuestProgressRequiredItemsText,
    QuestProgressRequiredMoneyText, QuestFrameDeclineButton, QuestFrameAcceptButton, QuestFrameGreetingGoodbyeButton,
    CurrentQuestsText, AvailableQuestsText, gossip.GoodbyeButton, rewards.Header, rewards.PlayerTitleText,
    mapRewards.PlayerTitleText, QuestInfoXPFrame and QuestInfoXPFrame.ReceiveText, QuestInfoDescriptionHeader,
    QuestInfoObjectivesHeader, QuestInfoRequiredMoneyText,
  }) do
    translate(region)
  end

  -- The reward headers are rewritten each time a quest is shown.
  hooksecurefunc("QuestInfo_Display", function()
    for _, frame in ipairs({ rewards, mapRewards }) do
      translate(frame.ItemChooseText)
      translate(frame.ItemReceiveText)
    end
    translate(QuestInfoSpellObjectiveLearnLabel)
  end)
end)
