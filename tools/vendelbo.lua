-- Adds a Vendelbo form for every Danish word that data/vendelbo_daDK.tsv does not have yet; saved rows are never changed.
-- Run from the repo root: luajit tools/vendelbo.lua (make vendelbo also regenerates ForeverDansk/Locales/VendelboWords.lua).
-- The rules come from ForeverDansk/Locales/Vendelbo.lua (words, endings, sounds, phrases) and data/vendelbo_keep.txt (names and loanwords).
local TSV, KEEP = "data/vendelbo_daDK.tsv", "data/vendelbo_keep.txt"
local client = dofile("tests/client.lua")
local ns = client.load()
local D = ns.DIALECTS

local UPPER, LOWER = { ["æ"] = "Æ", ["ø"] = "Ø", ["å"] = "Å" }, { ["Æ"] = "æ", ["Ø"] = "ø", ["Å"] = "å" }
local function first(word) return word:match("^[\195][\128-\191]") or word:sub(1, 1) end
local function capitalize(word) local f = first(word) return (UPPER[f] or f:upper()) .. word:sub(#f + 1) end
local function lower(word) local f = first(word) return (LOWER[f] or f:lower()) .. word:sub(#f + 1) end

local saved, rows = {}, {}
local file = io.open(TSV)
if file then
  file:close()
  for line in io.lines(TSV) do
    local danish, dialect = line:match("^([^\t]+)\t([^\t]*)")
    if danish and saved[danish] == nil then saved[danish] = dialect rows[#rows + 1] = danish end
  end
end
local keep = {}
for line in io.lines(KEEP) do keep[line] = true end

local map = {}
for danish, dialect in pairs(D.vendelbo) do map[danish], map[capitalize(danish)] = dialect, capitalize(dialect) end
local endings = {}
for _, rule in ipairs(D.vendelbo_endings) do
  local last = assert(rule[1]:match("(%a)%)?%$$"), rule[1])
  endings[last] = endings[last] or {}
  table.insert(endings[last], rule)
end
local FUNCTION_WORDS = { ["for"] = true, til = true, med = true, men = true, der = true, det = true, har = true, kan = true, ved = true, fra = true,
  ind = true, ["når"] = true, hvis = true, hvad = true, hvor = true, ["også"] = true, eller = true, efter = true, over = true, mig = true, dig = true, sig = true, var = true,
  sten = true, andet = true, anden = true, andre = true, intet = true, ingen = true, mange = true, hele = true, samme = true, deres = true, dem = true, jer = true, hans = true, hende = true, noget = true, nogen = true, alle = true, mere = true, igen = true, endnu = true, selv = true }
-- A compound part of three letters is only split off when it is a noun; short verb forms and numbers (ser, tre) end other words (passer, parametre).
local SHORT_NOUNS = { tid = true, hus = true, vej = true, rum = true, ord = true, kul = true, hud = true, mad = true, rod = true, dag = true, ["år"] = true, ["frø"] = true, ["træ"] = true }

-- Saved row, then whole word, then word ending, then a compound with a word-list part, then the sound rules.
local form
function form(w)
  if saved[lower(w)] and lower(w) ~= w then return capitalize(saved[lower(w)]) end
  if map[w] then return map[w] end
  local base = w
  for _, rule in ipairs(endings[w:sub(-1)] or {}) do
    local changed, n = w:gsub(rule[1], rule[2])
    if n > 0 then
      if changed == w then return w end
      base = changed
      break
    end
  end
  if base == w and #w > 1 and not w:find("%l") and not w:find("\195[\160-\191]") then
    local small = (w:lower():gsub("\195([\134\152\133])", function(b) return "\195" .. string.char(b:byte() + 32) end))
    local f = small ~= w and form(small) or small
    if f ~= small then return (f:upper():gsub("\195([\166\184\165])", function(b) return "\195" .. string.char(b:byte() - 32) end)) end
  end
  if keep[w] or w:find("%u", 2) then return base end
  local tail
  if base == w then
    for i = 4, #w - 2 do
      local b = w:byte(i)
      local part = w:sub(i)
      if (b < 128 or b >= 192) and D.vendelbo[part] and not FUNCTION_WORDS[part] and (#part > 3 or SHORT_NOUNS[part]) then
        base, tail = w:sub(1, i - 1), D.vendelbo[w:sub(i)]
        break
      end
    end
  end
  if tail and map[base] and not FUNCTION_WORDS[base:lower()] then return map[base] .. tail end
  for _, rule in ipairs(D.vendelbo_sounds) do base = base:gsub(rule[1], rule[2]) end
  if not tail then for _, rule in ipairs(D.vendelbo_vowels) do base = base:gsub(rule[1], rule[2]) end end
  return base .. (tail or "")
end

-- The words of every Danish text, split as the addon splits them (after phrases, without colour codes and line breaks).
local found, pairs_ = {}, {}
local function add(text)
  if type(text) ~= "string" then return end
  for _, rule in ipairs(D.vendelbo_phrases) do text = text:gsub(rule[1]:gsub("%p", "%%%0"), (rule[2]:gsub("%%", "%%%%"))) end
  text = text:gsub("|c%x%x%x%x%x%x%x%x", " "):gsub("|[nr]", " ")
  for w in text:gmatch("[%a\128-\255]+") do found[w] = true end
  for pair in text:gmatch("%f[%a\128-\255][EeMmDdSs]?[ei]n [%a\128-\255]+ ?[%a\128-\255]*") do pairs_[pair] = true end
end
for _, entry in pairs(ns.L) do add(entry.da) end
for _, tbl in ipairs({ ns.SPELL_NAMES, ns.PAGE_TEXT, ns.ITEM_NAMES, ns.ITEM_WORDS, ns.UNIT_WORDS, ns.NPC_TITLES, ns.CLASSES, ns.TREE_NAMES,
  ns.PLACE_NAMES, ns.FACTION_NAMES, ns.NPC_RANKS, ns.NPC_ROLES, ns.SPELL_SUBTEXTS, ns.ITEM_DESCRIPTIONS, ns.SPEECH, ns.NPC_NAMES }) do
  for _, da in pairs(tbl) do add(da) end
end

-- Names of people stay as written: a capitalized word of an NPC name that its English name also has (Thomas, Backus), and the
-- names made Danish (data/vendelbo_names.txt: Møller, Kærn). A word that also occurs in lower case is an ordinary word.
local lowerFound, names = {}, {}
for w in pairs(found) do if w:find("^%l") then lowerFound[w] = true end end
for en, da in pairs(ns.NPC_NAMES) do
  local english = {}
  for w in en:gmatch("[%a\128-\255]+") do english[w] = true end
  for w in da:gmatch("[%a\128-\255]+") do
    if english[w] and #w > 2 and not w:find("^%l") and not lowerFound[lower(w)] then names[w] = true end
  end
end
for line in io.lines("data/vendelbo_names.txt") do names[line] = true end
for _, entry in ipairs(ns.SPELL_TEXTS) do add(entry[2]) end

-- "redo" proposes again for saved rows that are still the standard word.
local redo = arg[1] == "redo"
local new = {}
for w in pairs(found) do
  if saved[w] == nil or (redo and saved[w] == w and not keep[w]) then new[#new + 1] = w end
end
table.sort(new)
for _, w in ipairs(new) do
  if saved[w] == nil then rows[#rows + 1] = w end
  saved[w] = form(w)
end
for w in pairs(names) do if saved[w] then saved[w] = w end end
table.sort(rows)
local out = assert(io.open(TSV, "w"))
for _, w in ipairs(rows) do out:write(w, "\t", saved[w], "\n") end
out:close()
print(("%d words, %d new"):format(#rows, #new))

-- en, min, din and sin follow the gender of the noun after them (R17, R21), which data/vendelbo_gender.tsv gives from Jysk Ordbog.
-- An adjective between them is skipped ("en stor hest"); a noun Jysk Ordbog does not have is masculine, the most common gender (J §316-318), unless its ending is feminine.
local FORMS = { en = { m = "jej", f = "jæn", n = "jet" }, min = { m = "mej", f = "min", n = "met" },
  din = { m = "dej", f = "din", n = "det" }, sin = { m = "sej", f = "sin", n = "set" } }
local gender = {}
for line in io.lines("data/vendelbo_gender.tsv") do
  local word, g = line:match("^([^\t]+)\t([^\t]*)")
  if word then gender[word] = g end
end
local function sex(word)
  local g = gender[lower(word)]
  if g == "m" or g == "f" or g == "n" then return g end
  if g ~= "-" then return end
  -- Jensen lists abstract nouns in -hed and -dom as feminine (frihed, visdom, trolddom; J §328).
  if lower(word):find("hed?s?$") or lower(word):find("doms?$") then return "f" end
  return "m"
end
local out2, count, seen = {}, 0, {}
for pair in pairs(pairs_) do
  local art, w1, w2 = pair:match("^(%a+) ([^ ]+) ?(.*)$")
  local forms = FORMS[art:lower()]
  if forms and (art == art:lower() or art == capitalize(art:lower())) then
    local g, key, rest = sex(w1), art .. " " .. w1, w1
    if gender[lower(w1)] == "adj" and w2 ~= "" and sex(w2) then g, key, rest = sex(w2), pair, w1 .. " " .. w2 end
    local form = g and forms[g]
    if form and form ~= art:lower() and not seen[key] then
      seen[key] = true
      if art ~= art:lower() then form = capitalize(form) end
      out2[#out2 + 1] = key .. "\t" .. form .. " " .. rest
      count = count + 1
    end
  end
end
table.sort(out2)
local pf = assert(io.open("data/vendelbo_pairs.tsv", "w"))
for _, line in ipairs(out2) do pf:write(line, "\n") end
pf:close()
print(("%d article pairs"):format(count))
