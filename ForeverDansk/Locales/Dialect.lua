local _, ns = ...

-- The chosen dialect replaces words in every Danish text once at load, by lookup in the saved word list (VendelboWords.lua,
-- written by tools/vendelbo.lua); a word that is not in the list stays standard Danish.
local chosen = ForeverDanskDB and ForeverDanskDB.dialect
local words = chosen == "vendelbo" and ns.DIALECT_WORDS
if not words then return end

-- A colour code ("|cFFFFFFFF"), line break ("|n") or colour end ("|r") is cut off from the word after it, so the word can be matched.
-- Whole phrases ("mens du spiser") are replaced before single words; each is a plain-text search, so the cost is one pass per phrase per text at load.
local phrases = ns.DIALECTS[chosen .. "_phrases"] or {}
local pairs_ = ns.DIALECT_PAIRS or {}
local function swap(text)
  for _, rule in ipairs(phrases) do
    local from, to = rule[1], rule[2]
    local at = text:find(from, 1, true)
    while at do
      text = text:sub(1, at - 1) .. to .. text:sub(at + #from)
      at = text:find(from, at + #to, true)
    end
  end
  -- en, min, din and sin take the gender of the noun after them: a lookup of the article with the next two words, then the next one.
  text = text:gsub("%f[%a\128-\255][EeMmDdSs]?[ei]n [%a\128-\255]+ [%a\128-\255]+", pairs_):gsub("%f[%a\128-\255][EeMmDdSs]?[ei]n [%a\128-\255]+", pairs_)
  return (text:gsub("(|c%x%x%x%x%x%x%x%x)", "%1\1"):gsub("(|[nr])", "%1\1"):gsub("[%a\128-\255]+", words):gsub("\1", ""))
end
ns.dialectWord = swap

for _, entry in pairs(ns.L) do entry.da = swap(entry.da) end
for _, tbl in ipairs({ ns.SPELL_NAMES, ns.PAGE_TEXT, ns.ITEM_NAMES, ns.ITEM_WORDS, ns.UNIT_WORDS, ns.NPC_TITLES, ns.CLASSES, ns.TREE_NAMES, ns.PLACE_NAMES, ns.FACTION_NAMES, ns.NPC_RANKS, ns.NPC_ROLES, ns.SPELL_SUBTEXTS, ns.ITEM_DESCRIPTIONS, ns.SPEECH, ns.NPC_NAMES }) do
  for en, da in pairs(tbl) do
    if type(da) == "string" then tbl[en] = swap(da) end
  end
end
for _, entry in ipairs(ns.SPELL_TEXTS or {}) do entry[2] = swap(entry[2]) end
