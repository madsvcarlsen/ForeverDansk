-- Stubbed client for tests: the globals the addon uses, and helpers to load the addon and fire ADDON_LOADED.
local client = { loaded = {}, secret = {} }

function client.region(text)
  return { text = text, GetText = function(self) return self.text end, SetText = function(self, t) self.text = t end, IsForbidden = function() return false end }
end

function InCombatLockdown() return false end
function client.frame(t) t.IsForbidden = function(self) return self.forbidden == true end return t end
function CreateFrame()
  return {
    RegisterEvent = function() end,
    SetScript = function(_, name, fn)
      if name == "OnUpdate" then
        client.onUpdate = fn
      else
        client.onEvent = client.onEvent or fn -- the first frame is Core's
        client.lastEvent = fn
      end
    end,
  }
end
SlashCmdList = {}
-- A load-on-demand part is a folder next to ForeverDansk with a TOC of the same name; its files get their own namespace table.
local function loadPart(name)
  local toc = io.open(name .. "/" .. name .. ".toc")
  if not toc then return false, "MISSING" end
  local private = {}
  for line in toc:lines() do
    if line:match("%.lua$") then assert(loadfile(name .. "/" .. line))(name, private) end
  end
  toc:close()
  client.loaded[name] = true
  return true
end
C_AddOns = { IsAddOnLoaded = function(name) return client.loaded[name] == true end, LoadAddOn = loadPart }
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

-- Loads Core, the locales and the given windows, in TOC order.
function client.load(...)
  local ns, wanted = {}, {}
  for _, window in ipairs({ ... }) do wanted[window] = true end
  for line in io.lines("ForeverDansk/ForeverDansk.toc") do
    if line:match("%.lua$") and (not line:match("^Windows/") or wanted[line]) then
      wanted[line] = nil
      assert(loadfile("ForeverDansk/" .. line))("ForeverDansk", ns)
    end
  end
  assert(next(wanted) == nil, tostring(next(wanted)) .. " is not in the TOC")
  return ns
end

function client.loadAddOn(name)
  client.loaded[name] = true
  client.onEvent(nil, "ADDON_LOADED", name)
end

return client
