local _, ns = ...

-- Currency rows are translated when Blizzard writes them, not by the timed sweep, which made the names flash. A click reads the
-- row's name back as the selected currency and compares it with the English name, so the name is English while the click runs.
local function translate(region)
  local window = ns.windowTooltip and ns.windowTooltip(TokenFrame)
  if window then window(region) else ns.translate(region, ns.PAGE_TEXT) end
end

local clickable = setmetatable({}, { __mode = "k" })
local function hookEntry(self)
  local name = self.Content and self.Content.Name
  if not name then return end
  translate(name)
  if not clickable[self] then
    clickable[self] = true
    self:HookScript("PreClick", function(row)
      if row.elementData and row.elementData.name then row.Content.Name:SetText(row.elementData.name) end
    end)
    self:HookScript("PostClick", function(row) translate(row.Content.Name) end)
  end
end

ns.onAddOnLoaded("Blizzard_TokenUI", function()
  if TokenEntryMixin and TokenEntryMixin.Initialize then hooksecurefunc(TokenEntryMixin, "Initialize", hookEntry) end
  if TokenHeaderMixin and TokenHeaderMixin.Initialize then
    hooksecurefunc(TokenHeaderMixin, "Initialize", function(self) if self.Name then translate(self.Name) end end)
  end
  if TokenSubHeaderMixin and TokenSubHeaderMixin.Initialize then
    hooksecurefunc(TokenSubHeaderMixin, "Initialize", function(self) if self.Name then translate(self.Name) end end)
  end
end)
