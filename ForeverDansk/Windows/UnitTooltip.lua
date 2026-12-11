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
local function npcName(region)
  local unitName = region:GetText()
  local place, role = unitName:match("^(.+) (%a+)$")
  if role and ns.NPC_ROLES[role] then
    -- One word with a Danish place name (Jernsmedjevagt), a hyphen after an English one (Theramore-udsending).
    local da = ns.PLACE_NAMES[place] or ns.FACTION_NAMES[place]
    local word = ns.NPC_ROLES[role]:lower()
    region:SetText(da and da ~= place and (da .. word) or (place .. "-" .. word))
    return
  end
  for _, en in ipairs(ranks) do
    if unitName:sub(1, #en + 1) == en .. " " then
      region:SetText(ns.NPC_RANKS[en] .. unitName:sub(#en + 1))
      return
    end
  end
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
