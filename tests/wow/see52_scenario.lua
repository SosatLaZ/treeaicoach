-- « Ce que le joueur voit » (5.2 INTEG) — profil « sur » (une nouvelle installation), chasseur 30, mock forever, en
-- groupe de 2 : sept moments, et à chacun TOUT ce qui est à l'écran côté TreeAI (« Maintenant », alerte du coin,
-- infobulle, voyant de portée). Imprimé « VU[moment] … » ; tests/wow/test_integ52.py vérifie qu'aucune ligne n'est
-- dite deux fois, qu'aucune n'est vide ou anglaise, et ce que chaque moment doit montrer. Noms factices.
return function(M, ctx)
  local T = TreeAI
  local check = ctx.check
  local S = T._suggestions
  if M.inCombat then M.LeaveCombat() end
  local saved = {}
  local function stub(name, fn) if saved[name] == nil then saved[name] = rawget(_G, name) or false end rawset(_G, name, fn) end
  local function guid(npc, n) return ("Creature-0-1-2-3-%d-%08X"):format(npc, n) end
  local GT = GameTooltip
  local seen = {}
  local function dump(moment, extra)
    local now = T:GetTabLines("now") or {}
    local texts = {}
    for i, e in ipairs(now) do
      if i > 6 then break end
      texts[#texts + 1] = tostring(e.text)
      io.write(("VU[%s] maintenant %d : %s"):format(moment, i, tostring(e.text)), "\n")
    end
    local a = T.GetAlert and T:GetAlert()
    if a and a.IsShown and a:IsShown() and a.text and a.text.GetText then
      io.write(("VU[%s] alerte : %s"):format(moment, tostring(a.text:GetText())), "\n")
    end
    for _, l in ipairs(extra or {}) do io.write(("VU[%s] %s"):format(moment, l), "\n") end
    -- le reste (lignes vivantes hors des 3 premières : pages, carte, onglets)
    local ids = {}
    for id in pairs(S) do ids[#ids + 1] = id end
    table.sort(ids)
    for _, id in ipairs(ids) do
      local e = S[id]
      local inNow = false
      for _, t in ipairs(texts) do if t == tostring(e.text) then inNow = true end end
      if not inNow then io.write(("VU[%s]   (aussi %s) %s"):format(moment, id, tostring(e.text)), "\n") end
    end
    -- doublons de sens dans « Maintenant » : le même texte deux fois
    local dup = {}
    for _, t in ipairs(texts) do
      check(not dup[t], moment .. " : « " .. t .. " » affiché deux fois")
      dup[t] = true
      check(t ~= "" and t ~= "nil", moment .. " : ligne vide")
    end
    seen[moment] = texts
    return texts
  end
  local function has(moment, pat)
    for _, t in ipairs(seen[moment] or {}) do if t:find(pat) then return t end end
    for id, e in pairs(S) do if tostring(e.text):find(pat) then return e.text, id end end
    return nil
  end
  local function tip(unit)
    GT.GetUnit = function() return (M.units[unit] or M.target).name, unit end
    GT.__lines = {}
    if T.UnitTipsChanged then T:UnitTipsChanged() end
    T._OnUnitTip(GT)
    return table.concat(GT.__lines, " / ")
  end
  M.group = { { name = "Amie", class = "PRIEST", level = 30, online = true } }
  M.FireEvent("GROUP_ROSTER_UPDATE")
  M.player.pvp = false
  M.FireEvent("PLAYER_FLAGS_CHANGED", "player")

  -- 1. connexion en ville (Orgrimmar, au repos)
  M.player.zone, M.player.subzone, M.player.resting = "Orgrimmar", "La vallée de l'Honneur", true
  M.FireEvent("ZONE_CHANGED_NEW_AREA")
  M.FireEvent("PLAYER_UPDATE_RESTING")
  M.Advance(40, 0.5)
  dump("ville")
  for _, n in ipairs({ "Auction", "AHDesk", "PvPZones" }) do check(not T.modules[n]._active, "en ville, rien d'ouvert : " .. n .. " dort") end

  -- 2. en quête, une bête à apprivoiser tout près (infobulle, et la boussole y va depuis Chercher)
  M.player.zone, M.player.subzone, M.player.resting = "Les Tarides", "Le Bourbier", false
  M.FireEvent("ZONE_CHANGED_NEW_AREA")
  M.FireEvent("PLAYER_UPDATE_RESTING")
  M.pet.exists, M.pet.name, M.pet.family, M.pet.level = true, "Crocdur", "Loup", 28
  M.FireEvent("UNIT_PET", "player")
  M.Advance(10, 0.5)
  local beast = { exists = true, hostile = true, name = "Rôdeur sélénien", guid = "Creature-0-0-0-0-2071-3", level = 29, family = "Félin",
    creatureType = "Bête" }
  M.units.mouseover = beast
  local t1 = tip("mouseover")
  M.spells[1494] = { name = "Pistage des bêtes", rank = "", icon = 132494, castTime = 0, known = true }
  local track = { { name = "Pistage des bêtes", spellID = 1494, active = false } }
  local oldMM = rawget(_G, "C_Minimap")
  stub("C_Minimap", setmetatable({ GetNumTrackingTypes = function() return #track end,
    GetTrackingInfo = function(i) local t = track[i] if t then return { name = t.name, active = t.active, spellID = t.spellID } end end,
    SetTracking = function(i, on) if track[i] then track[i].active = on end end }, { __index = oldMM }))
  local Cm = T.Compass
  local me = Cm.Player and Cm.Player()
  Cm.SetTarget({ mapID = me and me.mapID, x = 0.45, y = 0.45, label = "Rôdeur sélénien", source = "tame" })
  M.Advance(2, 0.5)
  if T.Hunter and T.Hunter.CheckHuntTrack then T.Hunter.CheckHuntTrack() end
  M.Advance(1, 0.5)
  dump("bête", { "infobulle : " .. t1 })
  check(has("bête", "Pistage des bêtes"), "bête à apprivoiser : le pistage des bêtes est proposé")
  M.units.mouseover = nil
  if Cm.char then Cm.char.custom = nil end
  if Cm.Rebuild then Cm.Rebuild("force") end
  rawset(_G, "C_Minimap", oldMM) saved.C_Minimap = nil

  -- 3. combat, la cible dans la zone morte (6 m : ni tir ni mêlée)
  local H = T.Hunter
  local RL = H and H._range
  M.spells[75].minRange, M.spells[75].maxRange = 8, 35
  if RL then RL.minRange = nil end
  if H and H.ReadMinRange then H.ReadMinRange() end
  if RL then RL.minRange = RL.minRange or 8 end
  local dist = 6
  M.spellRange = function(s, u)
    local id = ({ [75] = 75, [2973] = 2973, [136] = 136, ["Tir automatique"] = 75, ["Attaque du raptor"] = 2973, ["Guérison du familier"] = 136 })[s]
    if u == "pet" then return id == 136 and 1 or nil end
    if id == 75 then return (dist >= 8 and dist <= 35) and 1 or 0 end
    if id == 2973 then return dist <= 5 and 1 or 0 end
    return nil
  end
  M.target = { exists = true, hostile = true, name = "Hyène affamée", guid = guid(3426, 1), level = 29, creatureType = "Bête" }
  M.FireEvent("PLAYER_TARGET_CHANGED")
  dist = 3
  M.EnterCombat()
  M.Advance(0.5, 0.1)
  dist = 6
  M.Advance(0.6, 0.1)
  local light = RL and RL.frame and RL.frame:IsShown() and RL.frame.text:GetText() or "(rien)"
  dump("combat", { "voyant de portée : " .. tostring(light) })
  check(light == "ZONE MORTE : recule de 3 pas", "combat à 6 m : voyant « zone morte » (" .. tostring(light) .. ")")
  M.LeaveCombat()
  M.target = { exists = false }
  M.FireEvent("PLAYER_TARGET_CHANGED")
  M.Advance(2, 0.5)

  -- 4. chez un marchand, une affaire marchand → HV
  do
    local A = T:GetModule("Auction")
    local RECIPE = 6271
    M.AddItem(RECIPE, { name = "Patron : Sac en laine rouge", sellPrice = 3000, classID = 9 })
    local r = A.RealmData()
    local h = {}
    for i = 1, 30 do h[i] = 60000 end
    r.items[RECIPE] = { h = h, last = GetServerTime() - 3 * 3600, v = 3000 }
    local oldLiq = A.Liq
    A.Liq = function(id)
      if id == RECIPE then return { ok = true, market = 60000, vol = 0.1, sold = 2, days = 4, scans = 10, hours = 60, sellers = 6, reasons = {} } end
      return { ok = false, market = 0, reasons = {} }
    end
    M.units.npc = { name = "Marchande", guid = "Creature-0-1-2-3-2840-0000AAAA" }
    M.merchantItems = { { id = RECIPE, price = 12000, stack = 1, avail = 1 } }
    M.SetMerchant(true)
    M.Advance(2, 0.05)
    dump("marchand")
    check(has("marchand", "^Achète Patron"), "chez le marchand : l'affaire est à l'écran")
    M.SetMerchant(false)
    M.Advance(1, 0.1)
    A.Liq = oldLiq
    r.items[RECIPE] = nil
    M.units.npc, M.merchantItems = nil, {}
  end

  -- 5. à l'HV
  M.SetAuctionHouse(true)
  M.Advance(3, 0.05)
  local D = T.AHDesk
  dump("HV", { "bureau collé à l'HV : " .. tostring(D and D.frame and D.frame:IsShown() and "oui" or "non"),
    "ancienne fenêtre de l'HV : " .. tostring(T.modules.Auction.win and T.modules.Auction.win:IsShown() and "oui" or "non") })
  check(D and D.frame and D.frame:IsShown(), "HV ouverte : le bureau d'achat-revente est là")
  check(not (T.modules.Auction.win and T.modules.Auction.win:IsShown()), "jamais deux fenêtres (l'ancienne reste fermée)")
  M.SetAuctionHouse(false)
  M.Advance(2, 0.1)
  check(not (D.frame and D.frame:IsShown()), "HV fermée : bureau caché")

  -- 6. un rare repéré (vignette)
  do
    local VIG = { ["Vignette-1"] = { vignetteGUID = "Vignette-1", objectGUID = guid(5001, 1), name = "Gueule-de-fer",
      isDead = false, atlasName = "VignetteKill", type = 0, vignetteID = 11, onMinimap = true, pos = { 0.52, 0.42 }, hp = 1 } }
    stub("C_VignetteInfo", {
      GetVignettes = function() local t = {} for k in pairs(VIG) do t[#t + 1] = k end return t end,
      GetVignetteInfo = function(id) return VIG[id] end,
      GetVignettePosition = function(id) local v = VIG[id] if v then return { x = v.pos[1], y = v.pos[2] } end end,
      GetHealthPercent = function(id) local v = VIG[id] return v and v.hp end })
    M.FireEvent("VIGNETTES_UPDATED")
    M.Advance(6, 0.5)
    dump("rare")
    check(has("rare", "^Rare repéré : Gueule%-de%-fer"), "un rare repéré : une ligne, même sans le module Rares")
    M.FireEvent("ZONE_CHANGED_NEW_AREA")
    M.Advance(1, 0.5)
    check(not (S["Detect:rareNear"] and S["Detect:rareMemo"]), "le même rare : jamais deux lignes (repéré / mémoire)")
    rawset(_G, "C_VignetteInfo", saved.C_VignetteInfo or nil) saved.C_VignetteInfo = nil
    M.FireEvent("VIGNETTES_UPDATED")
    M.Advance(2, 0.5)
  end

  -- 7. la mort (cimetières donnés par le jeu), pas encore libéré
  do
    local Geo = T.Geo
    local oldPlayer = Geo.Player
    Geo.Player = function() return 1424, 80, 50 end
    stub("C_DeathInfo", { GetGraveyardsForMap = function(map)
      if map == 1424 then return { { position = { x = 0.5, y = 0.5 }, name = "Cimetière-test", graveyardID = 3 } } end
      return {}
    end, GetCorpseMapPosition = function() return nil end })
    M.FireEvent("ZONE_CHANGED_NEW_AREA")
    M.Advance(1, 0.1)
    M.target = { exists = true, hostile = true, name = "Ogre-test", guid = guid(77, 1), level = 33, classification = "elite" }
    M.FireEvent("PLAYER_TARGET_CHANGED")
    M.Advance(1, 0.5)
    dump("avant le pull risqué")
    check(has("avant le pull risqué", "^Si tu meurs ici : cimetière à"), "avant un élite : « Si tu meurs ici »")
    M.player.dead, M.player.ghost, M.player.health = true, false, 0
    M.FireEvent("UNIT_HEALTH", "player")
    M.FireEvent("PLAYER_DEAD")
    if T.InvalidatePlayerState then T:InvalidatePlayerState() end
    M.Advance(3, 0.5)
    dump("mort")
    check(has("mort", "^Si tu te libères : cimetière à"), "mort : où le fantôme apparaîtra")
    check(not S["Speed:risk"], "mort : plus de « Si tu meurs ici »")
    M.player.dead, M.player.health = false, M.player.healthMax
    M.FireEvent("PLAYER_ALIVE")
    Geo.Player = oldPlayer
    rawset(_G, "C_DeathInfo", saved.C_DeathInfo or nil) saved.C_DeathInfo = nil
    M.target = { exists = false }
    M.FireEvent("PLAYER_TARGET_CHANGED")
  end

  for name, v in pairs(saved) do rawset(_G, name, v or nil) end
  check(#M.blocked == 0, "aucune action bloquée (" .. #M.blocked .. ")")
end
