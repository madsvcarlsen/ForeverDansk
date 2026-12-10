local client = dofile("tests/client.lua")

SKILLS = "Skills"
characterFrameDisplayInfo = { Default = {}, SkillsFrame = { title = SKILLS } }
local title = client.region("")
CharacterFrame = {
  GetTitleText = function() return title end,
  UpdateTitle = function(self)
    title:SetText(self.activeSubframe == "SkillsFrame" and SKILLS or self.playerName)
  end,
}

client.load("Windows/CharacterTitle.lua")
client.loadAddOn("Blizzard_UIPanels_Game")

CharacterFrame.activeSubframe = "SkillsFrame"
CharacterFrame:UpdateTitle()
assert(title.text == "Evner")

CharacterFrame.activeSubframe, CharacterFrame.playerName = "PaperDollFrame", "Skills"
CharacterFrame:UpdateTitle()
assert(title.text == "Skills", "a player named Skills keeps the name")
print("ok character title")
