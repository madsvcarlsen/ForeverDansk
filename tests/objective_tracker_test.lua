local client = dofile("tests/client.lua")
local region = client.region

TRACKER_ALL_OBJECTIVES, TRACKER_HEADER_QUESTS = "All Objectives", "Quests"
local function frame(text)
  local f = { Header = { Text = region(text) } }
  function f:SetHeader(t) self.Header.Text:SetText(t) end
  function f:Init() self.Header.Text:SetText(TRACKER_ALL_OBJECTIVES) end
  return f
end
ObjectiveTrackerFrame, QuestObjectiveTracker = frame("All Objectives"), frame("")

client.load("Windows/ObjectiveTracker.lua")
client.loadAddOn("Blizzard_ObjectiveTracker")

assert(ObjectiveTrackerFrame.Header.Text.text == "Alle Mål", ObjectiveTrackerFrame.Header.Text.text)
QuestObjectiveTracker:SetHeader(TRACKER_HEADER_QUESTS)
assert(QuestObjectiveTracker.Header.Text.text == "Hverv", QuestObjectiveTracker.Header.Text.text)
print("ok objective tracker")
