local _, ns = ...

-- The chosen dialect replaces words in every Danish text once at load, by lookup in the saved word list (VendelboWords.lua,
-- written by tools/vendelbo.lua); a word that is not in the list stays standard Danish.
-- "blandet" leaves every table in standard Danish except the quest texts of NPCs whose race speaks a dialect, which change here;
-- chat lines and gossip greetings get the speaker's dialect when shown (ns.speak).
local chosen = ForeverDanskDB and ForeverDanskDB.dialect
local mixed = chosen == "blandet"
if mixed then chosen = "vendelbo" end
local words = chosen == "vendelbo" and ns.DIALECT_WORDS
if not words then return end

-- A colour code ("|cFFFFFFFF"), line break ("|n") or colour end ("|r") is cut off from the word after it, so the word can be matched.
-- Whole phrases ("mens du spiser") are replaced before single words, as whole words; each is a plain-text search, so the cost is one pass per phrase per text at load.
-- A phrase's form is final: a marker with its number stands in the text until the words are done.
local phrases = ns.DIALECTS[chosen .. "_phrases"] or {}
local pairs_ = ns.DIALECT_PAIRS or {}
local function phrase(n) return phrases[tonumber(n)][2] end
-- Each phrase is searched only in texts that hold its key, the word it shares with the most phrases (ved, siden), so a text without
-- any key costs one search per key and no loop over the phrases. Phrases keep their order within a key.
local uses, keys, byKey, marker = {}, {}, {}, {}
for _, rule in ipairs(phrases) do for w in rule[1]:gmatch("[%a\128-\255]+") do uses[w] = (uses[w] or 0) + 1 end end
for n, rule in ipairs(phrases) do
  local key
  for w in rule[1]:gmatch("[%a\128-\255]+") do if not key or uses[w] > uses[key] then key = w end end
  if not byKey[key] then byKey[key] = {} keys[#keys + 1] = key end
  table.insert(byKey[key], n)
  marker[n] = "\2" .. n .. "\2"
end
local function swap(text)
  local found = false
  for _, key in ipairs(keys) do
    if text:find(key, 1, true) then
      for _, n in ipairs(byKey[key]) do
        local from, to = phrases[n][1], marker[n]
        local at = text:find(from, 1, true)
        while at do
          local stop = at + #from
          if (at == 1 or not text:sub(at - 1, at - 1):find("[%a\128-\255]")) and not text:sub(stop, stop):find("[%a\128-\255]") then
            text = text:sub(1, at - 1) .. to .. text:sub(stop)
            stop, found = at + #to, true
          end
          at = text:find(from, stop, true)
        end
      end
    end
  end
  -- en, min, din and sin take the gender of the noun after them: a lookup of the article with the next two words, then the next one.
  text = text:gsub("%f[%a\128-\255][EeMmDdSs]?[ei]n [%a\128-\255]+ [%a\128-\255]+", pairs_):gsub("%f[%a\128-\255][EeMmDdSs]?[ei]n [%a\128-\255]+", pairs_)
  text = text:gsub("(|c%x%x%x%x%x%x%x%x)", "%1\1"):gsub("(|[nr])", "%1\1"):gsub("[%a\128-\255]+", words):gsub("\1", "")
  return found and (text:gsub("\2(%d+)\2", phrase)) or text
end
-- In the mixed setting the windows stay standard Danish, so only the full dialect offers the word swap to them.
if not mixed then ns.dialectWord = swap end

if mixed then
  local RACE_DIALECT = { d = true }
  local SPEAKERS = ns.SPEAKERS or {}
  -- Quest texts whose speaker the data knows get the speaker's dialect once, here.
  for en, code in pairs(ns.TEXT_SPEAKERS or {}) do
    if RACE_DIALECT[code] and ns.QUEST_TEXT[en] then ns.QUEST_TEXT[en] = swap(ns.QUEST_TEXT[en]) end
  end
  ns.TEXT_SPEAKERS = nil
  -- The other races' quest texts are rewritten at build time (data/dialects_daDK.tsv).
  for en, da in pairs(ns.RACE_QUEST_TEXT or {}) do
    if ns.QUEST_TEXT[en] then ns.QUEST_TEXT[en] = da end
  end
  ns.RACE_QUEST_TEXT = nil
  -- Chat lines and gossip greetings share ns.SPEECH and have no speaker in the data; the event or the gossip NPC gives it.
  local cache = {}
  -- The texts come from the addon's tables, so the cache holds at most one entry per Danish text.
  function ns.speak(text, guid)
    if (issecretvalue and (issecretvalue(guid) or issecretvalue(text))) or type(guid) ~= "string" then return text end
    local id = tonumber(guid:match("^Creature%-%d+%-%d+%-%d+%-%d+%-(%d+)") or guid:match("^Vehicle%-%d+%-%d+%-%d+%-%d+%-(%d+)"))
    if not (id and RACE_DIALECT[SPEAKERS[id]]) then return text end
    local done = cache[text]
    if not done then
      done = swap(text)
      cache[text] = done
    end
    return done
  end
  return
end

for _, entry in pairs(ns.L) do entry.da = swap(entry.da) end
for _, tbl in ipairs({ ns.SPELL_NAMES, ns.PAGE_TEXT, ns.ITEM_NAMES, ns.ITEM_WORDS, ns.UNIT_WORDS, ns.NPC_TITLES, ns.CLASSES, ns.TREE_NAMES, ns.PLACE_NAMES, ns.FACTION_NAMES, ns.NPC_RANKS, ns.NPC_ROLES, ns.SPELL_SUBTEXTS, ns.ITEM_DESCRIPTIONS, ns.SPEECH, ns.NPC_NAMES }) do
  for en, da in pairs(tbl) do
    if type(da) == "string" then tbl[en] = swap(da) end
  end
end
for _, entry in ipairs(ns.SPELL_TEXTS or {}) do entry[2] = swap(entry[2]) end
