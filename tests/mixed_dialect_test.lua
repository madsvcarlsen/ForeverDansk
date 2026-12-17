local client = dofile("tests/client.lua")
local region = client.region

local filters = {}
function ChatFrame_AddMessageEventFilter(event, fn) filters[event] = fn end
C_Timer = { After = function(_, fn) fn() end }
local bubbleText = client.region("")
local bubble = { IsForbidden = function() return false end, GetChildren = function() return { String = bubbleText } end }
C_ChatBubbles = { GetAllChatBubbles = function() return { bubble } end }
function UnitName() return "Mads" end
function UnitClass() return "Warrior", "WARRIOR" end
function UnitRace() return "Human" end
function UnitSex() return 2 end
local npc
function UnitGUID() return npc end
QuestInfoTitleHeader, QuestInfoDescriptionText, QuestProgressText = region(nil), region(nil), region(nil)
QuestInfoFrame = {}
ForeverDanskDB = { dialect = "blandet" }

local DWARF, HUMAN = "Creature-0-1-0-1-1252-0000ABCD", "Creature-0-1-0-1-68-0000ABCD"
GossipGreetingTextMixin = { Setup = function(self, text) self.GreetingText:SetText(text) end }
local ns = client.load("Windows/Quest.lua", "Windows/Speech.lua")
client.loadAddOn("Blizzard_UIPanels_Game")
assert(ns.SPEAKERS[1252] == "d", "Senir Whitebeard is a dwarf")
assert(ns.SPEAKERS[68] == nil, "a Stormwind guard has no dialect")
assert(ns.NPC_NAMES["Lothos Riftwaker"] == "Lothos Revneåbner", "tables stay standard Danish in the mixed setting")

-- Quest texts whose speaker the data knows get the speaker's dialect at load; the others stay standard Danish.
local plain = {}
loadfile("ForeverDansk_Hverv/Quests_daDK.lua")(nil, plain)
local speakers = {}
loadfile("ForeverDansk_Dialekt/Speakers.lua")(nil, speakers)
local races = {}
loadfile("ForeverDansk_Dialekt/RaceTexts_daDK.lua")(nil, races)
assert(ns.TEXT_SPEAKERS == nil, "the text speakers are dropped after load")
local dwarfText, humanText
for en, code in pairs(speakers.TEXT_SPEAKERS) do
  if code == "d" and plain.QUEST_TEXT[en] and not dwarfText then dwarfText = en end
end
for en, da in pairs(plain.QUEST_TEXT) do
  if not speakers.TEXT_SPEAKERS[en] and not races.RACE_QUEST_TEXT[en] and #da > 80 then humanText = en break end
end
assert(dwarfText and ns.QUEST_TEXT[dwarfText] ~= plain.QUEST_TEXT[dwarfText], "a dwarf's quest text is in Vendelbomål")
assert(ns.QUEST_TEXT[humanText] == plain.QUEST_TEXT[humanText], "a text without a known speaker stays standard Danish")
QuestInfoDescriptionText:SetText(dwarfText)
assert(QuestInfoDescriptionText.text == ns.QUEST_TEXT[dwarfText], "the quest window and the quest log show the dialect text")
local raceText = next(races.RACE_QUEST_TEXT)
assert(ns.QUEST_TEXT[raceText] == races.RACE_QUEST_TEXT[raceText], "another race's quest text is its build-time dialect text")
assert(ns.RACE_QUEST_TEXT == nil, "the race texts are dropped after load")
print("ok mixed dialect quest")

ns.SPEECH["Mixed test: You do it."] = "Du gør det."
local say = filters.CHAT_MSG_MONSTER_SAY
local _, message = say(nil, "CHAT_MSG_MONSTER_SAY", "Mixed test: You do it.", "Senir Whitebeard", "Common", "", "", "", 0, 0, "", 0, 1, DWARF)
assert(message == "Do jør de.", tostring(message))
_, message = say(nil, "CHAT_MSG_MONSTER_SAY", "Mixed test: You do it.", "Guard", "Common", "", "", "", 0, 0, "", 0, 2, HUMAN)
assert(message == "Du gør det.", tostring(message))
_, message = filters.CHAT_MSG_MONSTER_EMOTE(nil, "CHAT_MSG_MONSTER_EMOTE", "Mixed test: You do it.", "Senir Whitebeard", "", "", "", "", 0, 0, "", 0, 3, DWARF)
assert(message == "Du gør det.", "emotes are narration and stay standard Danish")
-- The bubble follows the last speaker of the line.
say(nil, "CHAT_MSG_MONSTER_SAY", "Mixed test: You do it.", "Senir Whitebeard", "Common", "", "", "", 0, 0, "", 0, 4, DWARF)
bubbleText:SetText("Mixed test: You do it.")
client.lastEvent(nil, "CHAT_MSG_MONSTER_SAY")
assert(bubbleText:GetText() == "Do jør de.", bubbleText:GetText())
say(nil, "CHAT_MSG_MONSTER_SAY", "Mixed test: You do it.", "Guard", "Common", "", "", "", 0, 0, "", 0, 5, HUMAN)
bubbleText:SetText("Mixed test: You do it.")
client.lastEvent(nil, "CHAT_MSG_MONSTER_SAY")
assert(bubbleText:GetText() == "Du gør det.", bubbleText:GetText())
-- Gossip greetings take the gossip NPC's dialect.
ns.SPEECH["Mixed test: Greetings, you."] = "Hilsen til dig."
local shown = { GreetingText = client.region("") }
npc = DWARF
GossipGreetingTextMixin.Setup(shown, "Mixed test: Greetings, you.")
assert(shown.GreetingText:GetText() == "Hilsen te dæ.", shown.GreetingText:GetText())
npc = HUMAN
GossipGreetingTextMixin.Setup(shown, "Mixed test: Greetings, you.")
assert(shown.GreetingText:GetText() == "Hilsen til dig.", shown.GreetingText:GetText())
print("ok mixed dialect speech")
for en, da in pairs(plain.QUEST_TEXT) do
  if en:find("^Bring 12 Tunnel Rat Ears") then assert(ns.QUEST_TEXT[en] == da, "objective summaries are not speech") end
end

-- Standard Danish loads none of the dialect tables.
ForeverDanskDB = nil
local plainNs = client.load("Windows/Quest.lua", "Windows/Speech.lua")
assert(plainNs.DIALECT_WORDS == nil and plainNs.SPEAKERS == nil and plainNs.DIALECTS == nil and plainNs.speak == nil, "standard Danish loads no dialect tables")
print("ok mixed dialect standard")
