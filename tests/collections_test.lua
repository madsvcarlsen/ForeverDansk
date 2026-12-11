local client = dofile("tests/client.lua")
local region = client.region

MOUNTS, PET_JOURNAL, TOTAL_TOYS, COLLECTION_PAGE_NUMBER, WARDROBE = "Mounts", "Pet Journal", "Total Toys", "Page %d / %d", "Appearances"

local function frame(regions, children, protected)
  return {
    GetRegions = function() return unpack(regions or {}) end,
    GetChildren = function() return unpack(children or {}) end,
    IsProtected = function() return protected, protected end,
  }
end

local title, toys, page, secure, inner = region(""), region(TOTAL_TOYS), region(COLLECTION_PAGE_NUMBER:format(1, 4)), region("Mounts"), region(WARDROBE)
-- A parent of a secure frame is protected only implicitly; its text is still translated.
local parent = frame({ inner })
parent.IsProtected = function() return true, false end
local tab = frame()
CollectionsJournal = frame({}, { frame({ toys, page }), frame({ secure }, nil, true), parent })
CollectionsJournal.TabContainer = { Tabs = { tab } }
function CollectionsJournal:GetTitleText() return title end
function CollectionsJournal:SetTitle(text) title:SetText(text) end
function CollectionsJournal:HookScript(_, fn) self.onShow = fn end

client.load("Windows/Collections.lua")
client.loadAddOn("Blizzard_Collections")

CollectionsJournal:SetTitle(MOUNTS)
assert(title.text == "Mounts", title.text)
CollectionsJournal.onShow(CollectionsJournal)
assert(toys.text == "Legetøj i alt", toys.text)
assert(page.text == "Side 1 / 4", page.text)
assert(secure.text == "Mounts", "text in a secure frame stays as written")
assert(inner.text == "Udseender", "text in an implicitly protected frame is translated: " .. inner.text)

GameTooltip:SetOwner(tab)
GameTooltip:SetText(PET_JOURNAL)
GameTooltip:Show()
assert(GameTooltipTextLeft1.text == "Kæledyrsjournal", GameTooltipTextLeft1.text)
print("ok collections")
