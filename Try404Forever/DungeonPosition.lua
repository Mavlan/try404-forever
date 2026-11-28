local _, FLT = ...
-- Experimental shared range locator. Data below is the only dungeon-specific part.
-- Flight node positions are game data (TaxiNodes DB2); dimensions are in yards.
-- Try404 independent experimental solver. Ranges retain their own timestamps.
local function linear(m,b,n)
 for k=1,n do
  local p=k;for i=k+1,n do if math.abs(m[i][k])>math.abs(m[p][k]) then p=i end end
  if math.abs(m[p][k])<1e-9 then return end
  m[k],m[p]=m[p],m[k];b[k],b[p]=b[p],b[k]
  local v=m[k][k];for j=k,n do m[k][j]=m[k][j]/v end;b[k]=b[k]/v
  for i=1,n do if i~=k then local q=m[i][k];for j=k,n do m[i][j]=m[i][j]-q*m[k][j] end;b[i]=b[i]-q*b[k] end end
 end
 return b
end
local function solveRanges(samples,now,initial,estimateVelocity)
 local n=estimateVelocity and 5 or 3
 local v={initial[1],initial[2],initial[3],initial[4] or 0,initial[5] or 0}
 for step=1,5 do
  local matrix,rhs={},{};for i=1,n do matrix[i]={};rhs[i]=0;for j=1,n do matrix[i][j]=0 end end
  for _,s in ipairs(samples) do
   local dt=s.t-now;local x=v[1]+v[4]*dt-s.a[2];local y=v[2]+v[5]*dt-s.a[3];local z=v[3]-s.a[4]
   local distance=math.sqrt(x*x+y*y+z*z)
   if distance<1 then return end
   local e=s.d-distance;local j={x/distance,y/distance,z/distance,(x/distance)*dt,(y/distance)*dt}
   local weight=1/(1+math.max(0,-dt)*0.5)
   if math.abs(e)>30 then weight=weight*30/math.abs(e) end
   for a=1,n do rhs[a]=rhs[a]+weight*j[a]*e;for b=1,n do matrix[a][b]=matrix[a][b]+weight*j[a]*j[b] end end
  end
  -- Small regularization avoids a singular velocity fit while the window fills.
  if n==5 then matrix[4][4]=matrix[4][4]+.002;matrix[5][5]=matrix[5][5]+.002 end
  local delta=linear(matrix,rhs,n);if not delta then return end
  for i=1,n do v[i]=v[i]+delta[i] end
 end
 local err=0
 for _,s in ipairs(samples) do local dt=s.t-now;local dx=v[1]+v[4]*dt-s.a[2];local dy=v[2]+v[5]*dt-s.a[3];local dz=v[3]-s.a[4];local e=math.sqrt(dx*dx+dy*dy+dz*dz)-s.d;err=err+e*e end
 return v,math.sqrt(err/#samples)
end

-- Independent six-beacon locator; pure calculation, no game-frame side effects.
local Engine={};Engine.__index=Engine
local function createLocator(nodes,initial,seeds)
 return setmetatable({nodes=nodes,initial=initial,seeds=seeds,readings={},position=nil,vx=0,vy=0,moving=false,epoch=0},Engine)
end
function Engine:motion(moving,t)
 if self.moving~=moving then
  self.moving=moving;self.epoch=t;self.vx=0;self.vy=0
  for _,r in pairs(self.readings) do r.old=nil;r.oldTime=nil end
 end
end
function Engine:ingest(id,d,t,speed)
 local a=self.nodes[id];if not a or type(d)~="number" or d<=0 then return false end
 local p=self.position
 if p then
  local age=math.min(math.max(t-p.t,0),.35)
  local dx=p.x+self.vx*age-a[2];local dy=p.y+self.vy*age-a[3];local dz=p.z-a[4]
  local predicted=math.sqrt(dx*dx+dy*dy+dz*dz)
  if math.abs(d-predicted)>math.max(16,(speed or 0)*2+10) then return false end
 end
 local r=self.readings[id] or {};self.readings[id]=r
 if r.t and r.t>=self.epoch and t-r.t<3 then r.old,r.oldTime=r.d,r.t else r.old,r.oldTime=nil,nil end
 r.a,r.d,r.t=a,d,t
 if p and self.moving then
  local xx,xy,yy,bx,by,count=0,0,0,0,0,0
  for _,q in pairs(self.readings) do
   if q.old and q.t-q.oldTime>.08 and t-q.t<2.2 then
    local dx=p.x-q.a[2];local dy=p.y-q.a[3];local dz=p.z-q.a[4];local range=math.sqrt(dx*dx+dy*dy+dz*dz)
    if range>0 then
     local ux,uy=dx/range,dy/range;local rate=(q.d-q.old)/(q.t-q.oldTime)
     xx=xx+ux*ux;xy=xy+ux*uy;yy=yy+uy*uy;bx=bx+ux*rate;by=by+uy*rate;count=count+1
    end
   end
  end
  local det=xx*yy-xy*xy
  if count>=2 and det>0.0001 then
   local vx=(bx*yy-by*xy)/det;local vy=(by*xx-bx*xy)/det
   local v=math.sqrt(vx*vx+vy*vy);local cap=math.max(3,(speed or 0)*1.6+2)
   if v<=cap then self.vx=self.vx*.35+vx*.65;self.vy=self.vy*.35+vy*.65 end
  end
 else self.vx,self.vy=0,0 end
 local samples={}
 for _,q in pairs(self.readings) do
  if t-q.t<2.4 and (self.moving or q.t>=self.epoch) then
   local corrected=q.d
   if p and self.moving then
    local dx=p.x-q.a[2];local dy=p.y-q.a[3];local dz=p.z-q.a[4];local range=math.sqrt(dx*dx+dy*dy+dz*dz)
    if range>0 then corrected=corrected+(dx*self.vx+dy*self.vy)/range*(t-q.t) end
   end
   samples[#samples+1]={a=q.a,d=corrected,t=t}
  end
 end
 if #samples<4 then return true end
 local initial=p and {p.x+self.vx*math.min(t-p.t,.3),p.y+self.vy*math.min(t-p.t,.3),p.z,0,0} or {self.initial[1],self.initial[2],self.initial[3],0,0}
 local fit,err=solveRanges(samples,t,initial,false)
 -- With no established position, the selected Scarlet wing may be wrong.
 -- Try each wing's entrance and choose the fit that matches the actual ranges.
 if not p and self.seeds then
  for _,seed in ipairs(self.seeds) do
   local candidate,ce=solveRanges(samples,t,seed,false)
   if candidate and ce and (not err or ce<err) then fit,err=candidate,ce end
  end
 end
 if not fit or err>8 or fit[1]~=fit[1] or math.abs(fit[3])>4000 then return true end
 if p then
  local diff=math.sqrt((fit[1]-p.x)^2+(fit[2]-p.y)^2);local limit=math.max(8,(speed or 0)*math.max(t-p.t,.25)*2+5)
  if diff>limit then return true end
 end
 self.position={x=fit[1],y=fit[2],z=fit[3],t=t,residual=err};return true
end
function Engine:get(t)
 local p=self.position;if not p or t-p.t>3 then return end
 local dt=self.moving and math.min(math.max(t-p.t,0),.25) or 0
 return p.x+self.vx*dt,p.y+self.vy*dt,p.z,t-p.t,p.residual
end

local scarletNodes={
  {4,-10628.889648438,1036.6800537109,34.06000137329},
  {5,-9429.099609375,-2231.3999023438,68.65000152588},
  {6,-4821.7797851562,-1155.4399414062,502.20999145508},
  {7,-3792.2600097656,-783.28997802734,9.06000041962},
  {10,478.85998535156,1536.5899658203,131.32000732422},
  {11,1568.62,267.97,-43.1},
}
local config={
 smgy={instance=189,initial={1702,1063,20},nodes=scarletNodes},
 smarm={instance=189,initial={1608.07,-318.93,20},nodes=scarletNodes},
 smlib={instance=189,initial={253.67,-206.63,20},nodes=scarletNodes},
 smcath={instance=189,initial={853.17,1319.17,20},nodes=scarletNodes},
}
local scarletSeeds={config.smgy.initial,config.smarm.initial,config.smlib.initial,config.smcath.initial}
-- Reuse the solver for single-wing dungeons with a matching map and instance.
-- Shared instance IDs stay opt-in until their wings can be distinguished safely.
local instanceCounts={}
for _,d in ipairs(FLT.DUNGEONS or {}) do
 if not d.raid and d.instanceID and FLT.DUNGEON_MAPS and FLT.DUNGEON_MAPS[d.name] then
  instanceCounts[d.instanceID]=(instanceCounts[d.instanceID] or 0)+1
 end
end
for _,d in ipairs(FLT.DUNGEONS or {}) do
 local m=FLT.DUNGEON_MAPS and FLT.DUNGEON_MAPS[d.name]
 if not config[d.key] and not d.raid and d.instanceID and instanceCounts[d.instanceID]==1 and m and m.map==d.instanceID and m.bounds and not m.floors then
  local b=m.bounds
  local u=m.entrance and m.entrance[1] or (b[1]+b[3])/2
  local v=m.entrance and m.entrance[2] or (b[2]+b[4])/2
  config[d.key]={instance=d.instanceID,initial={51200/3-v,51200/3-u,20},nodes=scarletNodes}
 end
end
local driver=CreateFrame("Frame");driver:Hide()
local owner,key,report,locator,cfg,index,switched,lastID,lastDistance,saved,heading
local nav=FLT.DungeonPosition or {};FLT.DungeonPosition=nav
function nav.Supports(d) return d and config[d.key] ~= nil or false end
local detectedKey,detectedSince,detectedAt
function nav.GetDetectedDungeon()
 if detectedKey and detectedAt and GetTime and GetTime()-detectedAt<3 and detectedSince and detectedAt-detectedSince>=0.5 then
  for _,d in ipairs(FLT.DUNGEONS or {}) do if d.key==detectedKey then return d end end
 end
end
local function read(fn,...)
 if type(fn)~="function" then return end
 local ok,a,b=pcall(fn,...);if ok then return a,b end
end
local function ownPin()
 local k,id=read(C_SuperTrack and C_SuperTrack.GetSuperTrackedMapPin)
 return k==2 and cfg and cfg.nodes[index] and id==cfg.nodes[index][1]
end
local function snapshot()
 local c=C_SuperTrack;local state={}
 if not (c.IsSuperTrackingUserWaypoint and c.IsSuperTrackingQuest and c.IsSuperTrackingMapPin and c.IsSuperTrackingAnything) then return nil end
 if read(c.IsSuperTrackingUserWaypoint) then state.type="waypoint"
 elseif read(c.IsSuperTrackingQuest) then state.type="quest";state.id=read(c.GetSuperTrackedQuestID)
 elseif read(c.IsSuperTrackingMapPin) then state.type="pin";state.kind,state.id=read(c.GetSuperTrackedMapPin)
 elseif read(c.IsSuperTrackingAnything) then return nil
 else state.type="none" end
 return state
end
local function restore()
 if not ownPin() or not saved then return end
 local c=C_SuperTrack
 if saved.type=="waypoint" and c.SetSuperTrackedUserWaypoint then pcall(c.SetSuperTrackedUserWaypoint,true)
 elseif saved.type=="quest" and saved.id and c.SetSuperTrackedQuestID then pcall(c.SetSuperTrackedQuestID,saved.id)
 elseif saved.type=="pin" and saved.kind and saved.id then pcall(c.SetSuperTrackedMapPin,saved.kind,saved.id)
 elseif saved.type=="none" and c.ClearAllSuperTracked then pcall(c.ClearAllSuperTracked) end
end
function nav.Stop(who,restoreTracking)
 if not owner or (who and who~=owner) then return end
 driver:Hide();if restoreTracking~=false then restore() end
 local cb=report;owner,key,report,locator,cfg,index,switched,lastID,lastDistance,saved,heading=nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil
 if cb then pcall(cb,nil) end
end
function nav.Start(who,d,cb)
 if owner and key==d.key then
  -- Move the existing live fix between the large and small map widgets.
  owner,report=who,cb
  return true
 end
 if owner then nav.Stop(nil,true) end
 local c=config[d and d.key];if not c or not IsInInstance or not GetInstanceInfo then return false end
 local inside,kind=IsInInstance();local _,_,_,_,_,_,_,id=GetInstanceInfo()
 if not inside or kind~="party" or id~=c.instance then return false end
 if FLT.FindCurrentDungeon then
  local current,certain=FLT.FindCurrentDungeon()
  if certain and current and current.key~=d.key then return false end
 end
 if not(C_SuperTrack and C_SuperTrack.SetSuperTrackedMapPin and C_SuperTrack.GetSuperTrackedMapPin and C_Navigation and C_Navigation.GetDistance and GetTime) then return false end
 if DungeonNavLocator and DungeonNavLocator.IsRunning and DungeonNavLocator.IsRunning() then return false end
 local state=snapshot();if not state then return false end
 local nodes={};for _,a in ipairs(c.nodes) do nodes[a[1]]=a end
 local l=createLocator(nodes,c.initial,c.instance==189 and scarletSeeds or nil)
 owner,key,report,locator,cfg,index,saved=who,d.key,cb,l,c,1,state
 local ok=pcall(C_SuperTrack.SetSuperTrackedMapPin,2,c.nodes[1][1]);if not ok then nav.Stop(who,true);return false end
 switched=GetTime();lastID=nil;lastDistance=nil;heading=nil;driver:Show();return true
end
local function advance(now)
 index=index%#cfg.nodes+1
 local ok=pcall(C_SuperTrack.SetSuperTrackedMapPin,2,cfg.nodes[index][1])
 if not ok then nav.Stop(owner,true);return end
 switched=now
end
driver:SetScript("OnUpdate",function(_,dt)
 if not owner then return end
 local inside,kind=IsInInstance();local _,_,_,_,_,_,_,id=GetInstanceInfo()
 -- Keep the locator warm while the map is closed; release tracking on exit.
 if not inside or kind~="party" or id~=cfg.instance then detectedKey,detectedSince,detectedAt=nil,nil,nil;nav.Stop(owner,true);return end
 local now=GetTime();local speed=read(GetUnitSpeed,"player") or 0
 if type(speed)~="number" or (issecretvalue and issecretvalue(speed)) then speed=0 end
 locator:motion(speed>.05,now)
 -- Facing is unavailable in instances; velocity can provide travel direction.
 if speed>1.5 and math.atan2 then
  local vx,vy=locator.vx or 0,locator.vy or 0
  if vx*vx+vy*vy>2.25 then heading=math.atan2(vy,vx) end
 end
 local x,y,z=locator:get(now)
 if x and id==189 then
  local u,v=51200/3-y,51200/3-x
  local found
  for _,d in ipairs(FLT.DUNGEONS or {}) do
   if config[d.key] and FLT.DUNGEON_MAPS and FLT.DUNGEON_MAPS[d.name] then
    local b=FLT.DUNGEON_MAPS[d.name].bounds
    if b and u>=b[1] and u<=b[3] and v>=b[2] and v<=b[4] then found=d.key;break end
   end
  end
  if found then
   if detectedKey~=found then detectedKey,detectedSince=found,now end
   detectedAt=now
  end
 end
 if report and (not owner.IsVisible or owner:IsVisible()) then
  if x then pcall(report,51200/3-y,51200/3-x,z,heading) else pcall(report,nil) end
 end
 if not ownPin() then nav.Stop(owner,false);return end
 local wait=now-switched;if wait<(locator.position and .08 or .30) then return end
 local d=read(C_Navigation.GetDistance)
 local valid=type(d)=="number" and not(issecretvalue and issecretvalue(d)) and d>0
 if valid and lastDistance and lastID~=cfg.nodes[index][1] and math.abs(d-lastDistance)<.25 and wait<.8 then return end
 if valid and locator.position and lastID and wait<.8 then
  local prev;for _,a in ipairs(cfg.nodes) do if a[1]==lastID then prev=a;break end end
  if prev then
   local p=locator.position
   local function range(a) local dx=p.x-a[2];local dy=p.y-a[3];local dz=p.z-a[4];return math.sqrt(dx*dx+dy*dy+dz*dz) end
   if math.abs(d-range(prev))+2<math.abs(d-range(cfg.nodes[index])) then return end
  end
 end
 if valid then
  local accepted=locator:ingest(cfg.nodes[index][1],d,now,speed)
  if accepted then lastID,lastDistance=cfg.nodes[index][1],d elseif wait<.8 then return end
 elseif wait<.8 then return end
 advance(now)
end)

-- Restore the player's prior navigation before logout or a UI reload.
driver:RegisterEvent("PLAYER_LOGOUT")
driver:RegisterEvent("PLAYER_ENTERING_WORLD")
driver:SetScript("OnEvent",function(_,event)
 if event=="PLAYER_LOGOUT" then if owner then nav.Stop(owner,true) end;return end
 -- All four wings share ID 189; an instance transition must discard old samples.
 detectedKey,detectedSince,detectedAt=nil,nil,nil
 if owner then
  local previousOwner,previousReport=owner,report
  local previousDungeon
  for _,d in ipairs(FLT.DUNGEONS or {}) do if d.key==key then previousDungeon=d;break end end
  nav.Stop(previousOwner,true)
  if previousDungeon and C_Timer and C_Timer.After then
   C_Timer.After(0,function()
    if not owner and previousOwner and previousOwner.IsVisible and previousOwner:IsVisible() then
     nav.Start(previousOwner,previousDungeon,previousReport)
    end
   end)
  end
 end
end)
