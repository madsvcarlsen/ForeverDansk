local client = dofile("tests/client.lua")
local ns = client.load("Windows/GameMenu.lua")

local ran = {}
ns.onAddOnLoaded("Blizzard_Test", function() table.insert(ran, "a") end)
ns.onAddOnLoaded("Blizzard_Test", function() table.insert(ran, "b") end)
assert(#ran == 0)
client.loadAddOn("Blizzard_Test")
assert(table.concat(ran) == "ab", "every waiting window runs")
ns.onAddOnLoaded("Blizzard_Test", function() table.insert(ran, "c") end)
assert(table.concat(ran) == "abc", "runs at once when already loaded")
-- A forbidden frame raises on IsProtected and must be skipped before that call.
local forbidden = { IsForbidden = function() return true end, IsProtected = function() error("forbidden") end }
assert(ns.isSecure(forbidden), "a forbidden frame counts as secure")
ns.sweep(forbidden, function() error("swept a forbidden frame") end)
-- "/fdansk dialekt østvendelbo" chooses the dialect saved as "vendelbo".
ns.DIALECTS = ns.DIALECTS or { vendelbo = {} }
local printed = print
print = function() end
ForeverDanskDB = {}
SlashCmdList.FOREVERDANSK("dialekt østvendelbo")
assert(ForeverDanskDB.dialect == "vendelbo", tostring(ForeverDanskDB.dialect))
SlashCmdList.FOREVERDANSK("dialekt rigsdansk")
assert(ForeverDanskDB.dialect == nil)
print = printed
print("ok core")
