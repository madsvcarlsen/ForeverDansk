local client = dofile("tests/client.lua")
local region = client.region

COMMUNITIES_GUILD_GENERAL_CHANNEL_NAME, COMMUNITIES_GUILD_OFFICER_CHANNEL_NAME = "Guild", "Officer"
COMMUNITIES_MEMBER_LIST_MEMBER_COUNT_FORMAT = "%s/%s Online"

local dropdown = { Text = region("") }
function dropdown:SetText(text) self.Text:SetText(text) end
local memberList = { MemberCount = region("") }
function memberList:UpdateMemberCount() self.MemberCount:SetText(COMMUNITIES_MEMBER_LIST_MEMBER_COUNT_FORMAT:format(5, 21)) end
CommunitiesFrame = { StreamDropdown = dropdown, MemberList = memberList }

client.load("Windows/Communities.lua")
client.loadAddOn("Blizzard_Communities")

dropdown:SetText("|cff40ff40Guild|r |cff808080(/5)|r")
assert(dropdown.Text.text == "|cff40ff40Laug|r |cff808080(/5)|r", dropdown.Text.text)
dropdown:SetText("Zap Nerazim")
assert(dropdown.Text.text == "Zap Nerazim", "names stay")
memberList:UpdateMemberCount()
assert(memberList.MemberCount.text == "5/21 online", memberList.MemberCount.text)
print("ok communities")
