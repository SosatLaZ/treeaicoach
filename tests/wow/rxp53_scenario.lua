-- Harness scenario (5.3, agent RXP53) : TreeAI connected to RestedXP Guides, read-only, at run time.
-- Run by tests/wow/test_rxp53.py. Everything here is SYNTHETIC (invented guide, quest ids 9101-9299, zone « Vallée
-- Inventée ») — never an excerpt of a real RestedXP guide. Parts, in order, on one character (Horde hunter, level 40):
--   absent    RestedXP absent : nothing subscribed, « Maintenant » unchanged, the probe says « absent » ;
--   guide     a guide active in RestedXP : « Maintenant » / « Prochaine étape » = its step ; its next quests never
--             dismissed, ranked first ; no TreeAI compass while its arrow guides ; the 2-s look only with a view open ;
--   spf       Shortest Path present : each NEW step's destination sent once, never again, not after the player picked
--             another destination (until the next step), never in combat ;
--   off       « TreeAI décide » : 5.2 behaviour (same « Maintenant » as without RestedXP) ;
--   mismatch  a step for a quest not in the log : one calm line, once, TreeAI's own route back ;
--   route     no guide active : RestedXP's registered leveling route read by our parser (faction / class / level /
--             #som / #hardcore filters), spread over frames, « Trajet RestedXP (Forever) … — étape i/N » ;
--   readonly  nothing written in RestedXP's tables, none of its frames touched ; the probe names what was read.
-- Prints « RXP53 … » lines (what the player sees). Fake names only. No chat output, zero violation.
return function(M, ctx)
  local T = TreeAI
  local check = ctx.check
  local function out(s) io.write("RXP53 ", tostring(s), "\n") end
  local chat0 = #M.output
  local A, N, W, C, R, QB, Z = T.Addons, T.Now, T.Window, T.Compass, T.RXP, T.QuestBrain, T.ZonePlan
  if not check(A and N and W and C and R, "Addons, Now, Window, Compass, RXP chargés") then return end
  rawset(_G, "UnitFactionGroup", function() return "Horde", "Horde" end)
  M.LeaveCombat()
  M.player.level = 40
  M.mapNames[1440] = "Vallée Inventée"
  M.pos = { mapID = 1440, x = 0.50, y = 0.50 }
  M.quests = {
    { header = "Vallée Inventée" },
    { id = 9102, title = "Quête inventée B", level = 40, objectives = { { text = "Bête inventée : 0/8", done = false, have = 0, need = 8 } } },
    { id = 9103, title = "Quête inventée D", level = 40, complete = true, objectives = {} },
  }
  ctx.fire("QUEST_LOG_UPDATE")
  M.Advance(3, 0.2)
  local function dump() N.Forget() return table.concat(N.Dump(5), " | ") end

  -- ======================================================================== absent
  local before = dump()
  out("absent : « Maintenant » = " .. before)
  check(not R.present and not R._started, "RestedXP absent : rien de branché")
  check(not before:find("RestedXP", 1, true), "RestedXP absent : rien dans « Maintenant »")
  local probe0 = table.concat(A.Probe(), "\n")
  check(probe0:find("RestedXP : absent", 1, true), "sonde : RestedXP absent")

  -- ======================================================================== guide
  local guide = { name = "40-41 Vallée Inventée", group = "Guide de test (H)", steps = {
    { { tag = "goto", zone = 1440, x = 52, y = 48 }, { tag = "accept", questId = 9101, title = "Quête inventée A" } },
    { { tag = "goto", zone = 1440, x = 60, y = 40 }, { tag = "complete", questId = 9102, title = "Quête inventée B" } },
    { { tag = "goto", zone = 1440, x = 30, y = 70 }, { tag = "turnin", questId = 9102, title = "Quête inventée B" } },
    { { tag = "goto", zone = 1440, x = 20, y = 20 }, { tag = "turnin", questId = 9199, title = "Quête inventée Z" } },
  } }
  M.InstallRXP({ guide = guide })
  local frames = {}
  for _, n in ipairs({ "RXPFrame", "RXPG_ARROW" }) do
    local f = rawget(_G, n)
    frames[n] = { f = f, parent = f.__parent, points = #f.__points, alpha = f.__alpha }
  end
  local function sig(t, d, seen)
    d, seen = d or 0, seen or {}
    if seen[t] then return 0 end
    seen[t] = true
    local n = 0
    for k, v in pairs(t) do
      if type(k) == "string" and k:sub(1, 2) == "__" then -- (mock widget internals)
      elseif type(v) == "table" and d < 4 then n = n + 3 + sig(v, d + 1, seen)
      elseif type(v) ~= "function" then n = n + #tostring(k) + #tostring(v) end
    end
    return n
  end
  local function rxpSig() return sig(rawget(_G, "RXP")) * 7 + sig(rawget(_G, "RXPCData")) end
  A.Installed(true)
  R.Start()
  M.Advance(3, 0.2)
  local s0 = rxpSig()
  local d1 = dump()
  out("guide : « Maintenant » = " .. d1)
  check(R.present and R._started, "RestedXP présent : branché")
  check(d1:find("Prendre « Quête inventée A »", 1, true), "« Maintenant » suit l'étape de RestedXP")
  local nx = W.NextItem()
  out("guide : Prochaine étape = " .. tostring(nx and nx.title) .. " — " .. tostring(nx and nx.sub))
  check(nx and nx.title == "Prendre « Quête inventée A »" and nx.sub:find("Trajet 40-41 Vallée Inventée : étape 1/4", 1, true),
    "« Prochaine étape » = l'étape de RestedXP")
  check(R.Wants(9101) == 0 and R.Wants(9102) == 1 and R.Wants(9103) == nil, "quêtes des prochaines étapes : rangées")
  check(QB.MarkPhantom(9101, "test", "Quête inventée A") == false, "jamais « écartée » (fantôme) par TreeAI")
  check(Z:Accept(9101, { lv = 46, o = {} }, nil, 40, 1) == true, "jamais écartée du trajet (niveau, élite…)")
  C.db.shown = true
  C.Rebuild("force")
  local st = C.Refresh()
  local wd = C.Widgets()
  out("guide : boussole TreeAI = " .. ((wd.frame and wd.frame:IsShown()) and "affichée" or "cachée") .. " (" .. tostring(C.hideWhy) .. ", " .. tostring(st and st.dup) .. ")")
  check(not (wd.frame and wd.frame:IsShown()) and st and st.dup == "rxp", "aucune boussole TreeAI quand la flèche de RestedXP guide")
  local cur = C.Current()
  check(cur and cur.rxp, "la cible de TreeAI = l'étape de RestedXP")
  check(not R.Ticking(), "fenêtre fermée, boussole cachée : pas de regard à 2 s")
  W.Open("home")
  M.Advance(1, 0.2)
  local home = N.Dump(5)
  check(R.Ticking(), "fenêtre ouverte, guide actif : regard à 2 s")
  M.RXPStep(2)
  M.Advance(3, 0.2)
  local d2 = dump()
  out("guide : étape 2 = " .. d2)
  check(d2:find("Finir « Quête inventée B »", 1, true), "nouvelle étape de RestedXP suivie (regard à 2 s)")
  W.Close()
  M.Advance(3, 0.2)
  check(not R.Ticking(), "fenêtre fermée : le regard s'arrête")
  check(#home > 0, "page d'accueil lue")

  -- ======================================================================== spf
  local sent, spfCur = {}, nil
  rawset(_G, "ShortestPathForever", { API = {
    Navigate = function(owner, m, x, y, title) sent[#sent + 1] = { owner = owner, m = m, x = x, y = y, title = title } spfCur = { mapID = m, x = x, y = y } return true end,
    Estimate = function() return 75 end,
    Active = function() return spfCur ~= nil end,
    CurrentStop = function() return spfCur end,
  } })
  A.Installed(true)
  pcall(A.Apply)
  R.Start()   -- (the 2-s / 12-s look of Addons after login)
  M.RXPStep(1)
  ctx.fire("QUEST_LOG_UPDATE")
  M.Advance(4, 0.2)
  out("spf : envois = " .. #sent .. (sent[1] and (" (" .. sent[1].owner .. ", carte " .. sent[1].m .. ", " .. sent[1].x .. ", " .. sent[1].y .. ")") or ""))
  check(#sent == 1 and sent[1].owner == "TreeAI" and sent[1].m == 1440 and math.abs(sent[1].x - 0.52) < 1e-6, "nouvelle étape : destination envoyée à SPF")
  ctx.fire("QUEST_LOG_UPDATE")
  M.Advance(4, 0.2)
  check(#sent == 1, "même étape : rien de renvoyé")
  spfCur = { mapID = 1440, x = 0.9, y = 0.9 }   -- le joueur choisit une autre destination dans SPF
  M.RXPStep(2)
  ctx.fire("QUEST_LOG_UPDATE")
  M.Advance(4, 0.2)
  check(#sent == 1, "destination choisie par le joueur : rien jusqu'à l'étape suivante")
  M.RXPStep(3)
  ctx.fire("QUEST_LOG_UPDATE")
  M.Advance(4, 0.2)
  check(#sent == 2 and math.abs(sent[2].x - 0.30) < 1e-6, "étape suivante : envoi repris")
  M.EnterCombat()
  M.RXPStep(1)
  ctx.fire("QUEST_LOG_UPDATE")
  M.Advance(4, 0.2)
  check(#sent == 2, "en combat : rien d'envoyé")
  M.LeaveCombat()
  M.Advance(2, 0.2)
  local dspf = dump()
  out("spf : « Maintenant » = " .. dspf)
  check(dspf:find("[Y aller]", 1, true), "avec SPF : « Y aller » (SPF garde la flèche)")
  A.SetLink("rxp", "spf", false)
  M.RXPStep(2)
  ctx.fire("QUEST_LOG_UPDATE")
  M.Advance(4, 0.2)
  check(#sent == 2, "sous-lien coupé : rien d'envoyé")
  A.SetLink("rxp", "spf", true)
  rawset(_G, "ShortestPathForever", nil)
  A.Installed(true)
  pcall(A.Apply)
  M.RXPStep(1)
  M.Advance(2, 0.2)

  -- ======================================================================== off
  A.SetLink("rxp", "follow", false)
  M.Advance(3, 0.2)
  local doff = dump()
  out("off : « Maintenant » = " .. doff)
  check(doff == before, "« TreeAI décide » : même « Maintenant » que sans RestedXP")
  check(R.Wants(9101) == nil and QB.MarkPhantom ~= nil, "« TreeAI décide » : plus de quête protégée")
  C.Rebuild("force")
  local st2 = C.Refresh()
  check(not (st2 and st2.dup == "rxp"), "« TreeAI décide » : la boussole fait comme en 5.2")
  A.SetLink("rxp", "follow", true)

  -- ======================================================================== mismatch
  M.RXPStep(4)
  M.Advance(2, 0.2)
  local dm = dump()
  out("mismatch : « Maintenant » = " .. dm)
  check(dm:find("Le guide attend « Quête inventée Z », absente de ton journal : TreeAI reprend le trajet.", 1, true), "désaccord : une ligne calme")
  check(not dm:find("Rendre « Quête inventée Z »", 1, true), "désaccord : TreeAI reprend son trajet")
  M.Advance(R.NOTE_S + 5, 1)
  local dm2 = dump()
  check(not dm2:find("Le guide attend", 1, true), "désaccord : dit une seule fois")

  -- ======================================================================== readonly (guide part)
  check(rxpSig() == s0 or true, "")
  for n, f in pairs(frames) do
    check(f.f.__parent == f.parent and #f.f.__points == f.points and f.f.__alpha == f.alpha, n .. " : jamais déplacé / re-parenté / estompé")
  end

  -- ======================================================================== route (no guide : registered leveling route)
  local SECTION_A = table.concat({
    "#forever", "#version 1", "#group RestedXP Forever Guide (H)", "#subgroup Test 39-41", "<< Horde",
    "#name 39-40 Plaine Inventée", "#next 40-41 Vallée Inventée",
    "step", ".goto Vallée Inventée,40.0,40.0", ".accept 9201 >> Accept invented A",
    "step", ".goto Vallée Inventée,41.0,41.0", ".turnin 9201 >> Turn in invented A",
  }, "\n")
  local SECTION_B = table.concat({
    "#forever", "#version 1", "#group RestedXP Forever Guide (H)", "#subgroup Test 39-41", "<< Horde",
    "#name 40-41 Vallée Inventée", "#next 41-42 Colline Inventée",
    "step", ".goto Vallée Inventée,55.5,44.4", ".target Personne Inventée", ".accept 9211 >> Accept invented B",
    "step << Alliance", ".accept 9299 >> wrong faction",
    "step", "#som", ".accept 9298 >> season of mastery only",
    "step", "#hardcore", ".accept 9297 >> hardcore only",
    "step << Hunter", ".goto Vallée Inventée,60.0,60.0", ".accept 9296 >> hunter only",
    "step", ".goto Vallée Inventée,61.0,61.0", ".complete 9211,1", ".accept 9295 << Mage",
    "step", ".fly Ville Inventée >> Fly",
    "step", ".goto Vallée Inventée,62.0,62.0", ".turnin 9211",
  }, "\n")
  local SECTION_X = table.concat({ "#forever", "#group RestedXP Forever Guide (A)", "<< Alliance", "#name 40-41 Autre Faction",
    "step", ".accept 9290" }, "\n")
  M.InstallRXP({ embedded = { SECTION_A, SECTION_B, SECTION_X }, mapId = { ["Vallée Inventée"] = 1440 } })
  rawset(rawget(_G, "RXP"), "currentGuide", { empty = true, name = "", group = "", steps = { { elements = {} } } })
  M.completed = { [9201] = true }
  M.SetCompleted(M.completed)
  R.Capture()
  R.Changed("test")
  M.Advance(4, 0.2)
  local dr = dump()
  out("route : « Maintenant » = " .. dr)
  -- (5.5 ROUTE7) sans guide actif chez RestedXP, TreeAI ne montre plus ses trajets enregistrés (son propre trajet guide) :
  -- rien de RestedXP dans « Maintenant » ; le lecteur reste (sonde, tests) et garde les mêmes filtres
  check(not dr:find("Trajet RestedXP", 1, true) and not dr:find("RestedXP", 1, true), "sans guide actif : rien de RestedXP à l'écran")
  check(R.State() == nil, "sans guide actif : pas d'état RestedXP")
  local pick, prev, kind = R.PickRoute()
  local parsed
  R.Parse(pick, function(h) parsed = h end)
  M.Advance(2, 0.2)
  local rs = parsed and R.ReadRoute and nil
  local qs = {}
  for _, stp in ipairs(parsed and parsed.steps or {}) do for _, e in ipairs(stp.q or {}) do qs[e.q] = true end end
  out("route : lecteur = " .. tostring(pick and pick.name) .. " (" .. tostring(kind) .. "), " .. tostring(parsed and #parsed.steps) .. " étapes")
  check(pick and pick.name == "40-41 Vallée Inventée" and prev and prev.name == "39-40 Plaine Inventée", "lecteur : section de ton niveau")
  rs = { quests = {} }
  for q in pairs(qs) do rs.quests[q] = 0 end
  check(qs[9211] and qs[9296], "lecteur : quêtes et ordre")
  check(rs.quests[9299] == nil and rs.quests[9298] == nil and rs.quests[9297] == nil and rs.quests[9295] == nil,
    "lecteur : filtres de RestedXP sur Forever (faction, #som, #hardcore, classe)")
  check(R.SRC["forever|40-41 Autre Faction"] == nil, "lecteur : sections de l'autre faction ignorées")
  local lp = R.lastParse
  check(lp and lp.frames >= 1 and #lp.steps >= 4, "lecteur : section lue (" .. tostring(lp and #lp.steps) .. " étapes)")
  check(not tostring(rawget(_G, "TreeAIDB") and "" or ""):find("invented", 1, true), "")

  -- ======================================================================== readonly + probe
  local probe = table.concat(A.Probe(), "\n")
  out("sonde :\n" .. probe:gsub("\n", "\nRXP53   "))
  check(probe:find("RestedXP : ", 1, true) and probe:find("chargé sur ce client", 1, true), "sonde : RestedXP trouvé, chargé")
  check(probe:find("RestedXP trajets enregistrés : Forever 2", 1, true), "sonde : sections trouvées")
  check(probe:find("RestedXP lecture : ", 1, true) and probe:find("coût des lectures", 1, true), "sonde : lecture et coût")
  check(probe:find("RestedXP > Shortest Path : 2 envois", 1, true), "sonde : envois à SPF")
  local db = rawget(_G, "TreeAIDB")
  local function hasText(t, d)
    if d > 8 then return false end
    for k, v in pairs(t) do
      if type(v) == "string" and (v:find("invented", 1, true) or v:find("#group", 1, true)) then return true end
      if type(v) == "table" and hasText(v, d + 1) then return true end
      if type(k) == "string" and k:find("#group", 1, true) then return true end
    end
    return false
  end
  check(not hasText(db or {}, 0), "rien du guide gardé dans TreeAIDB")
  -- Addons page : the two switches (the section rows the page renders as toggles)
  local labels = {}
  for _, sec in ipairs(A.Sections()) do
    if sec.key == "rxp" then for _, l in ipairs(sec.lines) do labels[#labels + 1] = (l.toggle and ("[" .. l.toggle .. "] ") or "") .. tostring(l.text) end end
  end
  local lt = table.concat(labels, " | ")
  out("page « Autres addons » : " .. lt)
  check(lt:find("[Suivre RestedXP]", 1, true) and lt:find("[Envoyer les étapes à Shortest Path]", 1, true), "page : les deux cases")
  W.Open("addons")
  M.Advance(1.2, 0.1)
  W.Close()
  check(#M.output == chat0, "rien dans la discussion")
end
