-- Stubbed client for tests: the globals the addon uses, and helpers to load the addon and fire ADDON_LOADED.
local client = { loaded = {}, secret = {} }

function client.region(text)
  return { text = text, GetText = function(self) return self.text end, SetText = function(self, t) self.text = t end }
end

function CreateFrame()
  return { RegisterEvent = function() end, SetScript = function(_, _, fn) client.onEvent = fn end }
end
C_AddOns = { IsAddOnLoaded = function(name) return client.loaded[name] == true end }
function issecretvalue(v) return v == client.secret end
function hooksecurefunc(t, name, post)
  if type(t) == "string" then t, name, post = _G, t, name end
  local orig = t[name]
  t[name] = function(...) orig(...); post(...) end
end

function client.load()
  local ns = {}
  for line in io.lines("ForeverDansk/ForeverDansk.toc") do
    if line:match("%.lua$") then assert(loadfile("ForeverDansk/" .. line))("ForeverDansk", ns) end
  end
  return ns
end

function client.loadAddOn(name)
  client.loaded[name] = true
  client.onEvent(nil, "ADDON_LOADED", name)
end

return client
