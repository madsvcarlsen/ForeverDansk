local client = dofile("tests/client.lua")
local region = client.region

CONTACTS_TAB_TITLE, RAID, CONTACTS_LIST_TITLE, ADD_FRIEND, FRIENDS = "Contacts", "Raid", "Contacts", "Add Friend", "Friends"

local title = region("")
FriendsFrame = { GetTitleText = function() return title end }
FriendsFrameTab1, FriendsFrameTab3 = region(CONTACTS_TAB_TITLE), region(RAID)
FriendsFrameAddFriendButton = region(ADD_FRIEND)
local tab = { Text = region(FRIENDS) }
function tab:UpdateTabText() self.Text:SetText(FRIENDS) end
FriendsTabHeader = { TabSystem = { tabs = { tab } } }
local selected = 1
function FriendsFrame_Update() title:SetText(selected == 1 and CONTACTS_LIST_TITLE or RAID) end

client.load("Windows/FriendsFrame.lua")
client.loadAddOn("Blizzard_FriendsFrame")

assert(FriendsFrameTab1.text == "Kontakter")
assert(FriendsFrameTab3.text == "Togt")
assert(FriendsFrameAddFriendButton.text == "Tilføj Ven")
assert(tab.Text.text == "Venner")
tab:UpdateTabText()
assert(tab.Text.text == "Venner", "translates again when the tab rewrites its text")
selected = 2
FriendsFrame_Update()
assert(title.text == "Togt")
print("ok friends frame")
