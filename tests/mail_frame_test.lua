local client = dofile("tests/client.lua")
local region = client.region

INBOX, SENDMAIL, MAIL_TO_LABEL, DELETE, MAIL_RETURN = "Inbox", "Send Mail", "To:", "Delete", "Return"
OPEN_ALL_MAIL_BUTTON, OPEN_ALL_MAIL_BUTTON_OPENING, AMOUNT_TO_SEND, COD_AMOUNT = "Open All", "Opening...", "Amount to send:", "Cash on Delivery Amount:"

local title = region(INBOX)
MailFrame = { GetTitleText = function() return title end }
MailFrameTab1, MailFrameTab2 = region(INBOX), region(SENDMAIL)
local toLabel = region(MAIL_TO_LABEL)
SendMailNameEditBox = { GetRegions = function() return {}, toLabel end }
SendMailMoneyText = region(AMOUNT_TO_SEND)
SEND_MONEY = "Send Money"
SendMailSendMoneyButtonText = region(SEND_MONEY)
OpenMailDeleteButton = region(DELETE)
OpenMailFrame = { Update = function() OpenMailDeleteButton:SetText(MAIL_RETURN) end }
OpenAllMail = region(OPEN_ALL_MAIL_BUTTON)
function OpenAllMail:StartOpening() self:SetText(OPEN_ALL_MAIL_BUTTON_OPENING) end
function OpenAllMail:StopOpening() self:SetText(OPEN_ALL_MAIL_BUTTON) end
function MailFrameTab_OnClick(_, id) title:SetText(id == 1 and INBOX or SENDMAIL) end
function SendMailRadioButton_OnClick(index) SendMailMoneyText:SetText(index == 1 and AMOUNT_TO_SEND or COD_AMOUNT) end

client.load("Windows/MailFrame.lua")
client.loadAddOn("Blizzard_MailFrame")

assert(MailFrameTab2.text == "Send Post")
assert(toLabel.text == "Til:")
assert(SendMailSendMoneyButtonText.text == "Send Penge")
assert(OpenAllMail.text == "Åbn Alle")
MailFrameTab_OnClick(nil, 2)
assert(title.text == "Send Post")
SendMailRadioButton_OnClick(2)
assert(SendMailMoneyText.text == "Efterkravsbeløb:")
OpenMailFrame:Update()
assert(OpenMailDeleteButton.text == "Returner")
OpenAllMail:StartOpening()
assert(OpenAllMail.text == "Åbner...")
print("ok mail frame")
