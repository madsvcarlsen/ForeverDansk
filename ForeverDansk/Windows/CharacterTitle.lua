local _, ns = ...

local KEYS = { "REPUTATION", "CURRENCY", "PVP", "SKILLS", "STATISTICS" }

-- The paperdoll page shows the player's name, which may equal one of these words, so only other pages are translated.
ns.onAddOnLoaded("Blizzard_UIPanels_Game", function()
  local map = ns.lookup(KEYS)
  hooksecurefunc(CharacterFrame, "UpdateTitle", function(frame)
    if frame.activeSubframe ~= "PaperDollFrame" and characterFrameDisplayInfo[frame.activeSubframe] then
      ns.translate(frame:GetTitleText(), map)
    end
  end)
end)
