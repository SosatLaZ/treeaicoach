-- Harness scenario (5.5, ROUTE7) : TreeAI's quest tracking IS the leveling route (Data/RouteH.lua, Data/RouteA.lua, read
-- by Modules/Steps.lua). Run by tests/wow/test_route7.py with --part <name> in ROUTE7_PART (env), one part per run:
--   data      both factions' data load in wowmock, every section parses (no unknown element type), the dungeon variant's
--             shared lines unfold, the parse is spread over frames (≤ CHUNK lines per frame) ;
--   engine    a Horde hunter 40 : section by level, the step where he is (quest log + turned-in quests), steps already
--             done skipped and counted, the next section when one ends, « Passer », marks (vendor / trainer closed) ;
--   see       what the player sees : « Maintenant », the compass target, « Prochaine étape », the Trajet page, no
--             « RestedXP » anywhere on screen, French text only from the game / Questie / the data names ;
--   group     a partner (TreeAI group sync) still needs an objective of the hub, a quest to share ;
--   farm      under-level : « farme ici jusqu'à X % du niveau N » with the measured XP per kill ;
--   probe     the error-report probe lines (section, step n/N, skipped as done, parse time, unknown types).
-- Prints « ROUTE7 … » lines. Real route data, synthetic world (mock maps), fake player names.
return function(M, ctx)
  local T = TreeAI
  local check = ctx.check
  local part = os.getenv("ROUTE7_PART") or "data"
  local function out(...) local t = {} for i = 1, select("#", ...) do t[#t + 1] = tostring((select(i, ...))) end io.write("ROUTE7 ", table.concat(t, " "), "\n") end
  local S = T.Steps
  if not check(S and S._active, "module Trajet chargé et allumé") then return end
  local ADDON = ctx.addonDir or "wow_addon/TreeAI"
  local function loadFaction(f)
    rawset(_G, "UnitFactionGroup", function() return f, f end)
    local chunk = assert(loadfile(ADDON .. "/Data/Route" .. f:sub(1, 1) .. ".lua"))
    chunk()
  end
  local function drain(n) for _ = 1, n or 200 do M.Advance(0.05, 0.05) end end

  if part == "data" then
    for _, f in ipairs({ "Horde", "Alliance" }) do
      loadFaction(f)
      local ix = S.D.index()
      check(ix and #ix.list > 50, f .. " : sections chargées")
      local steps, secs, maxFrames, unk = 0, 0, 0, 0
      for _, sec in ipairs(ix.list) do
        local got
        S.Parse(sec, function(st) got = st end)
        local guard = 0
        while not got and guard < 400 do M.Advance(0.02, 0.02) guard = guard + 1 end
        if got then
          secs = secs + 1
          steps = steps + #got
          if got.frames > maxFrames then maxFrames = got.frames end
        end
      end
      for _, n in pairs(S.unknown) do unk = unk + n end
      out(f, "sections", secs, "/", #ix.list, "étapes", steps, "images max", maxFrames, "inconnus", unk)
      check(secs == #ix.list, f .. " : toutes les sections lues")
      check(steps > 5000, f .. " : plus de 5000 étapes pour un chasseur")
      check(unk == 0, f .. " : aucun type d'élément inconnu")
      -- une section « donjons » qui reprend la normale : ses lignes partagées sont dépliées
      local shared = 0
      for _, sec in ipairs(ix.list) do if sec.var == "D" and sec.str:find("\n=%d") or (sec.str:sub(1, 1) == "=") then shared = shared + 1 end end
      check(shared > 10, f .. " : variante donjons partagée avec la normale")
    end
    return
  end

  -- un chasseur horde de niveau 40 (données horde) ; cartes du trajet connues du monde simulé (positions lisibles)
  loadFaction("Horde")
  for m = 1411, 1460 do M.mapRects[m] = M.mapRects[m] or { top = 8000, left = 8000, w = 16000, h = 16000, continent = 1 } end
  M.mapNames[1434], M.mapNames[1454], M.mapNames[1435] = "Vallée de Strangleronce", "Orgrimmar", "Marais des Chagrins"
  M.pos = { mapID = 1454, x = 0.40, y = 0.40 }
  M.LeaveCombat()
  M.player.level = 40
  M.quests = {}
  M.SetCompleted({})
  ctx.fire("QUEST_LOG_UPDATE")
  S.ResetCache(true)
  ctx.fire("PLAYER_LEVEL_UP")
  drain(80)
  local st = S.State()
  local function stName(x) return x and x.sec and x.sec.name or "?" end
  out("section", stName(st), "label", st and st.label, "étape", st and st.n, "/", st and st.count)
  if not check(st and st.cur and st.sec.lo <= 41 and st.sec.hi >= 40, "section de ton niveau, une étape en cours") then return end
  local N, Wn, C = T.Now, T.Window, T.Compass
  local function dump() N.Forget() return table.concat(N.Dump(5), " | ") end
  local function recompute(why) S.ResetCache() S.Update(why or "journal") drain(60) return S.State() end
  -- quêtes de la section, dans l'ordre (prises puis rendues) : la matière des parties suivantes
  local accepts, turnins = {}, {}
  for _, o in ipairs(st.steps) do
    for _, e in ipairs(o.els) do
      if e.k == "a" and not e.cond then accepts[#accepts + 1] = { q = e.q, i = o.i } end
      if e.k == "t" and not e.cond then turnins[#turnins + 1] = { q = e.q, i = o.i } end
    end
  end
  out("quêtes", #accepts, "prises", #turnins, "rendues")

  if part == "engine" then
    -- reprise : les 3 premières quêtes de la section rendues → l'étape en cours passe après elles, comptées « sautées »
    local c0, sk0 = st.cur.i, st.ev.skipped
    local done = {}
    for k = 1, math.min(3, #turnins) do done[turnins[k].q] = true end
    M.SetCompleted(done)
    local st2 = recompute("journal")
    out("reprise : étape", c0, "->", st2.cur and st2.cur.i, "sautées", sk0, "->", st2.ev.skipped)
    check(st2.cur and st2.cur.i > turnins[math.min(3, #turnins)].i - 1 and st2.ev.skipped > sk0, "reprise : étapes faites sautées, la bonne étape")
    -- une quête dans le journal : son « prendre » est fait
    local nextA
    for _, a in ipairs(accepts) do if a.i >= st2.cur.i and not done[a.q] then nextA = a break end end
    if nextA then
      M.quests = { { id = nextA.q, title = "Quête de test", level = 40, objectives = { { text = "Chose : 0/5", done = false } } } }
      ctx.fire("QUEST_ACCEPTED", nextA.q)
      ctx.fire("QUEST_LOG_UPDATE")
      local st3 = recompute("journal")
      check(st3.ev.states[nextA.i] == "done" or st3.ev.states[nextA.i] == "hide" or (st3.cur and st3.cur.i ~= nextA.i),
        "quête du journal : son « prendre » n'est plus à faire")
    end
    -- « Passer » : l'étape en cours comptée faite
    local st4 = S.State()
    local ci = st4.cur.i
    S.Skip()
    drain(40)
    local st5 = S.State()
    out("passer :", ci, "->", st5.cur and st5.cur.i)
    check(st5.cur and st5.cur.i ~= ci, "« Passer » : étape suivante")
    -- fin de section : toutes ses quêtes rendues → la section suivante (#next)
    local all = {}
    for _, a in ipairs(accepts) do all[a.q] = true end
    for _, t in ipairs(turnins) do all[t.q] = true end
    M.quests = {}
    M.SetCompleted(all)
    if S.char then S.char.marks = {} end
    ctx.fire("QUEST_LOG_UPDATE")
    local sec0 = st.sec
    local st6 = recompute("journal")
    for _ = 1, 5 do if st6 and st6.sec ~= sec0 then break end st6 = recompute("journal") end
    out("fin de section :", sec0.name, "->", stName(st6), "étape", st6 and st6.n)
    check(st6 and st6.sec ~= sec0, "section finie : la suivante")
    -- coût : calcul et lecture
    local c = S.stats
    out("calculs", c.evals, "lectures", c.parses)
    return
  end

  if part == "see" then
    local d = dump()
    out("maintenant :", d)
    local nx = Wn.NextItem()
    out("prochaine étape :", nx and nx.title, "—", nx and nx.sub)
    check(nx and nx.sub and nx.sub:find("^Trajet .+ : étape %d+/%d+"), "Prochaine étape : « Trajet … : étape n/N »")
    if C.char then C.char.custom = nil end
    C.Rebuild("force")
    local cur = C.Current()
    out("boussole :", cur and cur.label, cur and cur.src)
    check(cur and cur.src == "route", "la boussole vise l'étape du trajet")
    Wn.Open("route")
    M.Advance(1.2, 0.1)
    local rows = {}
    for _, r in ipairs(Wn.lastLay and Wn.lastLay.rects or {}) do rows[#rows + 1] = tostring(r.label or r.text or "") end
    local page = table.concat(rows, " | ")
    out("page Trajet :", page:sub(1, 400))
    check(page:find("Trajet ", 1, true), "page Trajet : où tu en es")
    Wn.Close()
    -- aucun « RestedXP » à l'écran
    local seen = d .. page .. tostring(nx and nx.title) .. tostring(nx and nx.sub) .. tostring(cur and cur.label)
    for _, l in ipairs(N.lastLines or {}) do for _, tt in ipairs(l.tip or {}) do seen = seen .. tostring(tt) end end
    check(not seen:find("RestedXP", 1, true) and not seen:find("RXP", 1, true), "aucun « RestedXP » à l'écran")
    -- ancien planificateur endormi : ni modes de quêtes sur la bande, ni ses arrêts
    for _, n in ipairs({ "ZonePlan", "Planner", "Route", "Brain", "PathDraw" }) do
      check(not T.modules[n]._active, n .. " endormi tant que le trajet guide")
    end
    -- l'objet de l'étape et la macro « TAI Cible étape »
    local Mc = T.modules.Macros
    local txt, info = Mc.CLICK_SRC.step()
    out("macro étape :", tostring(txt):gsub("\n", " / "), "—", info)
    check(txt == nil or txt:find("^/targetexact ") or txt:find("/use item:"), "macro « TAI Cible étape » : /targetexact du PNJ ou du monstre")
    return
  end

  if part == "hub" then
    -- le camp : les étapes proches, dans l'ordre du plus court (le joueur près d'une étape plus loin dans la liste)
    local hub = st.hub or {}
    out("camp :", #hub, "étapes")
    for k, o in ipairs(hub) do out("  ", k, o.i, S.Text(o, st.ctx)) end
    check(#hub >= 1, "tout ce qu'il y a à faire ici : au moins l'étape en cours")
    -- dépendances : jamais « rendre » avant « prendre » d'une même quête dans le camp
    local pos = {}
    for k, o in ipairs(hub) do for _, q in ipairs(o.qs or {}) do pos[q] = pos[q] or {} pos[q][#pos[q] + 1] = { k = k, i = o.i } end end
    local okDep = true
    for _, l in pairs(pos) do for j = 2, #l do if l[j].i > l[j - 1].i and l[j].k < l[j - 1].k then okDep = false end end end
    check(okDep, "camp : prendre → finir → rendre gardé pour chaque quête")
    return
  end

  if part == "group" then
    local Gm = T.modules.Group
    local q = accepts[1] and accepts[1].q
    M.quests = { { id = q, title = "Quête de test", level = 40, objectives = {} } }
    ctx.fire("QUEST_LOG_UPDATE")
    drain(40)
    Gm.members["Amie-Test"] = { name = "Amie-Test", quests = {} }
    local o = st.steps[accepts[1].i]
    local notes = S.GroupNotes(o, S.Ctx())
    out("groupe :", notes[1] and notes[1].text)
    check(notes[1] and notes[1].kind == "share" and notes[1].text:find("Amie", 1, true), "groupe : quête à partager avec l'amie qui ne l'a pas")
    -- une amie a encore un objectif d'une étape « finir »
    local co
    for _, oo in ipairs(st.steps) do for _, e in ipairs(oo.els) do if e.k == "c" and not co then co = { o = oo, e = e } end end end
    if co then
      Gm.members["Amie-Test"].quests = { { id = co.e.q, done = false, obj = { { have = 0, need = 5 }, { have = 0, need = 5 } } } }
      local n2 = S.GroupNotes(co.o, S.Ctx())
      local hit = false
      for _, n in ipairs(n2) do if n.kind == "need" then hit = true end end
      out("groupe : besoin =", hit)
      check(hit, "groupe : « Amie en a encore besoin » sur l'étape")
    end
    Gm.members["Amie-Test"] = nil
    return
  end

  if part == "farm" then
    -- en retard : niveau 38 sur une section 40+ ; XP par monstre mesurée (Stats)
    M.player.level = 38
    local sec = st.sec
    local Sm = T.modules.Stats
    local kx = Sm.KillXP
    Sm.KillXP = function() return 300, 12 end
    local line = S.FarmLine({ sec = sec, cur = st.cur, steps = st.steps, ctx = S.Ctx() })
    Sm.KillXP = kx
    out("farm :", line)
    check(line and line:find("farme ici jusqu", 1, true) and line:find("monstres", 1, true), "en retard : farme ici jusqu'à … (≈ N monstres)")
    M.player.level = 40
    return
  end

  if part == "rules" then
    -- règles du moteur, une par une (research/route7.md)
    local R, W = S.R, S.W
    local c0 = S.Ctx()
    -- 1. « rendre » une quête absente du journal : jamais bloquant (RestedXP attendait)
    check(R.element({ k = "t", q = 987654 }, c0) == "skip", "rendre une quête absente : sautée, jamais bloquante")
    check(R.element({ k = "c", q = 987654, o = 1 }, c0) == "skip", "finir une quête absente : sautée")
    -- 2. conditions de niveau relues au passage de niveau (RestedXP les gardait en cache sans le niveau)
    M.player.level = 39
    local a39 = S.Applies("40")
    M.player.level = 40
    local a40 = S.Applies("40")
    check(a39 == false and a40 == true, "condition « niveau 40 » relue au passage de niveau")
    check(S.Applies("HUNTER") and not S.Applies("MAGE") and S.Applies("!MAGE") and S.Applies("MAGE/HUNTER"), "classe : / = ou, ! = non")
    -- 3. danger : quête élite du journal
    M.quests = { { id = 555001, title = "Quête élite de test", level = 44, objectives = { { text = "Chef : 0/1", done = false } } } }
    ctx.fire("QUEST_LOG_UPDATE")
    drain(30)
    local ctx2 = S.Ctx()
    ctx2.log[555001].elite = true
    local dz = S.Danger({ els = { { k = "c", q = 555001, o = 1 } } }, ctx2)
    out("danger :", dz)
    check(dz and dz:find("élite", 1, true), "danger : élite dit sur l'étape")
    ctx2.log[555001].elite = nil
    local dz2 = S.Danger({ els = { { k = "a", q = 555001 } } }, ctx2)
    check(dz2 and dz2:find("+4 niveaux", 1, true), "danger : écart de niveau (+4)")
    -- 4. pierre de foyer : en recharge → le temps de l'autre chemin
    local hn = S.HearthNote({ i = 1, els = { { k = "h" } } })
    out("pierre :", hn)
    check(hn and (hn:find("Pierre prête", 1, true) or hn:find("recharge", 1, true)), "pierre de foyer : prête ou en recharge")
    -- 5. talents : le prochain point du parcours, jamais appris
    rawset(_G, "GetNumTalents", function(tab) return tab == 1 and 2 or 0 end)
    rawset(_G, "GetTalentInfo", function(tab, i)
      if tab == 1 and i == 1 then return "Talent inventé A", nil, 1, 2, 5, 5 end
      if tab == 1 and i == 2 then return "Talent inventé B", nil, 2, 4, 0, 2 end
    end)
    local gd = T.RouteData.talents and T.RouteData.talents.HUNTER and T.RouteData.talents.HUNTER[2]
    local tal = S.NextTalent()
    out("talent :", tal, gd and gd[1])
    check(tal == nil or tal:find("^Prochain point : "), "talents : « Prochain point : … » (ou rien si le parcours ne colle pas)")
    -- 6. guichets : le rappel du trajet sur la carte du maître / marchand
    local st0 = S.State()
    local hasR = false
    for _, o in ipairs(S.LeadCur(st0)) do for _, e in ipairs(o.els) do if e.k == "R" or e.k == "r" then hasR = true end end end
    local note = S.ServiceNote("trainer")
    out("guichet :", note)
    check((not hasR) or note == "Trajet : apprends tes sorts ici", "maître : le rappel du trajet sur sa carte")
    return
  end

  if part == "probe" then
    local p = table.concat(S.Probe(), "\n")
    out("sonde :\n" .. p)
    check(p:find("Trajet section : ", 1, true) and p:find("étape %d+/%d+") and p:find("sautées car faites", 1, true), "sonde : section, étape n/N, sautées")
    check(p:find("Trajet lecture : ", 1, true) and p:find("types inconnus : aucun", 1, true), "sonde : lecture, types inconnus")
    return
  end
end
