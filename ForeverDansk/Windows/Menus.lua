local _, ns = ...

-- Drop-down and context menus (damage meter settings, talent filters and others). Blizzard builds a new description
-- each time a menu opens; an initializer on each entry swaps the text after Blizzard's own initializers set it.
local map

local function translate(region)
  local text = region:GetText()
  if text == nil or (issecretvalue and issecretvalue(text)) then return end
  local da = ns.colored(text, map)
  if not da or da == text then da = ns.PLACE_NAMES[text] end
  if da then region:SetText(da) end
end

local function initialize(frame) ns.sweep(frame, translate) end

local function addInitializers(description)
  for _, element in description:EnumerateElementDescriptions() do
    element:AddInitializer(initialize)
    addInitializers(element)
  end
end

ns.onAddOnLoaded("Blizzard_Menu", function()
  if not (Menu and Menu.PopulateDescription) then return end
  hooksecurefunc(Menu, "PopulateDescription", function(_, _, description)
    if not map then
      local keys = {}
      for key in pairs(ns.L) do keys[#keys + 1] = key end
      map = ns.lookup(keys)
    end
    addInitializers(description)
  end)
end)
