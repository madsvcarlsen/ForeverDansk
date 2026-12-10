local _, ns = ...

local TITLE_KEYS = { "REPUTATION", "CURRENCY", "PVP", "SKILLS", "STATISTICS" }
local TAB_KEYS = {
  "CHARACTER_FRAME_TAB_CHARACTER", "CHARACTER_FRAME_TAB_REPUTATION", "CHARACTER_FRAME_TAB_SKILLS",
  "CHARACTER_FRAME_TAB_PVP", "CHARACTER_FRAME_TAB_CURRENCY", "CHARACTER_FRAME_TAB_STATISTICS",
}

ns.onAddOnLoaded("Blizzard_UIPanels_Game", function()
  local titles = ns.lookup(TITLE_KEYS)
  -- The paperdoll page shows the player's name, which may equal one of these words, so only other pages are translated.
  hooksecurefunc(CharacterFrame, "UpdateTitle", function(frame)
    if frame.activeSubframe ~= "PaperDollFrame" and characterFrameDisplayInfo[frame.activeSubframe] then
      ns.translate(frame:GetTitleText(), titles)
    end
  end)

  local tabs = ns.lookup(TAB_KEYS)
  for _, tab in ipairs(CharacterFrame.ModeTabs.Tabs) do
    ns.tooltipOwner(tab, tabs)
  end
end)
