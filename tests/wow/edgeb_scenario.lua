-- Scenario EDGE-B (5.2) : taux de drop sur Forever (GetLootSourceInfo / GetItemInfo absents de 1.60.1), XP par
-- monstre, coin de farm mesuré, marchand → HV, groupe cherché sur les canaux, zones chaudes JcJ, bateaux, liste
-- Auctionator, fêtes, écart HV de faction / neutre. Noms factices.
-- lua5.1 tests/wow/harness.lua --profile tout --flavor forever --scenario tests/wow/edgeb_scenario.lua wow_addon/TreeAI
return function(M, ctx)
  local T = TreeAI
  local check = ctx.check
  local only = os.getenv("EDGEB_ONLY")
  if only == "" then only = nil end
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

  -- ================================================================ B8 : acheter chez le marchand, revendre à l'HV
  if want("merch") then
    local D, A, X = T.AHDesk, T:GetModule("Auction"), T.AHMath
    check(D and D.MerchantScanStart and X and X.merchantDeal and A, "AHDesk marchand → HV")
    -- maths pures : mêmes frais et mêmes preuves que l'achat-revente à l'HV
    local EV = { ok = true, days = 5, scans = 10, hours = 60, sold = 2, sellers = 6, volPct = 5, ageH = 20 }
    local d = X.merchantDeal({ id = 1, price = 12000, lot = 1, avail = 1, market = 60000, sold = 2, ahead = 0, maxQty = 6,
      vendorUnit = 3000, hours = 24, neutral = false, ev = EV }, setmetatable({ maxAgeH = 48 }, { __index = X.RULES }))
    local pm = X.sellPm(2, 0, 1, 24)
    local want_ = X.flipNet(12000, 60000, 1, X.deposit(3000, 1, 24, false), pm, false)
    check(d and d.lots == 1 and d.net == want_ and d.class == "probable", "1 lot (stock 1), net exact au cuivre : " .. tostring(d and d.net) .. " / " .. want_)
    check(X.merchantDeal({ id = 1, price = 12000, lot = 1, market = 60000, sold = 2, maxQty = 6, vendorUnit = 3000, hours = 24,
      ev = { ok = true, days = 1, scans = 2, hours = 5, sold = 2, sellers = 6 } }) == nil, "preuves minces : aucune affaire")
    check(X.merchantDeal({ id = 1, price = 55000, lot = 1, market = 60000, sold = 2, maxQty = 6, vendorUnit = 3000, hours = 24, ev = EV },
      setmetatable({ maxAgeH = 48 }, { __index = X.RULES })) == nil, "marge sous 15 % après frais : aucune affaire")
    -- sur le jeu (mock) : un marchand avec une recette en stock limité, l'HV mesurée sur 4 jours
    local RECIPE, THREAD = 6271, 2320
    M.AddItem(RECIPE, { name = "Patron : Sac en laine rouge", sellPrice = 3000, classID = 9 })
    M.AddItem(THREAD, { name = "Fil grossier", sellPrice = 2, classID = 7, stack = 20 })
    local r = A.RealmData()
    local h = {}
    for i = 1, 30 do h[i] = 60000 end
    r.items[RECIPE] = { h = h, last = GetServerTime() - 3600, v = 3000 }
    r.items[THREAD] = { h = h, last = GetServerTime() - 3600, v = 2 }
    local oldLiq = A.Liq
    local thin = false
    A.Liq = function(id)
      if id == RECIPE then
        return thin and { ok = false, market = 60000, vol = 0.1, sold = 0.2, days = 1, scans = 2, hours = 4, sellers = 1, reasons = { { code = "days", text = "historique trop court" } } }
          or { ok = true, market = 60000, vol = 0.1, sold = 2, days = 4, scans = 10, hours = 60, sellers = 6, reasons = {} }
      end
      return { ok = false, market = 0, reasons = {} }
    end
    M.units.npc = { name = "Marchande", guid = "Creature-0-1-2-3-2840-0000AAAA" }
    M.merchantItems = { { id = THREAD, price = 10, stack = 1 }, { id = RECIPE, price = 12000, stack = 1, avail = 1 } }
    M.SetMerchant(true)
    M.Advance(1, 0.02)
    local e = T._suggestions["AHDesk:merch"]
    -- prix habituel prudent = médiane × (1 − volatilité / 2) = 57 000
    local d2 = X.merchantDeal({ id = RECIPE, price = 12000, lot = 1, avail = 1, market = 57000, sold = 2, ahead = 0, maxQty = 6,
      vendorUnit = 3000, hours = 24, neutral = false, ev = EV }, setmetatable({ maxAgeH = 48 }, { __index = X.RULES }))
    local dn = d2 and d2.net or 0
    check(e and e.text == "Achète Patron : Sac en laine rouge (1 en stock, 1 po 20 pa) : HV 5 po 70 pa, +"
      .. D.Money(dn - dn % 100) .. " net", "ligne chez le marchand : " .. tostring(e and e.text))
    print("VOIT: " .. tostring(e and e.text))
    check(e and e.onClick, "un clic pour acheter")
    local money0, bought0 = M.player.money, #M.bought
    if e and e.onClick then M.Hw(function() T:UserAction(e.onClick, e) end) end
    check(#M.bought == bought0 + 1 and M.bought[#M.bought].id == RECIPE and M.bought[#M.bought].qty == 1 and M.player.money == money0 - 12000,
      "un clic = un lot acheté (1 seul appel)")
    check(T._suggestions["AHDesk:merch"] == nil, "stock épuisé : la ligne part")
    check((D.char.open[RECIPE] or {}).n == 1, "acheté pour revendre : noté dans le journal")
    M.SetMerchant(false)
    -- marché mince : rien
    thin = true
    M.SetMerchant(true)
    M.Advance(1, 0.02)
    check(T._suggestions["AHDesk:merch"] == nil, "marché mince : aucune ligne")
    M.SetMerchant(false)
    thin = false
    -- mémoire du stock : vu vide, remis 2 h après, de nouveau vide → « a sûrement remis » après 2 h, pas avant
    local V = D.VendorsDB()
    local vend = V[2840]
    check(vend and vend.i[RECIPE] and vend.i[RECIPE].a == 1, "stock limité retenu par marchand")
    local t0 = M.serverTime
    D.NoteStock(2840, RECIPE, 0, 12000, 1, true)
    M.serverTime = t0 + 7200
    D.NoteStock(2840, RECIPE, 1, 12000, 1, true)
    check(vend.i[RECIPE].d == 7200, "délai de remise observé : 2 h")
    D.NoteStock(2840, RECIPE, 0, 12000, 1, true)
    vend.z, vend.m = "Baie-du-Butin", 210
    M.serverTime = t0 + 7200 + 3600
    check(#D.RestockLines(210) == 0, "1 h après : pas encore « sûrement »")
    M.serverTime = t0 + 7200 + 7300
    local l = D.RestockLines(210)[1]
    check(l and l.text:find("Le marchand de Baie-du-Butin a sûrement remis Patron : Sac en laine rouge en stock (vu vide il y a", 1, true),
      "remis en stock : " .. tostring(l and l.text))
    A.Liq = oldLiq
    r.items[RECIPE], r.items[THREAD] = nil, nil
    M.units.npc, M.merchantItems = nil, {}
  end

  -- ================================================================ B21 : HV de faction / HV neutre
  if want("house") then
    local D, A, X = T.AHDesk, T:GetModule("Auction"), T.AHMath
    local CLOTH = 4339
    M.AddItem(CLOTH, { name = "Étoffe de mage", sellPrice = 100, classID = 7, stack = 20 })
    local other, here = A.OtherHouseKey()
    check(other and here and other == here .. "-N", "l'autre maison du royaume : " .. tostring(other))
    A.db.realms[other] = { items = { [CLOTH] = { h = {}, last = GetServerTime() - 3 * 3600 } }, n = 0, zone = "Baie-du-Butin" }
    A.db.realms[here].items[CLOTH] = { h = {}, last = GetServerTime() - 600 }
    A.db.realms[here].zone = "Orgrimmar"
    local oldAt = A.LiqAt
    local LIQ = { [here] = { ok = true, market = 11000, vol = 0, sold = 40, days = 5, scans = 10, hours = 60, sellers = 8 },
      [other] = { ok = true, market = 24000, vol = 0, sold = 30, days = 5, scans = 8, hours = 50, sellers = 5 } }
    A.LiqAt = function(key, id) return id == CLOTH and LIQ[key] or nil end
    check(#D.HouseGaps() == 0, "rien en sacs : rien")
    M.AddToBags(CLOTH, 12)
    local g = D.HouseGaps()[1]
    local na = X.netAt({ unit = 11000, neutral = false, sold = 40 }, 12, 100, 24)
    local nb = X.netAt({ unit = 24000, neutral = true, sold = 30 }, 12, 100, 24)
    check(g and g.gap == nb - na, "gain exact (commission 15 % neutre, dépôts) : " .. tostring(g and g.gap) .. " / " .. (nb - na))
    local txt = g and D.HouseGapText(g)
    check(txt and txt:find("Étoffe de mage : ", 1, true) and txt:find(" à Baie-du-Butin (net, après commission de 15 %) : garde tes 12 pour là-bas", 1, true),
      "texte : " .. tostring(txt))
    print("VOIT: " .. tostring(txt))
    -- l'autre maison vue il y a plus de 48 h : rien
    A.db.realms[other].items[CLOTH].last = GetServerTime() - 50 * 3600
    check(#D.HouseGaps() == 0, "scan de l'autre maison trop vieux : rien")
    A.db.realms[other].items[CLOTH].last = GetServerTime() - 3600
    LIQ[other].days = 1
    check(#D.HouseGaps() == 0, "preuves minces à l'autre maison : rien")
    A.LiqAt = oldAt
    A.db.realms[other] = nil
    M.RemoveFromBags(CLOTH, 12)
  end

  -- ================================================================ B9 : quelqu'un cherche du monde pour ton donjon
  if want("lfg") then
    local N = T.Annonces
    check(N and N.Match and N.OnChannel, "module Annonces")
    local Q = T.modules.Quests
    local oldList = Q.lastList
    M.player.level = 30
    Q.lastList = {}
    N.UpdateListen()
    check(not N.Listening(), "ni donjon prévu ni quête élite : les canaux ne sont pas écoutés")
    Q.lastList = { { id = 501, title = "Le chef des Tranchebauges", elite = true, obj = {} } }
    N.UpdateListen()
    check(N.Listening(), "quête élite au journal : canaux écoutés")
    local before = 0
    for _ in pairs(TreeAIDB) do before = before + 1 end
    local told
    stub("ChatFrameUtil", { SendTell = function(who) told = who end })
    local noise = { "WTS sac 10 places pas cher", "quelqu'un pour un duel ?", "LFM strat UD 2 dps", "vends cuir", "lol",
      "cherche guilde chill", "tank cherche groupe pour farmer", "WTB minerai de fer" }
    for i = 1, 49 do
      M.FireEvent("CHAT_MSG_CHANNEL", noise[(i % #noise) + 1], "Bavard" .. i .. "-Royaume", "", "4. Commerce", "", "", 0, 4, "Commerce", 0, i, "Player-1-" .. i)
      M.Advance(0.25)
    end
    check(#N.recent == 0, "49 messages sans rapport (dont Stratholme hors niveau) : rien : " .. #N.recent)
    M.FireEvent("CHAT_MSG_CHANNEL", "LF1M DPS kraul puis Le chef des Tranchebauges", "Truc-Royaume", "", "4. Recherche de groupe", "", "", 0, 4, "RechercheDeGroupe", 0, 99, "Player-1-99")
    check(#N.recent == 1, "le 50e : 1 groupe trouvé")
    local e = T._suggestions["Annonces:lfg"]
    check(e and e.text == "Canal 4 : Truc cherche un DPS pour Kraal de Tranchebauge (à l'instant)", "ligne : " .. tostring(e and e.text))
    print("VOIT: " .. tostring(e and e.text))
    if e and e.onClick then M.Hw(function() T:UserAction(e.onClick, e) end) end
    check(told == "Truc-Royaume", "clic : zone de saisie « /w Truc » ouverte (le joueur envoie)")
    local after = 0
    for _ in pairs(TreeAIDB) do after = after + 1 end
    check(after == before, "rien de sauvé dans TreeAIDB")
    -- en verrou du chat (message secret) : ignoré
    M.Advance(1)
    if forever then
      N.recent = {}
      M.chatLockdown = true
      M.FireEvent("CHAT_MSG_CHANNEL", "LFM dps kraul", "Autre-Royaume", "", "", "", "", 0, 4, "", 0, 1, "")
      M.chatLockdown = false
      check(#N.recent == 0, "verrou du chat (message secret) : ignoré")
    end
    -- plafond de 5 messages par seconde
    N.recent = {}
    for i = 1, 20 do M.FireEvent("CHAT_MSG_CHANNEL", "LFM tank kraul", "Rafale" .. i, "", "", "", "", 0, 4, "", 0, i, "") end
    check(#N.recent <= 6, "rafale : ≤ 5 messages lus par seconde (" .. #N.recent .. ")")
    check(N.Match("cherche heal pour la cathé ce soir", { { label = "Monastère écarlate", words = { "cathé" } } }) ~= nil, "abréviation accentuée")
    check(N.Match("la cathédrale est belle", { { label = "Monastère écarlate", words = { "cathé" } } }) == nil, "pas un groupe : rien")
    Q.lastList = oldList
    N.recent = {}
    N.UpdateListen()
    rawset(_G, "ChatFrameUtil", saved.ChatFrameUtil or nil) saved.ChatFrameUtil = nil
    if T.ClearSuggestion then T:ClearSuggestion("Annonces:lfg") end
  end

  -- ================================================================ B20 : Foire de Sombrelune et fêtes
  if want("fete") then
    local N = T.Annonces
    local opened = 0
    stub("C_Calendar", {
      OpenCalendar = function() opened = opened + 1 end,
      GetNumDayEvents = function(off, day) return (off == 0 and day == 14) and 2 or 0 end,
      GetDayEvent = function(_, _, i)
        if i == 1 then return { title = "Fête du Nouvel an", calendarType = "PLAYER" } end
        return { title = "Foire de Sombrelune", calendarType = "HOLIDAY", sequenceType = "ONGOING", endTime = { year = 2026, month = 11, monthDay = 15, weekday = 1, hour = 23, minute = 59 } }
      end })
    stub("C_DateAndTime", { GetCurrentCalendarTime = function() return { year = 2026, month = 11, monthDay = 14, weekday = 7, hour = 12, minute = 0 } end })
    N.char.calDay = nil
    N.OpenCalendarOnce()
    check(opened == 1, "calendrier demandé (sans fenêtre)")
    M.FireEvent("CALENDAR_UPDATE_EVENT_LIST")
    local e = T._suggestions["Annonces:fete"]
    check(e and e.text == "Foire de Sombrelune jusqu'à dimanche : buff de Sayge et tickets de la foire", "fête : " .. tostring(e and e.text))
    print("VOIT: " .. tostring(e and e.text))
    N.OpenCalendarOnce()
    check(opened == 1, "une lecture par jour")
    rawset(_G, "C_Calendar", saved.C_Calendar or nil) saved.C_Calendar = nil
    rawset(_G, "C_DateAndTime", saved.C_DateAndTime or nil) saved.C_DateAndTime = nil
    check(N.ReadCalendar() == nil, "pas de calendrier sur le client : rien (pas d'erreur)")
  end

  -- ================================================================ B12 : zones chaudes JcJ
  if want("pvp") then
    local Z = T.PvPZones
    check(Z and Z.OnEnemyUnit and Z.Check, "module Zones chaudes JcJ")
    Z.char.heat = {}
    local wx, wy = 1050, 2050
    stub("UnitPosition", function(u) if u == "player" then return wy, wx, 0, 1 end end)
    M.player.subzone = "Camp des harpies"
    local function enemy(i, targetsMe)
      local u = "nameplate" .. i
      M.units[u] = { name = "Ennemi" .. i, isPlayer = true, hostile = true, level = 30, faction = "Alliance", guid = "Player-1-0000" .. i, targetsPlayer = targetsMe }
      ctx.fire("NAME_PLATE_UNIT_ADDED", u)
    end
    M.player.pvp = false
    for i = 1, 3 do enemy(i) end
    check(next(Z.char.heat) == nil, "pas de drapeau JcJ (serveur JcE) : rien de rangé")
    M.player.pvp = true
    for i = 1, 7 do enemy(i) end
    enemy(3)
    local key = Z.MyCell()
    local e = key and Z.char.heat[key]
    check(e and e.e == 7 and e.fac == "Alliance", "7 joueurs ennemis vus (une fois chacun) : " .. tostring(e and e.e))
    enemy(8, true)
    M.FireEvent("PLAYER_DEAD")
    check(e and e.k == 1 and e.lk, "mort avec un ennemi qui te ciblait : « sûrement tué par un joueur »")
    for i = 1, 8 do M.units["nameplate" .. i] = nil end
    M.Advance(60)
    -- ailleurs, la boussole pointe vers le camp : prévenu avant d'y entrer
    wx, wy = 1050, 1350
    local Cm = T.Compass
    local oldCur, oldGeo = Cm.Current, Cm.Geo and Cm.Geo.World
    Cm.Current = function() return { mapID = 1, x = 50, y = 50 } end
    if Cm.Geo then Cm.Geo.World = function() return 1, 2100, 1050 end end
    local txt = Z.Check()
    check(txt and txt:find("Attention : 8 Alliance vus ce soir autour de Camp des harpies, sûrement tué par un joueur là il y a ", 1, true),
      "avertissement avant le trajet : " .. tostring(txt))
    print("VOIT: " .. tostring(txt))
    check(T._suggestions["PvPZones:hot"] ~= nil, "ligne affichée")
    check(Z.Check() == nil, "pas redit avant 10 min")
    -- mort sans ennemi autour : pas comptée comme tuée par un joueur
    M.Advance(30)
    local k0 = e.k
    M.FireEvent("PLAYER_DEAD")
    check(e.k == k0, "mort sans joueur ennemi : rien de déduit")
    -- 3 jours plus tard : oublié
    M.serverTime = M.serverTime + 4 * 86400
    Z.Prune()
    check(next(Z.char.heat) == nil, "oublié après 3 jours")
    Cm.Current = oldCur
    if Cm.Geo then Cm.Geo.World = oldGeo end
    M.player.pvp = nil
    rawset(_G, "UnitPosition", saved.UnitPosition or nil) saved.UnitPosition = nil
  end

  -- ================================================================ B14 : bateaux et zeppelins « part dans 1:40 »
  if want("boat") then
    local R, N = T.Route, T.NavTime
    check(R and R.BoatWait and N and N.SPFBoatDeparture, "Route.BoatWait + NavTime.SPFBoatDeparture")
    if R.char then R.char.boat = {} end
    local at = GetServerTime()
    local w0, _, known0 = R.BoatWait(3, 4, at)
    check(w0 == 303 / 2 and known0 == false, "sans Shortest Path ni départ vu : demi-période, dit « environ »")
    local calls = 0
    stub("ShortestPathForever", { API = { Estimate = function() return 300 end, EstimateDetail = function(m1, x1, y1, m2)
      calls = calls + 1
      check(type(m1) == "number" and type(x1) == "number" and x1 <= 1 and type(m2) == "number", "coordonnées 0..1 comme Estimate")
      return 520, { { mode = "walk", to = "Quai", seconds = 20, wait = 0 }, { mode = "zeppelin", to = "Orgrimmar", seconds = 105, wait = 100 } }
    end } })
    N.boat.cache, N.boat.at = {}, -1e9
    local w, cross, known = R.BoatWait(3, 4, at)
    check(w == 100 and cross == 105 and known == true, "Shortest Path : part dans 100 s (pas 151) : " .. tostring(w))
    check(R.MSS and R.MSS(w) == "1:40", "« part dans 1:40 »")
    local w2 = R.BoatWait(3, 4, at + 60)
    check(w2 == 40 and calls == 1, "réponse gardée (un seul appel), attente à l'heure d'arrivée au quai : " .. tostring(w2))
    -- jamais en combat
    N.boat.cache, N.boat.at = {}, -1e9
    M.EnterCombat()
    local _, _, k3 = R.BoatWait(3, 4, at)
    check(calls == 1 and k3 == false, "en combat : aucun appel à Shortest Path")
    M.LeaveCombat()
    -- son API change (erreur) : plus aucun appel de la session
    rawset(_G, "ShortestPathForever", { API = { EstimateDetail = function() error("boom") end } })
    N.boat.cache, N.boat.at = {}, -1e9
    R.BoatWait(3, 4, at)
    check(N.boat.bad ~= nil, "erreur de son API : coupé et noté pour le rapport")
    N.boat.bad, N.boat.cache, N.boat.at = nil, {}, -1e9
    rawset(_G, "ShortestPathForever", saved.ShortestPathForever or nil) saved.ShortestPathForever = nil
  end

  -- ================================================================ B16 : liste de courses Auctionator en un clic
  if want("atr") then
    local D = T.AHDesk
    M.AddItem(2589, { name = "Étoffe de lin", classID = 7 })
    M.AddItem(118, { name = "Potion de soins mineure", classID = 0 })
    local PL, B = T.ProfLevel, T.Bags
    local oldC, oldS = PL and PL.Components, B and B.Shopping
    if PL then PL.Components = function() return { { line = "tailoring", items = { { id = 2589, n = 40, src = "ah" }, { id = 2320, n = 5, src = "vendor" } } } } end end
    if B then B.Shopping = function() return { { cat = "hpot", id = 118, n = 5, src = "hv", ah = 2500 }, { cat = "pet", n = 10 } } end end
    D:Clear("atr")
    D.ShowAtrList()
    check(T._suggestions["AHDesk:atr"] == nil, "sans Auctionator : pas de bouton")
    local made, conv = nil, 0
    stub("Auctionator", { API = { v1 = {
      CreateShoppingList = function(caller, name, list) made = { caller = caller, name = name, list = list } end,
      ConvertToSearchString = function(_, term) conv = conv + 1 return '"' .. term.searchString .. '";;0;0;0;0;0;0;0;0;;#;;' .. term.quantity end } } })
    D.ShowAtrList()
    local e = T._suggestions["AHDesk:atr"]
    check(e and e.text == "Liste TreeAI dans Auctionator (2 objets)", "bouton : " .. tostring(e and e.text))
    print("VOIT: " .. tostring(e and e.text))
    check(made == nil, "rien écrit avant ton clic")
    if e and e.onClick then M.Hw(function() T:UserAction(e.onClick, e) end) end
    check(made and made.caller == "TreeAI" and made.name == "TreeAI" and #made.list == 2 and conv == 2, "clic : liste « TreeAI » écrite dans Auctionator (2 recherches)")
    check(made and made.list[1]:find('"Potion de soins mineure"', 1, true) and made.list[2]:find(";40", 1, true), "recherches exactes avec la quantité")
    if PL then PL.Components = oldC end
    if B then B.Shopping = oldS end
    rawset(_G, "Auctionator", saved.Auctionator or nil) saved.Auctionator = nil
  end

  -- ================================================================ profil du joueur (« sur ») : ce qui y tourne
  if only == "sur" then
    check(T:ModuleProfile() == "sur", "profil « sur »")
    -- Export (allumé en « sur ») apprend les drops de quête sur Forever malgré l'absence de GetLootSourceInfo
    local X = T.Export
    local NPC, PAW = 1131, 884
    M.AddItem(PAW, { name = "Patte de loup", classID = 12 })
    if X and X.data then X.data._itemNpcs = { [PAW] = { [NPC] = true } } end
    if TreeAIDB.learn then TreeAIDB.learn.drops = {} end
    for n = 1, 6 do
      M.target = { exists = true, name = "Loup affamé", guid = guid(NPC, n), dead = true }
      M.loot = n % 2 == 0 and { { id = PAW, name = "Patte de loup" } } or { { name = "2 pa" } }
      M.FireEvent("LOOT_OPENED", false)
    end
    local L = TreeAIDB.learn and TreeAIDB.learn.drops and TreeAIDB.learn.drops[PAW]
    check(L and L.n == 6 and L.k == 3, "« sur » : Export apprend le taux de la Patte (3 sur 6) : " .. tostring(L and L.n))
    -- (5.2 INTEG) à la demande en « sur » : HV + bureau (HV / marchand / courrier ouverts), zones chaudes (marqué JcJ)
    -- endormis tant que leur condition manque ; Stats en part légère ; Annonces allumé mais sourd (rien en jeu)
    M.player.pvp = false
    M.FireEvent("PLAYER_FLAGS_CHANGED", "player")
    M.Advance(1, 0.1)
    for _, n in ipairs({ "Auction", "AHDesk", "PvPZones" }) do
      local m = T.modules[n]
      check(m and not m._active and m._gateOff, n .. " endormi en « sur » (condition absente)")
    end
    check(T.modules.Stats._active and T.Stats.Light(), "Stats : part légère en « sur »")
    check(T.modules.Annonces._active and not T.Annonces.Listening(), "Annonces allumé, canaux pas écoutés (rien en jeu)")
    M.loot, M.target = nil, { exists = false }
  end

  for name, v in pairs(saved) do rawset(_G, name, v or nil) end
end
