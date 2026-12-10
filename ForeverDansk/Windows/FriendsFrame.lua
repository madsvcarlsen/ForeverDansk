local _, ns = ...

local KEYS = {
  "CONTACTS_TAB_TITLE", "RAID", "QUICK_JOIN", "CONTACTS_LIST_TITLE", "CONTACTS_RECENT_ALLIES_TITLE",
  "CONTACTS_RECENT_ALLIES_TAB_NAME", "RECRUIT_A_FRIEND", "ADD_FRIEND", "SEND_MESSAGE", "FRIENDS",
}

ns.onAddOnLoaded("Blizzard_FriendsFrame", function()
  if not FriendsFrame then return end
  local translate = ns.translator(KEYS)

  for _, region in pairs({ FriendsFrameTab1, FriendsFrameTab3, FriendsFrameTab4, FriendsFrameAddFriendButton, FriendsFrameSendMessageButton }) do
    translate(region)
  end
  hooksecurefunc("FriendsFrame_Update", function() translate(FriendsFrame:GetTitleText()) end)

  local header = FriendsTabHeader and FriendsTabHeader.TabSystem
  for _, tab in ipairs(header and header.tabs or {}) do
    local function translateTab() if tab.Text then translate(tab.Text) end end
    hooksecurefunc(tab, "UpdateTabText", translateTab)
    translateTab()
  end
end)
