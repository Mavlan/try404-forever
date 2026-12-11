local _, FLT = ...
local UI, L = FLT.UI, FLT.L
local GetItemInfoInstant = (C_Item and C_Item.GetItemInfoInstant) or GetItemInfoInstant
local frame, status, nameBox, setsButton, saveButton
local slots = {13, 14}
local buttons = {}

local function worn(slot)
  return FLT.Str(GetInventoryItemLink("player", slot))
end

local function profiles()
  local db = OneForAllCharDB
  if type(db) ~= "table" then return end
  db.trinketSets = db.trinketSets or {}
  return db.trinketSets
end

local function updateSlot(button, slot)
  local icon = GetInventoryItemTexture("player", slot)
  button.icon:SetTexture((not FLT.IsSecret(icon) and icon) or 134400)
  local link = worn(slot)
  if button.label then
    button.label:SetText(link and link:match("%[(.-)%]") or L["Empty"])
  end
  local start, duration, enabled = GetInventoryItemCooldown("player", slot)
  local left
  if link and not FLT.IsSecret(start, duration, enabled) and type(start) == "number" and type(duration) == "number" and enabled ~= 0 then
    left = math.max(0, math.ceil(start + duration - GetTime()))
  end
  button.cooldown:SetText(left and left > 0 and ("%d:%02d"):format(math.floor(left / 60), left % 60)
    or (left == 0 and button.label and L["Ready"] or ""))
end

local function refresh()
  if not frame or not frame:IsShown() then return end
  local fighting = InCombatLockdown()
  for i, slot in ipairs(slots) do
    updateSlot(buttons[i], slot)
    buttons[i]:SetEnabled(not fighting)
  end
  setsButton:SetEnabled(not fighting)
end

local function showStatus(message)
  if frame and frame:IsShown() then status:SetText(message)
  elseif message ~= "" then print(FLT.DISPLAY_NAME .. " · " .. message) end
end

local function equip(items)
  if InCombatLockdown() or (GetCursorInfo and GetCursorInfo()) then
    showStatus(L["Leave combat and clear the cursor before changing trinkets."])
    return
  end
  local missing = FLT.GearValue.EquipSet({ items = items, trinketSlots = items[13] and items[14] and slots or {items[13] and 13 or 14} })
  showStatus(missing and (missing > 0 and L["Some trinkets were not found."] or "") or L["Trinkets could not be changed."])
end

local function openBag(button, slot, showChoices)
  if InCombatLockdown() then return end
  local opts = {}
  local other = worn(slot == 13 and 14 or 13)
  if other then opts[#opts + 1] = { key = other, label = other } end
  for bag = 0, NUM_BAG_SLOTS or 4 do
    for i = 1, C_Container.GetContainerNumSlots(bag) do
      local link = FLT.Str(C_Container.GetContainerItemLink(bag, i))
      if link and GetItemInfoInstant and select(4, GetItemInfoInstant(link)) == "INVTYPE_TRINKET" then
        opts[#opts + 1] = { key = link, label = link }
      end
    end
  end
  if #opts == 0 then
    showStatus(L["No trinkets available in your bags."])
    return
  end
  (showChoices or UI.OpenDropDown)(button, opts, nil, function(link) equip({[slot] = link}) end, 310)
end

local function build()
  frame = CreateFrame("Frame", "Try404TrinketManager", UIParent, "BackdropTemplate")
  frame:SetSize(380, 218); frame:SetPoint("CENTER"); frame:SetFrameStrata("FULLSCREEN_DIALOG"); frame:SetFrameLevel(10); frame:SetToplevel(true)
  frame:SetClampedToScreen(true); frame:SetMovable(true); frame:EnableMouse(true)
  frame:RegisterForDrag("LeftButton")
  frame:SetScript("OnDragStart", frame.StartMoving); frame:SetScript("OnDragStop", frame.StopMovingOrSizing)
  UI.FramedPanel(frame)
  local title = FLT.NewFS(frame, nil, "OVERLAY", "GameFontNormalLarge")
  title:SetPoint("TOPLEFT", 16, -14); title:SetText(L["Trinket manager"])
  local close = UI.CloseButton(frame, function() frame:Hide() end)
  close:SetPoint("TOPRIGHT", -8, -8)

  for i, slot in ipairs(slots) do
    local button = UI.GoldButton(frame, "", 348, 34, nil, 12)
    button:SetPoint("TOPLEFT", 16, -43 - (i - 1) * 39)
    button.icon = button:CreateTexture(nil, "ARTWORK")
    button.icon:SetSize(24, 24); button.icon:SetPoint("LEFT", 6, 0)
    button.label = FLT.NewFS(button, nil, "OVERLAY", "GameFontHighlight")
    button.label:SetPoint("LEFT", button.icon, "RIGHT", 8, 0)
    button.label:SetPoint("RIGHT", -72, 0)
    button.label:SetJustifyH("LEFT"); button.label:SetWordWrap(false)
    button.cooldown = FLT.NewFS(button, nil, "OVERLAY", "GameFontNormalSmall")
    button.cooldown:SetPoint("RIGHT", -8, 0)
    button:SetScript("OnClick", function(self) openBag(self, slot) end)
    buttons[i] = button
  end

  nameBox = CreateFrame("EditBox", nil, frame, "InputBoxTemplate")
  nameBox:SetSize(130, 24); nameBox:SetPoint("TOPLEFT", 21, -129)
  nameBox:SetAutoFocus(false); nameBox:SetMaxLetters(30)
  nameBox:SetScript("OnEscapePressed", nameBox.ClearFocus)
  saveButton = UI.GoldButton(frame, L["Save"], 74, 24, nil, 12)
  saveButton:SetPoint("LEFT", nameBox, "RIGHT", 9, 0)
  saveButton:SetScript("OnClick", function()
    local sets = profiles()
    local name = nameBox:GetText():match("^%s*(.-)%s*$")
    local first, second = worn(13), worn(14)
    if not sets or name == "" or not first or not second then
      status:SetText(L["Enter a name and equip two trinkets before saving."])
      return
    end
    sets[name] = { [13] = first, [14] = second }
    nameBox:ClearFocus(); nameBox:SetText("")
    status:SetText(L["Trinket set saved."])
  end)
  setsButton = UI.GoldButton(frame, L["Trinket sets"], 122, 24, nil, 12)
  setsButton:SetPoint("LEFT", saveButton, "RIGHT", 8, 0)
  setsButton:SetScript("OnClick", function(self)
    local sets = profiles()
    local opts = {}
    for name in pairs(sets or {}) do opts[#opts + 1] = { key = name, label = name } end
    table.sort(opts, function(a, b) return a.label < b.label end)
    if #opts == 0 then status:SetText(L["No trinket sets saved."]); return end
    UI.OpenDropDown(self, opts, nil, function(name) equip(sets[name]) end, 180)
  end)
  status = FLT.NewFS(frame, nil, "OVERLAY", "GameFontDisableSmall")
  status:SetPoint("TOPLEFT", 16, -167); status:SetPoint("RIGHT", -16, 0)
  status:SetJustifyH("LEFT")
  frame:SetScript("OnShow", refresh)
  frame:SetScript("OnHide", UI.CloseDropDown)
  local elapsed = 0
  frame:SetScript("OnUpdate", function(_, dt)
    elapsed = elapsed + dt
    if elapsed >= 0.25 then elapsed = 0; refresh() end
  end)
end

function UI.ToggleTrinketManager()
  if not frame then build(); refresh()
  else frame:SetShown(not frame:IsShown()) end
end

local picker
local function showIconChoices(owner, opts, _, onPick)
  if not picker then
    picker = CreateFrame("Frame", nil, UIParent, "BackdropTemplate")
    picker:SetFrameStrata("DIALOG"); picker:SetClampedToScreen(true)
    picker:EnableMouse(true)
    UI.FramedPanel(picker)
    picker.buttons = {}
    picker:RegisterEvent("PLAYER_REGEN_DISABLED")
    picker:SetScript("OnEvent", picker.Hide)
    picker:Hide()
  end
  if picker:IsShown() and picker.owner == owner then picker:Hide(); return end
  picker.owner = owner
  picker:ClearAllPoints(); picker:SetPoint("BOTTOMLEFT", owner, "TOPLEFT", 0, 5)
  picker:SetSize(math.min(#opts, 8) * 38 + 12, math.ceil(#opts / 8) * 38 + 12)
  for i, option in ipairs(opts) do
    local cell = picker.buttons[i]
    if not cell then
      cell = CreateFrame("Button", nil, picker)
      cell:SetSize(34, 34)
      cell:SetPoint("TOPLEFT", 6 + ((i - 1) % 8) * 38, -6 - math.floor((i - 1) / 8) * 38)
      cell:SetNormalTexture(134400)
      cell:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
      cell:SetScript("OnClick", function(self)
        picker:Hide(); GameTooltip:Hide()
        if not InCombatLockdown() then picker.onPick(self.link) end
      end)
      cell:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_TOP")
        GameTooltip:SetHyperlink(self.link)
        GameTooltip:Show()
      end)
      cell:SetScript("OnLeave", function() GameTooltip:Hide() end)
      picker.buttons[i] = cell
    end
    local icon = GetItemInfoInstant and select(5, GetItemInfoInstant(option.key))
    cell.link = option.key
    cell:SetNormalTexture((not FLT.IsSecret(icon) and icon) or 134400)
    cell:Show()
  end
  for i = #opts + 1, #picker.buttons do picker.buttons[i]:Hide() end
  picker.onPick = onPick
  picker:Show()
end

-- The compact bar is opt-in and uses only the player's equipped items.
local bar
local function barSettings()
  local db = OneForAllCharDB
  if type(db) ~= "table" then return end
  db.trinketBar = db.trinketBar or {}
  return db.trinketBar
end

local function applyBarLayout(saved)
  if not bar then return end
  local scale = saved.scale or 1
  bar:SetScale(scale)
  bar:ClearAllPoints()
  bar:SetPoint("CENTER", UIParent, "CENTER", (saved.x or 0) / scale, (saved.y or -175) / scale)
end

local function showBar(saved)
  if not bar then
    bar = CreateFrame("Frame", "Try404TrinketBar", UIParent)
    bar:SetSize(86, 40); applyBarLayout(saved)
    bar:SetMovable(true); bar:SetClampedToScreen(true)
    local icons = {}
    for i, slot in ipairs(slots) do
      local button = CreateFrame("Button", nil, bar, "SecureActionButtonTemplate,BackdropTemplate")
      button:SetSize(40, 40); button:SetPoint("LEFT", (i - 1) * 46, 0)
      UI.FramedPanel(button)
      button.icon = button:CreateTexture(nil, "ARTWORK")
      button.icon:SetPoint("TOPLEFT", 3, -3); button.icon:SetPoint("BOTTOMRIGHT", -3, 3)
      button.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
      button.cooldown = FLT.NewFS(button, nil, "OVERLAY", "GameFontHighlightSmall")
      button.cooldown:SetPoint("CENTER")
      button:SetAttribute("type1", "macro")
      button:SetAttribute("macrotext1", "/use " .. slot)
      button:SetAttribute("shift-type1", "none")
      button:RegisterForClicks("AnyUp", "AnyDown")
      button:RegisterForDrag("LeftButton")
      button:SetScript("OnDragStart", function()
        if not InCombatLockdown() and IsShiftKeyDown() then
          if picker then picker:Hide() end
          bar:StartMoving()
        end
      end)
      button:SetScript("OnDragStop", function()
        if InCombatLockdown() or not bar:IsMovable() then return end
        bar:StopMovingOrSizing()
        local x, y = bar:GetCenter()
        local px, py = UIParent:GetCenter()
        if x and y and px and py then
          local scale = bar:GetScale()
          saved.x, saved.y = x * scale - px, y * scale - py
        end
      end)
      button:HookScript("PostClick", function(self, mouse, down)
        if mouse == "RightButton" and not down and not InCombatLockdown() then
          openBag(self, slot, showIconChoices)
        end
      end)
      button:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_TOP")
        GameTooltip:SetInventoryItem("player", slot)
        GameTooltip:AddLine(L["Left-click: use trinket"], 0.8, 0.8, 0.8)
        GameTooltip:AddLine(L["Right-click: change trinket"], 0.8, 0.8, 0.8)
        GameTooltip:Show()
      end)
      button:SetScript("OnLeave", function() GameTooltip:Hide() end)
      icons[i] = button
    end
    local function update()
      for i, slot in ipairs(slots) do updateSlot(icons[i], slot) end
    end
    local elapsed = 0
    bar:SetScript("OnShow", update)
    bar:SetScript("OnHide", function() if picker then picker:Hide() end end)
    bar:SetScript("OnUpdate", function(_, dt)
      elapsed = elapsed + dt
      if elapsed >= 0.25 then elapsed = 0; update() end
    end)
    update()
  end
  bar:Show()
end

function UI.TrinketBarShown()
  local saved = barSettings()
  return saved and saved.shown == true
end

function UI.SetTrinketBarShown(shown)
  if InCombatLockdown() then return end
  local saved = barSettings()
  if not saved then return end
  saved.shown = shown
  if shown then showBar(saved)
  elseif bar then bar:Hide() end
end

function UI.ToggleTrinketBar()
  UI.SetTrinketBarShown(not UI.TrinketBarShown())
end

function UI.TrinketBarScale()
  local saved = barSettings()
  return saved and saved.scale or 1
end

function UI.SetTrinketBarScale(scale)
  if InCombatLockdown() then return end
  local saved = barSettings()
  if not saved then return end
  saved.scale = scale
  applyBarLayout(saved)
end

function UI.ResetTrinketBarPosition()
  if InCombatLockdown() then return end
  local saved = barSettings()
  if not saved then return end
  saved.x, saved.y = nil, nil
  applyBarLayout(saved)
end

local events = CreateFrame("Frame")
events:RegisterEvent("PLAYER_LOGIN")
events:SetScript("OnEvent", function()
  local db = OneForAllCharDB
  local saved = type(db) == "table" and db.trinketBar
  if saved and saved.shown then showBar(saved) end
end)
