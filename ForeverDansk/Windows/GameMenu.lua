local _, ns = ...

local KEYS = {
  "MAINMENU_BUTTON", "GAMEMENU_EXTERNALEVENT", "GAMEMENU_OPTIONS", "BLIZZARD_STORE", "GAME_MENU_SHOW_REWARDS",
  "ADDONS", "GAMEMENU_NEW_BUTTON", "HUD_EDIT_MODE_MENU", "RATINGS_MENU", "GAMEMENU_SUPPORT", "MACROS",
  "LOG_OUT", "EXIT_GAME", "RETURN_TO_GAME",
}

-- InitButtons rebuilds the buttons from a pool on every show, so the hook translates after each rebuild.
ns.onAddOnLoaded("Blizzard_GameMenu", function()
  local map = ns.lookup(KEYS)
  ns.translate(GameMenuFrame.Header.Text, map)
  hooksecurefunc(GameMenuFrame, "InitButtons", function(frame)
    for button in frame.buttonPool:EnumerateActive() do
      ns.translate(button, map)
    end
  end)
end)
