local client = dofile("tests/client.lua")
local region = client.region

MERCHANT, BUYBACK, MERCHANT_BUYBACK, MERCHANT_PAGE_NUMBER, PREV = "Merchant", "Buyback", "Merchant Buyback", "Page %s of %s", "Prev"
REPAIR_ALL_ITEMS, REPAIR_AN_ITEM = "Repair All Items", "Repair an Item"

local function button(label)
  return { label = label, GetRegions = function(self) return {}, self.label end }
end
local title = region("")
MerchantFrame = { GetTitleText = function() return title end }
MerchantFrameTab1, MerchantFrameTab2 = region(MERCHANT), region(BUYBACK)
MerchantPrevPageButton, MerchantNextPageButton = button(region(PREV)), button(region("Weiter"))
MerchantPageText = region("")
MERCHANT_ITEMS_PER_PAGE = 2
MerchantItem1Name, MerchantItem2Name = region("Minor Healing Potion"), region("Thunderfury")
MerchantRepairAllButton = {}
MerchantRepairItemButton = {}
function MerchantRepairItemButton:HookScript(_, fn) self.onEnter = fn end
function MerchantFrame_UpdateMerchantInfo() title:SetText("Bob"); MerchantPageText:SetText("Page 2 of 3") end
function MerchantFrame_UpdateBuybackInfo() title:SetText(MERCHANT_BUYBACK) end

local ns = client.load("Windows/MerchantFrame.lua")
ns.ITEM_NAMES["Minor Healing Potion"] = "Ringe Helbredende Drik"
client.loadAddOn("Blizzard_UIPanels_Game")

assert(MerchantFrameTab1.text == "Købmand")
assert(MerchantFrameTab2.text == "Tilbagekøb")
assert(MerchantPrevPageButton.label.text == "Forrige")

MerchantFrame_UpdateMerchantInfo()
assert(MerchantPageText.text == "Side 2 af 3", MerchantPageText.text)
assert(title.text == "Bob", "the merchant's name stays")
assert(MerchantItem1Name.text == "Ringe Helbredende Drik" and MerchantItem2Name.text == "Thunderfury", MerchantItem1Name.text)
MerchantFrame_UpdateBuybackInfo()
assert(title.text == "Tilbagekøb")

GameTooltip:SetOwner(MerchantRepairAllButton)
GameTooltip:SetText(REPAIR_ALL_ITEMS)
GameTooltip:Show()
assert(GameTooltipTextLeft1.text == "Reparer Alle Genstande")

-- Blizzard's OnEnter for this button calls SetText only, without Show.
GameTooltip:SetOwner(MerchantRepairItemButton)
GameTooltip:SetText(REPAIR_AN_ITEM)
MerchantRepairItemButton.onEnter()
assert(GameTooltipTextLeft1.text == "Reparer en Genstand", GameTooltipTextLeft1.text)
print("ok merchant frame")
