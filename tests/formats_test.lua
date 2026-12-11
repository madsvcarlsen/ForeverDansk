local client = dofile("tests/client.lua")
local ns = client.load()

COMBAT_TEXT_HONOR_GAINED, TIME_REMAINING_SECONDS, UNIT_PET = "Honor %s", "%.2fs", "%s's Pet"
ns.L.TIME_REMAINING_SECONDS = { en = "%.2fs", da = "%.2f sek" }
local formats = ns.formats({ "COMBAT_TEXT_HONOR_GAINED", "TIME_REMAINING_SECONDS" })

assert(ns.reformat("Tanaris", formats) == nil, "a name that ends in s is not a number")
assert(ns.reformat("1.50s", formats) == "1,50 sek")
assert(ns.reformat("Honor Points", formats) == nil, "a short format needs a translated word value")
assert(ns.reformat("Honor 15", formats) == "Ære 15")
print("ok formats")
