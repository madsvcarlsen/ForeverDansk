local client = dofile("tests/client.lua")
local region = client.region

TALENT_BUTTON_TOOLTIP_RANK_FORMAT, TALENT_BUTTON_TOOLTIP_PURCHASE_INSTRUCTIONS = "Rank %s/%s", "Click to learn"
GENERIC_TRAIT_FRAME_EDGE_REQUIREMENTS_BUTTON_TOOLTIP = "Requires all preceding talents"
UNSPENT_POINTS, TALENT_FRAME_APPLY_BUTTON_TEXT, DUAL_SPEC_PRIMARY, TALENTS = "Unspent Talents", "Apply Changes", "Primary", "Talents"
TALENT_FRAME_DISCARD_CHANGES_BUTTON_TOOLTIP = "Undo Pending Changes"

local created
EventRegistry = { RegisterCallback = function(_, event, fn, owner) if event == "TalentDisplay.TooltipCreated" then created = function(...) fn(owner, ...) end end end }
Enum = { TooltipDataType = { Spell = 1, UnitAura = 7 } }

local tab = CreateFrame("Button")
tab.Text = region("Primary |A:Talents-Checkmark-c60:20:15|a")
function tab:UpdateTabText() end
local header = { Name = region("Arcane") }
local undo = CreateFrame("Button")
local frame = {
  ClassCurrencyDisplay = { UnspentLabel = region("Unspent Talents") }, ApplyButton = region("Apply Changes"),
  UndoButton = undo, TabSystem = { tabs = { tab } }, treeHeaders = { header },
}
function frame:RefreshTreeHeaders() end
local title = region("Talents")
PlayerSpellsFrame = { TalentsFrame = frame, GetTitleText = function() return title end }
function PlayerSpellsFrame:UpdateFrameTitle() end

client.load("Windows/SpellTooltip.lua", "Windows/TalentFrame.lua")
client.loadAddOn("Blizzard_PlayerSpells")

assert(frame.ClassCurrencyDisplay.UnspentLabel.text == "Ubrugte Talentpoint")
assert(frame.ApplyButton.text == "Gem Ændringer")
assert(tab.Text.text == "Primær |A:Talents-Checkmark-c60:20:15|a", tab.Text.text)
frame:RefreshTreeHeaders()
assert(header.Name.text == "Arkan", header.Name.text)
PlayerSpellsFrame:UpdateFrameTitle()
assert(title.text == "Talenter", title.text)

local lines = { region("Fireball"), region("Rank 1/5"), region("Spend 5 more |4point:points; in Arcane |4Talent:Talents;"), region("Click to learn"), region("Requires all preceding talents") }
for i, line in ipairs(lines) do _G["TalentTipTextLeft" .. i] = line end
local tip = { GetName = function() return "TalentTip" end, NumLines = function() return #lines end, Show = function() end }
created(nil, tip)
assert(lines[1].text == "Ildkugle", lines[1].text)
assert(lines[2].text == "Rang 1/5", lines[2].text)
assert(lines[3].text == "Brug 5 point mere på talenter i Arkan", lines[3].text)
assert(lines[4].text == "Klik for at lære", lines[4].text)
assert(lines[5].text == "Kræver alle foregående talenter", lines[5].text)

GameTooltip:SetOwner(undo)
GameTooltipTextLeft1:SetText("Undo Pending Changes")
GameTooltip:Show()
assert(GameTooltipTextLeft1:GetText() == "Fortryd Ventende Ændringer", GameTooltipTextLeft1:GetText())
print("ok talent frame")
