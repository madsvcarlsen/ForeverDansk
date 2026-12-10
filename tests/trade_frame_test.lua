local client = dofile("tests/client.lua")
local region = client.region

TRADE, CANCEL, TRADEFRAME_ENCHANT_SLOT_LABEL = "Trade", "Cancel", "Will not be traded"

TradeFrameTradeButton, TradeFrameCancelButton = region(TRADE), region(CANCEL)
TradeFramePlayerEnchantText = region(TRADEFRAME_ENCHANT_SLOT_LABEL)

client.load("Windows/TradeFrame.lua")
client.loadAddOn("Blizzard_UIPanels_Game")

assert(TradeFrameTradeButton.text == "Handl")
assert(TradeFrameCancelButton.text == "Annuller")
assert(TradeFramePlayerEnchantText.text == "Bliver ikke handlet")
print("ok trade frame")
