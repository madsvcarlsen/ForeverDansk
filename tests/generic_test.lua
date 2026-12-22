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

-- An open window whose sweeps change nothing is swept less and less often; new text is still found.
CollectionsJournal.OnShow(CollectionsJournal)
local sweeps = 0
CollectionsJournal.GetRegions = function() sweeps = sweeps + 1 return toys, name, late end
for _ = 1, 4 do client.onUpdate(nil, 0.6) end
assert(sweeps == 2, "idle sweeps back off: " .. sweeps)
late:SetText(TOTAL_TOYS)
for _ = 1, 14 do client.onUpdate(nil, 0.6) end
assert(late.text == "Legetøj i alt", "new text is translated within the longest gap")
CollectionsJournal.OnHide(CollectionsJournal)

-- The repeats skip hidden frames (another tab); the sweep on OnShow covers them.
local tabText = region(WARDROBE)
local tab = frame({ tabText })
tab.IsShown = function() return false end
CollectionsJournal.GetChildren = function() return tab end
CollectionsJournal.OnShow(CollectionsJournal)
assert(tabText.text == "Udseender", "OnShow sweeps hidden tabs")
tabText:SetText(WARDROBE)
for _ = 1, 8 do client.onUpdate(nil, 0.6) end
assert(tabText.text == WARDROBE, "repeats skip hidden frames")
tab.IsShown = function() return true end
for _ = 1, 4 do client.onUpdate(nil, 0.6) end
assert(tabText.text == "Udseender", "a tab that is shown is swept again")
CollectionsJournal.OnHide(CollectionsJournal)

-- A countdown that Blizzard writes again every frame stays English after two rewrites, so it does not flicker; reopening tries again.
local countdown = region(TOTAL_TOYS)
CollectionsJournal.GetChildren = function() end
CollectionsJournal.GetRegions = function() return countdown end
CollectionsJournal.OnShow(CollectionsJournal)
assert(countdown.text == "Legetøj i alt")
for _ = 1, 3 do
  countdown:SetText(TOTAL_TOYS)
  client.onUpdate(nil, 0.6)
end
assert(countdown.text == TOTAL_TOYS, "a text rewritten on every sweep stays English")
CollectionsJournal.OnHide(CollectionsJournal)
CollectionsJournal.OnShow(CollectionsJournal)
assert(countdown.text == "Legetøj i alt", "reopening translates again")
CollectionsJournal.OnHide(CollectionsJournal)

local status
for _, s in ipairs(ns.windowStatus) do if s.name == "CollectionsJournal" then status = s end end
assert(status and status.hooked and status.shows == 5 and status.changed == 10, "window status")
assert(#ns.WINDOWS > 50, "windows are listed")
assert(ns.windowTooltip(CollectionsJournal), "a tooltip from a hooked window is translated")
assert(ns.windowTooltip({}) == nil)
print("ok generic")
