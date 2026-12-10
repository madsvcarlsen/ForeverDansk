-- Stubbed client for tests: the globals the addon uses, and helpers to load the addon and fire ADDON_LOADED.
local client = { loaded = {}, secret = {} }

function client.region(text)
  return { text = text, GetText = function(self) return self.text end, SetText = function(self, t) self.text = t end }
end

function CreateFrame()
  return { RegisterEvent = function() end, SetScript = function(_, _, fn) client.onEvent = fn end }
end
SlashCmdList = {}
C_AddOns = { IsAddOnLoaded = function(name) return client.loaded[name] == true end }
function issecretvalue(v) return v == client.secret end
function hooksecurefunc(t, name, post)
  if type(t) == "string" then t, name, post = _G, t, name end
  local orig = t[name]
  t[name] = function(...) orig(...); post(...) end
end

-- Loads the TOC's Core and Locales files, plus the one window under test, which must be listed in the TOC.
-- GameTooltip with numbered line globals, as in the client.
GameTooltipTextLeft1, GameTooltipTextRight1 = client.region(nil), client.region(nil)
GameTooltip = { shows = 0 }
function GameTooltip:SetOwner(owner) self.owner = owner end
function GameTooltip:GetOwner() return self.owner end
function GameTooltip:SetText(text) GameTooltipTextLeft1:SetText(text) end
function GameTooltip:NumLines() return 1 end
function GameTooltip:Show() self.shows = self.shows + 1 end

function client.load(window)
  local ns, listed = {}, false
  for line in io.lines("ForeverDansk/ForeverDansk.toc") do
    if line == window then listed = true end
    if line:match("%.lua$") and (not line:match("^Windows/") or line == window) then
      assert(loadfile("ForeverDansk/" .. line))("ForeverDansk", ns)
    end
  end
  assert(listed, window .. " is not in the TOC")
  return ns
end

function client.loadAddOn(name)
  client.loaded[name] = true
  client.onEvent(nil, "ADDON_LOADED", name)
end

return client
