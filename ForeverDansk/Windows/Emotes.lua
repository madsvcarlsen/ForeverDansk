local _, ns = ...

-- Player emotes (/dance, /wave) arrive as finished sentences with the names filled in. Each English template is filed under
-- its first three words, or its first two when the third holds a name, with a name word written as %s; a message then tries
-- only the few templates that begin with the same words.
local buckets = {}

local function word(token)
  return token:find("%s", 1, true) and "%s" or token
end

for en, da in pairs(ns.EMOTES) do
  if en:find("%", 1, true) then
    local a, b, c = en:match("^(%S+) (%S+) ?(%S*)")
    if a then
      local key = word(a) .. " " .. word(b)
      if c ~= "" and not c:find("%s", 1, true) then key = key .. " " .. c end
      local pattern, args = ns.formatPattern(en)
      buckets[key] = buckets[key] or {}
      table.insert(buckets[key], { pattern = pattern, args = args, da = da, size = #en })
    end
  end
end
for _, list in pairs(buckets) do
  table.sort(list, function(x, y) return x.size > y.size end)
end

local function try(message, first, b, c)
  local list = c ~= "" and buckets[first .. " " .. b .. " " .. c]
  local da = list and ns.reformat(message, list)
  if da then return da end
  list = buckets[first .. " " .. b]
  return list and ns.reformat(message, list)
end

-- The doer's name may have up to four words ("Winter Wolf licks you."), so each word in turn is tried as its last word.
local function find(message)
  local start = 1
  for _ = 1, 4 do
    local a, b, c = message:match("^(%S+) (%S+) ?(%S*)", start)
    if not a then return end
    local da = (start == 1 and try(message, a, b, c)) or try(message, "%s", b, c)
    if da then return da end
    start = message:find(" ", start, true) + 1
  end
end

-- The same emote reaches every chat frame, so results are cached; names vary without limit, so the cache has a size bound.
local LIMIT = 200
local cache, size = {}, 0

local function filter(_, _, message, ...)
  if type(message) ~= "string" or (issecretvalue and issecretvalue(message)) or ns.paused() then return false end
  local da = cache[message]
  if da == nil then
    da = ns.EMOTES[message] or find(message) or false
    if size >= LIMIT then cache, size = {}, 0 end
    cache[message], size = da, size + 1
  end
  if da then return false, da, ... end
  return false
end

if ChatFrame_AddMessageEventFilter then
  -- NPCs and pets send the same templates with %s still in them; the client fills in the name afterwards.
  ChatFrame_AddMessageEventFilter("CHAT_MSG_TEXT_EMOTE", filter)
  if not (ns.off and ns.off.quests) then ChatFrame_AddMessageEventFilter("CHAT_MSG_MONSTER_EMOTE", filter) end
end
