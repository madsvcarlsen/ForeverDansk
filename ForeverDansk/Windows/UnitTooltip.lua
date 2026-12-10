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

if TooltipDataProcessor and Enum.TooltipDataType then
  TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Unit, function(tooltip, data)
    local name = tooltip:GetName()
    if not name or ns.showEnglish() then return end
    -- An NPC's title ("<Banker>") is on line 2, where a player's guild would be.
    local guid = data and data.guid
    if guid and not (issecretvalue and issecretvalue(guid)) and not C_PlayerInfo.GUIDIsPlayer(guid) then
      local line = _G[name .. "TextLeft2"]
      local text = line and line:GetText()
      local title = text and not (issecretvalue and issecretvalue(text)) and text:match("^<(.+)>$")
      if title and ns.NPC_TITLES[title] then line:SetText("<" .. ns.NPC_TITLES[title] .. ">") end
    end
    for i = 1, tooltip:NumLines() do
      local line = _G[name .. "TextLeft" .. i]
      if line then
        (i == 1 and translateTitle or translate)(line)
        local text = line:GetText()
        if i > 1 and text and not (issecretvalue and issecretvalue(text)) then
          local da = swapWords(text, true)
          if da then line:SetText(da) end
        end
      end
    end
  end)
end
