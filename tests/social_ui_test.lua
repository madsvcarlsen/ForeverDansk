local client = dofile("tests/client.lua")
local region = client.region

SOCIAL_UI_FRIENDS_TAB_NAME, SOCIAL_UI_SEARCH_BOX_INSTRUCTIONS = "Friends", "Search for keywords"
SOCIAL_UI_FAVORITE_FRIENDS_LIST_HEADER, SOCIAL_UI_RECENT_ALLIES_CARD_LEVEL_DISPLAY_FORMAT = "Favorites %d/%d", "Lvl %d"
SOCIAL_UI_FRIENDS_LIST_ADD_FRIEND_BUTTON_LABEL = "Add New Friend"
BNET_LAST_ONLINE_TIME, LASTONLINE_DAYS = "last online %s ago", "%d |4day:days;"
LOCALIZED_CLASS_NAMES_MALE = { WARLOCK = "Warlock" }

local function frame(regions, children)
  return {
    GetRegions = function() return unpack(regions or {}) end,
    GetChildren = function() return unpack(children or {}) end,
  }
end

SocialUIScrollableHeaderMixin = { SetText = function(self, text) self.ButtonText:SetText(text) end }
FriendsListSocialCardMixin = {
  RefreshFriendCharacterDataDisplayText = function(self)
    self.Level:SetText("|cffffd200Lvl 45|r")
    self.Class:SetText("|cff8788eeWarlock|r")
  end,
  RefreshLocationDisplayText = function(self) self.Location:SetText("|cff7c848alast online 4 days ago|r") end,
}

local title, instructions, button = region(""), region(SOCIAL_UI_SEARCH_BOX_INSTRUCTIONS), region(SOCIAL_UI_FRIENDS_LIST_ADD_FRIEND_BUTTON_LABEL)
SocialUIFrame = frame({}, { frame({ instructions }), frame({}, { frame({ button }) }) })
function SocialUIFrame:GetTitleText() return title end
function SocialUIFrame:RefreshTitle() title:SetText(SOCIAL_UI_FRIENDS_TAB_NAME) end
function SocialUIFrame:HookScript(_, fn) self.onShow = fn end

client.load("Windows/SocialUI.lua")
client.loadAddOn("Blizzard_SocialUIShared")
client.loadAddOn("Blizzard_FriendsFrame")
client.loadAddOn("Blizzard_SocialUI")

local header = { ButtonText = region("") }
SocialUIScrollableHeaderMixin.SetText(header, SOCIAL_UI_FAVORITE_FRIENDS_LIST_HEADER:format(5, 15))
assert(header.ButtonText.text == "Favoritter 5/15", header.ButtonText.text)

local card = { Level = region(""), Class = region(""), Location = region("") }
FriendsListSocialCardMixin.RefreshFriendCharacterDataDisplayText(card)
FriendsListSocialCardMixin.RefreshLocationDisplayText(card)
assert(card.Level.text == "|cffffd200Niv. 45|r", card.Level.text)
assert(card.Class.text == "|cff8788eeHeksemester|r", card.Class.text)
assert(card.Location.text == "|cff7c848asidst online for 4 dage siden|r", card.Location.text)

SocialUIFrame:RefreshTitle()
assert(title.text == "Venner")
SocialUIFrame.onShow(SocialUIFrame)
assert(instructions.text == "Søg efter nøgleord")
assert(button.text == "Tilføj Ny Ven")
print("ok social ui")
