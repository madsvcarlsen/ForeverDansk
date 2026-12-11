local _, ns = ...

-- Message formats by chat event. Each event checks only its own formats.
local EVENTS = {
  CHAT_MSG_LOOT = {
    "LOOT_ITEM", "LOOT_ITEM_MULTIPLE", "LOOT_ITEM_SELF", "LOOT_ITEM_SELF_MULTIPLE", "LOOT_ITEM_PUSHED",
    "LOOT_ITEM_PUSHED_MULTIPLE", "LOOT_ITEM_PUSHED_SELF", "LOOT_ITEM_PUSHED_SELF_MULTIPLE", "LOOT_ITEM_CREATED_SELF",
    "LOOT_ITEM_CREATED_SELF_MULTIPLE", "CREATED_ITEM", "CREATED_ITEM_MULTIPLE", "LOOT_ITEM_REFUND",
    "LOOT_ITEM_REFUND_MULTIPLE",
  },
  CHAT_MSG_TRADESKILLS = { "TRADESKILL_LOG_FIRSTPERSON", "TRADESKILL_LOG_THIRDPERSON", "CREATED_ITEM", "CREATED_ITEM_MULTIPLE" },
  CHAT_MSG_MONEY = {
    "LOOT_MONEY", "LOOT_MONEY_SPLIT", "LOOT_MONEY_SPLIT_GUILD", "LOOT_MONEY_REFUND", "YOU_LOOT_MONEY", "YOU_LOOT_MONEY_GUILD",
  },
  CHAT_MSG_COMBAT_FACTION_CHANGE = {
    "FACTION_STANDING_INCREASED", "FACTION_STANDING_DECREASED", "FACTION_STANDING_INCREASED_GENERIC",
    "FACTION_STANDING_DECREASED_GENERIC", "FACTION_STANDING_INCREASED_ACH_BONUS", "FACTION_STANDING_CHANGED",
  },
  CHAT_MSG_COMBAT_XP_GAIN = {
    "COMBATLOG_XPGAIN_FIRSTPERSON", "COMBATLOG_XPGAIN_FIRSTPERSON_GROUP", "COMBATLOG_XPGAIN_FIRSTPERSON_RAID",
    "COMBATLOG_XPGAIN_FIRSTPERSON_UNNAMED", "COMBATLOG_XPGAIN_FIRSTPERSON_UNNAMED_GROUP",
    "COMBATLOG_XPGAIN_FIRSTPERSON_UNNAMED_RAID", "COMBATLOG_XPGAIN_EXHAUSTION1", "COMBATLOG_XPGAIN_EXHAUSTION1_GROUP",
    "COMBATLOG_XPGAIN_EXHAUSTION1_RAID", "COMBATLOG_XPGAIN_QUEST",
  },
  CHAT_MSG_COMBAT_HONOR_GAIN = { "COMBATLOG_HONORGAIN", "COMBATLOG_HONORGAIN_NO_RANK", "COMBATLOG_HONORAWARD" },
  CHAT_MSG_SKILL = { "SKILL_RANK_UP", "ERR_SKILL_GAINED_S", "ERR_SKILL_UP_SI" },
  CHAT_MSG_SYSTEM = {
    "ERR_LEARN_SPELL_S", "ERR_LEARN_ABILITY_S", "ERR_LEARN_PASSIVE_S", "ERR_LEARN_RECIPE_S", "ERR_LEARN_COMPANION_S",
    "ERR_LEARN_MOUNT_S", "ERR_ZONE_EXPLORED", "ERR_ZONE_EXPLORED_XP", "ERR_QUEST_ACCEPTED_S", "ERR_QUEST_COMPLETE_S",
    "ERR_QUEST_OBJECTIVE_COMPLETE_S", "ERR_QUEST_REWARD_MONEY_S", "ERR_QUEST_REWARD_EXP_I", "ERR_FRIEND_ONLINE_SS",
    "ERR_FRIEND_OFFLINE_S", "ERR_GUILD_JOIN_S", "ERR_GUILD_LEAVE_S", "ERR_JOINED_GROUP_S", "ERR_LEFT_GROUP_S",
    "ERR_LEFT_GROUP_YOU", "ERR_RAID_MEMBER_ADDED_S", "ERR_RAID_MEMBER_REMOVED_S", "ERR_INVITED_TO_GROUP_SS",
    "ERR_PLAYER_DIED_S", "ERR_EXHAUSTION_RESTED", "ERR_EXHAUSTION_WELLRESTED", "ERR_EXHAUSTION_NORMAL",
    "ERR_EXHAUSTION_TIRED", "ERR_EXHAUSTION_EXHAUSTED", "MARKED_AFK", "MARKED_AFK_MESSAGE", "CLEARED_AFK", "MARKED_DND",
    "CLEARED_DND",
  },
}
local VALUE_KEYS = {
  "FACTION_STANDING_LABEL1", "FACTION_STANDING_LABEL2", "FACTION_STANDING_LABEL3", "FACTION_STANDING_LABEL4",
  "FACTION_STANDING_LABEL5", "FACTION_STANDING_LABEL6", "FACTION_STANDING_LABEL7", "FACTION_STANDING_LABEL8",
}
local MONEY_KEYS = { "GOLD_AMOUNT", "SILVER_AMOUNT", "COPPER_AMOUNT" }

local fixed = ns.lookup(VALUE_KEYS)
-- "Gold" in "%d Gold" to "Guld", and so on.
local coins = {}
for en, da in pairs(ns.lookup(MONEY_KEYS)) do
  coins[en:match("^%%d (.+)$") or en] = da:match("^%%d (.+)$") or da
end

-- Values inside a message: standings, faction and skill names, spell names and money ("1 Silver, 73 Copper").
local function value(text)
  local da = fixed[text] or ns.PAGE_TEXT[text] or ns.SPELL_NAMES[text]
  if da then return da end
  local money, n = text:gsub("(%d+) (%a+)", function(amount, coin)
    return coins[coin] and amount .. " " .. coins[coin]
  end)
  if n > 0 and money ~= text then return money end
end

-- The bracketed name inside a link; the link data after |H is left as it is, so the link still opens its tooltip.
local function recipe(name)
  local skill, rest = name:match("^(.-): (.+)$")
  if not skill then return ns.SPELL_NAMES[name] or ns.ITEM_NAMES[name] end
  local da = ns.SPELL_NAMES[rest] or ns.ITEM_NAMES[rest]
  if da then return (ns.PAGE_TEXT[skill] or skill) .. ": " .. da end
end
local LINKS = {
  item = function(name) return ns.ITEM_NAMES[name] end,
  spell = function(name) return ns.SPELL_NAMES[name] end,
  talent = function(name) return ns.SPELL_NAMES[name] end,
  enchant = recipe,
  trade = recipe,
}
local function links(text)
  return (text:gsub("(|H(%a+):[^|]*|h)%[(.-)%](|h)", function(link, kind, name, close)
    local da = LINKS[kind] and LINKS[kind](name)
    if da then return link .. "[" .. da .. "]" .. close end
  end))
end

-- Messages repeat (the same loot, the same rested message), so each result is cached; the cache is emptied when it grows large because names and amounts vary without limit.
local LIMIT = 500
local cache, size = {}, 0

local function filter(formats, exact)
  return function(_, _, message, ...)
    if type(message) ~= "string" or (issecretvalue and issecretvalue(message)) then return false end
    local da = cache[message]
    if da == nil then
      da = exact and (exact[message] or ns.reformat(message, formats, value)) or message
      if message:find("|H", 1, true) then da = links(da) end
      if da == message then da = false end
      if size >= LIMIT then cache, size = {}, 0 end
      cache[message], size = da, size + 1
    end
    if da then return false, da, ... end
    return false
  end
end

-- Players' own words stay as written; only the names inside their links are translated.
local PLAYER_EVENTS = {
  "CHAT_MSG_SAY", "CHAT_MSG_YELL", "CHAT_MSG_EMOTE", "CHAT_MSG_WHISPER", "CHAT_MSG_WHISPER_INFORM", "CHAT_MSG_PARTY",
  "CHAT_MSG_PARTY_LEADER", "CHAT_MSG_RAID", "CHAT_MSG_RAID_LEADER", "CHAT_MSG_RAID_WARNING", "CHAT_MSG_INSTANCE_CHAT",
  "CHAT_MSG_INSTANCE_CHAT_LEADER", "CHAT_MSG_GUILD", "CHAT_MSG_OFFICER", "CHAT_MSG_CHANNEL", "CHAT_MSG_BN_WHISPER",
  "CHAT_MSG_BN_WHISPER_INFORM", "CHAT_MSG_COMMUNITIES_CHANNEL",
}

if ChatFrame_AddMessageEventFilter then
  for event, keys in pairs(EVENTS) do
    ChatFrame_AddMessageEventFilter(event, filter(ns.formats(keys), ns.lookup(keys)))
  end
  local playerFilter = filter()
  for _, event in ipairs(PLAYER_EVENTS) do
    ChatFrame_AddMessageEventFilter(event, playerFilter)
  end
end
