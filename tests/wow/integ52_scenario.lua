-- Scenario 5.2 INTEG — the player's profile (« sur », a new install, forever mock, hunter): every 5.2 feature that was
-- « Complet only » after the EDGE branches is VISIBLE here, on demand, and sleeps otherwise.
--   * AH + desk: asleep until the AH, a merchant or the mailbox is open; a vendor → AH deal at the merchant (prices of
--     20 h: « prix HV d'il y a 20 h »), asleep again once closed;
--   * PvP hot zones: asleep until PvP-flagged;
--   * Stats (light part): kill XP measured → tooltip line, drop rate on a looted corpse — no ticker;
--   * Annonces: deaf until an elite quest is in the log, then a channel LFM line;
--   * Hunter: tracking advice (« Active Pistage des humanoïdes »), beasts for a beast to tame, a long buff ending
--     before the pull;
--   * Speed: « Si tu meurs ici : cimetière à … » before a risky pull (only when the game gives the graveyards).
-- Every line the player would see is printed as « VOIT: … » (tests/wow/test_integ52.py, see52.txt). Fake names.
return function(M, ctx)
  local T = TreeAI
  local check = ctx.check
  local S = T._suggestions
  if M.inCombat then M.LeaveCombat() end
  local saved = {}
  local function stub(name, fn) if saved[name] == nil then saved[name] = rawget(_G, name) or false end rawset(_G, name, fn) end
  local function guid(npc, n) return ("Creature-0-1-2-3-%d-%08X"):format(npc, n) end
  local function voit(id) local e = S[id] if e then print("VOIT: [" .. id .. "] " .. tostring(e.text)) end return e end
  local mods = T.modules
  M.Advance(2, 0.5)

  -- ------------------------------------------------------------------ the profile: what runs, what sleeps
  check(T:ModuleProfile() == "sur", "profil « sur »")
  M.player.pvp = false
  M.FireEvent("PLAYER_FLAGS_CHANGED", "player")
  M.Advance(1, 0.1)
  for _, n in ipairs({ "Auction", "AHDesk", "PvPZones" }) do
    check(mods[n].db.enabled ~= false and not mods[n]._active and mods[n]._gateOff, n .. " : allumé, endormi (condition absente)")
  end
  check(mods.Stats._active and T.Stats.Light() and not T.Stats.ticker, "Stats : part légère, aucune minuterie")
  check(mods.Annonces._active and not T.Annonces.Listening(), "Annonces : allumé, canaux pas écoutés")
  check(not mods.Edge2._active and not mods.Fight._active, "Avantages / Combat : restent en Complet")

  -- ------------------------------------------------------------------ merchant: the desk wakes up, one deal line
  do
    local D, A = T.AHDesk, T:GetModule("Auction")
    local RECIPE = 6271
    M.AddItem(RECIPE, { name = "Patron : Sac en laine rouge", sellPrice = 3000, classID = 9 })
    local r = A.RealmData()
    local h = {}
    for i = 1, 30 do h[i] = 60000 end
    r.items[RECIPE] = { h = h, last = GetServerTime() - 20 * 3600, v = 3000 }
    local oldLiq = A.Liq
    A.Liq = function(id)
      if id == RECIPE then return { ok = true, market = 60000, vol = 0.1, sold = 2, days = 4, scans = 10, hours = 60, sellers = 6, reasons = {} } end
      return { ok = false, market = 0, reasons = {} }
    end
    M.units.npc = { name = "Marchande", guid = "Creature-0-1-2-3-2840-0000AAAA" }
    M.merchantItems = { { id = RECIPE, price = 12000, stack = 1, avail = 1 } }
    M.SetMerchant(true)
    M.Advance(1.5, 0.02)
    check(mods.AHDesk._active and mods.Auction._active, "marchand ouvert : HV + bureau réveillés")
    local e = voit("AHDesk:merch")
    check(e and e.text:find("^Achète Patron : Sac en laine %(1 en stock, 1 po 20 pa%) : %+%d+ po[%d pa]* net, prix HV d'il y a 20 h$"),
      "ligne du marchand, prix de 20 h dits : " .. tostring(e and e.text))
    check(e and T.TextLen(e.text) <= T.LINE_MAX, "une ligne entière (" .. tostring(e and T.TextLen(e.text)) .. " signes)")
    check(e and tostring(type(e.tooltip) == "table" and e.tooltip[2]):find("Revente à l'HV : 5 po 70 pa le lot", 1, true), "prix HV dans l'infobulle")
    check(e and e.onClick, "un clic = un lot")
    M.SetMerchant(false)
    M.Advance(1, 0.1)
    check(not mods.AHDesk._active and not mods.Auction._active and not S["AHDesk:merch"], "marchand fermé : endormis, ligne partie")
    -- prix d'il y a 5 h : rien à dire sur l'âge
    r.items[RECIPE].last = GetServerTime() - 5 * 3600
    M.SetMerchant(true)
    M.Advance(1.5, 0.02)
    e = S["AHDesk:merch"]
    check(e and not e.text:find("prix HV", 1, true), "prix de 5 h : pas d'âge dans la ligne : " .. tostring(e and e.text))
    M.SetMerchant(false)
    M.Advance(1, 0.1)
    -- prix de 30 h sans preuves de ventes sur plusieurs jours : aucune affaire
    r.items[RECIPE].last = GetServerTime() - 30 * 3600
    A.Liq = function(id)
      if id == RECIPE then return { ok = true, market = 60000, vol = 0.1, sold = 2, days = 2, scans = 10, hours = 60, sellers = 6, reasons = {} } end
      return { ok = false, market = 0, reasons = {} }
    end
    M.SetMerchant(true)
    M.Advance(1.5, 0.02)
    check(not S["AHDesk:merch"], "prix de 30 h, 2 jours de preuves seulement : rien")
    M.SetMerchant(false)
    M.Advance(1, 0.1)
    A.Liq = oldLiq
    r.items[RECIPE] = nil
    M.units.npc, M.merchantItems = nil, {}
    -- HV ouverte / fermée, boîte aux lettres
    M.SetAuctionHouse(true)
    M.Advance(1, 0.1)
    check(mods.AHDesk._active and mods.Auction._active, "HV ouverte : réveillés")
    M.SetAuctionHouse(false)
    M.Advance(1, 0.1)
    check(not mods.AHDesk._active, "HV fermée : endormis")
    M.FireEvent("MAIL_SHOW")
    M.Advance(1, 0.1)
    check(mods.AHDesk._active, "courrier ouvert : le journal lit les ventes")
    M.FireEvent("MAIL_CLOSED")
    M.Advance(1, 0.1)
    check(not mods.AHDesk._active and not mods.Auction._active, "courrier fermé : endormis")
  end

  -- ------------------------------------------------------------------ PvP flag: hot zones wake up
  M.player.pvp = true
  M.FireEvent("PLAYER_FLAGS_CHANGED", "player")
  M.Advance(1, 0.1)
  check(mods.PvPZones._active, "marqué JcJ : zones chaudes réveillées")
  M.player.pvp = false
  M.FireEvent("PLAYER_FLAGS_CHANGED", "player")
  M.Advance(1, 0.1)
  check(not mods.PvPZones._active, "plus marqué : endormies")

  -- ------------------------------------------------------------------ Stats (light): kill XP, tooltip line, drop rate
  do
    local St, Dt = T.Stats, T.Detect
    St.Data().kxp = {}
    M.group, M.player.level, M.player.xp, M.player.xpMax, M.player.rested = {}, 30, 1000, 20000, 0
    M.FireEvent("PLAYER_XP_UPDATE", "player")
    M.Advance(2)
    for i = 1, 4 do
      M.target = { exists = true, name = "Ours gris", level = 30, hostile = true, classification = "normal", guid = guid(3030, i), creatureType = "Bête" }
      M.FireEvent("PLAYER_TARGET_CHANGED")
      Dt.OnXP("Ours gris meurt, vous gagnez 195 points d'expérience.")
      M.player.xp = M.player.xp + 195
      M.FireEvent("PLAYER_XP_UPDATE", "player")
      M.Advance(2)
    end
    local xp, n = St.KillXP(30, false, 1)
    check(xp == 195 and n == 4, "« sur » : XP par kill mesurée (part légère) : " .. tostring(xp) .. "/" .. tostring(n))
    M.target = { exists = true, name = "Ours gris", level = 30, hostile = true, guid = guid(3030, 9) }
    local line = St.UnitTipLine("target")
    check(line == "~195 XP (mesuré sur 4) · encore 94 comme lui pour le niveau 31", "infobulle : " .. tostring(line))
    io.write("VOIT: [infobulle d'un monstre] " .. tostring(line), "\n")
    -- butin d'un corps (Forever : pas de GetLootSourceInfo, la cible morte fait foi)
    local NPC, PAW = 1131, 884
    M.AddItem(PAW, { name = "Patte de loup", classID = 15 })
    for k = 1, 4 do
      M.target = { exists = true, name = "Loup affamé", guid = guid(NPC, 20 + k), dead = true }
      M.loot = k % 2 == 0 and { { id = PAW, name = "Patte de loup" } } or { { name = "2 pa" } }
      M.FireEvent("LOOT_OPENED", false)
    end
    local dr = TreeAIDB.stats and TreeAIDB.stats.drops and TreeAIDB.stats.drops[NPC]
    check(dr and dr.n == 4, "« sur » : corps comptés pour les taux de drop (" .. tostring(dr and dr.n) .. ")")
    M.loot, M.target = nil, { exists = false }
  end

  -- ------------------------------------------------------------------ Annonces: an elite quest → channels heard
  do
    local N, Q = T.Annonces, mods.Quests
    local oldList = Q.lastList
    Q.lastList = { { id = 501, title = "Le chef des Tranchebauges", elite = true, obj = {} } }
    N.UpdateListen()
    check(N.Listening(), "quête élite au journal : canaux écoutés")
    M.FireEvent("CHAT_MSG_CHANNEL", "LF1M DPS kraul puis Le chef des Tranchebauges", "Truc-Royaume", "", "4. Recherche de groupe", "", "", 0, 4, "RechercheDeGroupe", 0, 99, "Player-1-99")
    local e = voit("Annonces:lfg")
    check(e and e.text:find("Truc cherche un DPS pour", 1, true), "groupe cherché : " .. tostring(e and e.text))
    Q.lastList = oldList
    N.recent = {}
    N.UpdateListen()
    T:ClearSuggestion("Annonces:lfg")
    check(not N.Listening(), "plus rien en jeu : canaux plus écoutés")
  end

  -- ------------------------------------------------------------------ Hunter: tracking advice, buff before the pull
  do
    local H, Q = T.Hunter, mods.Quests
    check(H and H.enabled and H.CheckHuntTrack, "Chasseur allumé en « sur »")
    local oldList = Q.lastList
    Q.lastList = { { id = 9110, title = "Bandits", obj = { { name = "Bandit-test tué", have = 0, need = 8, finished = false, t = "m" },
      { name = "Voleur-test tué", have = 0, need = 5, finished = false, t = "m" }, { name = "Chef-test tué", have = 0, need = 1, finished = false, t = "m" } } } }
    for i, n in ipairs({ "Bandit-test", "Voleur-test", "Chef-test" }) do
      M.target = { exists = true, hostile = true, name = n, guid = guid(8800 + i, 1), level = 25, creatureType = "Humanoïde" }
      M.FireEvent("PLAYER_TARGET_CHANGED")
    end
    M.target = { exists = false }
    M.FireEvent("PLAYER_TARGET_CHANGED")
    local track = { { name = "Pistage des bêtes", spellID = 1494, active = false }, { name = "Pistage des humanoïdes", spellID = 19883, active = false } }
    local oldMM = rawget(_G, "C_Minimap")
    stub("C_Minimap", setmetatable({ GetNumTrackingTypes = function() return #track end,
      GetTrackingInfo = function(i) local t = track[i] if t then return { name = t.name, texture = 1, active = t.active, type = "spell", subType = 0, spellID = t.spellID } end end,
      SetTracking = function(i, on) if track[i] then track[i].active = on end end }, { __index = oldMM }))
    H.CheckHuntTrack()
    local e = voit("Hunter:huntTrack")
    check(e and e.text == "Active « Pistage des humanoïdes » (mini-carte) : tes 3 objectifs sont des humanoïdes", "pistage : " .. tostring(e and e.text))
    if e and e.onClick then M.Hw(function() T:UserAction(e.onClick, e) end) end
    check(track[2].active == true and not S["Hunter:huntTrack"], "clic : le pistage s'active, la ligne part")
    H.CheckHuntTrack()
    check(not S["Hunter:huntTrack"], "pistage actif : rien")
    -- une bête à apprivoiser visée par la boussole (Chercher) : pistage des bêtes
    Q.lastList = {}
    local Cm = T.Compass
    M.spells[1494] = { name = "Pistage des bêtes", rank = "", icon = 132494, castTime = 0, known = true }
    local me = Cm.Player and Cm.Player()
    Cm.SetTarget({ mapID = me and me.mapID, x = 0.4, y = 0.4, label = "Rôdeur-test", source = "tame" })
    M.Advance(1, 0.2)
    H.CheckHuntTrack()
    e = voit("Hunter:huntTrack")
    check(e and e.text == "Active « Pistage des bêtes » (mini-carte) : la boussole vise la bête à apprivoiser", "bête à apprivoiser : " .. tostring(e and e.text))
    if Cm.ClearCustom then Cm.ClearCustom() elseif Cm.char then Cm.char.custom = nil end
    if Cm.Rebuild then Cm.Rebuild("force") end
    H.CheckHuntTrack()
    check(not S["Hunter:huntTrack"], "boussole ailleurs : rien")
    Q.lastList = oldList
    rawset(_G, "C_Minimap", oldMM) saved.C_Minimap = nil
    -- un buff long qui finit avant le pull
    local now = M.now
    M.auras.player = { { name = "Bien nourri", duration = 900, expirationTime = now + 40, spellId = 19705, kind = "buff" } }
    M.target = { exists = true, hostile = true, name = "Loup-test", guid = guid(99, 1), level = 26 }
    M.FireEvent("PLAYER_TARGET_CHANGED")
    e = voit("Hunter:buffEnd")
    check(e and e.text == "Bien nourri finit dans 40 s : remange avant ce pull", "buff avant le pull : " .. tostring(e and e.text))
    M.auras.player[1].expirationTime = now + 600
    M.FireEvent("PLAYER_TARGET_CHANGED")
    check(not S["Hunter:buffEnd"], "encore 10 min : rien")
    M.auras.player, M.target = {}, { exists = false }
    M.FireEvent("PLAYER_TARGET_CHANGED")
  end

  -- ------------------------------------------------------------------ Speed: « Si tu meurs ici » before a risky pull
  do
    local Sp, Geo = T.Speed or mods.Speed, T.Geo
    local oldPlayer = Geo.Player
    Geo.Player = function() return 1424, 80, 50 end
    local oldDI = rawget(_G, "C_DeathInfo")
    stub("C_DeathInfo", { GetGraveyardsForMap = function(map)
      if map == 1424 then return { { position = { x = 0.5, y = 0.5 }, name = "Cimetière-test", graveyardID = 3 } } end
      return {}
    end, GetCorpseMapPosition = function() return nil end })
    M.FireEvent("ZONE_CHANGED_NEW_AREA")
    M.Advance(1, 0.1)
    M.target = { exists = true, hostile = true, name = "Ogre-test", guid = guid(77, 1), level = 31, classification = "elite" }
    M.FireEvent("PLAYER_TARGET_CHANGED")
    local e = voit("Speed:risk")
    local d = Geo.Dist(1424, 80, 50, 1424, 50, 50)
    check(e and e.text:find(("Si tu meurs ici : cimetière à %s, "):format(Sp.Engine.Meters(d)), 1, true), "avant un pull risqué : " .. tostring(e and e.text))
    T:ClearSuggestion("Speed:risk")
    M.target = { exists = true, hostile = true, name = "Lapin-test", guid = guid(78, 1), level = 25, classification = "normal" }
    M.FireEvent("PLAYER_TARGET_CHANGED")
    check(not S["Speed:risk"], "monstre facile : rien")
    Geo.Player = function() return 1425, 40, 40 end   -- une autre carte, sans liste de cimetières
    M.FireEvent("ZONE_CHANGED_NEW_AREA")
    M.Advance(1, 0.1)
    M.target = { exists = true, hostile = true, name = "Ogre-test", guid = guid(77, 2), level = 31, classification = "elite" }
    M.FireEvent("PLAYER_TARGET_CHANGED")
    check(not S["Speed:risk"], "pas de liste de cimetières : rien (jamais deviné)")
    Geo.Player = oldPlayer
    rawset(_G, "C_DeathInfo", oldDI) saved.C_DeathInfo = nil
    M.target = { exists = false }
    M.FireEvent("PLAYER_TARGET_CHANGED")
  end

  for name, v in pairs(saved) do rawset(_G, name, v or nil) end
  check(#M.blocked == 0, "aucune action bloquée (" .. #M.blocked .. ")")
end
