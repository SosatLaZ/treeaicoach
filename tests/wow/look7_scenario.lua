-- Harness scenario 5.3 LOOK7 — « allège l'affichage, un design bien meilleur, range tout mieux, sans rien perdre ».
-- Run by tests/wow/test_look7.py (real-client geometry, « sur », Shortest Path Forever column present). Proves:
--   * at rest: the calm strip (only what has a number or is under way, + TreeAI; no word, no separator, grip dots on
--     hover only) and the quiet « Maintenant » block (one grey caption, no « TreeAI » word, no gold rule);
--   * a strip button comes back by itself when it has something to say, and leaves after;
--   * five doors in the window (Maintenant · Trajet · Perso · HV · Réglages), every old page id reachable under its
--     door, the header tabs of Trajet / Perso, Réglages grouped by theme;
--   * the one migration of a 5.2 player (last page / tabs follow the doors, his « more » / compact choice kept, once);
--   * INVENTORY: every page, alias, display toggle, module option, strip action, key binding, slash command and macro
--     printed as « LOOK7 INV kind id → where » (tests/wow/test_look7.py and the INVENTORY list read these lines).
-- Fake names only.
return function(M, ctx)
  local T = TreeAI
  local check = ctx.check
  local function out(s) io.write("LOOK7 ", s, "\n") end
  local S, W, N = T.Shortcuts, T.Window, T.Now
  if not check(S and W and N, "Shortcuts + Window + Now loaded") then return end
  M.player.level = 30
  -- la colonne « Suivi Forever » de Shortest Path Forever (à gauche, comme chez le joueur) : le bloc se pose dessous
  local col = rawget(_G, "ShortestPathForeverTrackerFrame") or CreateFrame("Frame", "ShortestPathForeverTrackerFrame", UIParent)
  col:ClearAllPoints() col:SetPoint("TOPLEFT", UIParent, "TOPLEFT", 0, -560) col:SetSize(380, 520) col:Show()
  if rawget(_G, "ShortestPathForever") == nil then rawset(_G, "ShortestPathForever", { API = {} }) end
  M.Advance(40, 0.2)
  -- INVENTORY (every feature, its place now) ; LOOK7_INV_ONLY=1 : seulement elle (la liste « avant », sur 5.3.0)
  local function inventory()
    local doors = {}
    for _, id in ipairs(W.NAV) do doors[id] = true end
    local ids = {}
    for _, p in ipairs(W.PAGES) do ids[#ids + 1] = p.id end
    table.sort(ids)
    for _, id in ipairs(ids) do
      local res = W.Resolve(id)
      local door = W.NavOf(res)
      local p = W.pageIndex[id]
      local alone = p and p.hidden and not p.parent and not W.PARENT[id]   -- (page à part : sa commande, sa ligne, Outils)
      out(("INV page %s → %s / %s (%s)"):format(id, alone and "à part (sa commande / Outils)" or tostring(door), tostring(res), tostring(p and p.label)))
      check(W.pageIndex[res] and (doors[door] or alone), "page « " .. id .. " » joignable sous une porte")
    end
    local al = {}
    for k in pairs(W.ALIAS) do al[#al + 1] = k end
    table.sort(al)
    for _, k in ipairs(al) do
      local res = W.Resolve(k)
      out(("INV alias %s → %s / %s"):format(k, tostring(W.NavOf(res)), tostring(res)))
    end
    for _, d in ipairs(W.DISPLAY or {}) do
      local ok, v = pcall(d.on)
      out(("INV display %s → Réglages / Affichage (%s)"):format(d.id, ok and (v and "à l'écran" or "coupé") or "?"))
      check(ok and type(d.set) == "function", "affichage « " .. d.id .. " » : une case qui marche")
    end
    local mods = {}
    for name in pairs(T.modules) do mods[#mods + 1] = name end
    table.sort(mods)
    for _, name in ipairs(mods) do
      for _, o in ipairs(type(T.modules[name].options) == "table" and T.modules[name].options or {}) do
        if o.key then out(("INV option %s.%s → Réglages / Options (%s)"):format(name, o.key, tostring(o.type))) end
      end
    end
    for _, d in ipairs(S.DEFS) do
      out(("INV strip %s → bande (%s) · touche %s · page %s"):format(d.id, d.hidden and "hors bande" or (d.extra and "« Boutons en plus »" or "quand il sert"),
        tostring(d.bind), tostring(d.page)))
      check(d.hidden or d.page == nil or W.Resolve(d.page) ~= nil, "action « " .. d.id .. " » : sa page existe")
    end
    local fh = io.open("wow_addon/TreeAI/Bindings.xml", "r")
    if fh then
      for name in fh:read("*a"):gmatch('<Binding name="([^"]+)"') do
        out(("INV binding %s → Échap > Raccourcis > TreeAI · Réglages / Touches"):format(name))
      end
      fh:close()
    end
    local files = { "wow_addon/TreeAI/Core.lua", "wow_addon/TreeAI/UI.lua", "wow_addon/TreeAI/Options.lua" }
    local lp = io.popen and io.popen("ls wow_addon/TreeAI/Modules/*.lua 2>/dev/null")
    if lp then for l in lp:lines() do files[#files + 1] = l end lp:close() end
    local seen = {}
    for _, f in ipairs(files) do
      local h = io.open(f, "r")
      if h then
        for cmd in h:read("*a"):gmatch('RegisterSlash%("([%w_]+)"') do
          if not seen[cmd] then
            seen[cmd] = true
            local mname = f:match("([%w_]+)%.lua$")
            local m = mname and T.modules[mname]
            local why = T:HasSlash(cmd) and "/tai (inchangé)" or ((m and not m._active) and ("/tai, quand « " .. mname .. " » est allumé (Réglages / Fonctions)") or "ABSENT")
            out(("INV slash /tai %s → %s"):format(cmd, why))
          end
        end
        h:close()
      end
    end
    local D = T.Data and T.Data.Macros
    local mseen = {}
    for cls, list in pairs(D and D.classes or {}) do
      for _, m in ipairs(list) do
        local k = tostring(m.n)
        if not mseen[k] then mseen[k] = cls out(("INV macro %s → Réglages / Macros (%s)"):format(k, cls)) end
      end
    end
  end
  if os.getenv("LOOK7_INV_ONLY") then inventory() return end

  -- ------------------------------------------------------------------ the strip at rest (calm)
  check(S.Calm(), "bande calme d'office")
  local strip = S.Strip()
  if check(strip and strip:IsShown(), "bande à l'écran") then
    local shown, words = {}, 0
    for id, b in pairs(S.Buttons()) do
      if b:IsShown() then
        shown[#shown + 1] = id
        local l = rawget(b, "label")
        if l and l:IsShown() and (l:GetText() or "") ~= "" then words = words + 1 end
      end
    end
    table.sort(shown)
    out("bande au repos : " .. table.concat(shown, " ") .. " ; " .. S.DumpLine())
    check(#shown <= 7, "au repos : 7 boutons au plus (" .. #shown .. ")")
    local btns = S.Buttons()
    check(btns.fenetre and btns.fenetre:IsShown(), "TreeAI toujours là")
    check(words <= 1, "icônes + nombres : un seul mot (TreeAI) (" .. words .. ")")
    for _, st in ipairs(S.lastState or {}) do
      local b = btns[st.id]
      local useful = st.id == "fenetre" or (not st.disabled and (st.active or (tonumber(st.count) or 0) > 0))
      if b and not st.extra then check((b:IsShown() and true or false) == useful, "« " .. st.id .. " » montré seulement s'il sert") end
    end
    local g = rawget(_G, "TreeAIStripGrip")
    local dot = g and g.dots and g.dots[1]
    check(dot and not dot:IsShown(), "poignée : points cachés au repos")
    M.Script(g, "OnEnter")
    check(dot and dot:IsShown() and strip:GetAlpha() == 1, "poignée : points au survol, bande pleine")
    M.Script(g, "OnLeave")
    M.Advance(1, 0.1)
    -- a button comes back when it has something to say, then leaves
    local hidden
    for _, st in ipairs(S.lastState or {}) do
      if not st.extra and st.id ~= "fenetre" and not (btns[st.id] and btns[st.id]:IsShown()) and not st.disabled then hidden = st.id break end
    end
    if hidden then
      S.SetAction(hidden, { count = function() return 4 end })
      S.Refresh(true) M.Advance(1, 0.1)
      local b = S.Buttons()[hidden]
      check(b and b:IsShown(), "« " .. hidden .. " » revient quand il a un nombre")
      S.SetAction(hidden, { count = function() return 0 end })
      S.Refresh(true) M.Advance(1, 0.1)
      check(not (b and b:IsShown()), "« " .. hidden .. " » repart quand il n'a plus rien")
    end
  end

  -- ------------------------------------------------------------------ the « Maintenant » block
  local blk = N.Block and N.Block()
  if blk and blk:IsShown() then
    local texts = {}
    local open = rawget(_G, "TreeAINowOpen")
    local lines = 0
    for _, r in ipairs(blk.__children or {}) do
      if r.GetObjectType and r:GetObjectType() == "FontString" and r:IsShown() then texts[#texts + 1] = tostring(r:GetText() or "") end
      if r.GetObjectType and r:GetObjectType() == "Texture" and r:IsShown() and (r.__h or 9) <= 1.5 then lines = lines + 1 end
    end
    for _, r in ipairs(open and open.__children or {}) do
      if r.GetObjectType and r:GetObjectType() == "FontString" then texts[#texts + 1] = tostring(r:GetText() or "") end
    end
    check(texts[1] == "Maintenant" and lines == 0, "bloc : un seul petit titre, plus de trait doré")
    out("bloc : " .. table.concat(texts, " | "))
    local tag = false
    for _, s in ipairs(texts) do if s == "TreeAI" then tag = true end end
    check(not tag, "bloc : plus de mot « TreeAI » dans l'en-tête")
    check(open and open.GetScript and open:GetScript("OnClick"), "bloc : le titre ouvre la fenêtre")
  else
    out("bloc : pas de place (colonne absente)")
  end

  -- ------------------------------------------------------------------ five doors
  local nav, names = W.NavPages(), {}
  for _, p in ipairs(nav) do names[#names + 1] = p.id end
  out("portes : " .. table.concat(names, " "))
  check(table.concat(names, ",") == "home,trip,perso,hv,settings", "cinq portes")
  W.Open("bags") M.Advance(1.2, 0.1)
  local tabs = {}
  for _, t in ipairs(W.headTabList) do tabs[#tabs + 1] = t.label .. (t.on and "*" or "") end
  out("onglets de Perso : " .. table.concat(tabs, " | "))
  check(#tabs >= 3 and table.concat(tabs, "|"):find("Sacs[^|]*%*"), "Perso : Sacs choisi dans les onglets")
  W.Open("perso") M.Advance(1.2, 0.1)
  check(W.CurrentPage() == "bags", "la porte Perso rouvre le dernier onglet (Sacs)")
  W.Open("pet") M.Advance(1.2, 0.1)
  local on
  for _, t in ipairs(W.headTabList) do if t.on then on = t.id end end
  check(on == "hunter", "Familier : l'onglet Chasseur de Perso est allumé (" .. tostring(on) .. ")")
  W.Open("keys") M.Advance(1.2, 0.1)
  local caps = {}
  for _, r in ipairs(W.lastLay.rects) do if r.kind == "sidecap" then caps[#caps + 1] = r.label end end
  out("Réglages par thème : " .. table.concat(caps, " · "))
  check(table.concat(caps, ",") == "Écran,Autres addons,Touches et macros,Avancé", "Réglages rangés par thème")
  W.Close()

  inventory()

  -- ------------------------------------------------------------------ the one migration (a 5.2 player)
  W.db.layoutV, W.char.layoutV = nil, nil
  W.char.page, W.char.sub = "group", { hunter = "talents" }
  S.db.more, S.db.calm = true, true
  check(W.MigrateLayout() == true, "migration 5.2 → 5.3 : faite")
  check(W.char.sub.trip == "group" and W.char.sub.hunter == "talents", "sa dernière page suit la porte Trajet, ses onglets gardés")
  check(S.db.calm == false, "il voulait les boutons en plus : la bande calme ne les lui retire pas")
  check(W.MigrateLayout() == false and W.char.layoutV == W.LAYOUT_V, "une seule fois")
  S.db.more, S.db.calm = false, true
  W.Open("trip") M.Advance(1.2, 0.1)
  check(W.CurrentPage() == "group", "porte Trajet : rouvre Groupe")
  W.Close()
end
