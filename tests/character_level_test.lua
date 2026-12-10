local client = dofile("tests/client.lua")

PLAYER_LEVEL, PLAYER_LEVEL_NO_SPEC = "Level %s |c%s%s %s|r", "Level %s |c%s%s|r"
CharacterLevelText = client.region("")
local spec
function PaperDollFrame_SetLevel()
  if spec then
    CharacterLevelText:SetText(PLAYER_LEVEL:format("18", "ff3fc7eb", spec, "Mage"))
  else
    CharacterLevelText:SetText(PLAYER_LEVEL_NO_SPEC:format("18", "ff3fc7eb", "Mage"))
  end
end
function UnitClass() return "Mage", "MAGE" end

client.load("Windows/CharacterLevel.lua")
client.loadAddOn("Blizzard_UIPanels_Game")

PaperDollFrame_SetLevel()
assert(CharacterLevelText.text == "Niveau 18 |cff3fc7ebMagiker|r", CharacterLevelText.text)

spec = "Beast Mastery"
PaperDollFrame_SetLevel()
assert(CharacterLevelText.text == "Niveau 18 |cff3fc7ebBeast Mastery Magiker|r", CharacterLevelText.text)

print("ok character level")
