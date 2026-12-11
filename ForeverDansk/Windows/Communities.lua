local _, ns = ...

-- The guild and communities window sets the channel name and the online count after it opens, so Generic.lua does not reach them.
local KEYS = { "COMMUNITIES_GUILD_GENERAL_CHANNEL_NAME", "COMMUNITIES_GUILD_OFFICER_CHANNEL_NAME", "COMMUNITIES_MEMBER_LIST_MEMBER_COUNT_FORMAT" }

local map, formats

local function translate(region)
  local text = region and region:GetText()
  if text == nil or (issecretvalue and issecretvalue(text)) then return end
  local da = ns.colored(text, map) or ns.reformat(text, formats)
  if da and da ~= text then region:SetText(da) end
end

ns.onAddOnLoaded("Blizzard_Communities", function()
  local frame = CommunitiesFrame
  if not frame then return end
  map, formats = ns.lookup(KEYS), ns.formats(KEYS)
  if frame.StreamDropdown and frame.StreamDropdown.SetText then
    hooksecurefunc(frame.StreamDropdown, "SetText", function(self) translate(self.Text) end)
  end
  if frame.MemberList and frame.MemberList.UpdateMemberCount then
    hooksecurefunc(frame.MemberList, "UpdateMemberCount", function(self) translate(self.MemberCount) end)
  end
end)
