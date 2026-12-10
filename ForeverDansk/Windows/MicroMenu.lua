local _, ns = ...

local NAME_KEYS = {
  "CHARACTER_BUTTON", "PROFESSIONS_BUTTON", "SPELLBOOK_BUTTON", "SPELLBOOK_ABILITIES_BUTTON", "PLAYERSPELLS_BUTTON",
  "TALENTS_BUTTON", "ACHIEVEMENT_BUTTON", "QUESTLOG_BUTTON", "GUILD", "GUILD_AND_COMMUNITIES", "LOOKINGFORGUILD",
  "DUNGEONS_BUTTON", "COLLECTIONS", "ENCOUNTER_JOURNAL", "ADVENTURE_JOURNAL", "BLIZZARD_STORE", "MAINMENU_BUTTON",
  "LEGACY_BUTTON", "SOCIAL_BUTTON", "WORLDMAP_BUTTON", "HELP_BUTTON",
}
local names = ns.lookup(NAME_KEYS)
local translateLine = ns.translator({ "FEATURE_BECOMES_AVAILABLE_AT_LEVEL" })

-- The title is the button's name, followed by its key binding when one is set ("Character Info (C)").
local function translate(region)
  local text = region:GetText()
  if not text or (issecretvalue and issecretvalue(text)) then return end
  for en, da in pairs(names) do
    if text == en or text:sub(1, #en + 1) == en .. " " then
      region:SetText(da .. text:sub(#en + 1))
      return
    end
  end
  translateLine(region)
end

ns.onAddOnLoaded("Blizzard_MicroMenu", function()
  if not MicroMenu then return end
  for _, button in ipairs({ MicroMenu:GetChildren() }) do
    ns.tooltipOwner(button, translate)
  end
end)
