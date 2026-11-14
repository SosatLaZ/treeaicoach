-- 5.2 INTEG fixture: SavedVariables of a 5.1.0 player in the default profile (« sur », one-time migrations up to
-- SAFE_V 5 done). He tried Stats once and switched it off HIMSELF (modChoice); AHDesk / Auction / Annonces / PvPZones
-- are off because 5.1 shipped them off (beta). Used by tests/wow/test_integ52.py (tests/wow/migrate52_scenario.lua).
-- Fake names.
TreeAIDB = {
  profileV = 2, moduleProfile = "sur", safeV = 5, onboarded = true, tour = { done = 999 }, v5hBar = true, gone51 = true,
  modChoice = { Stats = false },
  modules = {
    Stats = { enabled = false },
    Auction = { enabled = false },
    AHDesk = { enabled = false, minNetPa = 3 },
    Annonces = { enabled = false },
    PvPZones = { enabled = false },
    Hunter = { enabled = true, ammoWarn = 400 },
  },
  chars = {
    ["Testeur-Royaume-Test"] = { moduleSettings = {}, modules = {} },
  },
}
