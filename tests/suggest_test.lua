local client = dofile("tests/client.lua")

local menuCallback
Menu = { ModifyMenu = function(tag, fn) if tag == "MENU_UNIT_TARGET" then menuCallback = fn end end }
UIParent = {}

-- A frame that accepts any method; the edit box keeps its text and the scripts are kept for the test to call.
local function frame()
  local f = { scripts = {}, text = "" }
  f.TitleText = { SetText = function() end }
  function f:SetScript(name, fn) self.scripts[name] = fn end
  function f:SetText(t) self.text = t end
  function f:GetText() return self.text end
  return setmetatable(f, { __index = function() return function() return f end end })
end
local frames = {}
function CreateFrame(kind) local f = frame() frames[#frames + 1] = { kind = kind, f = f } return f end
function UnitName() return "Officer Brady" end

local ns = client.load("Windows/UnitTooltip.lua", "Windows/Suggest.lua")
ns.NPC_NAMES["Officer Brady"] = "Betjent Brady"

local buttons = {}
menuCallback(nil, { CreateDivider = function() end, CreateButton = function(_, text, fn) buttons[#buttons + 1] = { text = text, fn = fn } end }, { unit = "target" })
assert(buttons[1] and buttons[1].text == "Foreslå oversættelse", "the target menu gets the suggestion button")

buttons[1].fn()
local edit, ok
for _, entry in ipairs(frames) do
  if entry.kind == "EditBox" then edit = entry.f end
  if entry.kind == "Button" and not ok then ok = entry.f end
end
assert(edit:GetText() == "Betjent Brady", edit:GetText())
edit:SetText("Vægter Brady")
ok.scripts.OnClick()
local s = ForeverDanskDB.suggestions[1]
assert(s.en == "Officer Brady" and s.da == "Betjent Brady" and s.suggestion == "Vægter Brady", "the suggestion is saved")
print("ok suggest")
