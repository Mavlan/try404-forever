local _, FLT = ...
-- Tile coordinates and approximate encounter locations adapted from Forever Dungeon Routes,
-- Copyright (c) 2026 Checkov23, MIT; see THIRD_PARTY_LICENSES.txt. Texture IDs reference the game client.
do
  local floors = {}
  floors[#floors + 1] = { map = 1029701, bounds = { 0, 0, 1002, 668 }, bosses = {
    { "Zul'Alai", 719.2356, 375.5496 },
    { "Gill", 602.8032, 411.7552 },
    { "Var'Taka", 515.6292, 471.4076 },
    { "Captain Dreadrise", 545.9898, 240.6136 },
    { "Min'loth the Serpent", 200.6004, 337.4068 },
  } }
  floors[#floors + 1] = { map = 1029702, bounds = { 0, 0, 1002, 668 }, bosses = {
    { "Primeval Elemental", 673.2438, 372.6104 },
  } }
  FLT.DUNGEON_MAPS["The Drowned City"] = { floors = floors }
end
do
  local floors = {}
  floors[#floors + 1] = { map = 1030391, bounds = { 0, 0, 1002, 668 }, bosses = {
    { "Slavecrusher Grox", 294.4878, 491.982 },
    { "Twilight Commander Zarmok", 415.83, 478.288 },
    { "War Handler Ashka", 631.1598, 369.6712 },
    { "Nar'gurk", 374.748, 382.43 },
    { "Bossman Toof", 612.5226, 300.266 },
    { "Overlord Mugg", 681.0594, 101.7364 },
  } }
  FLT.DUNGEON_MAPS["Krol'dok Stronghold"] = { floors = floors }
end
do
  local floors = {}
  floors[#floors + 1] = { map = 1029741, bounds = { 0, 0, 1002, 668 }, bosses = {
    { "Impaan the Imprisoner", 431.5614, 475.3488 },
    { "Bonesnout the Unbroken", 639.9774, 385.3692 },
    { "Moontouched Wanderer", 669.336, 450.9 },
  } }
  floors[#floors + 1] = { map = 1029742, bounds = { 0, 0, 1002, 668 }, bosses = {
    { "Withermaw", 234.8688, 318.8364 },
  } }
  floors[#floors + 1] = { map = 1029743, bounds = { 0, 0, 1002, 668 }, bosses = {
    { "Unbound Spirit", 555.8094, 202.4708 },
  } }
  floors[#floors + 1] = { map = 1029744, bounds = { 0, 0, 1002, 668 }, bosses = {
    { "Elder Shaman Bloodmane", 431.5614, 235.7372 },
  } }
  floors[#floors + 1] = { map = 1029745, bounds = { 0, 0, 1002, 668 }, bosses = {
    { "Blackmaw Behemoth", 565.629, 234.7352 },
  } }
  floors[#floors + 1] = { map = 1029746, bounds = { 0, 0, 1002, 668 }, bosses = {
    { "Varrox Bleakhoof", 583.164, 379.4908 },
    { "Gortek the Apprentice", 597.8934, 434.2668 },
  } }
  FLT.DUNGEON_MAPS["Blackmaw Hold"] = { floors = floors }
end
do
  local floors = {}
  floors[#floors + 1] = { map = 1030011, bounds = { 0, 0, 1002, 668 }, bosses = {
    { "Titanosaur", 183.9672, 295.3896 },
    { "Cinder", 158.5164, 450.9 },
    { "Ravasaur Hunters", 640.8792, 254.3076 },
    { "Direhorn Matriarch", 838.5738, 393.1848 },
    { "Thunderhoof", 635.0676, 479.2232 },
    { "Venomridge", 422.7438, 446.9588 },
    { "Bolt", 442.2828, 432.2628 },
    { "Snowtalon", 133.0656, 132.0636 },
    { "Vitrix", 529.3566, 208.3492 },
    { "Nanaya", 734.8668, 380.426 },
    { "King Op", 934.4652, 586.838 },
  } }
  FLT.DUNGEON_MAPS["Shaper's Terrace"] = { floors = floors }
end
