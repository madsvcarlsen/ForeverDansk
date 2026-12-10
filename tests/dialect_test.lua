local client = dofile("tests/client.lua")

ForeverDanskDB = { dialect = "vendelbo" }

local ns = client.load("Windows/ItemTooltip.lua")

assert(ns.ITEM_NAMES["Refreshing Spring Water"] == "Forfriskende Kildewøj", ns.ITEM_NAMES["Refreshing Spring Water"])
assert(ns.dialectWord("Gør det muligt og hurtigt") == "Jør dæ mulig å hurtig", ns.dialectWord("Gør det muligt og hurtigt"))
assert(ns.dialectWord("Vandånding") == "Vandånding", "only endings change inside a word")
assert(ns.dialectWord("Vand og våben") == "Wøj å wåben", ns.dialectWord("Vand og våben"))
assert(ns.dialectWord("Du gør det") == "Do jør dæ", ns.dialectWord("Du gør det"))
assert(ns.dialectWord("Åndens Hånd") == "Åndens Håj", ns.dialectWord("Åndens Hånd"))
assert(ns.dialectWord("|cFFFFFFFFHver|r %s") == "|cFFFFFFFFHwer|r %s", ns.dialectWord("|cFFFFFFFFHver|r %s"))
local found
for _, entry in ipairs(ns.SPELL_TEXTS) do
  if entry[2]:find("Wøj", 1, true) or entry[2]:find("wøj", 1, true) then found = entry[2] break end
end
assert(found, "spell texts use the dialect")

ForeverDanskDB = nil
ns = client.load("Windows/ItemTooltip.lua")
assert(ns.dialectWord == nil, "standard Danish without a chosen dialect")
print("ok dialect")
