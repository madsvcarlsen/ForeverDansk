local _, ns = ...

ns.onAddOnLoaded("Blizzard_UIPanels_Game", function()
  if not (LootFrame and LootFrame.ScrollBox) then return end
  ScrollUtil.AddInitializedFrameCallback(LootFrame.ScrollBox, function(_, frame)
    ns.translate(frame.Text, ns.ITEM_NAMES)
  end, ns, true)
end)
