local _, ns = ...

local KEYS = { "TRADE", "CANCEL", "TRADEFRAME_ENCHANT_SLOT_LABEL" }

ns.onAddOnLoaded("Blizzard_UIPanels_Game", function()
  local map = ns.lookup(KEYS)
  for _, region in pairs({ TradeFrameTradeButton, TradeFrameCancelButton, TradeFramePlayerEnchantText, TradeFrameRecipientEnchantText }) do
    ns.translate(region, map)
  end
end)
