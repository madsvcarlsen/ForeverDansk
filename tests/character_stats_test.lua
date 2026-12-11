local client = dofile("tests/client.lua")
local region = client.region

STAT_FORMAT = "%s:"
SPELL_STAT3_NAME = "Stamina"
HIGHLIGHT_FONT_COLOR_CODE, DODGE_CHANCE = "|cffffffff", "Dodge Chance"
CR_DODGE_BASE_STAT_TOOLTIP = "Increases chance to |cFFFFFFFFDodge|r by %.2f%%\n\nIncreased by |cFFFFFFFFAgility|r and |cFFFFFFFFDefense|r\n\n|cFFBCBCBCDodging nullifies the attack|r\n\n|cFFBCBCBCFor Players, only Melee attacks from the front may be Dodged\n\nFor Creatures, Melee attacks may be Dodged from any direction|r"
RESISTANCE_TOOLTIP_SUBTEXT = "Improves resistance to %s-based attacks, spells, and abilities\n\nAverage resistance versus a level %d enemy: |cffffffff%s%%|r"
RESISTANCE_TYPE2 = "fire"
DEFAULT_STAMINA_TOOLTIP = "Increases |cFFFFFFFFHealth|r by %s"
STAT_CATEGORY_DEFENSE, DEFENSE, SPELL_STAT1_NAME, DAMAGE_SCHOOL3 = "Defense", "Defense", "Strength", "Fire"
PAPERDOLLFRAME_TOOLTIP_FORMAT, STAT_SPELL_PENETRATION = "%s", "Spell Piercing"
INVTYPE_WEAPONMAINHAND, STAT_DPS_SHORT = "Main Hand", "DPS"
STAT_MANA_TOOLTIP = "Resource used to cast |cFFFFFFFFSpells|r and |cFFFFFFFFAbilities|r\n\nMaximum increased by |cFFFFFFFFIntellect|r\nRegeneration increased by |cFFFFFFFFSpirit|r\n\n|cFFBCBCBCReplenishes automatically after not spending Mana for 5 sec\n\nEvery 1 Intellect adds 15 Mana|r"

local function scrollBox()
  local box = { callbacks = {} }
  return { ScrollBox = box }, function(frame) for _, cb in ipairs(box.callbacks) do cb("owner", frame, {}) end end
end
ScrollUtil = { AddInitializedFrameCallback = function(box, cb) table.insert(box.callbacks, cb) end }
local initPlayer
CharacterStatsPaneScrollBox, initPlayer = scrollBox()
CharacterStatsPanePetScrollBox = scrollBox()
function PaperDollFrame_SetLabelAndText(statFrame, label)
  statFrame.Label:SetText(STAT_FORMAT:format(label))
end

client.load("Windows/CharacterStats.lua")
client.loadAddOn("Blizzard_UIPanels_Game")

local header = { Title = region(STAT_CATEGORY_DEFENSE) }
initPlayer(header)
assert(header.Title.text == "Forsvar")

local row = { Label = region(""), Value = region("") }
PaperDollFrame_SetLabelAndText(row, DEFENSE)
assert(row.Label.text == "Forsvar:", row.Label.text)
PaperDollFrame_SetLabelAndText(row, SPELL_STAT1_NAME)
assert(row.Label.text == "Styrke:")
PaperDollFrame_SetLabelAndText(row, PAPERDOLLFRAME_TOOLTIP_FORMAT:format(STAT_SPELL_PENETRATION))
assert(row.Label.text == "Magigennemboring:", row.Label.text)

local resistance = { Label = region(STAT_FORMAT:format(DAMAGE_SCHOOL3)) }
initPlayer(resistance)
assert(resistance.Label.text == "Ild:")

local unknown = { Label = region("Weapon Skill:") }
initPlayer(unknown)
assert(unknown.Label.text == "Weapon Skill:", "unknown labels stay English")
-- Tooltips on a stat row
local dodge = { Label = region("Dodge:") }
initPlayer(dodge)

local function hover(owner, ...)
  local lines = {}
  GameTooltip:SetOwner(owner)
  GameTooltipTextLeft1:SetText((...))
  local count = select("#", ...)
  GameTooltip.NumLines = function() return count end
  for i = 1, select("#", ...) do
    _G["GameTooltipTextLeft" .. i] = _G["GameTooltipTextLeft" .. i] or region(nil)
    _G["GameTooltipTextLeft" .. i]:SetText((select(i, ...)))
    lines[i] = _G["GameTooltipTextLeft" .. i]
  end
  GameTooltip:Show()
  return lines
end

local lines = hover(dodge, "|cffffffffDodge Chance 5.0%|r", CR_DODGE_BASE_STAT_TOOLTIP:format(5.04))
assert(lines[1].text == "|cffffffffUndvigelseschance 5,0%|r", lines[1].text)
assert(lines[2].text:find("Øger chancen for at |cFFFFFFFFundvige|r med 5,04%\n", 1, true) == 1, lines[2].text)

lines = hover(dodge, "|cffffffffFire 15|r", RESISTANCE_TOOLTIP_SUBTEXT:format(RESISTANCE_TYPE2, 18, "12"))
assert(lines[1].text == "|cffffffffIld 15|r", lines[1].text)
assert(lines[2].text == "Forbedrer modstanden mod ild-baserede angreb, trolddomme og evner\n\nGennemsnitlig modstand mod en fjende på niveau 18: |cffffffff12%|r", lines[2].text)

lines = hover(dodge, "|cffffffffStamina 1,234|r", DEFAULT_STAMINA_TOOLTIP:format("1,234"))
assert(lines[1].text == "|cffffffffUdholdenhed 1.234|r", lines[1].text)
assert(lines[2].text == "Øger |cFFFFFFFFliv|r med 1.234", lines[2].text)

lines = hover({}, "|cffffffffStamina 1,234|r")
assert(lines[1].text == "|cffffffffStamina 1,234|r", "other tooltips are untouched")
lines = hover(dodge, "Main Hand", "Daggers:")
assert(lines[1].text == "Primær Hånd", lines[1].text)
assert(lines[2].text == "Dolke:", lines[2].text)
lines = hover(dodge, "DPS:", STAT_MANA_TOOLTIP)
assert(lines[1].text == "DPS:" or lines[1].text:find(":$"), lines[1].text)
assert(not lines[2].text:find("Resource used"), lines[2].text)
print("ok character stats")
