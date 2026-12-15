local _, ns = ...

local KEYS = {
  "TOOLTIP_UNIT_LEVEL", "TOOLTIP_UNIT_LEVEL_TYPE", "TOOLTIP_UNIT_LEVEL_RACE", "TOOLTIP_UNIT_LEVEL_RACE_TYPE",
  "UNIT_LEVEL_TEMPLATE", "UNIT_TYPE_LEVEL_TEMPLATE", "UNIT_PLUS_LEVEL_TEMPLATE", "UNIT_TYPE_PLUS_LEVEL_TEMPLATE",
  "UNIT_LETHAL_LEVEL_TEMPLATE", "UNIT_TYPE_LETHAL_LEVEL_TEMPLATE", "UNIT_LEVEL_DEAD_TEMPLATE",
  "UNIT_LETHAL_LEVEL_DEAD_TEMPLATE", "CORPSE_TOOLTIP", "CORPSE", "DEAD", "ELITE", "PLAYER", "PVP_ENABLED",
  "UNITNAME_TITLE_PET", "UNITNAME_TITLE_MINION", "UNITNAME_TITLE_GUARDIAN", "UNITNAME_TITLE_CREATION",
  "UNITNAME_TITLE_COMPANION", "UNIT_SKINNABLE_LEATHER", "UNIT_SKINNABLE_HERB", "UNIT_SKINNABLE_ROCK",
  "FACTION_ALLIANCE", "FACTION_HORDE", "UNITNAME_TITLE_CHARM",
}

-- Race, class and creature type are client data, swapped word by word, also inside colour codes. Names of several words ("Night Elf") are swapped first, longest first.
local phrases, danish = {}, {}
for en, da in pairs(ns.UNIT_WORDS) do
  if en:find(" ") then phrases[#phrases + 1] = en end
  for word in da:gmatch("%S+") do danish[word] = true end
end
table.sort(phrases, function(a, b) return #a > #b end)

local ranks = {}
for en in pairs(ns.NPC_RANKS) do ranks[#ranks + 1] = en end
table.sort(ranks, function(a, b) return #a > #b end)

-- With `whole`, every word must be known, so a guild or name line is never changed.
local function swapWords(text, whole)
  local codes = {}
  local plain = text:gsub("|c%x%x%x%x%x%x%x%x", function(code)
    codes[#codes + 1] = code
    return "\1" .. #codes .. "\1"
  end)
  local known, unknown = 0, false
  local swapped = plain
  for _, en in ipairs(phrases) do
    local from = 1
    while true do
      local i, j = swapped:find(en, from, true)
      if not i then break end
      local da = ns.UNIT_WORDS[en]
      swapped = swapped:sub(1, i - 1) .. da .. swapped:sub(j + 1)
      known, from = known + 1, i + #da
    end
  end
  swapped = swapped:gsub("%a+", function(word)
    if ns.UNIT_WORDS[word] then
      known = known + 1
      return ns.UNIT_WORDS[word]
    elseif word ~= "r" and not danish[word] then
      unknown = true
    end
  end)
  if known == 0 or (whole and unknown) then return end
  return (swapped:gsub("\1(%d+)\1", function(i) return codes[tonumber(i)] end))
end

local function unitWords(value)
  return swapWords(value)
end

local translate = ns.translator(KEYS, unitWords)
-- Line 1 is the unit's name, except on a corpse ("Corpse of X").
local translateTitle = ns.translator({ "CORPSE_TOOLTIP" })

-- An NPC's name: a rank word in front ("Courier Hammerfall") or a role word after a place ("Ironforge Guard").
local function findNpcName(unitName)
  if ns.NPC_NAMES[unitName] then return ns.NPC_NAMES[unitName] end
  local place, role = unitName:match("^(.+) (%a+)$")
  if role and ns.NPC_ROLES[role] then
    -- The place and the role, written as a name: Jernsmedje Vagt, Teramor Udsending.
    return (ns.PLACE_NAMES[place] or ns.FACTION_NAMES[place] or place) .. " " .. ns.NPC_ROLES[role]
  end
  for _, en in ipairs(ranks) do
    if unitName:sub(1, #en + 1) == en .. " " then return ns.NPC_RANKS[en] .. unitName:sub(#en + 1) end
  end
end

-- Nameplates and unit frames ask for the same names again and again, so each result is kept, misses too; names vary, so the cache is bounded.
local names, nameCount = {}, 0
function ns.npcName(unitName)
  if unitName == nil then return end
  local da = names[unitName]
  if da == nil then
    da = findNpcName(unitName) or false
    if nameCount >= 500 then names, nameCount = {}, 0 end
    names[unitName], nameCount = da, nameCount + 1
  end
  return da or nil
end

local function npcName(region)
  local da = ns.npcName(region:GetText())
  if da then region:SetText(da) end
end

-- A line below the name: an NPC's title ("Fruit Vendor", with or without angle brackets), its faction, or level, race and class.
local function npcLine(region)
  local text = region:GetText()
  local open, title, close = text:match("^(<?)(.-)(>?)$")
  if ns.NPC_TITLES[title] then region:SetText(open .. ns.NPC_TITLES[title] .. close) return end
  local faction = ns.FACTION_NAMES[text] or ns.PLACE_NAMES[text] or ns.PAGE_TEXT[text]
  if faction then region:SetText(faction) return end
  translate(region)
  local da = swapWords(region:GetText(), true)
  if da then region:SetText(da) end
end

-- A player's lines: the guild stays, level, race and class are swapped.
local function playerLine(region)
  translate(region)
  local da = swapWords(region:GetText(), true)
  if da then region:SetText(da) end
end

-- Unit tooltips are refreshed while hovered, so each line's result is remembered by its English text.
local cachedTitle = ns.cachedLine(translateTitle)
local cachedNpcName = ns.cachedLine(npcName)
local cachedNpcLine = ns.cachedLine(npcLine)
local cachedPlayerLine = ns.cachedLine(playerLine)
local playerMarker = "(" .. (PLAYER or "Player") .. ")"

if Enum and Enum.TooltipDataType then
  ns.tooltipPostCall(Enum.TooltipDataType.Unit, function(tooltip, data)
    local name = tooltip:GetName()
    if not name or ns.showEnglish() then return end
    local left = ns.tooltipLines(name)
    local count = tooltip:NumLines()
    local guid = data and data.guid
    local npc
    if guid and not (issecretvalue and issecretvalue(guid)) then
      npc = not C_PlayerInfo.GUIDIsPlayer(guid)
    else
      -- Without a readable GUID, a player is recognised by the "(Player)" on the level line.
      npc = true
      for i = 2, count do
        local text = left[i] and left[i]:GetText()
        if text and not (issecretvalue and issecretvalue(text)) and text:find(playerMarker, 1, true) then npc = false break end
      end
    end
    if left[1] and not cachedTitle(left[1]) and npc then cachedNpcName(left[1]) end
    local line = npc and cachedNpcLine or cachedPlayerLine
    for i = 2, count do
      if left[i] then line(left[i]) end
    end
  end)
end

-- The target, focus and party frames and the nameplates show the same NPC names. Blizzard writes the name in UnitFrame_Update and CompactUnitFrame_UpdateName; it is changed after that.
-- Each frame's English name is kept, so the Alt key can switch it back and forth.
if hooksecurefunc and UnitFrame_Update then
  local english = setmetatable({}, { __mode = "k" })
  local function frameName(frame)
    english[frame] = nil
    if frame:IsForbidden() or ns.paused() then return end
    local unit, region = frame.unit, frame.name
    if not (unit and region) or region:IsForbidden() then return end
    local isPlayer = UnitIsPlayer(unit)
    if isPlayer == nil or (issecretvalue and issecretvalue(isPlayer)) or isPlayer then return end
    -- A FontString once given a secret name in an instance keeps returning secrets from GetText; the unit's name is readable again outside.
    local text = region:GetText()
    if issecretvalue and issecretvalue(text) then text = UnitName and UnitName(unit) end
    if not text or (issecretvalue and issecretvalue(text)) then return end
    local da = ns.npcName(text)
    if not da then return end
    english[frame] = text
    if not ns.showEnglish() then region:SetText(da) end
  end
  hooksecurefunc("UnitFrame_Update", frameName)
  if CompactUnitFrame_UpdateName then hooksecurefunc("CompactUnitFrame_UpdateName", frameName) end
  local events = CreateFrame("Frame")
  events:RegisterEvent("MODIFIER_STATE_CHANGED")
  events:SetScript("OnEvent", function(_, _, key)
    if key ~= "LALT" and key ~= "RALT" then return end
    local showEnglish = ns.showEnglish()
    for frame, en in pairs(english) do
      if not frame:IsForbidden() then frame.name:SetText(showEnglish and en or ns.npcName(en)) end
    end
  end)
end

-- "Dead" and "Unconscious" on the target, focus and target-of-target frames are fixed texts from the XML.
local deadText = ns.translator({ "DEAD", "UNCONSCIOUS" })
ns.onAddOnLoaded("Blizzard_UnitFrame", function()
  for _, frame in ipairs({ TargetFrame, FocusFrame }) do
    local content = frame.TargetFrameContent
    local bars = content and content.TargetFrameContentMain.HealthBarsContainer
    local tot = frame.totFrame and frame.totFrame.HealthBar
    for _, parent in ipairs({ bars, tot }) do
      if parent then
        if parent.DeadText then deadText(parent.DeadText) end
        if parent.UnconsciousText then deadText(parent.UnconsciousText) end
      end
    end
  end
end)

-- Objects in the world (signposts, chests, herbs) send their name from the server; line 1 is looked up as an object, place or item name.
-- Later lines such as "Requires Mining" name the skill, spell or item that opens the object.
local function opener(value)
  local skill, rank = value:match("^(.-) (%(%d+%))$")
  local da = ns.SPELL_NAMES[skill or value] or ns.PAGE_TEXT[skill or value] or ns.ITEM_NAMES[skill or value]
  return da and (rank and da .. " " .. rank or da)
end
local requires = ns.translator({ "LOCKED_WITH_SPELL", "LOCKED_WITH_ITEM", "ITEM_REQ_SKILL" }, opener)

if Enum and Enum.TooltipDataType and Enum.TooltipDataType.Object then
  ns.tooltipPostCall(Enum.TooltipDataType.Object, function(tooltip)
    local name = tooltip:GetName()
    if not name or ns.showEnglish() then return end
    local left = ns.tooltipLines(name)
    local line = left[1]
    local text = line and line:GetText()
    if text and not (issecretvalue and issecretvalue(text)) and not (ns.off and ns.off.names) then
      local da = ns.OBJECT_NAMES[text] or ns.PLACE_NAMES[text] or ns.ITEM_NAMES[text]
      if da then line:SetText(da) end
    end
    for i = 2, tooltip.NumLines and tooltip:NumLines() or 1 do
      if left[i] then requires(left[i]) end
    end
  end)
end

-- Quest lines under an NPC or object: the game's own rows and those Questie adds after the post-calls, such as
-- "|T..|t[1] Dwarven Outfitters (Complete)" and "   |cFFxxxxxx3/8 Tough Wolf Meat  |cFF999999[80%]|r".
-- Icons, colours, the level tag and a leading dash stay; the text up to the next colour code or "|r" is translated.
local function questLine(region)
  local text = region:GetText()
  local i = #text:match("^[ %-]*") + 1
  while true do
    local skip = text:match("^|T.-|t", i) or text:match("^|c%x%x%x%x%x%x%x%x", i) or text:match("^%[%d+[^%]]*%] ", i)
    if not skip then break end
    i = i + #skip
  end
  local stop = text:find("|", i, true) or #text + 1
  local core = text:sub(i, stop - 1):gsub("%s+$", "")
  local id = core:match(" %(%d+%)$")
  if id then core = core:sub(1, -#id - 1) end
  local da = core ~= "" and ns.objectiveText and ns.objectiveText(core)
  if da then region:SetText(text:sub(1, i - 1) .. da .. text:sub(i + #core)) end
end

local function secret(v) return (issecretvalue and issecretvalue(v)) or (issecrettable and type(v) == "table" and issecrettable(v)) end

if GameTooltip and GameTooltip.GetTooltipData and Enum and Enum.TooltipDataType then
  local UNIT, OBJECT = Enum.TooltipDataType.Unit, Enum.TooltipDataType.Object
  local cachedQuestLine = ns.cachedLine(questLine)
  local refitting = false
  hooksecurefunc(GameTooltip, "Show", function(tip)
    if refitting or ns.showEnglish() then return end
    -- Inside instances the tooltip data is secret and is left alone.
    local data = tip:GetTooltipData()
    if data == nil or secret(data) then return end
    local kind = data.type
    if kind == nil or secret(kind) or (kind ~= UNIT and kind ~= OBJECT) then return end
    local left = ns.tooltipLines("GameTooltip")
    local changed = false
    for i = 2, tip:NumLines() do
      if left[i] and cachedQuestLine(left[i]) then changed = true end
    end
    if not changed then return end
    refitting = true
    tip:Show() -- resizes the tooltip to the Danish text
    refitting = false
  end)
end
