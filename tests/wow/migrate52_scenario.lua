-- Scenario 5.2 INTEG — migration of an existing 5.1 player (tests/wow/fixtures/sv51_default_sv.lua): the 5.2 default
-- adds the AH + desk and the PvP hot zones ON DEMAND (on, asleep until the AH / a merchant / the mailbox is open, or
-- the player is PvP-flagged), Annonces, and the light part of Stats — ONCE, never what he switched off himself (Stats
-- here). A second pass changes nothing (he turns the desk off: it stays off). Fake names.
return function(M, ctx)
  local T = TreeAI
  local check = ctx.check
  M.Advance(5, 0.5)
  local db = TreeAIDB
  check(T:ModuleProfile() == "sur", "still the default profile")
  check(db.safeV == T.SAFE_V and T.SAFE_V == 7, "migration 6 done once (safeV " .. tostring(db.safeV) .. ")")
  check(not T.modules.Stats._active and T.modules.Stats.db.enabled == false, "Stats: he switched it off himself — stays off")
  for _, n in ipairs({ "Auction", "AHDesk", "PvPZones", "Annonces" }) do
    check(T.modules[n].db.enabled == true, n .. " switched on by the migration")
  end
  check(T.modules.AHDesk.db.minNetPa == 3, "his own desk setting kept")
  check(T.modules.Annonces._active, "Annonces runs (it listens to channels only for a dungeon / an elite quest)")
  M.player.pvp = false
  M.FireEvent("PLAYER_FLAGS_CHANGED", "player")
  M.Advance(1, 0.1)
  check(not T.modules.AHDesk._active and T.modules.AHDesk._gateOff, "desk asleep: no AH / merchant / mailbox open")
  check(not T.modules.PvPZones._active and T.modules.PvPZones._gateOff, "hot zones asleep: not PvP-flagged")
  M.SetAuctionHouse(true)
  M.Advance(1, 0.1)
  check(T.modules.AHDesk._active and T.modules.Auction._active, "AH open: AH + desk awake")
  M.SetAuctionHouse(false)
  M.Advance(1, 0.1)
  check(not T.modules.AHDesk._active and not T.modules.Auction._active, "AH closed: asleep again")
  -- he switches the desk off; the next login runs the migration code again: nothing comes back
  T:SetModuleEnabled("AHDesk", false)
  check(db.modChoice.AHDesk == false, "his choice is recorded")
  T:_ApplyProfileOnce()
  M.SetAuctionHouse(true)
  M.Advance(1, 0.1)
  check(not T.modules.AHDesk._active, "a second pass never re-enables what he switched off (AH open, desk stays off)")
  M.SetAuctionHouse(false)
  M.Advance(1, 0.1)
  -- older migration (5.0 → 6): Stats comes on in its light part (test_clean51 checks that); the profile switch restarts it
  T:SetModuleEnabled("Stats", true)
  check(T.modules.Stats._active and T.Stats.Light(), "Stats switched on in « sur »: light part")
  T:SetModuleProfile("tout")
  M.Advance(1, 0.1)
  check(T.modules.Stats._active and not T.Stats.Light(), "profile Complet: the full Stats (restarted)")
  check(not T.modules.Auction._gateOff, "Complet: no demand gate")
  T:SetModuleProfile("sur")
  M.Advance(1, 0.1)
  check(T.modules.Stats._active and T.Stats.Light(), "back to « sur »: light part again")
  check(not T.modules.Auction._active and T.modules.Auction._gateOff, "back to « sur »: the AH sleeps again")
end
