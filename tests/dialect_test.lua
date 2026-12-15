local client = dofile("tests/client.lua")

ForeverDanskDB = { dialect = "vendelbo" }

local ns = client.load("Windows/ItemTooltip.lua")

assert(ns.ITEM_NAMES["Refreshing Spring Water"] == "Forfriski Tjildewåj", ns.ITEM_NAMES["Refreshing Spring Water"])
assert(ns.dialectWord("Gør det muligt og hurtigt") == "Jør de muli å hurti", ns.dialectWord("Gør det muligt og hurtigt"))
assert(ns.dialectWord("Vandånding") == "Wåjåjing", ns.dialectWord("Vandånding"))
assert(ns.dialectWord("Vand og våben") == "Wåj å wåben", ns.dialectWord("Vand og våben"))
assert(ns.dialectWord("Du gør det") == "Do jør de", ns.dialectWord("Du gør det"))
assert(ns.dialectWord("Åndens Hånd") == "Åjis Håj", ns.dialectWord("Åndens Hånd"))
assert(ns.dialectWord("Naturens kraft og fjendens skjold") == "Naturis kraft å fjejis skjol", ns.dialectWord("Naturens kraft og fjendens skjold"))
assert(ns.dialectWord("Du har en evne, et skjold og din gruppe.") == "Do har jej ewne, jet skjol å dej grup.", ns.dialectWord("Du har en evne, et skjold og din gruppe."))
assert(ns.dialectWord("|cFFFFFFFFHver|r %s") == "|cFFFFFFFFHwer|r %s", ns.dialectWord("|cFFFFFFFFHver|r %s"))
assert(ns.dialectWord("Skal sidde, mens du spiser.") == "Skal se, mæn do eer.", ns.dialectWord("Skal sidde, mens du spiser."))
assert(ns.dialectWord("Jeg ved ikke, om han står ved siden af dig.") == "A wæ entj, om haj stoer we siden å dæ.", ns.dialectWord("Jeg ved ikke, om han står ved siden af dig."))
assert(ns.dialectWord("Det gør du ved at gå ind. Du ved det, men ikke siden.") == "De jør do we å go ej. Do wæ de, mæn entj sin.", ns.dialectWord("Det gør du ved at gå ind. Du ved det, men ikke siden."))
assert(ns.dialectWord("Medved ikke") == "Medved entj", ns.dialectWord("Medved ikke"))
assert(ns.dialectWord("Krig og Sigt") == "Krig å Sigt", ns.dialectWord("Krig og Sigt"))
assert(ns.dialectWord("siddende fjende, stående og levende følgesvende") == "siddi fjej, stoi å lævi føljesvende", ns.dialectWord("siddende fjende, stående og levende følgesvende"))
assert(ns.dialectWord("Gendanner mana over tid") == "Jendanner mana øwer tij", ns.dialectWord("Gendanner mana over tid"))
assert(ns.dialectWord("Bevægelsesfart og Udholdenhed") == "Bewæjelsesfart å Uwholdenhej", ns.dialectWord("Bevægelsesfart og Udholdenhed"))
assert(ns.dialectWord("Intelligens, penge") == "Intellijens, pæng", ns.dialectWord("Intelligens, penge"))
assert(ns.dialectWord("Konge|nVarian og Archimondes") == "Kong|nVarian å Archimondes", ns.dialectWord("Konge|nVarian og Archimondes"))
local found
for _, entry in ipairs(ns.SPELL_TEXTS) do
  if entry[2]:find("Wåj", 1, true) or entry[2]:find("wåj", 1, true) then found = entry[2] break end
end
assert(found, "spell texts use the dialect")

ForeverDanskDB = nil
ns = client.load("Windows/ItemTooltip.lua")
assert(ns.dialectWord == nil, "standard Danish without a chosen dialect")
print("ok dialect")
