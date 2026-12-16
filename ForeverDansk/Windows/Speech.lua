local _, ns = ...

-- What NPCs say: the line and the speaker's name in the chat window, the line in the chat bubble over the NPC, and the
-- greeting in the gossip window. With "/fdansk debug" on, lines without a translation are counted in
-- ForeverDanskDB.missingSpeech, so the lines players actually hear can be translated first.
local SPEECH = ns.SPEECH or {}
local MISSING_LIMIT = 1000
local EVENTS = {
  "CHAT_MSG_MONSTER_SAY", "CHAT_MSG_MONSTER_YELL", "CHAT_MSG_MONSTER_WHISPER", "CHAT_MSG_MONSTER_EMOTE",
  "CHAT_MSG_MONSTER_PARTY", "CHAT_MSG_RAID_BOSS_EMOTE", "CHAT_MSG_RAID_BOSS_WHISPER",
}

local function secret(v) return issecretvalue and issecretvalue(v) end

-- Lines with tokens are looked up in a table with this character's name, class, race and gender filled in.
local filled
if CreateFrame then
  local login = CreateFrame("Frame")
  login:RegisterEvent("PLAYER_LOGIN")
  login:SetScript("OnEvent", function() filled = filled or ns.fillTokens(SPEECH, {}) end)
end

function ns.speechText(text)
  local da = SPEECH[text]
  if da then return da end
  filled = filled or ns.fillTokens(SPEECH, {})
  return filled[text]
end

local function record(text, author)
  local db = ForeverDanskDB
  if not db or not ns.debug then return end
  db.missingSpeech = db.missingSpeech or {}
  local entry = db.missingSpeech[text]
  if entry then
    entry.n = entry.n + 1
  elseif (db.missingSpeechCount or 0) < MISSING_LIMIT then
    db.missingSpeech[text] = { n = 1, by = author, zone = GetRealZoneText and GetRealZoneText() or nil }
    db.missingSpeechCount = (db.missingSpeechCount or 0) + 1
  end
end

-- Every chat window runs the filter for the same message; the line ID makes the miss count once.
local lastLine
-- In the mixed dialect setting the bubble shows the line the chat filter gave the speaker's dialect; bubbles carry no speaker.
local spoken, spokenCount = {}, 0
local function filter(_, event, message, author, ...)
  if type(message) ~= "string" or ns.paused() or secret(message) or secret(author) then return false end
  local da = ns.speechText(message)
  if da and ns.speak and event ~= "CHAT_MSG_MONSTER_EMOTE" and event ~= "CHAT_MSG_RAID_BOSS_EMOTE" then
    local said = ns.speak(da, (select(10, ...)))
    if said ~= da then
      if spokenCount > 200 then spoken, spokenCount = {}, 0 end
      if not spoken[message] then spokenCount = spokenCount + 1 end
      spoken[message], da = said, said
    else
      spoken[message] = nil
    end
  end
  if not da and not (ns.off and ns.off.quests) then
    local lineID = select(9, ...)
    if lineID ~= lastLine then
      lastLine = lineID
      record(message, author)
    end
  end
  local name = type(author) == "string" and ns.npcName and ns.npcName(author)
  if not (da or name) then return false end
  return false, da or message, name or author, ...
end

-- Bubbles outside instances can be read and written; inside instances the client hides them from addons.
local function bubbles()
  if ns.paused() then return end
  for _, bubble in pairs(C_ChatBubbles.GetAllChatBubbles()) do
    local child = not bubble:IsForbidden() and bubble:GetChildren()
    local region = child and child.String
    local text = region and region:GetText()
    local da = text and not secret(text) and (spoken[text] or ns.speechText(text))
    if da then region:SetText(da) end
  end
end

if ChatFrame_AddMessageEventFilter then
  for _, event in ipairs(EVENTS) do ChatFrame_AddMessageEventFilter(event, filter) end
end

if C_ChatBubbles and C_Timer then
  local pending = false
  local function run() pending = false; bubbles() end
  local frame = CreateFrame("Frame")
  frame:RegisterEvent("CHAT_MSG_MONSTER_SAY")
  frame:RegisterEvent("CHAT_MSG_MONSTER_YELL")
  frame:RegisterEvent("CHAT_MSG_MONSTER_PARTY")
  -- The bubble is created after the chat event, so it is read on the next frame.
  frame:SetScript("OnEvent", function()
    if not pending then
      pending = true
      C_Timer.After(0, run)
    end
  end)
end

-- Gossip greeting. The gossip window sets the text and then reads its height, so the Danish goes in on SetText.
local function greeting(region)
  if ns.showEnglish() then return end
  local text = region:GetText()
  if not text or secret(text) then return end
  local da = ns.speechText(text) or ns.speechText((text:gsub("%s+$", "")))
  if da and ns.speak then da = ns.speak(da, UnitGUID("npc")) end
  if da then region:SetText(da) end
end

local hooked = {}
local function hookGreeting(frame)
  local region = type(frame) == "table" and frame.GreetingText
  if not region or hooked[region] then return end
  hooked[region] = true
  hooksecurefunc(region, "SetText", greeting)
  greeting(region)
end

-- Gossip options ("Bank of Ironforge", "Gryphon Master"). The scroll box measures each button after Setup, so the button is resized to the Danish text here.
local function option(button)
  if ns.showEnglish() then return end
  local text = button:GetText()
  if not text or secret(text) then return end
  local da = ns.speechText(text)
  if da then
    button:SetText(da)
    button:Resize()
  end
end

ns.onAddOnLoaded("Blizzard_UIPanels_Game", function()
  if GossipOptionButtonMixin then hooksecurefunc(GossipOptionButtonMixin, "Setup", option) end
  if GossipFrame and GossipFrame.SetGossipTitle then
    hooksecurefunc(GossipFrame, "SetGossipTitle", function(self, title)
      local da = not ns.showEnglish() and title and not secret(title) and ns.npcName and ns.npcName(title)
      if da then self:SetTitle(da) end
    end)
  end
  if GossipGreetingTextMixin then hooksecurefunc(GossipGreetingTextMixin, "Setup", hookGreeting) end
  -- shortcut: the window measures with a hidden greeting frame that is hooked after the first Update, so the first gossip window of a session is sized for the English text.
  if GossipFrame and GossipFrame.Update then
    hooksecurefunc(GossipFrame, "Update", function(self)
      for _, child in ipairs({ self:GetChildren() }) do hookGreeting(child) end
    end)
  end
end)
