local client = dofile("tests/client.lua")

SKILLS, CHARACTER_FRAME_TAB_SKILLS = "Skills", "Skills"
characterFrameDisplayInfo = { Default = {}, SkillsFrame = { title = SKILLS } }
local title = client.region("")
CharacterFrame = {
  GetTitleText = function() return title end,
  ModeTabs = { Tabs = { {}, {} } },
  UpdateTitle = function(self)
    title:SetText(self.activeSubframe == "SkillsFrame" and SKILLS or self.playerName)
  end,
}

client.load("Windows/CharacterPages.lua")
client.loadAddOn("Blizzard_UIPanels_Game")

CharacterFrame.activeSubframe = "SkillsFrame"
CharacterFrame:UpdateTitle()
assert(title.text == "Evner")

CharacterFrame.activeSubframe, CharacterFrame.playerName = "PaperDollFrame", "Skills"
CharacterFrame:UpdateTitle()
assert(title.text == "Skills", "a player named Skills keeps the name")
local tab, other = CharacterFrame.ModeTabs.Tabs[2], {}
GameTooltip:SetOwner(tab)
GameTooltip:SetText(CHARACTER_FRAME_TAB_SKILLS)
GameTooltip:Show()
assert(GameTooltipTextLeft1.text == "Evner", "tab tooltip is translated")
assert(GameTooltip.shows == 2, "tooltip is shown again to fit the new text")

GameTooltip:SetOwner(other)
GameTooltip:SetText("Skills")
GameTooltip:Show()
assert(GameTooltipTextLeft1.text == "Skills", "other owners' tooltips are untouched")
print("ok character pages")
