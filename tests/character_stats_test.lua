local client = dofile("tests/client.lua")
local region = client.region

STAT_FORMAT = "%s:"
STAT_CATEGORY_DEFENSE, DEFENSE, SPELL_STAT1_NAME, DAMAGE_SCHOOL3 = "Defense", "Defense", "Strength", "Fire"
PAPERDOLLFRAME_TOOLTIP_FORMAT, STAT_SPELL_PENETRATION = "%s", "Spell Piercing"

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
print("ok character stats")
