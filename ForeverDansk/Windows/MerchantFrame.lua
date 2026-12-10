local _, ns = ...

local KEYS = { "MERCHANT", "BUYBACK", "MERCHANT_BUYBACK", "MERCHANT_PAGE_NUMBER", "PREV", "NEXT" }
local TOOLTIP_KEYS = { "REPAIR_ALL_ITEMS", "REPAIR_AN_ITEM", "SELL_ALL_JUNK_ITEMS" }

ns.onAddOnLoaded("Blizzard_UIPanels_Game", function()
  if not MerchantFrame then return end
  local translate = ns.translator(KEYS)

  -- Tabs resize to their text when shown; the page buttons' labels are unnamed font strings.
  local regions = { MerchantFrameTab1, MerchantFrameTab2 }
  for _, button in ipairs({ MerchantPrevPageButton, MerchantNextPageButton }) do
    for _, region in ipairs({ button:GetRegions() }) do
      if region.GetText then regions[#regions + 1] = region end
    end
  end
  for _, region in ipairs(regions) do translate(region) end

  hooksecurefunc("MerchantFrame_UpdateMerchantInfo", function() translate(MerchantPageText) end)
  -- Only the buyback page has a fixed title; the merchant page shows the NPC's name.
  hooksecurefunc("MerchantFrame_UpdateBuybackInfo", function() translate(MerchantFrame:GetTitleText()) end)

  local tips = ns.lookup(TOOLTIP_KEYS)
  for _, button in ipairs({ MerchantRepairAllButton, MerchantRepairItemButton, MerchantGuildBankRepairButton, MerchantSellAllJunkButton }) do
    ns.tooltipOwner(button, tips)
  end
end)
