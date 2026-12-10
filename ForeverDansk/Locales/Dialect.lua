local _, ns = ...

-- The chosen dialect replaces words in every Danish text once at load; texts without a dialect word stay standard Danish.
local UPPER = { ["æ"] = "Æ", ["ø"] = "Ø", ["å"] = "Å" }
local function capitalize(word)
  local first = word:match("^[\195][\128-\191]") or word:sub(1, 1)
  return (UPPER[first] or first:upper()) .. word:sub(#first + 1)
end

local chosen = ForeverDanskDB and ForeverDanskDB.dialect
local words = chosen and ns.DIALECTS and ns.DIALECTS[chosen]
if not words then return end

local map = {}
for danish, dialect in pairs(words) do
  map[danish], map[capitalize(danish)] = dialect, capitalize(dialect)
end
local endings = ns.DIALECTS[chosen .. "_endings"] or {}
-- Whole words first, then word endings; the result of each word is remembered, since the same words repeat across texts.
local seen = {}
local function word(w)
  local out = seen[w]
  if out == nil then
    out = map[w]
    if not out then
      for _, rule in ipairs(endings) do
        local changed, n = w:gsub(rule[1], rule[2])
        if n > 0 then out = changed break end
      end
    end
    seen[w] = out or false
  end
  return out or nil
end
-- A colour code ("|cFFFFFFFF") is cut off from the word after it, so the word can be matched.
-- Whole phrases ("mens du spiser") are replaced before single words; each is a plain-text search, so the cost is one pass per phrase per text at load.
local phrases = ns.DIALECTS[chosen .. "_phrases"] or {}
local function swap(text)
  for _, rule in ipairs(phrases) do
    local from, to = rule[1], rule[2]
    local at = text:find(from, 1, true)
    while at do
      text = text:sub(1, at - 1) .. to .. text:sub(at + #from)
      at = text:find(from, at + #to, true)
    end
  end
  return (text:gsub("(|c%x%x%x%x%x%x%x%x)", "%1\1"):gsub("[%a\128-\255]+", word):gsub("\1", ""))
end
ns.dialectWord = swap

for _, entry in pairs(ns.L) do entry.da = swap(entry.da) end
for _, tbl in ipairs({ ns.SPELL_NAMES, ns.PAGE_TEXT, ns.ITEM_NAMES, ns.ITEM_WORDS, ns.UNIT_WORDS, ns.NPC_TITLES, ns.CLASSES, ns.TREE_NAMES }) do
  for en, da in pairs(tbl) do
    if type(da) == "string" then tbl[en] = swap(da) end
  end
end
for _, entry in ipairs(ns.SPELL_TEXTS or {}) do entry[2] = swap(entry[2]) end
