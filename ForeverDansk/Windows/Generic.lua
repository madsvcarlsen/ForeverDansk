local _, ns = ...

-- Windows listed in WindowKeys.lua: when one opens, every font string under it whose text is a translated GlobalString is swapped. A window's text also changes while it is open (buttons and labels Blizzard writes after OnShow), so each open window is swept again every half second. The window's translator is built the first time it opens.
ns.windowStatus = {}

local INTERVAL, MAX_GAP = 0.5, 2
-- A window whose sweep changes nothing is swept half as often each time, up to every 2 seconds; a change brings it back to every half second.
local open, gap, due = {}, {}, {}

local function pageText(text) return (ns.PAGE_TEXT and ns.PAGE_TEXT[text]) or (ns.PLACE_NAMES and ns.PLACE_NAMES[text]) end

local windows = setmetatable({}, { __mode = "k" })

local function hookWindow(addon, name, keys)
  local status = { addon = addon, name = name, shows = 0, changed = 0 }
  ns.windowStatus[#ns.windowStatus + 1] = status
  local frame = _G[name]
  if not (frame and frame.HookScript) then return end
  status.hooked = true
  local translateKey
  -- A region whose text is a translated GlobalString, a name from the page tables, or a place name.
  local function translate(region)
    if translateKey(region) then return true end
    local da = pageText(region:GetText())
    if da then
      region:SetText(da)
      return true
    end
  end
  -- Text that is not a translated GlobalString (names, numbers) is looked up once per window; the cache is bounded.
  local misses, missCount = {}, 0
  -- A text Blizzard writes again on every frame (a countdown) is back in English at each sweep; translating it would flicker, so after two rewrites in a row it stays English until the window opens again.
  local rewrites, stuck = setmetatable({}, { __mode = "k" }), setmetatable({}, { __mode = "k" })
  local function count(region)
    if stuck[region] then return end
    local text = region:GetText()
    if text == nil or (issecretvalue and issecretvalue(text)) then return end
    if misses[text] then
      rewrites[region] = nil
      return
    end
    local n = (rewrites[region] or 0) + 1
    if n > 2 then
      stuck[region], rewrites[region] = true, nil
      return
    end
    if translate(region) then
      status.changed = status.changed + 1
      rewrites[region] = n
    else
      rewrites[region] = nil
      if missCount >= 2000 then misses, missCount = {}, 0 end
      misses[text], missCount = true, missCount + 1
    end
  end
  -- Returns whether the sweep changed a text; the time it took is summed for /fdansk windows.
  -- The sweep on OnShow also covers hidden tabs; the repeats only walk what is shown.
  local function sweep(shownOnly)
    translateKey = translateKey or ns.translator(keys, pageText)
    local before, start = status.changed, debugprofilestop and debugprofilestop()
    ns.sweep(frame, count, shownOnly)
    if start then status.ms = (status.ms or 0) + debugprofilestop() - start end
    return status.changed ~= before
  end
  local function onShow(self)
    status.shows = status.shows + 1
    rewrites, stuck = setmetatable({}, { __mode = "k" }), setmetatable({}, { __mode = "k" })
    status.secure = ns.isSecure(self)
    open[frame], gap[frame], due[frame] = sweep, INTERVAL, 0
    windows[frame] = windows[frame] or function(region)
      translateKey = translateKey or ns.translator(keys, pageText)
      return translate(region)
    end
    sweep()
  end
  frame:HookScript("OnShow", onShow)
  frame:HookScript("OnHide", function() open[frame] = nil end)
  -- A window that is always on screen (the damage meter) was shown before this hook.
  if frame.IsShown and frame:IsShown() then onShow(frame) end
end

-- The translator of the hooked window that contains `owner`, for a tooltip a control in that window shows.
function ns.windowTooltip(owner)
  for _ = 1, 12 do
    if not owner then return end
    local translate = windows[owner]
    if translate then return translate end
    owner = owner.GetParent and owner:GetParent()
  end
end

local elapsed, clock = 0, 0
CreateFrame("Frame"):SetScript("OnUpdate", function(_, dt)
  elapsed = elapsed + dt
  if elapsed < INTERVAL then return end
  clock, elapsed = clock + elapsed, 0
  for frame, sweep in pairs(open) do
    if clock >= due[frame] then
      gap[frame] = sweep(true) and INTERVAL or math.min(gap[frame] * 2, MAX_GAP)
      due[frame] = clock + gap[frame]
    end
  end
end)

local function split(keys)
  local list = {}
  for key in keys:gmatch("%S+") do list[#list + 1] = key end
  return list
end

for _, window in ipairs(ns.WINDOWS or {}) do
  ns.onAddOnLoaded(window.addon, function()
    local keys
    for _, name in ipairs(window.frames) do
      keys = keys or split(window.keys)
      hookWindow(window.addon, name, keys)
    end
  end)
end

-- /fdansk windows: which windows are hooked, how often each opened, how many texts it changed.
function ns.printWindowStatus()
  for _, s in ipairs(ns.windowStatus) do
    if s.hooked and s.shows > 0 then
      print(("  %s: %d x åbnet, %d tekster oversat, %.0f ms%s"):format(s.name, s.shows, s.changed, s.ms or 0, s.secure and ", sikker ramme" or ""))
    elseif not s.hooked then
      print(("  %s (%s): ikke fundet"):format(s.name, s.addon))
    end
  end
end
