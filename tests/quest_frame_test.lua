local client = dofile("tests/client.lua")
local region = client.region

ACCEPT, GOODBYE, QUEST_REWARDS, REWARD_CHOOSE, REWARD_ITEMS = "Accept", "Goodbye", "Rewards", "Choose your reward:", "You will also receive:"
QUEST_OBJECTIVES = "Objectives" -- changed by a patch: must stay English

QuestFrameAcceptButton = region(ACCEPT)
QuestInfoObjectivesHeader = region(QUEST_OBJECTIVES)
GossipFrame = { GreetingPanel = { GoodbyeButton = region(GOODBYE) } }
QuestInfoRewardsFrame = { Header = region(QUEST_REWARDS), ItemChooseText = region(""), ItemReceiveText = region("") }
MapQuestInfoRewardsFrame = { ItemChooseText = region("") }
function QuestInfo_Display()
  QuestInfoRewardsFrame.ItemChooseText:SetText(REWARD_CHOOSE)
  QuestInfoRewardsFrame.ItemReceiveText:SetText(REWARD_ITEMS)
end

client.load("Windows/QuestFrame.lua")
client.loadAddOn("Blizzard_UIPanels_Game")

assert(QuestFrameAcceptButton.text == "Accepter")
assert(GossipFrame.GreetingPanel.GoodbyeButton.text == "Farvel")
assert(QuestInfoRewardsFrame.Header.text == "Belønninger")
assert(QuestInfoObjectivesHeader.text == "Objectives", "stale English stays untranslated")

QuestInfo_Display()
assert(QuestInfoRewardsFrame.ItemChooseText.text == "Vælg din belønning:")
assert(QuestInfoRewardsFrame.ItemReceiveText.text == "Du modtager også:")
print("ok quest frame")
