local _, ns = ...

local KEYS = {
  "INBOX", "SENDMAIL", "OPEN_ALL_MAIL_BUTTON", "OPEN_ALL_MAIL_BUTTON_OPENING", "MAIL_TO_LABEL", "SEND_MAIL_COST",
  "MAIL_SUBJECT_LABEL", "SEND_LABEL", "TAKE_ATTACHMENTS", "NO_ATTACHMENTS", "FROM", "REPORT_SPAM", "DELETE",
  "REPLY_MESSAGE", "MAIL_RETURN", "AMOUNT_TO_SEND", "COD_AMOUNT", "SEND_MONEY", "CANCEL", "CLOSE", "PREV", "NEXT",
}

ns.onAddOnLoaded("Blizzard_MailFrame", function()
  if not MailFrame then return end
  local translate = ns.translator(KEYS)
  local function translateAll(...)
    for i = 1, select("#", ...) do
      local region = select(i, ...)
      if region then translate(region) end
    end
  end

  translateAll(MailFrameTab1, MailFrameTab2, SendMailCancelButton, SendMailMailButton, SendMailMoneyText, SendMailSendMoneyButtonText,
    OpenMailSenderLabel, OpenMailSubjectLabel, OpenMailReportSpamButton, OpenMailCancelButton, OpenMailReplyButton, OpenAllMail)
  local inbox = InboxFrame or {}
  for _, frame in ipairs({ SendMailNameEditBox, SendMailCostMoneyFrame, SendMailSubjectEditBox, SendMailMoneyButton, inbox.PrevPageButton, inbox.NextPageButton }) do
    ns.translateLabels(frame, translate)
  end

  hooksecurefunc("MailFrameTab_OnClick", function() translate(MailFrame:GetTitleText()) end)
  hooksecurefunc("SendMailRadioButton_OnClick", function() translate(SendMailMoneyText) end)
  if OpenMailFrame then
    hooksecurefunc(OpenMailFrame, "Update", function() translateAll(OpenMailAttachmentText, OpenMailDeleteButton) end)
  end
  if OpenAllMail then
    hooksecurefunc(OpenAllMail, "StartOpening", translate)
    hooksecurefunc(OpenAllMail, "StopOpening", translate)
  end
end)
