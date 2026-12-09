local _, FLT = ...
-- Minimap tile coordinates and approximate boss locations adapted from Forever Dungeon Routes
-- Copyright (c) 2026 Checkov23, MIT; see THIRD_PARTY_LICENSES.txt. Game textures are referenced by file ID.
local upper = { map = 1029941, bounds = { 0, 0, 1002, 668 }, bosses = {
      { "Tidemistress Ca'zass", 339.5778, 459.6508 },
      { "Overseer Wrex", 651.7008, 224.9156 },
      { "The Questioner", 246.5922, 96.7932 },
  } }
local lower = { map = 1029942, bounds = { 0, 0, 1002, 668 }, bosses = {
      { "Katerina the Cleaner", 381.6618, 356.9792 },
      { "Blazeroar", 659.5164, 473.3448 },
  } }
FLT.DUNGEON_MAPS["Alcaz Prison"] = { floors = { upper, lower } }
