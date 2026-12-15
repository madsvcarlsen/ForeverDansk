local _, ns = ...

-- Quest window and quest log: title, description, objectives, progress and reward text.
-- The client fills in the tokens before it shows the text, so texts with tokens are looked up in a second table that is
-- built once per character, with the player's name, class, race and gender filled in on both sides.

local filled

local function fill(text, name, class, race, male)
  text = text:gsub("%$g%s*([^:;]-)%s*:%s*([^;]-)%s*;", male and "%1" or "%2")
  return (text:gsub("%$(%a)", function(token)
    if token == "n" then return name end
    if token == "c" then return class end
    if token == "r" then return race end
    if token == "b" then return "\n" end
  end))
end

-- Fills the tokens of every text in `source` into `target`, English and Danish, for this character.
function ns.fillTokens(source, target)
  local name = UnitName("player") or ""
  local classEn, classFile = UnitClass("player")
  local raceEn = UnitRace("player") or ""
  local male = UnitSex("player") ~= 3
  local classDa = ns.CLASSES and ns.CLASSES[classFile or ""] or classEn or ""
  local raceDa = ns.UNIT_WORDS and ns.UNIT_WORDS[raceEn] or raceEn
  classEn = classEn or ""
  for en, da in pairs(source) do
    if en:find("$", 1, true) then
      target[fill(en, name, classEn, raceEn, male)] = fill(da, name, classDa, raceDa, male)
      -- $c and $r appear both as a word in a sentence ("Greetings, warrior.") and capitalised.
      if en:find("%$[cr]") then
        target[fill(en, name, classEn:lower(), raceEn:lower(), male)] = fill(da, name, classDa:lower(), raceDa:lower(), male)
      end
    end
  end
  return target
end

-- The filled table takes a tenth of a second to build, so it is built behind the loading screen.
if CreateFrame then
  local login = CreateFrame("Frame")
  login:RegisterEvent("PLAYER_LOGIN")
  login:SetScript("OnEvent", function() filled = filled or ns.fillTokens(ns.QUEST_TEXT, {}) end)
end

function ns.questText(text)
  local da = ns.QUEST_TEXT[text]
  if da then return da end
  filled = filled or ns.fillTokens(ns.QUEST_TEXT, {})
  return filled[text]
end

local function translate(region)
  if ns.showEnglish() then return end
  local text = region:GetText()
  if not text or (issecretvalue and issecretvalue(text)) then return end
  local da = ns.questText(text) or ns.questText(text:gsub("%s+$", ""))
  if da then region:SetText(da) end
end

ns.onAddOnLoaded("Blizzard_UIPanels_Game", function()
  for _, name in ipairs({ "QuestInfoTitleHeader", "QuestInfoDescriptionText", "QuestInfoObjectivesText", "QuestInfoRewardText",
    "QuestProgressTitleText", "QuestProgressText", "GreetingText" }) do
    local region = _G[name]
    if region and region.SetText then hooksecurefunc(region, "SetText", translate) end
  end
end)

-- Objective lines: "0/10 Kobold Vermin slain", "0/1 SI:7 Insignia (Rutger)", "Kobold Vermin slain: 3/10" or an event text.
local function name(text)
  local da = ns.ITEM_NAMES[text] or ns.NPC_NAMES[text] or (ns.OBJECT_NAMES and ns.OBJECT_NAMES[text]) or ns.questText(text)
  if da then return da end
  -- The quest data has some objectives as a sentence with a full stop ("Win 10 duels.").
  da = ns.QUEST_TEXT[text .. "."]
  return da and (da:gsub("%.$", ""))
end

function ns.objectiveText(text)
  if ns.off and ns.off.quests then return end
  local da = name(text)
  if da then return da end
  local found = text:match("^(.-) [Ff]ound$")
  da = found and name(found)
  if da then return da .. " fundet" end
  local count, rest = text:match("^(%d+/%d+) (.+)$")
  if not count then
    rest, count = text:match("^(.-): (%d+/%d+)$")
    if rest then
      local slainName = rest:match("^(.-) slain$")
      local d = slainName and name(slainName)
      if d then return d .. " dræbt: " .. count end
      d = name(rest)
      return d and (d .. ": " .. count)
    end
    return
  end
  local slainName = rest:match("^(.-) slain$")
  local d = slainName and name(slainName)
  if d then return count .. " " .. d .. " dræbt" end
  local foundName = rest:match("^(.-) [Ff]ound$")
  d = foundName and name(foundName)
  if d then return count .. " " .. d .. " fundet" end
  d = name(rest)
  return d and (count .. " " .. d)
end

local function objective(region)
  if not region or ns.showEnglish() then return end
  local text = region:GetText()
  if not text or (issecretvalue and issecretvalue(text)) then return end
  local da = ns.objectiveText(text)
  if da then region:SetText(da) end
end

-- Quest titles and objectives in a tooltip, from line 1 on.
local function tooltipLines()
  if ns.showEnglish() then return end
  for i = 1, GameTooltip:NumLines() do
    local line = _G["GameTooltipTextLeft" .. i]
    local text = line and line:GetText()
    if text and not (issecretvalue and issecretvalue(text)) then
      local plain = text:gsub("^%s*%-%s*", "")
      local da = ns.questText(text) or ns.objectiveText(plain)
      if da then line:SetText(plain ~= text and text:sub(1, #text - #plain) .. da or da) end
    end
  end
  GameTooltip:Show()
end

ns.onAddOnLoaded("Blizzard_UIPanels_Game", function()
  if QuestInfo_ShowObjectives then
    hooksecurefunc("QuestInfo_ShowObjectives", function()
      for _, line in pairs(QuestInfoObjectivesFrame and QuestInfoObjectivesFrame.Objectives or {}) do objective(line) end
    end)
  end
  if QuestMapLogTitleButton_OnEnter then hooksecurefunc("QuestMapLogTitleButton_OnEnter", tooltipLines) end
end)

-- A quest title or objective in a list, also with Questie's level prefix and tag: "[58] Healthy Dragon Scale (Dungeon)".
local ready
local listText
listText = function(text)
  local color, inner, close = text:match("^(|c%x%x%x%x%x%x%x%x)(.-)(|r)$")
  if color then
    local da = listText(inner)
    return da and (color .. da .. close)
  end
  ready = ready or ns.lookup({ "QUEST_WATCH_QUEST_READY" })
  local da = ready[text] or ns.questText(text) or ns.objectiveText(text)
  if da then return da end
  local prefix, core, tag = text:match("^(%[%d+%+?%] )(.-)( %([^()]+%))$")
  if not prefix then prefix, core = text:match("^(%[%d+%+?%] )(.+)$") tag = "" end
  if not prefix then core, tag = text:match("^(.-)( %([^()]+%))$") prefix = "" end
  da = core and ns.questText(core)
  return da and (prefix .. da .. tag)
end
ns.questListText = listText

-- The tracker lays out on every quest update, so each text's result is remembered (misses too), with a size bound.
local cachedList = ns.cachedLine(function(region)
  local da = listText(region:GetText())
  if da then region:SetText(da) end
end)
local function list(region)
  if region and not ns.showEnglish() then cachedList(region) end
end

-- The quest log list on the map: titles and objectives.
ns.onAddOnLoaded("Blizzard_UIPanels_Game", function()
  if not QuestLogQuests_Update then return end
  hooksecurefunc("QuestLogQuests_Update", function()
    local scroll = QuestScrollFrame
    if not scroll then return end
    for _, pool in ipairs({ scroll.titleFramePool, scroll.objectiveFramePool }) do
      if pool then for frame in pool:EnumerateActive() do list(frame.Text) end end
    end
  end)
end)

-- The objective tracker: after each module lays out, its block headers and lines are translated.
local function trackerModule(module)
  if not module or not module.EndLayout then return end
  hooksecurefunc(module, "EndLayout", function(self)
    for _, blocks in pairs(self.usedBlocks or {}) do
      for _, block in pairs(blocks) do
        list(block.HeaderText)
        for _, line in pairs(block.usedLines or {}) do list(line.Text) end
      end
    end
  end)
end

ns.onAddOnLoaded("Blizzard_ObjectiveTracker", function()
  for _, name in ipairs({ "QuestObjectiveTracker", "CampaignQuestObjectiveTracker", "BonusObjectiveTracker", "WorldQuestObjectiveTracker" }) do
    trackerModule(_G[name])
  end
end)
