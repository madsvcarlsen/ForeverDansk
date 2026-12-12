local _, ns = ...

-- Right-click on an NPC in the target frame: "Foreslå oversættelse" opens a box and saves the suggestion in ForeverDanskDB.suggestions.
if not (Menu and Menu.ModifyMenu) then return end

local dialog

local function save(en, da, text)
  ForeverDanskDB = ForeverDanskDB or {}
  ForeverDanskDB.suggestions = ForeverDanskDB.suggestions or {}
  local list = ForeverDanskDB.suggestions
  list[#list + 1] = { kind = "npc", en = en, da = da, suggestion = text, at = time and time() }
  print(("ForeverDansk: forslag gemt for %s (%d i alt)."):format(en, #list))
end

local function open(en, da)
  if not dialog then
    dialog = CreateFrame("Frame", "ForeverDanskSuggestFrame", UIParent, "BasicFrameTemplateWithInset")
    dialog:SetSize(360, 150)
    dialog:SetPoint("CENTER")
    dialog:SetFrameStrata("DIALOG")
    dialog:EnableMouse(true)
    dialog:SetMovable(true)
    dialog:RegisterForDrag("LeftButton")
    dialog:SetScript("OnDragStart", dialog.StartMoving)
    dialog:SetScript("OnDragStop", dialog.StopMovingOrSizing)
    dialog.TitleText:SetText("Foreslå oversættelse")
    dialog.info = dialog:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    dialog.info:SetPoint("TOPLEFT", 16, -34)
    dialog.info:SetPoint("RIGHT", -16, 0)
    dialog.info:SetJustifyH("LEFT")
    dialog.edit = CreateFrame("EditBox", nil, dialog, "InputBoxTemplate")
    dialog.edit:SetSize(320, 24)
    dialog.edit:SetPoint("TOPLEFT", 22, -76)
    dialog.edit:SetAutoFocus(true)
    dialog.edit:SetMaxLetters(200)
    local ok = CreateFrame("Button", nil, dialog, "UIPanelButtonTemplate")
    ok:SetSize(100, 22)
    ok:SetPoint("BOTTOMRIGHT", -14, 12)
    ok:SetText("Gem")
    local cancel = CreateFrame("Button", nil, dialog, "UIPanelButtonTemplate")
    cancel:SetSize(100, 22)
    cancel:SetPoint("RIGHT", ok, "LEFT", -8, 0)
    cancel:SetText("Annuller")
    local function submit()
      local text = strtrim and strtrim(dialog.edit:GetText()) or dialog.edit:GetText()
      if text ~= "" then save(dialog.en, dialog.da, text) end
      dialog:Hide()
    end
    ok:SetScript("OnClick", submit)
    cancel:SetScript("OnClick", function() dialog:Hide() end)
    dialog.edit:SetScript("OnEnterPressed", submit)
    dialog.edit:SetScript("OnEscapePressed", function() dialog:Hide() end)
  end
  dialog.en, dialog.da = en, da
  dialog.info:SetText(("%s\nNu: %s"):format(en, da or "(ikke oversat)"))
  dialog.edit:SetText(da or "")
  dialog:Show()
  dialog.edit:HighlightText()
end
ns.openSuggestion = open

Menu.ModifyMenu("MENU_UNIT_TARGET", function(_, root, context)
  local unit = context and context.unit or "target"
  local name = UnitName(unit)
  if not name or (issecretvalue and issecretvalue(name)) then return end
  root:CreateDivider()
  root:CreateButton("Foreslå oversættelse", function()
    local da = ns.npcName and ns.npcName(name)
    open(name, da ~= name and da or nil)
  end)
end)
