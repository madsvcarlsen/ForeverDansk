local _, ns = ...

local KEYS = { "MERCHANT", "BUYBACK", "MERCHANT_BUYBACK", "MERCHANT_PAGE_NUMBER", "PREV", "NEXT" }
local TOOLTIP_KEYS = { "REPAIR_ALL_ITEMS", "REPAIR_AN_ITEM", "SELL_ALL_JUNK_ITEMS" }

ns.onAddOnLoaded("Blizzard_UIPanels_Game", function()
  if not MerchantFrame then return end
  local translate = ns.translator(KEYS)

  -- Tabs resize to their text when shown; the page buttons' labels are unnamed font strings.
  translate(MerchantFrameTab1)
  translate(MerchantFrameTab2)
  ns.translateLabels(MerchantPrevPageButton, translate)
  ns.translateLabels(MerchantNextPageButton, translate)

  local function itemNames()
    for i = 1, MERCHANT_ITEMS_PER_PAGE or 12 do
      ns.translate(_G["MerchantItem" .. i .. "Name"], ns.ITEM_NAMES)
    end
  end
  hooksecurefunc("MerchantFrame_UpdateMerchantInfo", function()
    translate(MerchantPageText)
    itemNames()
  end)
  -- Only the buyback page has a fixed title; the merchant page shows the NPC's name.
  hooksecurefunc("MerchantFrame_UpdateBuybackInfo", function()
    translate(MerchantFrame:GetTitleText())
    itemNames()
  end)

  local tips = ns.lookup(TOOLTIP_KEYS)
  for _, button in ipairs({ MerchantRepairAllButton, MerchantRepairItemButton, MerchantGuildBankRepairButton, MerchantSellAllJunkButton }) do
    ns.tooltipOwner(button, tips)
  end
  -- This button's OnEnter shows the tooltip with SetText alone, which does not call the hooked Show.
  MerchantRepairItemButton:HookScript("OnEnter", function() GameTooltip:Show() end)
end)
