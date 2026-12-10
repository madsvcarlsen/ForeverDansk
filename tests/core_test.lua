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
print("ok core")
