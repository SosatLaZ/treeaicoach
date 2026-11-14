-- Scenario EDGE-B (5.2) : taux de drop sur Forever (GetLootSourceInfo / GetItemInfo absents de 1.60.1), XP par
-- monstre, coin de farm mesuré, marchand → HV, groupe cherché sur les canaux, zones chaudes JcJ, bateaux, liste
-- Auctionator, fêtes, écart HV de faction / neutre. Noms factices.
-- lua5.1 tests/wow/harness.lua --profile tout --flavor forever --scenario tests/wow/edgeb_scenario.lua wow_addon/TreeAI
return function(M, ctx)
  local T = TreeAI
  local check = ctx.check
  local only = os.getenv("EDGEB_ONLY")
  local function want(k) return not only or only == k end
  if M.inCombat then M.LeaveCombat() end
  local saved = {}
  local function stub(name, fn) if saved[name] == nil then saved[name] = rawget(_G, name) or false end rawset(_G, name, fn) end
  local function guid(npc, n) return ("Creature-0-1-2-3-%d-%08X"):format(npc, n) end
  local forever = M.flavor == "forever"

  -- ================================================================ B4 : taux de drop sans GetLootSourceInfo
  if want("drop") then
    local S, X = T.Stats, T.Export
    check(S and S.LootSources, "Stats.LootSources")
    if forever then
      -- le mock « forever » n'a QUE ce que 1.60.1 a : la panne du joueur est reproduite
      check(rawget(_G, "GetLootSourceInfo") == nil, "forever : GetLootSourceInfo absente (comme en jeu)")
      check(rawget(_G, "GetItemInfo") == nil, "forever : GetItemInfo globale absente (comme en jeu)")
      check(type(C_Item) == "table" and C_Item.GetItemInfo ~= nil, "forever : C_Item.GetItemInfo présente")
    else
      -- client qui a GetLootSourceInfo : la source du jeu gagne toujours
      stub("GetLootSourceInfo", function(slot) local l = M.loot and M.loot[slot] return l and l.src, 1 end)
      if not rawget(_G, "GetLootSlotLink") then
        stub("GetLootSlotLink", function(i) local l = (M.loot or {})[i] return l and l.id and M.ItemLink(l.id) or nil end)
      end
    end
    TreeAIDB.stats = nil
    local NPC, PAW = 1131, 884
    M.AddItem(PAW, { name = "Patte de loup", classID = 15 })
    local exp = X and X.data
    local oldTrack = exp and exp._itemNpcs
    if exp then exp._itemNpcs = { [PAW] = { [NPC] = true } } end
    if TreeAIDB.learn then TreeAIDB.learn.drops = {} end
    local function loot(n, drops)
      local g = guid(NPC, n)
      M.target = { exists = true, name = "Loup affamé", guid = g, dead = true, level = 10 }
      M.loot = drops and { { id = PAW, name = "Patte de loup", src = g } } or { { name = "3 pa", src = g } }
      M.FireEvent("LOOT_OPENED", false)
      M.FireEvent("LOOT_CLOSED")
    end
    for n = 1, 10 do loot(n, n % 3 == 0) end
    loot(10, true)   -- le même corps rouvert : jamais compté deux fois
    local e = TreeAIDB.stats and TreeAIDB.stats.drops and TreeAIDB.stats.drops[NPC]
    check(e and e.n == 10, "10 corps fouillés comptés : " .. tostring(e and e.n))
    local r = e and e.i and e.i[PAW]
    check(r and r[2] == 3 and r[1] == 10, "Patte : 3 réussites sur 10 occasions comptées (" .. tostring(r and r[2]) .. "/" .. tostring(r and r[1]) .. ")")
    local rate = T.Predict and T.Predict.DropRate("Loup affamé", "Patte de loup")
    check(type(rate) == "number" and rate > 0.2 and rate < 0.5, "Predict.DropRate donne un vrai taux : " .. tostring(rate))
    local L = TreeAIDB.learn
    check(L and L.drops and L.drops[PAW] and L.drops[PAW].n == 10 and L.drops[PAW].k == 3,
      "Export.LOOT_OPENED apprend aussi (10 corps, 3 pattes) : " .. tostring(L and L.drops and L.drops[PAW] and L.drops[PAW].n))
    -- pas de corps sûr (cible vivante, rien sous la souris) : rien de compté
    if forever then
      M.target = { exists = true, name = "Loup affamé", guid = guid(NPC, 99), dead = false }
      M.loot = { { id = PAW, name = "Patte de loup", src = guid(NPC, 99) } }
      M.FireEvent("LOOT_OPENED", false)
      check(TreeAIDB.stats.drops[NPC].n == 10, "cible vivante : aucun corps deviné")
      -- CanLootUnit dit « rien à fouiller, pas à toi » : on ne compte pas
      stub("CanLootUnit", function() return false, false end)
      M.target = { exists = true, name = "Loup affamé", guid = guid(NPC, 98), dead = true }
      M.FireEvent("LOOT_OPENED", false)
      check(TreeAIDB.stats.drops[NPC].n == 10, "CanLootUnit négatif : rien de compté")
      rawset(_G, "CanLootUnit", nil)
      -- le corps sous la souris (cible ailleurs)
      M.target = { exists = false }
      M.units.mouseover = { name = "Loup affamé", guid = guid(NPC, 97), dead = true }
      M.FireEvent("LOOT_OPENED", false)
      check(TreeAIDB.stats.drops[NPC].n == 11, "corps survolé : compté")
      M.units.mouseover = nil
    end
    M.loot, M.target = nil, { exists = false }
    if exp then exp._itemNpcs = oldTrack end
  end

  -- ================================================================ B3 : XP par monstre, « encore N comme lui »
  if want("kxp") then
    local S, D = T.Stats, T.Detect
    check(S and S.KillXP and S.UnitTipLine and D and D.OnXP, "Stats.KillXP / UnitTipLine")
    S.Data().kxp = {}
    M.group, M.player.level, M.player.xp, M.player.xpMax, M.player.rested = {}, 30, 1000, 20000, 0
    M.FireEvent("PLAYER_XP_UPDATE", "player")
    M.Advance(2)
    local function kill(name, lvl, xp, cls)
      M.target = { exists = true, name = name, level = lvl, hostile = true, classification = cls or "normal", guid = guid(3000 + lvl, 1) }
      M.FireEvent("PLAYER_TARGET_CHANGED")
      D.OnXP(name .. " meurt, vous gagnez " .. xp .. " points d'expérience.")
      M.player.xp = M.player.xp + xp
      M.FireEvent("PLAYER_XP_UPDATE", "player")
      M.Advance(2)
    end
    M.target = { exists = true, name = "Ours gris", level = 30, hostile = true, guid = guid(3030, 7) }
    check(S.UnitTipLine("target") == nil, "rien mesuré : pas de ligne (jamais une formule)")
    for _ = 1, 6 do kill("Ours gris", 30, 195) end
    for _ = 1, 6 do kill("Ours brun", 32, 230) end
    local xp, n = S.KillXP(30, false, 1)
    check(xp == 195 and n == 6, "écart 0 solo : 195 XP mesurés sur 6 : " .. tostring(xp) .. "/" .. tostring(n))
    check(S.KillXP(32, false, 1) == 230, "écart +2 solo : 230 XP")
    check(S.KillXP(30, true, 1) == nil and S.KillXP(30, false, 3) == nil, "élite / à 3 : pas mesuré = absent")
    M.target = { exists = true, name = "Ours gris", level = 30, hostile = true, guid = guid(3030, 8) }
    local line = S.UnitTipLine("target")
    -- 16450 XP à faire / 195 = 85 kills
    check(line == "~195 XP (mesuré sur 6) · encore 85 comme lui pour le niveau 31", "ligne solo : " .. tostring(line))
    M.player.rested = 1950
    line = S.UnitTipLine("target")
    check(line and line:find("~195 XP (390 avec ton repos)", 1, true) and line:find("encore 75 comme lui", 1, true),
      "repos : XP doublée tant qu'il en reste : " .. tostring(line))
    M.player.rested = 0
    -- rested consommé pendant le kill : seule la base est rangée
    M.player.rested = 500
    M.FireEvent("PLAYER_XP_UPDATE", "player")
    M.target = { exists = true, name = "Ours gris", level = 30, hostile = true, guid = guid(3030, 9) }
    M.FireEvent("PLAYER_TARGET_CHANGED")
    D.OnXP("Ours gris meurt, vous gagnez 390 points d'expérience. (+195 exp. bonus reposé)")
    M.player.xp, M.player.rested = M.player.xp + 390, 305
    M.FireEvent("PLAYER_XP_UPDATE", "player")
    M.Advance(2)
    xp = S.KillXP(30, false, 1)
    check(xp == 195, "kill reposé : base 195 gardée (pas 390) : " .. tostring(xp))
    M.player.rested = 0
    -- quête rendue juste avant : l'XP n'est pas celle d'un kill
    M.FireEvent("QUEST_TURNED_IN", 4242, 5000, 0)
    D.OnXP("Ours gris meurt, vous gagnez 195 points d'expérience.")
    M.player.xp = M.player.xp + 5000
    M.FireEvent("PLAYER_XP_UPDATE", "player")
    check(S.KillXP(30, false, 1) == 195, "XP de quête jamais rangée comme kill")
    M.Advance(4)
    -- en groupe de 3 : mesure séparée
    M.group = { { name = "Amie", class = "PRIEST", level = 30, online = true }, { name = "Camarade", class = "MAGE", level = 30, online = true } }
    for _ = 1, 3 do kill("Ours gris", 30, 80) end
    check(S.KillXP(30, false, 3) == 80, "à 3 : 80 XP chacun")
    M.target = { exists = true, name = "Ours gris", level = 30, hostile = true, guid = guid(3030, 10) }
    line = S.UnitTipLine("target")
    check(line and line:find("~80 XP chacun (à 3, mesuré sur 3)", 1, true), "ligne de groupe : " .. tostring(line))
    -- jamais en combat, jamais pour un joueur
    M.EnterCombat()
    check(S.UnitTipLine("target") == nil, "rien en combat")
    M.LeaveCombat()
    M.units.mouseover = { name = "Joueur-ennemi", level = 30, hostile = true, isPlayer = true }
    check(S.UnitTipLine("mouseover") == nil, "rien pour un joueur")
    M.units.mouseover = nil
    M.group, M.target = {}, { exists = false }
    -- l'infobulle du jeu reçoit la ligne (crochet unique du cœur)
    local sz = 0
    for _ in pairs(S.Data().kxp) do sz = sz + 1 end
    check(sz <= 6, "XP par kill : quelques clés bornées (" .. sz .. ")")
  end

  -- ================================================================ B11 : meilleur coin de farm, mesuré
  if want("farm") then
    local S, D = T.Stats, T.Detect
    S.Data().grid = {}
    M.player.level = 30
    local wx, wy = 1050, 2050
    stub("UnitPosition", function(u) if u == "player" then return wy, wx, 0, 1 end end)
    M.player.subzone = "Camp des harpies"
    local function killHere(name, lvl, xp)
      M.target = { exists = true, name = name, level = lvl, hostile = true, guid = guid(4000 + lvl, 1) }
      M.FireEvent("PLAYER_TARGET_CHANGED")
      D.OnXP(name .. " meurt, vous gagnez " .. xp .. " points d'expérience.")
    end
    -- 10 min sur place, 6 kills : pas assez de temps mesuré
    for i = 1, 10 do
      if i % 2 == 0 then killHere("Harpie", 31, 200) end
      S.GridTick(60, i % 2 == 0 and 1 or 0, i % 2 == 0 and 200 or 0)
    end
    check(S:BestSpot() == nil, "10 min mesurées : aucun coin montré")
    for i = 11, 20 do
      if i % 2 == 0 then killHere("Harpie", 31, 200) end
      S.GridTick(60, i % 2 == 0 and 1 or 0, i % 2 == 0 and 200 or 0)
    end
    -- un autre coin, moins bon (même durée)
    wx, wy = 5050, 5050
    M.player.subzone = "Ruines"
    for i = 1, 20 do
      if i % 4 == 0 then killHere("Squelette", 30, 190) end
      S.GridTick(60, i % 4 == 0 and 1 or 0, i % 4 == 0 and 190 or 0)
    end
    local sp = S:BestSpot()
    check(sp and sp.z == "Camp des harpies", "meilleur coin = le camp des harpies : " .. tostring(sp and sp.z))
    -- 1re minute sans kill ni case connue : pas comptée (on ne sait pas où il était) → 10 kills, 2000 XP en 19 min
    check(sp and math.abs(sp.kph - 36000 / 1140) < 0.01 and math.abs(sp.xph - 2000 * 3600 / 1140) < 0.01, "kills/h, XP/h mesurés : "
      .. tostring(sp and sp.kph) .. " / " .. tostring(sp and sp.xph))
    local txt = S.SpotText({ z = sp and sp.z, kph = 30, xph = 6000 }, 15000)
    check(txt == "Meilleur coin pour tuer à ton niveau : Camp des harpies, mesuré ~30 kills/h et 6k XP/h (tes quêtes : 15k XP/h)",
      "texte du coin : " .. txt)
    -- un coin hors de ton niveau (monstres 10 niveaux au-dessus) n'est jamais proposé
    M.player.level = 20
    check(S:BestSpot() == nil, "coin hors niveau : rien")
    M.player.level = 30
    -- en instance : rien de rangé
    M.instance = true
    local before = 0
    for _ in pairs(S.Data().grid) do before = before + 1 end
    wx = 9050
    killHere("Gnoll", 30, 100)
    local after = 0
    for _ in pairs(S.Data().grid) do after = after + 1 end
    check(after == before, "en donjon : aucun kill rangé")
    M.instance = false
    rawset(_G, "UnitPosition", saved.UnitPosition or nil)
    saved.UnitPosition = nil
  end

  for name, v in pairs(saved) do rawset(_G, name, v or nil) end
end
