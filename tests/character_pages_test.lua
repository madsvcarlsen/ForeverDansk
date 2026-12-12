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

FACTION_STANDING_LABEL6, FACTION_OTHER, AT_WAR = "Honored", "Other", "At War"
SKILL_DETAIL_SELECT_PROMPT, CURRENCY_DETAIL_TOTAL_CAP_LABEL = "Select a skill to view its details.", "Maximum"
WEAPON_SKILL_DETAIL_SAME_LEVEL_RANGED = "Chance to |cFFFFFFFFHit|r: %s\n\nChance to |cFFFFFFFFCritically Hit|r: %s"

local inits = {}
ScrollUtil = { AddInitializedFrameCallback = function(box, fn) inits[box] = fn end }
local function pane()
  local p = { Title = client.region(""), Subtitle = client.region(""), EmptyText = client.region(""),
    Description = client.region(""), Content = { Layout = function(self) self.laidOut = true end }, rows = {} }
  p.rowPools = { EnumerateActive = function() return next, p.rows end }
  function p:SetPaneTitle(t, s) self.Title:SetText(t) self.Subtitle:SetText(s or "") end
  function p:SetDescription(d) self.Description:SetText(d) end
  function p:SetEmpty(t) self.EmptyText:SetText(t) end
  function p:LayoutRows() end
  return p
end
local function box() return { Label = client.region("At War") } end
SkillsFrame = { ScrollBox = {}, SkillDetailFrame = pane() }
ReputationFrame = { ScrollBox = {}, ReputationDetailFrame = pane() }
local rep = ReputationFrame.ReputationDetailFrame
rep.AtWarCheckbox, rep.MakeInactiveCheckbox, rep.WatchFactionCheckbox = box(), box(), box()
rep.StandingBar = { Text = client.region("Honored"), reputationStandingText = "Honored" }

client.load("Windows/CharacterPages.lua")
client.loadAddOn("Blizzard_UIPanels_Game")

local skill = { Content = { Name = client.region("Alchemy") } }
inits[SkillsFrame.ScrollBox](nil, skill)
assert(skill.Content.Name.text == "Alkemi", skill.Content.Name.text)
local header = { Name = client.region("Weapon Skills") }
inits[SkillsFrame.ScrollBox](nil, header)
assert(header.Name.text == "Våbenfærdigheder", header.Name.text)

local sp = SkillsFrame.SkillDetailFrame
sp:SetPaneTitle("Alchemy")
assert(sp.Title.text == "Alkemi", sp.Title.text)
sp:SetEmpty(SKILL_DETAIL_SELECT_PROMPT)
assert(sp.EmptyText.text == "Vælg en evne for at se detaljer om den.", sp.EmptyText.text)
local wrapped = { Label = client.region("Chance to |cFFFFFFFFHit|r: +1.20%\n\nChance to |cFFFFFFFFCritically Hit|r: -0.40%"), SetHeight = function() end }
wrapped.Label.GetStringHeight = function() return 30 end
sp.rows = { [wrapped] = true }
sp:LayoutRows()
assert(wrapped.Label.text == "Chance for at |cFFFFFFFFRamme|r: +1,20%\n\nChance for |cFFFFFFFFKritisk Slag|r: -0,40%", wrapped.Label.text)
assert(sp.Content.laidOut, "wrapped rows are laid out again")

local faction = { Name = client.region("Other") }
inits[ReputationFrame.ScrollBox](nil, faction)
assert(faction.Name.text == "Øvrige", faction.Name.text)
local bar = { Text = client.region("Honored"), reputationStandingText = "Honored", barProgressText = "4,401 / 12,000" }
local entry = { Content = { Name = client.region("Argent Dawn"), ReputationBar = bar } }
inits[ReputationFrame.ScrollBox](nil, entry)
assert(entry.Content.Name.text == "Sølvdaggryet", entry.Content.Name.text)
local city = { Content = { Name = client.region("Everlook"), ReputationBar = { Text = client.region("Neutral") } } }
inits[ReputationFrame.ScrollBox](nil, city)
assert(city.Content.Name.text == "Evigvagt", city.Content.Name.text)
assert(bar.Text.text == "Æret" and bar.reputationStandingText == "Æret", bar.Text.text)
assert(bar.barProgressText == "4.401 / 12.000", bar.barProgressText)
rep:SetPaneTitle("Darnassus", "Honored")
assert(rep.Subtitle.text == "Æret" and rep.StandingBar.Text.text == "Æret", rep.Subtitle.text)
assert(rep.AtWarCheckbox.Label.text == "I Krig", rep.AtWarCheckbox.Label.text)
rep:SetDescription("This guild of thieves and assassins welcomes only those of extraordinary prowess into its fold.  Sworn rivals of the Syndicate.")
assert(rep.Description.text:find("Syndikatets svorne rivaler%.$"), rep.Description.text)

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
TokenFrame = { ScrollBox = {}, DetailFrame = pane() }
TokenFrame.DetailFrame.InactiveCheckbox, TokenFrame.DetailFrame.BackpackCheckbox = box(), box()
client.loadAddOn("Blizzard_TokenUI")
local token = { Content = { Name = client.region("Honor Points"), Count = client.region("1,307") } }
inits[TokenFrame.ScrollBox](nil, token)
assert(token.Content.Name.text == "Honor Points", "currency names stay English for clicks")
assert(token.Content.Count.text == "1.307", token.Content.Count.text)
local cat = { Name = client.region("Player vs. Player") }
inits[TokenFrame.ScrollBox](nil, cat)
assert(cat.Name.text ~= "Player vs. Player", cat.Name.text)

StatisticsFrame = { ScrollBox = {} }
client.loadAddOn("Blizzard_Statistics")
local stat = { Content = { Name = client.region("Times camped"), Value = client.region("1,154") } }
inits[StatisticsFrame.ScrollBox](nil, stat)
assert(stat.Content.Name.text == "Antal gange slået lejr" and stat.Content.Value.text == "1.154", stat.Content.Name.text)
print("ok character pages")
