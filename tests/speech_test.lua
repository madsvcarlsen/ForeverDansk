local client = dofile("tests/client.lua")

local filters = {}
function ChatFrame_AddMessageEventFilter(event, fn) filters[event] = fn end
C_Timer = { After = function(_, fn) fn() end }
local bubbleText = client.region("Behold the might of the Alliance! The dread lady, Onyxia, hangs from the arches! Let the rallying cry of the dragon slayer lift your spirits!")
local forbidden = { IsForbidden = function() return true end }
local bubble = { IsForbidden = function() return false end, GetChildren = function() return { String = bubbleText } end }
C_ChatBubbles = { GetAllChatBubbles = function() return { forbidden, bubble } end }
function GetRealZoneText() return "Stormwind City" end
ForeverDanskDB = {}
function UnitName() return "Mads" end
function UnitClass() return "Warrior", "WARRIOR" end
function UnitRace() return "Dwarf" end
function UnitSex() return 2 end

local ns = client.load("Windows/UnitTooltip.lua", "Windows/Quest.lua", "Windows/Speech.lua")
ns.SPEECH["Well met, $n the $c."] = "Vær hilset, $n, du $c."
ns.NPC_NAMES["Major Mattingly"] = "Major Mattingly den Testede"

local yell = filters.CHAT_MSG_MONSTER_YELL
local line = "Citizens and allies of Stormwind, on this day, history has been made. Champions of the Alliance have laid waste to that which had attempted to usurp the rule of the kingdom. Gather round and join me in honoring our heroes."
local hide, message, author, language = yell(nil, "CHAT_MSG_MONSTER_YELL", line, "Major Mattingly", "Common", "", "", "", 0, 0, "", 0, 1)
assert(hide == false and message:find("^Borgere og allierede i Stormvind"), tostring(message))
assert(author == "Major Mattingly den Testede", tostring(author))
assert(language == "Common", "the other chat arguments pass through")

-- Without debug mode nothing is recorded; with it, an untranslated line is counted once per chat line, however many chat windows run the filter.
yell(nil, "CHAT_MSG_MONSTER_YELL", "Untranslated test line.", "Nobody", "Common", "", "", "", 0, 0, "", 0, 1)
assert(not (ForeverDanskDB.missingSpeech and ForeverDanskDB.missingSpeech["Untranslated test line."]), "recorded without debug mode")
ns.debug = true
for _ = 1, 3 do yell(nil, "CHAT_MSG_MONSTER_YELL", "Untranslated test line.", "Nobody", "Common", "", "", "", 0, 0, "", 0, 2) end
yell(nil, "CHAT_MSG_MONSTER_YELL", "Untranslated test line.", "Nobody", "Common", "", "", "", 0, 0, "", 0, 3)
local miss = ForeverDanskDB.missingSpeech["Untranslated test line."]
assert(miss and miss.n == 2 and miss.zone == "Stormwind City" and miss.by == "Nobody", "misses are counted per line")
assert(yell(nil, "CHAT_MSG_MONSTER_YELL", "Untranslated test line.", "Nobody") == false, "an unknown line and speaker pass unchanged")

client.lastEvent(nil, "CHAT_MSG_MONSTER_YELL")
assert(bubbleText:GetText():find("^Se Alliancens styrke! Den gruelige frue"), bubbleText:GetText())

-- A line with tokens is found with this character's name and class filled in.
assert(ns.speechText("Well met, Mads the Warrior.") == "Vær hilset, Mads, du Kriger.", tostring(ns.speechText("Well met, Mads the Warrior.")))

-- Gossip greeting: the shown frame and the hidden frame the window measures with both get the Danish on SetText.
GossipGreetingTextMixin = { Setup = function(self, text) self.GreetingText:SetText(text) end }
local measure = { GreetingText = client.region("") }
GossipFrame = { Update = function() end, GetChildren = function() return measure end, SetGossipTitle = function(self, t) self:SetTitle(t) end,
  SetTitle = function(self, t) self.title = t end }
GossipOptionButtonMixin = { Setup = function(self, info) self:SetText(info.name) end }
client.loadAddOn("Blizzard_UIPanels_Game")
local shown = { GreetingText = client.region("") }
GossipGreetingTextMixin.Setup(shown, "Well met, Mads the Warrior.")
assert(shown.GreetingText:GetText() == "Vær hilset, Mads, du Kriger.", shown.GreetingText:GetText())
GossipFrame:Update()
measure.GreetingText:SetText("Well met, Mads the Warrior.")
assert(measure.GreetingText:GetText() == "Vær hilset, Mads, du Kriger.", measure.GreetingText:GetText())
-- Gossip options are translated and resized; the window title is the NPC's Danish name.
local button = client.region("")
button.Resize = function(self) self.resized = true end
GossipOptionButtonMixin.Setup(button, { name = "Gryphon Master" })
assert(button.text == "Grifmester" and button.resized, button.text)
GossipOptionButtonMixin.Setup(button, { name = "Something nobody translated" })
assert(button.text == "Something nobody translated")

GossipFrame:SetGossipTitle("Ironforge Guard")
assert(GossipFrame.title == "Jernsmedje Vagt", GossipFrame.title)
print("ok speech")
