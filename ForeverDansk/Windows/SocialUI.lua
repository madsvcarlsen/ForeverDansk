local _, ns = ...

local KEYS = {
  "SOCIAL_UI_FRIENDS_TAB_NAME", "SOCIAL_UI_RECENT_ALLIES_TAB_NAME", "SOCIAL_UI_FRIEND_REQUESTS_TAB_NAME",
  "SOCIAL_UI_QUICK_JOIN_TAB_NAME", "SOCIAL_UI_RAID_TAB_NAME", "SOCIAL_UI_RECRUIT_A_FRIEND_TAB_NAME",
  "SOCIAL_UI_SEARCH_BOX_INSTRUCTIONS", "SOCIAL_UI_FAVORITE_FRIENDS_LIST_HEADER", "SOCIAL_UI_FRIENDS_LIST_HEADER",
  "SOCIAL_UI_RECENT_ALLIES_VIEW_HEADER_PINNED", "SOCIAL_UI_RECENT_ALLIES_VIEW_HEADER_UNPINNED",
  "SOCIAL_UI_RECENT_ALLIES_VIEW_HEADER_LEGACY_FRIENDS", "SOCIAL_UI_FRIEND_REQUESTS_RECEIVED_HEADER",
  "SOCIAL_UI_FRIENDS_LIST_ADD_FRIEND_BUTTON_LABEL", "SOCIAL_UI_RECENT_ALLIES_CARD_LEVEL_DISPLAY_FORMAT",
  "BNET_LAST_ONLINE_TIME", "LASTONLINE_SECS", "LASTONLINE_MINUTES", "LASTONLINE_HOURS", "LASTONLINE_DAYS",
  "LASTONLINE_MONTHS", "LASTONLINE_YEARS", "UNKNOWN",
  "SOCIAL_UI_FRIEND_REQUESTS_CARD_TITLE_LABEL", "SOCIAL_UI_FRIEND_REQUESTS_CARD_BATTLE_NET_LABEL",
  "SOCIAL_UI_FRIEND_REQUESTS_CARD_REAL_ID_LABEL", "SOCIAL_UI_FRIEND_REQUESTS_CARD_TIMESTAMP_FORMAT",
  "SOCIAL_UI_IGNORE_LIST_TITLE", "SOCIAL_UI_IGNORE_LIST_IGNORE_HEADER", "SOCIAL_UI_IGNORE_LIST_BATTLE_NET_BLOCK_HEADER",
  "SOCIAL_UI_IGNORE_LIST_BLOCK_BUTTON_LABEL", "SOCIAL_UI_IGNORE_LIST_REMOVE_BUTTON_LABEL",
  "SOCIAL_UI_BATTLENET_BROADCAST_FRAME_HEADER", "SOCIAL_UI_BATTLENET_BROADCAST_FRAME_PROMPT",
  "SOCIAL_UI_BATTLENET_BROADCAST_UPDATE_BUTTON_LABEL", "SOCIAL_UI_BATTLENET_BROADCAST_CANCEL_BUTTON_LABEL",
  "SOCIAL_UI_BATTLE_NET_UNAVAILABLE_NOTICE", "BATTLENET_UNAVAILABLE",
}

local map, formats, classes

local function setup()
  if map then return end
  map, formats, classes = ns.lookup(KEYS), ns.formats(KEYS), {}
  for _, names in ipairs({ LOCALIZED_CLASS_NAMES_MALE or {}, LOCALIZED_CLASS_NAMES_FEMALE or {} }) do
    for token, name in pairs(names) do classes[name] = ns.CLASSES[token] end
  end
end

local function values(text) return map[text] or ns.reformat(text, formats) end

-- The cards wrap their text in one color code ("|cffffd200Lvl 45|r"); the Danish keeps it.
local function translate(region)
  local text = region and region.GetText and region:GetText()
  if text == nil or (issecretvalue and issecretvalue(text)) then return end
  local color, inner = text:match("^(|c%x%x%x%x%x%x%x%x)(.-)|r$")
  if not color then color, inner = text:match("^(|cn[%w_]+:)(.-)|r$") end
  local plain = inner or text
  local da = map[plain] or classes[plain] or ns.reformat(plain, formats, values)
  if da and da ~= plain then region:SetText(color and color .. da .. "|r" or da) end
end

-- Every font string under `frame`; runs when the window opens, so its cost is one pass over the window's regions.
local function sweep(frame)
  for _, region in ipairs({ frame:GetRegions() }) do
    if region.GetText then translate(region) end
  end
  for _, child in ipairs({ frame:GetChildren() }) do sweep(child) end
end

local function after(mixin, method, fn)
  if mixin and mixin[method] then hooksecurefunc(mixin, method, fn) end
end

ns.onAddOnLoaded("Blizzard_SocialUIShared", function()
  setup()
  after(SocialUIScrollableHeaderMixin, "SetText", function(self) translate(self.ButtonText) end)
end)

ns.onAddOnLoaded("Blizzard_FriendsFrame", function()
  setup()
  after(FriendsListSocialCardMixin, "RefreshFriendCharacterDataDisplayText", function(self)
    translate(self.Level)
    translate(self.Class)
  end)
  after(FriendsListSocialCardMixin, "RefreshLocationDisplayText", function(self) translate(self.Location) end)
  after(FriendRequestsListSocialCardMixin, "InitializeCardDisplayText", function(self)
    translate(self.RequestTimestamp)
    translate(self.FriendType)
  end)
end)

ns.onAddOnLoaded("Blizzard_RecentAllies", function()
  setup()
  after(RecentAlliesSocialCardMixin, "RefreshCharacterDataDisplayText", function(self)
    translate(self.Level)
    translate(self.Class)
  end)
end)

ns.onAddOnLoaded("Blizzard_SocialUI", function()
  if not SocialUIFrame then return end
  setup()
  hooksecurefunc(SocialUIFrame, "RefreshTitle", function(self) translate(self:GetTitleText()) end)
  SocialUIFrame:HookScript("OnShow", sweep)
  translate(SocialUIFrame:GetTitleText())
end)
