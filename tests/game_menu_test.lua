local client = dofile("tests/client.lua")
local region, secret = client.region, client.secret

MAINMENU_BUTTON, GAMEMENU_OPTIONS, ADDONS, LOG_OUT, EXIT_GAME, RETURN_TO_GAME =
  "Game Menu", "Options", "AddOns", "Log Out", "Exit Game", "Return to Game"
MACROS = "Macro list" -- changed by a patch: must stay English

local buttons = {}
GameMenuFrame = {
  Header = { Text = region(MAINMENU_BUTTON) },
  buttonPool = { EnumerateActive = function() local i = 0 return function() i = i + 1 return buttons[i] end end },
  InitButtons = function()
    buttons = { region(GAMEMENU_OPTIONS), region(ADDONS), region(MACROS), region(secret), region(RETURN_TO_GAME) }
  end,
}

client.load("Windows/GameMenu.lua")
GameMenuFrame:InitButtons()
assert(buttons[1].text == "Options", "nothing runs before Blizzard_GameMenu loads")

client.loadAddOn("Blizzard_GameMenu")
assert(GameMenuFrame.Header.Text.text == "Spilmenu")

GameMenuFrame:InitButtons()
assert(buttons[1].text == "Indstillinger")
assert(buttons[2].text == "AddOns", "AddOns stays English")
assert(buttons[3].text == "Macro list", "stale English stays untranslated")
assert(buttons[4].text == secret, "secret text is not touched")
assert(buttons[5].text == "Tilbage til spillet")

GameMenuFrame:InitButtons()
assert(buttons[1].text == "Indstillinger", "translates again after each rebuild")
print("ok game menu")
