local _, ns = ...

ns.L = {}

-- English text to Danish for the given GlobalStrings keys. A key whose live English differs from the stored English is left out, so a string Blizzard changed stays English.
function ns.lookup(keys)
  local map = {}
  for _, key in ipairs(keys) do
    local entry, live = ns.L[key], _G[key]
    if entry and type(live) == "string" and live == entry.en then
      map[live] = entry.da
    end
  end
  return map
end

function ns.translate(region, map)
  local text = region:GetText()
  if text == nil or (issecretvalue and issecretvalue(text)) then return end
  local da = map[text]
  if da then region:SetText(da) end
end

local pending = {}

-- Runs fn once the Blizzard addon `name` is loaded, now or on its ADDON_LOADED.
function ns.onAddOnLoaded(name, fn)
  if C_AddOns.IsAddOnLoaded(name) then fn() else pending[name] = fn end
end

local events = CreateFrame("Frame")
events:RegisterEvent("ADDON_LOADED")
events:SetScript("OnEvent", function(_, _, name)
  local fn = pending[name]
  if fn then
    pending[name] = nil
    fn()
  end
end)
