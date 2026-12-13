local client = dofile("tests/client.lua")

local filters = {}
function ChatFrame_AddMessageEventFilter(event, fn) filters[event] = fn end
local ns = client.load("Windows/Emotes.lua")

local function emote(message)
  local _, da = filters.CHAT_MSG_TEXT_EMOTE(nil, "CHAT_MSG_TEXT_EMOTE", message, "Bob")
  return da
end

assert(emote("You dance with Alice.") == "Du danser med Alice.", "you and a target")
assert(emote("Bob dances with you.") == "Bob danser med dig.", "doer and you")
assert(emote("Bob dances with Officer Pomeroj.") == "Bob danser med Officer Pomeroj.", "a target with a space")
assert(emote("Bob hugs Alice.") == "Bob krammer Alice.", "doer and target")
assert(emote("Bob needs a hug!") == "Bob trænger til et kram!", "a template filed under three words")
assert(emote("You need a hug!") == "Du trænger til et kram!", "exact text")
assert(emote("Winter Wolf licks you.") == "Winter Wolf slikker dig.", "a doer with a space")
assert(emote("Bob licks Winter Wolf.") == "Bob slikker Winter Wolf.", "a target with a space")
local _, npc = filters.CHAT_MSG_MONSTER_EMOTE(nil, "CHAT_MSG_MONSTER_EMOTE", "%s licks you.", "Winter Wolf")
assert(npc == "%s slikker dig.", "NPC emotes keep %s for the client")
assert(emote("Bob does something new.") == nil, "unknown emotes pass unchanged")
assert(emote("Du danser med Alice.") == nil, "Danish text is not translated again")
local _, _, author = filters.CHAT_MSG_TEXT_EMOTE(nil, "CHAT_MSG_TEXT_EMOTE", "You need a hug!", "Bob")
assert(author == "Bob", "the other arguments pass through")
for en in pairs(ns.EMOTES) do
  local n = 0
  local message = en:gsub("%%s", function() n = n + 1 return n == 1 and "Rel Mixx" or "Anna Berg" end)
  assert(emote(message), "every template with names of two words: " .. message)
end
print("ok emotes")
