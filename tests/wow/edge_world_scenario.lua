-- Harness scenario (5.2 EDGE-A, items 10, 15, 19), profil par défaut « sur » :
--  10. Mémoire des rares (Detect.lua) : vignette vivante (PV %), morte, retour observé ; partage « 4;E;rare » au groupe
--      et réception (bornes vérifiées) ; ligne en arrivant dans la zone.
--  15. Cimetières exacts (Speed.lua) : mort, pas encore libéré → cimetière le plus proche du corps (liste du jeu).
--  19. Macro « TAI Rares Zone » (Macros.lua) : /targetexact des rares connus de la zone (mémoire + QuestieDB lue par
--      paquets), le plus proche en dernier, 255 caractères au plus, réécrite hors combat.
-- Noms factices. lua5.1 tests/wow/harness.lua --class HUNTER --scenario tests/wow/edge_world_scenario.lua wow_addon/TreeAI
return function(M, ctx)
  local T = TreeAI
  local check = ctx.check
  local D, S, Mc = T.Detect, T.Speed, T.modules.Macros
  check(D and D.RareMemoryText and S and S.NearestGraveyard and Mc and Mc.CLICK_SRC.zoneRares, "modules chargés (sur)")
  if not (D and D.RareMemoryText and S and Mc) then return end
  if M.inCombat then M.LeaveCombat() end
  local Sg = T._suggestions
  M.pos = { mapID = 1424, x = 0.5, y = 0.4 }

  -- ---------------------------------------------------------------- 10. mémoire des rares
  local VIG = { ["Vignette-1"] = { vignetteGUID = "Vignette-1", objectGUID = "Creature-0-0-0-0-5001-1", name = "Gueule-de-fer",
    isDead = false, atlasName = "VignetteKill", type = 0, vignetteID = 11, onMinimap = true, pos = { 0.55, 0.4 }, hp = 0.4 } }
  local oldVI = rawget(_G, "C_VignetteInfo")
  rawset(_G, "C_VignetteInfo", {
    GetVignettes = function() local t = {} for k in pairs(VIG) do t[#t + 1] = k end table.sort(t) return t end,
    GetVignetteInfo = function(id) return VIG[id] end,
    GetVignettePosition = function(id) local v = VIG[id] if v then return { x = v.pos[1], y = v.pos[2] } end end,
    GetHealthPercent = function(id) local v = VIG[id] return v and v.hp end,
  })
  M.group = { { name = "Amie", class = "MAGE", level = 26, online = true } }
  ctx.fire("GROUP_ROSTER_UPDATE")
  M.Advance(3, 0.5)
  local sent0 = #M.sentAddon
  ctx.fire("VIGNETTES_UPDATED")
  M.Advance(6, 0.5)
  local L = TreeAIDB.learn and TreeAIDB.learn.rares
  local e = L and L[5001]
  check(e and e.alive == true and e.hp == 40 and e.m == 1424, "rare vivant retenu (n° de PNJ, carte, 40 % PV)")
  local memo = D.RareMemoryText(1424) or ""
  check(memo == "Rares de la zone : Gueule-de-fer (vivant il y a 1 min, 40 % PV : quelqu'un le tape)", "mémoire : " .. memo)
  local shared
  for i = sent0 + 1, #M.sentAddon do
    local m = M.sentAddon[i]
    if tostring(m.msg or m[2]):find("4;E;rare;5001;1424;550;400;Gueule-de-fer", 1, true) then shared = true end
  end
  check(shared, "repéré : partagé une fois au groupe (« 4;E;rare;… »)")
  -- mort, puis revenu deux fois : « revient en général après … »
  VIG["Vignette-1"].isDead = true
  ctx.fire("VIGNETTES_UPDATED")
  M.Advance(1, 0.5)
  check(e.alive == false and D.RareMemoryText(1424):find("Gueule-de-fer (vu il y a 1 min, mort)", 1, true), "mort retenu")
  local t0 = 1000000
  local r = { n = "Rare-test" }
  D.RareObserve(r, false, t0) D.RareObserve(r, true, t0 + 2700)
  D.RareObserve(r, false, t0 + 3000) D.RareObserve(r, true, t0 + 3000 + 3300)
  check(#r.obs == 2 and D.RareFact(r, t0 + 6400):find("revient en général après 45 min ou plus", 1, true),
    "2 retours observés : le plus court (45 min) : " .. tostring(D.RareFact(r, t0 + 6400)))
  D.RareObserve(r, false, t0 + 7000)
  check(not D.RareFact({ n = "Seul", alive = false, deadAt = t0, obs = { 600 } }, t0 + 60):find("revient", 1, true),
    "une seule observation : rien sur le retour")
  -- un ami TreeAI a vu un rare
  local function grp(payload) M.DeliverAddon("TREEAI", "1~GRP~" .. math.random(1000, 9999) .. "~1/1~r" .. payload, "PARTY", "Amie-Royaume") end
  grp("4;E;rare;5002;1424;300;700;Croc-test")
  M.Advance(1, 0.5)
  local f = Sg["Detect:friendRare"]
  check(f and f.text == "Ton ami Amie a vu un rare : Croc-test (clic : y aller)", "ligne de l'ami : " .. tostring(f and f.text))
  check(L[5002] and math.abs(L[5002].x - 0.3) < 1e-9 and L[5002].by == "Amie", "rare de l'ami retenu (vu par Amie)")
  T:ClearSuggestion("Detect:friendRare")
  grp("4;E;rare;5003;1424;3000;700;Hors-bornes")
  grp("4;E;rare;abc;1424;300;700;Pas-un-nombre")
  M.Advance(1, 0.5)
  check(not L[5003] and not Sg["Detect:friendRare"], "message hors bornes : ignoré")
  -- en arrivant dans la zone : le rare vu vivant récemment
  D.RareHint()
  local h = Sg["Detect:rareMemo"]
  check(h and h.text:find("^Rare dans la zone : Croc%-test, vu vivant il y a 1 min"), "ligne en arrivant : " .. tostring(h and h.text))
  M.group = {}
  ctx.fire("GROUP_ROSTER_UPDATE")

  -- ---------------------------------------------------------------- 19. macro « TAI Rares Zone »
  local spawns = {}
  local npcs = { [6001] = { name = "Rare-loin", rank = 4, spawns = { [40] = { { 90, 90 } } } },
    [6002] = { name = "Rare-élite-près", rank = 2, spawns = { [40] = { { 52, 41 } } } },
    [6003] = { name = "Garde-normal", rank = 0, spawns = { [40] = { { 50, 40 } } } },
    [6004] = { name = "Rare-ailleurs", rank = 4, spawns = { [41] = { { 50, 50 } } } } }
  for i = 1, 30 do npcs[7000 + i] = { name = ("Rare-numéro-%02d"):format(i), rank = 4, spawns = { [40] = { { 10 + i, 80 } } } } end
  M.InstallQuestieDB({ npcs = npcs, areaToMap = { [40] = 1424, [41] = 1416 } })
  local src = Mc.CLICK_SRC.zoneRares
  local text, info = src()
  check(text and text:find("/targetexact Croc-test", 1, true), "mémoire tout de suite (QuestieDB en préparation) : " .. tostring(info))
  M.Advance(3, 0.1)   -- l'index QuestieDB se construit par paquets (une image chacun)
  text, info = src()
  check(text and #text <= 255, "255 caractères au plus (" .. tostring(text and #text) .. ")")
  check(text and not text:find("Garde-normal", 1, true) and not text:find("Rare-ailleurs", 1, true), "ni monstre normal, ni autre carte")
  local lines = {}
  for l in tostring(text):gmatch("[^\n]+") do lines[#lines + 1] = l end
  check(lines[#lines] == "/targetexact Rare-élite-près", "le plus proche en dernier (il reste ciblé) : " .. tostring(lines[#lines]))
  for _, l in ipairs(lines) do check(l:find("^/targetexact [^\n;]+$"), "ligne propre : " .. l) end
  M.InstallQuestieDB({})
  rawset(_G, "LibQuestieDB", nil) rawset(_G, "QuestDB", nil) rawset(_G, "NpcDB", nil) rawset(_G, "ObjectDB", nil) rawset(_G, "ItemDB", nil)
  rawset(_G, "C_VignetteInfo", oldVI)

  -- ---------------------------------------------------------------- 15. cimetières exacts
  local Geo = T.Geo
  local oldPlayer, oldSteps = Geo.Player, T.Planner.GetActiveSteps
  Geo.Player = function() return 1424, 80, 50 end
  T.Planner.GetActiveSteps = function() return {}, 0, 0, "test" end
  local oldDI = rawget(_G, "C_DeathInfo")
  rawset(_G, "C_DeathInfo", { GetGraveyardsForMap = function(map)
    if map == 1424 then return { { position = { x = 0.5, y = 0.5 }, name = "Cimetière-test", graveyardID = 3 },
      { position = { x = 0.1, y = 0.9 }, name = "Cimetière-loin", graveyardID = 4 } } end
    return {}
  end, GetCorpseMapPosition = function() return nil end })
  M.player.dead, M.player.ghost = true, false
  ctx.fire("PLAYER_DEAD")
  T:InvalidatePlayerState()
  S:Tick()
  local rl = Sg["Speed:release"]
  local d = Geo.Dist(1424, 80, 50, 1424, 50, 50)
  local want = ("Si tu te libères : cimetière à %s de ton corps"):format(S.Engine.Meters(d))
  check(rl and rl.text:find(want, 1, true), "mort, pas libéré : " .. tostring(rl and rl.text) .. " / " .. want)
  check(rl and tostring(rl.tooltip):find("Cimetière-test", 1, true), "nom du cimetière dans l'infobulle")
  M.player.dead, M.player.ghost = false, false
  T:InvalidatePlayerState()
  ctx.fire("PLAYER_ALIVE")
  S:Tick()
  check(not Sg["Speed:release"], "vivant : ligne effacée")
  Geo.Player, T.Planner.GetActiveSteps = oldPlayer, oldSteps
  rawset(_G, "C_DeathInfo", oldDI)
  check(#M.blocked == 0, "aucune action bloquée (" .. #M.blocked .. ")")
end
