local _, FLT = ...

-- Forever dungeon set 2 rewards, ordered wrist, waist, hands, feet, legs,
-- shoulder, head, chest. Different specializations are different item sets.
-- Item IDs checked against Forever quest reward records; names and set bonuses
-- come from the game client rather than the old Classic set definitions.
local variants = {
  {"MAGE", "all", {226929,226934,226930,226931,226933,226936,226935,226932}},
  {"WARLOCK", "all", {226907,226905,226911,226908,226910,226912,226909,226906}},
  {"PRIEST", "healing", {226949,226948,226950,226952,226946,226951,226947,226945}},
  {"PRIEST", "shadow", {226953,226954,226958,226959,226956,226955,226957,226960}},
  {"DRUID", "balance", {226775,226772,226777,226774,226779,226778,226773,226776}},
  {"DRUID", "feral", {226788,226789,226793,226794,226791,226790,226792,226795}},
  {"DRUID", "tank", {226796,226797,226802,226803,226799,226798,226801,226804}},
  {"DRUID", "restoration", {226782,226780,226784,226781,226787,226785,226786,226783}},
  {"HUNTER", "all", {226885,226888,226883,226881,226882,226884,226887,226886}},
  {"ROGUE", "all", {226830,226832,226828,226831,226827,226826,226829,226825}},
  {"WARRIOR", "damage", {226863,226864,226861,226857,226859,226858,226860,226862}},
  {"WARRIOR", "protection", {226865,226866,226870,226871,226868,226867,226869,226872}},
  {"PALADIN", "holy", {226977,226978,226982,226983,226980,226979,226981,226984}},
  {"PALADIN", "protection", {226985,226986,226990,226991,226988,226987,226989,226992}},
  {"PALADIN", "retribution", {226970,226971,226975,226974,226972,226969,226976,226973}},
  {"SHAMAN", "elemental", {227001,227008,227006,227007,227005,227003,227002,227004}},
  {"SHAMAN", "enhancement", {227017,227018,227022,227023,227020,227019,227021,227024}},
  {"SHAMAN", "restoration", {227009,227010,227014,227015,227012,227011,227013,227016}},
}
local slots = {"Wrist", "Waist", "Hands", "Feet", "Legs", "Shoulder", "Head", "Chest"}
local qualities = {3, 3, 4, 4, 3, 3, 4, 4}
local oldByClass, result = {}, {}
for _, set in ipairs(FLT.ARMORY_SETS or {}) do
  if set.g == "dungeon" and set.sub == "Dungeon Set 2" and set.cls and #set.cls == 1 then
    oldByClass[set.cls[1]] = set
  else
    result[#result + 1] = set
  end
end
for _, variant in ipairs(variants) do
  local class, role, ids = variant[1], variant[2], variant[3]
  local old = oldByClass[class]
  if old then
    local pieces = {}
    for index, id in ipairs(ids) do
      pieces[index] = {id, nil, slots[index], qualities[index], 0, {}}
    end
    result[#result + 1] = {
      id = -ids[1], n = old.n, g = "dungeon", sub = "Dungeon Set 2",
      arm = old.arm, cls = {class}, st = 1, i = pieces, b = {},
      foreverDungeonSet2 = true, role = role,
    }
  end
end
FLT.ARMORY_SETS = result
