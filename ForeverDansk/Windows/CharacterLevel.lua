local _, ns = ...

-- The level line is written with PLAYER_LEVEL or PLAYER_LEVEL_NO_SPEC; the class name comes from client data, so it is swapped by class token.
ns.onAddOnLoaded("Blizzard_UIPanels_Game", function()
  local formats = ns.formats({ "PLAYER_LEVEL", "PLAYER_LEVEL_NO_SPEC" })
  hooksecurefunc("PaperDollFrame_SetLevel", function()
    local text = CharacterLevelText:GetText()
    if text == nil or (issecretvalue and issecretvalue(text)) then return end
    local da = ns.reformat(text, formats)
    if not da then return end
    local className, class = UnitClass("player")
    if ns.CLASSES[class] then
      da = da:gsub(className:gsub("%p", "%%%0") .. "|r$", ns.CLASSES[class] .. "|r")
    end
    CharacterLevelText:SetText(da)
  end)
end)
