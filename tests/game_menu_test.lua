-- Loads the addon in TOC order against a stubbed client and checks the game menu. Run: luajit tests/game_menu_test.lua
local function region(text)
  return { text = text, GetText = function(self) return self.text end, SetText = function(self, t) self.text = t end }
end

local onEvent
function CreateFrame()
  return { RegisterEvent = function() end, SetScript = function(_, _, fn) onEvent = fn end }
end
local loaded = {}
C_AddOns = { IsAddOnLoaded = function(name) return loaded[name] == true end }
local secret = {}
function issecretvalue(v) return v == secret end
function hooksecurefunc(t, name, post)
  local orig = t[name]
  t[name] = function(...) orig(...); post(...) end
end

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

local ns = {}
for line in io.lines("ForeverDansk/ForeverDansk.toc") do
  if line:match("%.lua$") then assert(loadfile("ForeverDansk/" .. line))("ForeverDansk", ns) end
end

GameMenuFrame:InitButtons()
assert(buttons[1].text == "Options", "nothing runs before Blizzard_GameMenu loads")

loaded.Blizzard_GameMenu = true
onEvent(nil, "ADDON_LOADED", "Blizzard_GameMenu")
assert(GameMenuFrame.Header.Text.text == "Spilmenu")

GameMenuFrame:InitButtons()
assert(buttons[1].text == "Indstillinger")
assert(buttons[2].text == "AddOns", "AddOns stays English")
assert(buttons[3].text == "Macro list", "stale English stays untranslated")
assert(buttons[4].text == secret, "secret text is not touched")
assert(buttons[5].text == "Tilbage til spillet")

GameMenuFrame:InitButtons()
assert(buttons[1].text == "Indstillinger", "translates again after each rebuild")
print("ok")
