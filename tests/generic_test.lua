local client = dofile("tests/client.lua")
local region = client.region

TOTAL_TOYS, WARDROBE = "Total Toys", "Appearances"

local function frame(regions, children, protected, explicit)
  return {
    GetRegions = function() return unpack(regions or {}) end,
    GetChildren = function() return unpack(children or {}) end,
    IsProtected = function() return protected, explicit end,
  }
end

local toys, wardrobe, name, secure = region(TOTAL_TOYS), region(WARDROBE), region("Nasz'uro"), region(TOTAL_TOYS)
-- The window is protected only because one child is a secure button.
CollectionsJournal = frame({ toys, name }, { frame({ wardrobe }), frame({ secure }, nil, true, true) }, true, false)
function CollectionsJournal:HookScript(event, fn) self[event] = fn end

local ns = client.load("Windows/WindowKeys.lua", "Windows/Generic.lua")
client.loadAddOn("Blizzard_Collections")

CollectionsJournal.OnShow(CollectionsJournal)
assert(toys.text == "Legetøj i alt", toys.text)
assert(wardrobe.text == "Udseender", wardrobe.text)
assert(name.text == "Nasz'uro", "text that is not a GlobalString stays as written")
assert(secure.text == TOTAL_TOYS, "text in a secure frame stays as written")

-- A label that Blizzard writes after the window opened is translated by the next repeat.
late = region(TOTAL_TOYS)
CollectionsJournal.GetRegions = function() return toys, name, late end
client.onUpdate(nil, 0.6)
assert(late.text == "Legetøj i alt", late.text)
CollectionsJournal.OnHide(CollectionsJournal)
late:SetText(TOTAL_TOYS)
client.onUpdate(nil, 0.6)
assert(late.text == TOTAL_TOYS, "a hidden window is not swept")

local status
for _, s in ipairs(ns.windowStatus) do if s.name == "CollectionsJournal" then status = s end end
assert(status and status.hooked and status.shows == 1 and status.changed == 3, "window status")
assert(#ns.WINDOWS > 50, "windows are listed")
assert(ns.windowTooltip(CollectionsJournal), "a tooltip from a hooked window is translated")
assert(ns.windowTooltip({}) == nil)
print("ok generic")
