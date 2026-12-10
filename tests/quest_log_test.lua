local client = dofile("tests/client.lua")
local region = client.region

ABANDON_QUEST_ABBREV, TRACK_QUEST_ABBREV, UNTRACK_QUEST_ABBREV, BACK = "Abandon", "Track", "Untrack", "Back"

QuestMapFrame = { DetailsFrame = {
  AbandonButton = region(ABANDON_QUEST_ABBREV), TrackButton = region(TRACK_QUEST_ABBREV), BackFrame = { BackButton = region(BACK) },
} }
local details = QuestMapFrame.DetailsFrame
local watched = false
function QuestMapFrame_UpdateQuestDetailsButtons()
  details.TrackButton:SetText(watched and UNTRACK_QUEST_ABBREV or TRACK_QUEST_ABBREV)
end

client.load("Windows/QuestLog.lua")
client.loadAddOn("Blizzard_UIPanels_Game")

assert(details.AbandonButton.text == "Opgiv")
assert(details.BackFrame.BackButton.text == "Tilbage")
assert(details.TrackButton.text == "Spor")
watched = true
QuestMapFrame_UpdateQuestDetailsButtons()
assert(details.TrackButton.text == "Stop Sporing")
print("ok quest log")
