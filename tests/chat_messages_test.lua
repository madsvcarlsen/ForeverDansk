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
assert(chat("CHAT_MSG_LOOT", "Rel Mixx receives loot: " .. link .. ".") == "Rel Mixx får bytte: " .. link .. ".", "links stay")
assert(chat("CHAT_MSG_MONEY", "Your share of the loot is 1 Silver, 73 Copper.") == "Din andel af byttet er 1 Sølv, 73 Kobber.")
assert(chat("CHAT_MSG_SYSTEM", "You feel rested.") == "Du føler dig udhvilet.")
assert(chat("CHAT_MSG_COMBAT_FACTION_CHANGE", "Reputation with Argent Dawn increased by 1,250.") == "Omdømme hos Sølvdaggry steg med 1.250.")
assert(chat("CHAT_MSG_COMBAT_FACTION_CHANGE", "You are now Honored with Argent Dawn.") == "Du er nu Æret hos Sølvdaggry.")
assert(chat("CHAT_MSG_COMBAT_XP_GAIN", "Gordok Brute dies, you gain 312 experience.") == "Gordok Brute dør, du får 312 erfaring.")
assert(chat("CHAT_MSG_SYSTEM", "Something new happened.") == nil, "unknown messages pass unchanged")
local _, da, author = filters.CHAT_MSG_SYSTEM(nil, "CHAT_MSG_SYSTEM", "You feel rested.", "author")
assert(author == "author", "the other arguments pass through")
print("ok chat messages")
