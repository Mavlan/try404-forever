local ADDON, FLT = ...
-- 6.12.0-beta6 (user 08.12.2026: "Eine vorbereitungsliste, aehnlich wie crafting list oder skillup helper, der schritt fuer schritt
-- die quests anzeigt fuer einen ausgewaehlten dungeon. damit ich im dungeon selbst dann alle quests habe. Questchains, breadcrump
-- quests ... Man sollte quests aber auch entfernen koennen aus der liste, oder die liste neu erstellen ... kuerzeste weg ... abhaengig
-- von der jetzigen position"; 09:52: "relativ klug ... nicht stur eine quest fertig abarbeiten, sondern immer schritte in der naehe
-- suchen"): the steps to have every quest of a dungeon in the log before you enter it.
-- A step = ONE thing at ONE place: accept a quest, turn a chain step in, or - without a place - do a chain step's objective. Per
-- dungeon quest only its next open step is listed (a turn-in after its accept, chain step 2 after 1; an optional lead-in next to
-- the step after it), so the list is the set of things you can do NOW. Order: your zone first, nearest step first and from there
-- the nearest again; then the other zones of your continent, zone by zone; then the other continent. Travel between zones (flight
-- paths, boats) is not worked out. Nothing runs while the window is closed: events and the position check live only while it shows.
local UI = FLT.UI
local L = FLT.L or setmetatable({}, { __index = function(_, k) return k end })
local QP = {}
FLT.QuestPrep = QP

local W, MAX_H, LOG_MAX = 340, 540, 40 -- (WoW Forever's quest log holds 40 quests, user 08.12.2026)
local GOLD = { 1, 0.82, 0.2 }
local frame, rows, dungeonNow = nil, {}, nil
local function plain(v) if FLT.IsSecret and FLT.IsSecret(v) then return nil end return v end

-- removed quests, per character and dungeon
local function skipped(d, create)
  if type(OneForAllCharDB) ~= "table" then return {} end
  local s = OneForAllCharDB.questPrepSkip
  if type(s) ~= "table" then if not create then return {} end; s = {}; OneForAllCharDB.questPrepSkip = s end
  if type(s[d.key]) ~= "table" then if not create then return {} end; s[d.key] = {} end
  return s[d.key]
end

local function startsInside(q)
  local s = q.starts
  return type(s) == "string" and (s:find(" inside ", 1, true) or s:find("dropped by ", 1, true)) and true or false
end

-- the steps of a dungeon: steps (what to do now), inside (quests that start in the dungeon), later (level too low), removed (count)
function QP.Steps(d)
  local H = UI.DungeonHelpers
  local steps, inside, later, removed = {}, {}, {}, 0
  local have, want = 0, 0 -- of the quests you can have before you enter: how many are in your log (beta22, user: "in log 1/7")
  if not (d and H and H.getDungeonQuestStatus) then return steps, inside, later, removed, have, want end
  local skip = skipped(d)
  -- one step per quest and kind (beta23, user's screenshot 08.12.2026: "Accept: The Wayward Warrior" stood there three times, once
  -- for each dungeon quest it leads to): the later ones only add their quest to the step's list (e.qs)
  local seen = {}
  local function add(e)
    local key = e.kind .. ":" .. tostring(e.id)
    local old = seen[key]
    if old then old.qs[#old.qs + 1] = e.q; return end
    seen[key] = e
    e.qs = { e.q }
    e.inside = e.kind ~= "do" and startsInside({ starts = e.place }) or nil -- taken / turned in inside the dungeon
    steps[#steps + 1] = e
  end
  local function logOf(id) if H.getQuestLogInfo then return H.getQuestLogInfo({ id = id }) end return false, false end
  local function isDone(id) return FLT.IsQuestDone and FLT:IsQuestDone(id) and true or false end
  for _, q in ipairs(d.quests or {}) do
    local s = H.getDungeonQuestStatus(d, q)
    if skip[q.id] then
      if s == "available" or s == "chain" then removed = removed + 1 end
    elseif s == "inlog" or s == "ready" then have = have + 1; want = want + 1
    elseif s == "available" or s == "chain" then
      local open = false
      local chain = FLT.QUEST_PREREQ_CHAINS and FLT.QUEST_PREREQ_CHAINS[q.id] or {}
      -- the chain is under way (a required step done or in the log): a lead-in nobody took is no longer offered
      local started = false
      for _, step in ipairs(chain) do if step.id and not step.optional and (isDone(step.id) or logOf(step.id)) then started = true end end
      for _, step in ipairs(chain) do
        if step.id and step.id ~= q.id and not isDone(step.id) and not (step.optional and started and not logOf(step.id)) then
          local det = FLT.QUEST_PREREQ_DETAILS and FLT.QUEST_PREREQ_DETAILS[step.id] or {}
          local inLog, ready = logOf(step.id)
          local e = { id = step.id, name = step.name, q = q, optional = step.optional }
          if not inLog then e.kind, e.place, e.loc = "accept", det.pickup, FLT:QuestLoc(step.id, det.pickup)
          elseif ready then e.kind, e.place, e.loc = "turnin", det.turnin, FLT:QuestEndLoc(step.id, det.turnin)
          else e.kind, e.text = "do", det.objective end
          -- an optional lead-in nobody took is offered next to the step after it; once taken it is a step like any other
          if not (step.optional and not inLog) then open = true end
          add(e)
          if open then break end
        end
      end
      if open or not startsInside(q) then want = want + 1 end
      if not open then
        if startsInside(q) then inside[#inside + 1] = q
        else add({ id = q.id, name = q.name, q = q, kind = "accept", place = q.starts, loc = FLT:QuestLoc(q.id, q.starts), main = true }) end
      end
    elseif s == "unavailable" and H.getUnavailableReason then
      local why, need = H.getUnavailableReason(q)
      if why == "level" then later[#later + 1] = { q = q, level = need } end
    end
  end
  table.sort(later, function(a, b) return (a.level or 0) < (b.level or 0) end)
  return steps, inside, later, removed, have, want
end

-- where the player is: mapID, x, y (0-100), continent
local function continentOf(mapID)
  local guard = 0
  while mapID and C_Map and C_Map.GetMapInfo and guard < 6 do
    local ok, info = pcall(C_Map.GetMapInfo, mapID)
    if not (ok and info) then return nil end
    if info.mapType == 2 then return mapID end
    mapID = info.parentMapID; guard = guard + 1
  end
end
local function me()
  if not (C_Map and C_Map.GetBestMapForUnit) then return nil end
  local m = plain(C_Map.GetBestMapForUnit("player"))
  local x, y
  if m and C_Map.GetPlayerMapPosition then
    local ok, p = pcall(C_Map.GetPlayerMapPosition, m, "player")
    if ok and p and p.GetXY then x, y = p:GetXY(); x, y = plain(x), plain(y) end
  end
  return m, x and x * 100 or nil, y and y * 100 or nil, continentOf(m)
end
local function mapName(mapID)
  if not (C_Map and C_Map.GetMapInfo) then return "?" end
  local ok, info = pcall(C_Map.GetMapInfo, mapID)
  return ok and info and plain(info.name) or "?"
end

-- the route: steps in the order to do them, with a "zone" field (mapID, or false = no place)
function QP.Route(steps, myMap, mx, my, myCont)
  local here, zones, noPlace, inDungeon = {}, {}, {}, {}
  for _, e in ipairs(steps) do
    local m = e.loc and e.loc.mapID
    if e.inside then inDungeon[#inDungeon + 1] = e
    elseif not m then noPlace[#noPlace + 1] = e
    elseif m == myMap then here[#here + 1] = e
    else zones[m] = zones[m] or {}; table.insert(zones[m], e) end
  end
  local out = {}
  -- my zone: the nearest step, then the nearest from there
  local x, y = mx or 50, my or 50
  while #here > 0 do
    local best, bd
    for i, e in ipairs(here) do
      local dx, dy = (e.loc.x or 50) - x, (e.loc.y or 50) - y
      local dd = dx * dx + dy * dy
      if not bd or dd < bd then best, bd = i, dd end
    end
    local e = table.remove(here, best)
    e.zone, e.dist = myMap, math.sqrt(bd)
    x, y = e.loc.x or x, e.loc.y or y
    out[#out + 1] = e
  end
  -- the other zones: my continent first, the zone with the most steps first; inside a zone along the map (north to south)
  local order = {}
  for m, list in pairs(zones) do order[#order + 1] = { m = m, list = list, near = (continentOf and myCont and continentOf(m) == myCont) and 0 or 1 } end
  table.sort(order, function(a, b)
    if a.near ~= b.near then return a.near < b.near end
    if #a.list ~= #b.list then return #a.list > #b.list end
    return a.m < b.m
  end)
  for _, z in ipairs(order) do
    table.sort(z.list, function(a, b) if (a.loc.y or 0) ~= (b.loc.y or 0) then return (a.loc.y or 0) < (b.loc.y or 0) end return (a.id or 0) < (b.id or 0) end)
    for _, e in ipairs(z.list) do e.zone = z.m; out[#out + 1] = e end
  end
  -- a chain step you are working on (in your log, no place of ours): under its own head, before the steps without a place
  for _, e in ipairs(noPlace) do if e.kind == "do" then e.zone = "log"; out[#out + 1] = e end end
  for _, e in ipairs(noPlace) do if e.kind ~= "do" then e.zone = false; out[#out + 1] = e end end
  for _, e in ipairs(inDungeon) do e.zone = "inside"; out[#out + 1] = e end -- last: you get them on the way through the dungeon
  return out
end

local function logCount()
  if C_QuestLog and C_QuestLog.GetNumQuestLogEntries then local _, n = C_QuestLog.GetNumQuestLogEntries(); return plain(n) or 0 end
  if GetNumQuestLogEntries then local _, n = GetNumQuestLogEntries(); return plain(n) or 0 end
  return 0
end

local KIND = {
  accept = { "Interface\\GossipFrame\\AvailableQuestIcon", "Accept: %s" },
  turnin = { "Interface\\GossipFrame\\ActiveQuestIcon", "Turn in: %s" },
  ["do"] = { "Interface\\GossipFrame\\IncompleteQuestIcon", "Do: %s" },
}
local function N(s) return s end
N"Accept: %s"; N"Turn in: %s"; N"Do: %s" -- (translated where they are shown)

-- who to target at a step: the name before the zone ("Trenton Lighthammer, Tanaris (51.4, 28.8)"); nil for a "do" step / no name
function QP.Who(e)
  if not e or e.kind == "do" or e.inside or type(e.place) ~= "string" then return nil end
  local who = e.place:match("^(.-), ")
  if not who or who == "" then return nil end
  return FLT.Name and FLT.Name(who) or who
end
-- "Target" (beta22, user 08.12.2026: "einen button der den questgeber ins target nimmt und ein gelben marker gibt"): targeting and
-- marking are protected, so ONE secure button lies over the row's star while the mouse is on it (placed by screen position, never
-- anchored to the list or a child of it - the window stays free to move and close in combat; before combat it goes away)
local over
local function overTarget(fake)
  if (InCombatLockdown and InCombatLockdown()) or not fake.who then return end
  if not over then
    over = CreateFrame("Button", "OneForAllQuestPrepTarget", UIParent, "SecureActionButtonTemplate"); over:Hide()
    over:RegisterForClicks("AnyUp", "AnyDown") -- the game's "cast on key down" setting needs both
    over:SetAttribute("type1", "macro")
    local hl = over:CreateTexture(nil, "HIGHLIGHT"); hl:SetAllPoints(); hl:SetColorTexture(1, 0.82, 0.3, 0.25)
    over:SetScript("OnEnter", function(self)
      GameTooltip:SetOwner(self, "ANCHOR_RIGHT"); GameTooltip:AddLine(string.format(L["Target: %s"], self.who or ""), 1, 0.82, 0.2)
      GameTooltip:AddLine(L["Targets the quest giver when it is near you and gives it the yellow star."], 0.9, 0.9, 0.9, true); GameTooltip:Show()
    end)
    over:SetScript("OnLeave", function(self) GameTooltip:Hide(); if not (InCombatLockdown and InCombatLockdown()) then self:Hide() end end)
    if UI.CombatDetach then UI.CombatDetach(over, function() over:Hide() end) end
  end
  local l, b, w, h = fake:GetLeft(), fake:GetBottom(), fake:GetWidth(), fake:GetHeight()
  if not (l and b and w and h) then return end
  local k = (fake:GetEffectiveScale() or 1) / (over:GetEffectiveScale() or 1)
  over:ClearAllPoints(); over:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", l * k, b * k); over:SetSize(w * k, h * k)
  over:SetFrameStrata("FULLSCREEN_DIALOG")
  if over.who ~= fake.who then
    over.who = fake.who
    -- (/cleartarget first: without the quest giver near you nothing is targeted, so the star never lands on something else)
    over:SetAttribute("macrotext1", "/cleartarget\n/targetexact " .. fake.who .. "\n/targetmarker 1")
  end
  over:Show()
end
QP._over = function() return over end -- tests

local function forNames(e)
  local names = {}
  for _, q in ipairs(e.qs or { e.q }) do names[#names + 1] = FLT.Name and FLT.Name(q.name) or q.name end
  return table.concat(names, ", ")
end

local refresh
local function row(i)
  local r = rows[i]
  if r then return r end
  r = CreateFrame("Button", nil, frame.child)
  r.bg = r:CreateTexture(nil, "BACKGROUND"); r.bg:SetAllPoints()
  r.num = FLT.NewFS(r, nil, "OVERLAY", "GameFontDisableSmall"); r.num:SetPoint("TOPLEFT", 3, -5); r.num:SetWidth(16); r.num:SetJustifyH("RIGHT")
  r.icon = r:CreateTexture(nil, "ARTWORK"); r.icon:SetSize(14, 14); r.icon:SetPoint("TOPLEFT", 22, -4)
  r.title = FLT.NewFS(r, nil, "OVERLAY", "GameFontHighlightSmall"); r.title:SetPoint("TOPLEFT", 40, -4)
  r.title:SetPoint("RIGHT", -22, 0); r.title:SetJustifyH("LEFT"); r.title:SetWordWrap(false)
  r.sub = FLT.NewFS(r, nil, "OVERLAY", "GameFontHighlightSmall"); r.sub:SetPoint("TOPLEFT", r.title, "BOTTOMLEFT", 0, -2)
  r.sub:SetJustifyH("LEFT"); r.sub:SetSpacing(2)
  r.x = CreateFrame("Button", nil, r); r.x:SetSize(14, 14); r.x:SetPoint("TOPRIGHT", -3, -4)
  r.x.t = FLT.NewFS(r.x, nil, "OVERLAY", "GameFontDisableSmall"); r.x.t:SetPoint("CENTER"); r.x.t:SetText("x")
  r.x:SetScript("OnEnter", function(self)
    self.t:SetTextColor(1, 0.4, 0.4)
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT"); GameTooltip:AddLine(L["Take this quest off the list"], 1, 1, 1); GameTooltip:Show()
  end)
  r.x:SetScript("OnLeave", function(self) self.t:SetTextColor(0.5, 0.5, 0.5); GameTooltip:Hide() end)
  r.x:SetScript("OnClick", function(self)
    local e = self:GetParent().e
    if e and dungeonNow then
      local skip = skipped(dungeonNow, true)
      for _, q in ipairs(e.qs or { e.q }) do skip[q.id] = true end
      refresh()
    end
  end)
  -- "Map" instead of the coordinates in the text, and "Target" (the star), left of the x
  r.map = CreateFrame("Button", nil, r); r.map:SetSize(18, 18); r.map:SetPoint("TOPRIGHT", -22, -2)
  r.map.icon = r.map:CreateTexture(nil, "ARTWORK"); r.map.icon:SetAllPoints(); FLT.SetTex(r.map.icon, UI.ASSET_ROOT .. "icon_map")
  r.map:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
  r.map:SetScript("OnClick", function(self) local e = self:GetParent().e; if e and e.loc and FLT.ShowOnMap then FLT:ShowOnMap(e.loc) end end)
  r.map:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT"); GameTooltip:AddLine(L["Map"], 1, 0.82, 0.2)
    GameTooltip:AddLine(L["Click: show the place on the map"], 0.9, 0.9, 0.9); GameTooltip:Show()
  end)
  r.map:SetScript("OnLeave", function() GameTooltip:Hide() end)
  -- a step you are working on: opens it in the quest log, where the game shows where to go (beta28, user 08.12.2026)
  r.log = CreateFrame("Button", nil, r); r.log:SetSize(18, 18); r.log:SetPoint("TOPRIGHT", -22, -2)
  r.log.icon = r.log:CreateTexture(nil, "ARTWORK"); r.log.icon:SetAllPoints(); r.log.icon:SetTexture("Interface\\QuestFrame\\UI-QuestLog-BookIcon")
  r.log:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
  r.log:SetScript("OnClick", function(self)
    local e = self:GetParent().e
    if e and FLT.OpenQuestInLog then FLT.OpenQuestInLog(e.id, FLT.Name and FLT.Name(e.name) or e.name) end
  end)
  r.log:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT"); GameTooltip:AddLine(L["Open in quest log"], 1, 0.82, 0.2); GameTooltip:Show()
  end)
  r.log:SetScript("OnLeave", function() GameTooltip:Hide() end)
  r.tgt = CreateFrame("Button", nil, r); r.tgt:SetSize(18, 18); r.tgt:SetPoint("RIGHT", r.map, "LEFT", -4, 0)
  r.tgt.icon = r.tgt:CreateTexture(nil, "ARTWORK"); r.tgt.icon:SetPoint("TOPLEFT", 2, -2); r.tgt.icon:SetPoint("BOTTOMRIGHT", -2, 2)
  r.tgt.icon:SetTexture("Interface\\TargetingFrame\\UI-RaidTargetingIcon_1")
  r.tgt:SetScript("OnEnter", function(self)
    overTarget(self)
    if InCombatLockdown and InCombatLockdown() then
      GameTooltip:SetOwner(self, "ANCHOR_RIGHT"); GameTooltip:AddLine(L["Not in combat"], 1, 0.4, 0.4); GameTooltip:Show()
    end
  end)
  r.tgt:SetScript("OnLeave", function() GameTooltip:Hide() end)
  local hl = r:CreateTexture(nil, "HIGHLIGHT"); hl:SetAllPoints(); hl:SetColorTexture(1, 0.82, 0.3, 0.06)
  -- the dungeon swirl, behind the head of the steps you take inside the dungeon (beta24, user 08.12.2026)
  r.door = r:CreateTexture(nil, "ARTWORK"); r.door:SetSize(16, 16)
  r.hasDoor = r.door.SetAtlas and pcall(r.door.SetAtlas, r.door, "dungeon") or false
  r.door:Hide()
  -- a click opens the quest in OneForAll (beta24, user 08.12.2026: "der klick auf die quest sollte unser addon bei der quest oeffnen")
  r:SetScript("OnClick", function(self)
    local e = self.e
    if e and dungeonNow and UI.OpenDungeon then UI.OpenDungeon(dungeonNow, nil, "quests", e.q.id) end
  end)
  r:SetScript("OnEnter", function(self)
    local e = self.e
    if not e then return end
    GameTooltip:SetOwner(self, "ANCHOR_LEFT")
    GameTooltip:AddLine(FLT.Name and FLT.Name(e.name) or e.name, 1, 0.82, 0.2)
    if not e.main then GameTooltip:AddLine(string.format(L["A step towards: %s"], forNames(e)), 0.8, 0.8, 0.8, true) end
    if e.inside then GameTooltip:AddLine(L["Starts inside the dungeon."], 0.4, 0.8, 1) end
    GameTooltip:AddLine(L["Click: open the quest in OneForAll"], 0.6, 0.6, 0.6)
    if e.optional then GameTooltip:AddLine(L["Optional: a lead-in. You can take the next step without it."], 0.6, 0.85, 1, true) end
    GameTooltip:Show()
  end)
  r:SetScript("OnLeave", function() GameTooltip:Hide() end)
  rows[i] = r
  return r
end

refresh = function()
  if not (frame and frame:IsShown() and dungeonNow) then return end
  local d = dungeonNow
  frame.title:SetText(string.format(L["Quest preparation: %s"], FLT.DungeonName and FLT.DungeonName(d.name) or d.name))
  local steps, inside, later, removed, inLog, want = QP.Steps(d)
  frame.inlog:SetText(string.format(L["In your log: %d / %d"], inLog, want))
  local myMap, mx, my, myCont = me()
  local route = QP.Route(steps, myMap, mx, my, myCont)
  local w = W - 44
  local y, i, n, lastZone = 0, 0, 0, nil
  local function header(text, door)
    i = i + 1
    local r = row(i)
    r.e = nil; r.bg:SetColorTexture(0, 0, 0, 0)
    r.num:SetText(""); r.icon:Hide(); r.x:Hide(); r.sub:Hide(); r.map:Hide(); r.tgt:Hide(); r.door:Hide(); r.log:Hide()
    r.title:ClearAllPoints(); r.title:SetPoint("TOPLEFT", 4, -4); r.title:SetPoint("RIGHT", -4, 0)
    r.title:SetText(text); r.title:SetTextColor(GOLD[1], GOLD[2], GOLD[3])
    if door and r.hasDoor then
      r.door:ClearAllPoints(); r.door:SetPoint("LEFT", r, "TOPLEFT", 4 + math.min(w - 26, (r.title:GetStringWidth() or 0) + 5), -11); r.door:Show()
    end
    r:EnableMouse(false)
    r:ClearAllPoints(); r:SetPoint("TOPLEFT", 0, -y); r:SetSize(w, 20); r:Show()
    y = y + 20
  end
  for _, e in ipairs(route) do
    if e.zone ~= lastZone then
      lastZone = e.zone
      header(e.zone == false and L["Without a place on the map"] or e.zone == "log" and L["In your quest log (chain)"]
        or e.zone == "inside" and ((FLT.DungeonName and FLT.DungeonName(d.name) or d.name) .. "  |cff8a8a8a" .. L["collect in the dungeon"] .. "|r") or ((e.zone == myMap and (L["Here"] .. ": ") or "") .. mapName(e.zone)), e.zone == "inside")
    end
    i = i + 1; n = n + 1
    local r = row(i)
    local k = KIND[e.kind]
    r.e = e; r.bg:SetColorTexture(1, 1, 1, 0.045); r:EnableMouse(true)
    r.num:SetText(n .. "."); r.icon:SetTexture(k[1]); r.icon:Show(); r.x:Show()
    r.tgt.who = QP.Who(e)
    local map = e.loc ~= nil and not e.inside
    local log = e.kind == "do"
    r.log:SetShown(log); r.log:ClearAllPoints(); r.log:SetPoint("TOPRIGHT", map and -44 or -22, -2)
    r.map:SetShown(map); r.tgt:SetShown(r.tgt.who ~= nil); r.door:Hide()
    r.tgt:ClearAllPoints(); r.tgt:SetPoint("TOPRIGHT", map and -44 or -22, -2)
    r.title:ClearAllPoints(); r.title:SetPoint("TOPLEFT", 40, -4); r.title:SetPoint("RIGHT", -22 - (map and 22 or 0) - ((r.tgt.who or log) and 22 or 0), 0)
    r.title:SetText(string.format(L[k[2]], FLT.Name and FLT.Name(e.name) or e.name) .. (e.optional and (" |cff99d9ff(" .. L["optional"] .. ")|r") or ""))
    r.title:SetTextColor(0.95, 0.92, 0.82)
    local sub = e.kind == "do" and (e.text and (FLT.Name and FLT.Name(e.text) or e.text)) or (e.place and (FLT.PlaceText and FLT.PlaceText(e.place) or e.place))
    if sub and e.loc and e.kind ~= "do" then sub = sub:gsub("%s*%(%-?[%d%.]+, %-?[%d%.]+%)$", "") end -- the Map button shows the place
    if not e.main then sub = (sub and (sub .. "\n") or "") .. "|cff808080" .. string.format(L["for: %s"], forNames(e)) .. "|r" end
    r.sub:SetWidth(w - 46); r.sub:SetText(sub or ""); r.sub:SetShown(sub ~= nil and sub ~= ""); r.sub:SetTextColor(0.72, 0.72, 0.72)
    local h = 22 + ((sub and sub ~= "") and ((r.sub:GetStringHeight() or 12) + 4) or 0)
    r:ClearAllPoints(); r:SetPoint("TOPLEFT", 0, -y); r:SetSize(w, h); r:Show()
    y = y + h + 4
  end
  for k = i + 1, #rows do rows[k]:Hide() end
  frame.child:SetHeight(math.max(1, y))
  -- the foot: quest log, what starts inside, what comes with a higher level, removed quests
  local foot = {}
  local have, need = logCount(), 0
  for _, e in ipairs(steps) do if e.kind == "accept" and e.main then need = need + 1 end end
  need = need + #inside
  foot[#foot + 1] = string.format(L["Quest log: %d / %d"], have, LOG_MAX)
    .. ((have + need > LOG_MAX) and ("  |cffff6060" .. string.format(L["%d places short for all quests"], have + need - LOG_MAX) .. "|r") or "")
  if #inside > 0 then
    local names = {}
    for _, q in ipairs(inside) do names[#names + 1] = FLT.Name and FLT.Name(q.name) or q.name end
    foot[#foot + 1] = "|cff66ccff" .. L["Start inside the dungeon:"] .. "|r " .. table.concat(names, ", ")
  end
  if #later > 0 then
    local names = {}
    for k = 1, math.min(4, #later) do names[#names + 1] = (FLT.Name and FLT.Name(later[k].q.name) or later[k].q.name) .. " (" .. tostring(later[k].level) .. ")" end
    foot[#foot + 1] = "|cff909090" .. L["With a higher level:"] .. " " .. table.concat(names, ", ") .. (#later > 4 and " ..." or "") .. "|r"
  end
  frame.foot:SetText(table.concat(foot, "\n"))
  frame.empty:SetShown(n == 0)
  frame.rebuild:SetShown(removed > 0)
  if removed > 0 then frame.rebuild:SetLabel(string.format(L["Rebuild list (%d removed)"], removed)) end
  local footH = (frame.foot:GetStringHeight() or 14) + (removed > 0 and 30 or 0) + 14
  frame.scroll:ClearAllPoints(); frame.scroll:SetPoint("TOPLEFT", 12, -60); frame.scroll:SetPoint("BOTTOMRIGHT", -30, footH + 4)
  local fh = math.max(150, math.min(MAX_H, y + 68 + footH + (n == 0 and 40 or 0)))
  frame:SetHeight(fh)
  -- the scroll bar only while there is something to scroll (user 08.12.2026: "ein scrollbalken aber man kann nicht scrollen")
  local scrolls = y - 4 > fh - 64 - footH
  local bar = frame.scroll.ScrollBar
  if type(bar) == "table" and bar.SetShown then bar:SetShown(scrolls) end
  if not scrolls and frame.scroll.SetVerticalScroll then frame.scroll:SetVerticalScroll(0) end
end
QP._refresh = function() refresh() end -- tests

local due
local function soon()
  if due or not (C_Timer and C_Timer.After) then return end
  due = true
  C_Timer.After(0.5, function() due = nil; refresh() end)
end

local function create()
  frame = CreateFrame("Frame", "OneForAllQuestPrep", UIParent)
  frame:SetSize(W, 300); frame:SetFrameStrata("FULLSCREEN"); frame:SetClampedToScreen(true)
  frame:SetMovable(true); frame:EnableMouse(true); frame:RegisterForDrag("LeftButton")
  local pos = OneForAllDB and OneForAllDB.questPrepPos
  if type(pos) == "table" then frame:SetPoint(pos[1], UIParent, pos[2], pos[3], pos[4]) else frame:SetPoint("LEFT", 60, 0) end
  frame:SetScript("OnDragStart", frame.StartMoving)
  frame:SetScript("OnDragStop", function(self)
    self:StopMovingOrSizing()
    local p, _, rp, x, y = self:GetPoint(1)
    if type(OneForAllDB) == "table" then OneForAllDB.questPrepPos = { p, rp, x, y } end
  end)
  UI.FramedPanel(frame)
  for _, t in ipairs(UI.OrnateFrame(frame, frame, 16, 3, "OVERLAY", 4)) do t:SetVertexColor(FLT.SkinC(1, 1, 1, 1)) end
  local close = UI.CloseButton(frame); close:SetPoint("TOPRIGHT", -12, -12)
  frame.title = FLT.NewFS(frame, nil, "OVERLAY", "GameFontNormal"); frame.title:SetPoint("TOPLEFT", 18, -15)
  frame.title:SetPoint("RIGHT", -40, 0); frame.title:SetJustifyH("LEFT"); frame.title:SetWordWrap(false)
  frame.title:SetTextColor(FLT.TextC(GOLD[1], GOLD[2], GOLD[3]))
  local sf = FLT.SkinBlizz(CreateFrame("ScrollFrame", nil, frame, "UIPanelScrollFrameTemplate"))
  frame.inlog = FLT.NewFS(frame, nil, "OVERLAY", "GameFontHighlightSmall"); frame.inlog:SetPoint("TOPLEFT", 18, -38)
  frame.inlog:SetTextColor(0.75, 0.75, 0.75)
  sf:SetPoint("TOPLEFT", 12, -60); sf:SetPoint("BOTTOMRIGHT", -30, 60)
  local child = CreateFrame("Frame", nil, sf); child:SetSize(W - 44, 1); sf:SetScrollChild(child)
  frame.scroll, frame.child = sf, child
  frame.empty = FLT.NewFS(frame, nil, "OVERLAY", "GameFontHighlightSmall"); frame.empty:SetPoint("TOPLEFT", 18, -66)
  frame.empty:SetPoint("RIGHT", -18, 0); frame.empty:SetJustifyH("LEFT")
  frame.empty:SetText(L["Nothing left to fetch: you have every quest of this dungeon you can take before you enter."])
  frame.foot = FLT.NewFS(frame, nil, "OVERLAY", "GameFontHighlightSmall"); frame.foot:SetPoint("BOTTOMLEFT", 18, 14)
  frame.foot:SetPoint("RIGHT", -18, 0); frame.foot:SetJustifyH("LEFT"); frame.foot:SetSpacing(3)
  frame.rebuild = UI.GoldButton(frame, L["Rebuild list (%d removed)"], 200, 22, nil, 11)
  frame.rebuild:SetPoint("BOTTOMLEFT", frame.foot, "TOPLEFT", -2, 8)
  frame.rebuild:SetScript("OnClick", function()
    if dungeonNow and type(OneForAllCharDB) == "table" and type(OneForAllCharDB.questPrepSkip) == "table" then OneForAllCharDB.questPrepSkip[dungeonNow.key] = nil end
    refresh()
  end)
  -- alive only while it shows: the quest log, the zone, and every 5 seconds where you stand (the order follows you)
  local ev = CreateFrame("Frame", nil, frame)
  -- made to get ready BEFORE the dungeon: it closes when you enter one (beta25, user 08.12.2026)
  ev:SetScript("OnEvent", function()
    local inside, kind = false, nil
    if IsInInstance then inside, kind = IsInInstance() end
    if inside and (kind == "party" or kind == "raid") then frame:Hide() else soon() end
  end)
  local ticker
  frame:SetScript("OnShow", function()
    for _, e in ipairs({ "QUEST_LOG_UPDATE", "QUEST_ACCEPTED", "QUEST_TURNED_IN", "ZONE_CHANGED_NEW_AREA", "PLAYER_ENTERING_WORLD", "PLAYER_LEVEL_UP" }) do pcall(ev.RegisterEvent, ev, e) end
    if C_Timer and C_Timer.NewTicker and not ticker then
      local lm, lx, ly
      ticker = C_Timer.NewTicker(5, function()
        if not frame:IsShown() then return end
        local m, x, y = me()
        x, y = x and math.floor(x + 0.5), y and math.floor(y + 0.5)
        if m ~= lm or x ~= lx or y ~= ly then lm, lx, ly = m, x, y; refresh() end -- (only when you moved)
      end)
    end
  end)
  frame:SetScript("OnHide", function()
    if over and not (InCombatLockdown and InCombatLockdown()) then over:Hide() end
    ev:UnregisterAllEvents()
    if ticker then ticker:Cancel(); ticker = nil end
  end)
  frame:Hide()
end

-- opens the list for a dungeon (again on the same dungeon: closes it)
function QP.Open(d)
  if not d then return end
  if not frame then create() end
  if frame:IsShown() and dungeonNow == d then frame:Hide(); return end
  dungeonNow = d
  frame:Show(); refresh()
end
QP._frame = function() return frame end -- tests
