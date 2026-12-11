local client = dofile("tests/client.lua")

LOOT_ITEM, LOOT_MONEY_SPLIT, ERR_EXHAUSTION_RESTED = "%s receives loot: %s.", "Your share of the loot is %s.", "You feel rested."
SILVER_AMOUNT, COPPER_AMOUNT = "%d Silver", "%d Copper"
FACTION_STANDING_INCREASED, FACTION_STANDING_CHANGED = "Reputation with %s increased by %d.", "You are now %s with %s."
FACTION_STANDING_LABEL6 = "Honored"
COMBATLOG_XPGAIN_FIRSTPERSON = "%s dies, you gain %d experience."

local filters = {}
function ChatFrame_AddMessageEventFilter(event, fn) filters[event] = fn end
client.load("Windows/ChatMessages.lua")

local function chat(event, message)
  local _, da = filters[event](nil, event, message, "author")
  return da
end

local link = "|cffffffff|Hitem:2589::::::::60:::::|h[Linen Cloth]|h|r"
local da_link = "|cffffffff|Hitem:2589::::::::60:::::|h[Hørstof]|h|r"
assert(chat("CHAT_MSG_LOOT", "Rel Mixx receives loot: " .. link .. ".") == "Rel Mixx får bytte: " .. da_link .. ".", "item names in links are Danish")
assert(chat("CHAT_MSG_LOOT", "Your item: " .. link) == "Your item: " .. da_link, "links in other loot messages")
assert(chat("CHAT_MSG_SAY", "wts " .. link .. " cheap") == "wts " .. da_link .. " cheap", "player words stay, link names change")
assert(chat("CHAT_MSG_SAY", "hello there") == nil, "player text without links stays")
assert(chat("CHAT_MSG_GUILD", "|cff71d5ff|Hspell:133:0|h[Fireball]|h|r") == "|cff71d5ff|Hspell:133:0|h[Ildkugle]|h|r", "spell links")
assert(chat("CHAT_MSG_MONEY", "Your share of the loot is 1 Silver, 73 Copper.") == "Din andel af byttet er 1 Sølv, 73 Kobber.")
assert(chat("CHAT_MSG_SYSTEM", "You feel rested.") == "Du føler dig udhvilet.")
assert(chat("CHAT_MSG_COMBAT_FACTION_CHANGE", "Reputation with Argent Dawn increased by 1,250.") == "Omdømme hos Sølvdaggryet steg med 1.250.")
assert(chat("CHAT_MSG_COMBAT_FACTION_CHANGE", "You are now Honored with Argent Dawn.") == "Du er nu Æret hos Sølvdaggryet.")
assert(chat("CHAT_MSG_COMBAT_XP_GAIN", "Gordok Brute dies, you gain 312 experience.") == "Gordok Brute dør, du får 312 erfaring.")
assert(chat("CHAT_MSG_SYSTEM", "Something new happened.") == nil, "unknown messages pass unchanged")
local _, da, author = filters.CHAT_MSG_SYSTEM(nil, "CHAT_MSG_SYSTEM", "You feel rested.", "author")
assert(author == "author", "the other arguments pass through")
print("ok chat messages")
