local tonumber = function(v) return _G.tonumber(v) end   -- (4.0.8) tonumber(f()) : un 2e retour de f n'est jamais une base
-- TreeAI — RestedXP Guides (5.3, agent RXP53) : TreeAI SUIT RestedXP au lieu de proposer un autre ordre. Lecture seule à
-- l'exécution : rien n'est écrit chez RestedXP (ni options, ni variables sauvegardées, ni champs de ses tables), aucun
-- de ses cadres n'est caché, déplacé, ancré ni re-parenté, aucune de ses fonctions n'est appelée ni enveloppée ; chaque
-- lecture passe par rawget / pcall. Rien de son code, de ses guides ni de leurs données n'est repris dans TreeAI (licence
-- CC BY-NC-SA : idées seulement) ; le texte de ses guides n'est lu qu'en mémoire, jamais gardé dans TreeAIDB.
--  1. Guide actif dans RestedXP : « Maintenant » / « Prochaine étape » suivent SON étape (quoi, où) ; TreeAI n'ajoute
--     que ce qu'il n'a pas (temps de trajet, groupe, danger, équipement, sacs, métiers, HV) ; les quêtes de ses
--     prochaines étapes ne sont jamais écartées ni mises en pause par TreeAI et passent en tête du trajet.
--  2. Pas de guide actif : le trajet de leveling que RestedXP a enregistré (Forever Guide, sinon Survival Guide, de ta
--     faction ; la variante donjons seulement si un donjon est prévu) sert d'ossature au trajet : la section de ton
--     niveau, lue par NOTRE petit lecteur de leur format d'étapes (mêmes filtres que RestedXP sur Forever : faction,
--     classe, niveau, « #som » / « #hardcore » écartés), une fois par session et par section, découpée sur plusieurs
--     images (T:Spread). Seuls les numéros de quête, l'ordre et les coordonnées sont gardés, en mémoire.
--  3. Lien « Suivre RestedXP » (page « Autres addons », d'office allumé) ; coupé = TreeAI fait comme en 5.2.
--     Sous-lien « Envoyer les étapes à Shortest Path » : à chaque NOUVELLE étape (une fois, hors combat, regroupé), sa
--     destination est confiée à Shortest Path Forever (API publique) ; jamais une destination qu'il suit déjà ; si tu
--     choisis toi-même une autre destination dans SPF, rien jusqu'à l'étape suivante.
--  4. Désaccord (étape pour une quête absente / déjà rendue, guide d'une autre faction / d'un autre niveau, RestedXP
--     sans guide) : dit UNE fois, en une ligne calme ; TreeAI reprend son propre trajet.
-- Coût : rien quand RestedXP est absent (aucun abonnement) ; sinon les flux regroupés du cœur (journal de quêtes, zone)
-- et, seulement quand un guide RestedXP est actif ET qu'une vue TreeAI est à l'écran, un regard toutes les 2 s. Lua 5.1,
-- aucune globale.
local T = _G.TreeAI
if not (T and T.RegisterModule) then return end
local G = _G

local R = {}
T.RXP = R
R.UPCOMING = 30          -- étapes à venir dont les quêtes sont protégées / mises en tête
R.CHUNK = 250            -- lignes lues par image (lecteur des trajets)
R.TICK = 2               -- regard sur l'étape de RestedXP (guide actif, vue à l'écran)
R.NOTE_S = 90            -- la ligne « dit une fois » reste ce temps dans « Maintenant »

local fmt, floor, min, max = string.format, math.floor, math.min, math.max
local function pass(ok, ...) if ok then return ... end local sw = _G.TreeAI and _G.TreeAI.Swallow if sw then sw((...), "RXP") end return nil end
local function try(fn, ...) if type(fn) ~= "function" then return nil end return pass(pcall(fn, ...)) end
local function meth(o, m, ...) local f = type(o) == "table" and o[m] if type(f) == "function" then return pass(pcall(f, o, ...)) end end
local function g(n) return rawget(G, n) end
local function rg(t, k) if type(t) ~= "table" then return nil end return rawget(t, k) end   -- (rawget sur une table : jamais d'erreur)
local function secret(v) local f = g("issecretvalue") return type(f) == "function" and try(f, v) and true or false end
local function now() local f = g("GetTime") return type(f) == "function" and (tonumber(f()) or 0) or 0 end   -- (GetTime ne lève jamais)
local function clock() return tonumber(try(g("debugprofilestop"))) end
local function inCombat() return T.InCombat and T:InCombat() or false end
local function A() return T.Addons end
local function cut(s, n) return T.Cut and T.Cut(s, n) or tostring(s):sub(1, n) end

-- ===================================================================== texte : seulement ce que les polices du jeu ont
local OK3 = { ["\197\146"] = true, ["\197\147"] = true, ["\226\128\153"] = true, ["\226\128\147"] = true,
  ["\226\128\148"] = true, ["\226\128\166"] = true }
local function latin(s)
  s = tostring(s or "")
  s = s:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|cRXP_%u+_", ""):gsub("|r", ""):gsub("|T.-|t", ""):gsub("|A.-|a", ""):gsub("|n", " ")
  if T.SafeText then s = T.SafeText(s) end
  s = s:gsub("[\192-\255][\128-\191]*", function(ch)
    local b = ch:byte(1)
    if ((b == 194 or b == 195) and #ch == 2) or OK3[ch] then return nil end
    return ""
  end)
  s = s:gsub("^[\128-\191]+", ""):gsub("([%z\1-\127])[\128-\191]+", "%1")
  return (s:gsub("%s+", " "):gsub("^%s+", ""):gsub("%s+$", ""))
end
R.Latin = latin

-- ===================================================================== le joueur
local function level() return tonumber(try(g("UnitLevel"), "player")) or 1 end
local function faction() local f = try(g("UnitFactionGroup"), "player") return type(f) == "string" and not secret(f) and f or nil end
local function classFile() local _, c = try(g("UnitClass"), "player") return type(c) == "string" and c or "" end
local function raceFile() local _, r = try(g("UnitRace"), "player") r = type(r) == "string" and r or "" return r == "Undead" and "Scourge" or r end
local function log()
  -- le journal déjà lu par le module Quêtes (sans relire le jeu) ; sinon l'instantané d'Export
  local Qm = T.modules and T.modules.Quests
  if Qm and type(Qm.lastList) == "table" and Qm._active ~= false then
    local out = {}
    for _, e in ipairs(Qm.lastList) do if e.id then out[e.id] = { done = e.complete and 1 or 0 } end end
    return out
  end
  local X = T.Export
  local l = X and X.LogSnapshot and try(X.LogSnapshot)
  return type(l) == "table" and l or {}
end
local function turnedIn(q)
  local X = T.Export
  if X and X.IsQuestDone then return try(X.IsQuestDone, q) and true or false end
  local CQ = g("C_QuestLog")
  local f = (type(CQ) == "table" and CQ.IsQuestFlaggedCompleted) or g("IsQuestFlaggedCompleted")
  return try(f, q) and true or false
end
local function questTitle(q, el)
  local t = el and rg(el, "title")
  if type(t) == "string" and t ~= "" and not secret(t) then return t end
  local Qm = T.modules and T.modules.Quests
  for _, e in ipairs(Qm and Qm.lastList or {}) do if e.id == q and type(e.title) == "string" then return e.title end end
  local CQ = g("C_QuestLog")
  t = type(CQ) == "table" and try(CQ.GetTitleForQuestID, q) or nil
  if type(t) == "string" and t ~= "" and not secret(t) then return t end
  local X = T.Export   -- base de quêtes lue par TreeAI (Questie, en français sur un client frFR)
  local data = X and X.Data and try(X.Data, X)
  local qs = type(data) == "table" and data.quests or nil
  if type(qs) == "table" then
    if R._recSrc ~= qs then
      R._recSrc, R._recIdx = qs, {}
      for _, r in ipairs(qs) do if type(r) == "table" and r.id and type(r.t) == "string" then R._recIdx[r.id] = r.t end end
    end
    t = R._recIdx[q]
    if t and t ~= "" then return t end
  end
  local QB = T.QuestBrain
  t = QB and QB.LearnedTitle and try(QB.LearnedTitle, q)
  if type(t) == "string" and t ~= "" then return t end
  return "quête n°" .. tostring(q)
end
local function mapName(m)
  local CM = g("C_Map")
  local i = type(CM) == "table" and m and try(CM.GetMapInfo, m)
  return type(i) == "table" and type(i.name) == "string" and i.name or nil
end

-- ===================================================================== RestedXP : présence, coût des lectures
R.cost = { n = 0, ms = 0, max = 0 }
local function costed(t0)
  local t1 = t0 and clock()
  if not t1 then return end
  local c, d = R.cost, max(0, t1 - t0)
  c.n, c.ms, c.max = c.n + 1, c.ms + d, max(c.max, d)
end
--- la table de l'addon RestedXP (sa globale « RXP »), vérifiée ; nil sinon
function R.Addon()
  local x = g("RXP")
  if type(x) ~= "table" then return nil end
  if rg(x, "RXPFrame") or rg(x, "release") or rg(x, "embeddedGuides") or rg(x, "currentGuide") then return x end
  return nil
end
function R.Detect()
  R.present = (R.Addon() ~= nil or type(g("RXPCData")) == "table" or type(g("RXPGuides")) == "table") and true or false
  return R.present
end

-- ===================================================================== filtres de RestedXP (« << Horde », « << Hunter 30 »…)
--- vrai si la condition s'applique à ce personnage sur Forever : « / » = ou, espaces = et, « ! » = non ; jetons :
--- faction, classe, race, niveau (n ≤ ton niveau), jeu (FOREVER), langue du client
function R.Applies(cond)
  cond = tostring(cond or ""):gsub("[()]", " ")
  if cond:match("^%s*$") then return true end
  local fac, cls, race, lv, loc = faction() or "", classFile(), raceFile(), level(), tostring(try(g("GetLocale")) or "")
  for alt in cond:gmatch("[^/]+") do
    local ok = true
    for tok in alt:gmatch("!?[%w]+") do
      local neg = tok:sub(1, 1) == "!"
      if neg then tok = tok:sub(2) end
      if tok == "Undead" then tok = "Scourge" end
      local up = tok:upper()
      local n = tonumber(tok)
      local hit = tok == fac or up == cls or tok == race or (n ~= nil and lv >= n) or up == "FOREVER" or tok == loc
      if hit == neg then ok = false break end
    end
    if ok then return true end
  end
  return false
end

-- ===================================================================== guide actif dans RestedXP
local function curGuide()
  local gd = rg(R.Addon(), "currentGuide")
  return type(gd) == "table" and gd or nil
end
local function guideActive()
  local gd = curGuide()
  return gd ~= nil and not rg(gd, "empty") and type(rg(gd, "steps")) == "table"
end
R.GuideActive = guideActive
local function arrowFrame() local f = g("RXPG_ARROW") return type(f) == "table" and f or nil end
--- la flèche de RestedXP est-elle à l'écran ? (lecture seule)
function R.ArrowShown()
  local f = arrowFrame()
  if not f or meth(f, "IsForbidden") then return false end
  local p = rg(rg(rg(R.Addon(), "settings"), "profile"), "disableArrow")
  if p == true then return false end
  return meth(f, "IsShown") and true or false
end
--- signature bon marché de l'étape en cours (guide, n°, étapes actives, éléments faits, cible de la flèche)
local function quickSig()
  local X = R.Addon()
  local gd = curGuide()
  local n = tonumber(rg(g("RXPCData"), "currentStep")) or 0
  local fr = rg(X, "RXPFrame") or g("RXPFrame")
  local as = rg(fr, "activeSteps")
  local c = 0
  local els = rg(rg(rg(gd, "steps"), n), "elements")
  if type(els) == "table" then for i = 1, #els do if rg(els[i], "completed") then c = c + 1 end end end
  return fmt("%s:%d:%d:%d:%s", tostring(gd), n, type(as) == "table" and #as or 0, c, tostring(rg(arrowFrame(), "element")))
end

-- ===================================================================== trajets enregistrés dans RestedXP (sans guide actif)
-- Le texte des guides n'est tenu que par référence (RestedXP le garde lui-même en mémoire), seulement pour les trajets
-- de leveling de ta faction ; rien n'en est copié ni sauvegardé.
local SRC, SRCN = {}, 0
R.SRC = SRC
local KINDS = {
  { pat = "^RestedXP Forever Guide %((%a)%)$", kind = "forever", label = "Forever" },
  { pat = "^RestedXP Forever Dungeon Guide %((%a)%)$", kind = "dungeon", label = "Forever, donjons" },
  { pat = "^RestedXP Survival Guide %((%a)%)$", kind = "survival", label = "Survie" },
}
R.KINDS = KINDS
local GAMETAGS = { classic = true, tbc = true, wotlk = true, cata = true, df = true, retail = true, forever = true, mop = true }
--- lit l'en-tête d'une section (lignes avant le 1er « step ») → { name, group, next, kind, lo, hi } ou nil
function R.Header(s)
  if type(s) ~= "string" then return nil end
  local stop = s:find("[\r\n]%s*step")
  local head = s:sub(1, min(stop or 1500, 1500))
  local h, tags, en = {}, {}, nil
  for line in head:gmatch("[^\r\n]+") do
    line = line:gsub("%-%-.*$", ""):gsub("^%s+", ""):gsub("%s+$", "")
    local code, cond = line:match("^(.-)%s*<<%s*(.+)$")
    if code then
      if code == "" then en = en or cond line = ""
      elseif R.Applies(cond) then line = code else line = "" end
    end
    local tag, val = line:match("^#(%S+)%s*(.-)$")
    if tag then
      tag = tag:lower()
      if GAMETAGS[tag] then tags[tag] = true
      elseif (tag == "name" or tag == "group" or tag == "next" or tag == "subgroup") and not h[tag] then h[tag] = val end
    end
  end
  if not (h.name and h.group) then return nil end
  local hasGame = next(tags) ~= nil
  if hasGame and not (tags.forever or tags.classic) then return nil end      -- (comme RestedXP sur Forever)
  if en and not R.Applies(en) then return nil end
  for _, k in ipairs(KINDS) do
    local f = h.group:match(k.pat)
    if f then
      local mine = (faction() or "Horde"):sub(1, 1)
      if f ~= mine then return nil end
      h.kind, h.label = k.kind, k.label
      break
    end
  end
  if not h.kind then return nil end
  local lo, hi = h.name:match("^0?(%d+)%-0?(%d+)")
  h.lo, h.hi = tonumber(lo), tonumber(hi)
  return h
end
--- garde les sections de trajet que RestedXP a enregistrées (sa file d'attente, lue tant qu'elle existe) → nombre
function R.Capture()
  local X = R.Addon()
  local eg = rg(X, "embeddedGuides")
  if type(eg) ~= "table" then return SRCN end
  local t0 = clock()
  for i = 1, #eg do
    local e = rg(eg, i)
    local s = rg(e, "text")
    if type(s) ~= "string" then s = rg(e, "groupOrContent") end
    if type(s) == "string" and #s > 40 then
      local h = R.Header(s)
      if h and not SRC[h.kind .. "|" .. h.name] then
        h.text = s
        SRC[h.kind .. "|" .. h.name] = h
        SRCN = SRCN + 1
      end
    end
  end
  costed(t0)
  R.captureN = (R.captureN or 0) + 1
  return SRCN
end
local function sectionsOf(kind)
  local out = {}
  for _, h in pairs(SRC) do if h.kind == kind then out[#out + 1] = h end end
  table.sort(out, function(a, b) return (a.lo or 0) < (b.lo or 0) end)
  return out
end
R.Sections = sectionsOf

-- --------------------------------------------------------------------- notre lecteur de leur format d'étapes
-- step [<< cond] / #som #hardcore #season (filtres) / .accept id / .turnin id / .complete id,obj / .goto Zone,x,y /
-- .fly Lieu / .hs / .home / .fp / .train / .vendor / .collect objet / .xp niveau / .zone Zone / .target PNJ /
-- .isOnQuest / .isQuestTurnedIn / .isQuestComplete / .isQuestAvailable / .isNotOnQuest (conditions de l'étape)
local QTAG = { accept = "accept", turnin = "turnin", complete = "complete" }
local COND = { isonquest = "on", isquestturnedin = "done", isquestcomplete = "ready", isquestavailable = "avail", isnotonquest = "noton" }
local function mapId(zone)
  local m = rg(rg(R.Addon(), "mapId"), zone)
  return tonumber(m)
end
local function parseLine(line, st)
  local cond
  line = line:gsub("%s*<<%s*(.+)$", function(c) cond = c return "" end)
  if cond and not R.Applies(cond) then return end
  local tag, val = line:match("^#(%S+)%s*(.-)$")
  if tag then
    tag = tag:lower()
    if tag == "som" or tag == "hardcore" or tag == "hardcoreserver" then st.skip = true
    elseif tag == "season" then
      local ok = false
      for s in val:gmatch("[^,;%s]+") do if tonumber(s) == 0 then ok = true end end
      if not ok then st.skip = true end
    end
    return
  end
  local text
  line = line:gsub("%s*>>%s*(.*)$", function(t) if t ~= "" then text = t end return "" end)
  local el, args = line:match("^%.(%S+)%s*(.*)$")
  if not el then
    if not st.raw and (text or line:sub(1, 1) == "+") then st.raw = cut(latin(text or line:sub(2)), 80) end
    return
  end
  el = el:lower()
  local a = {}
  for p in args:gsub("%s*,%s*", ","):gmatch("[^,]+") do a[#a + 1] = p end
  if QTAG[el] then
    local q = tonumber(a[1])
    if q then
      q = math.abs(q)
      st.q = st.q or {}
      st.q[#st.q + 1] = { k = QTAG[el], q = q }
    end
  elseif COND[el] then
    st.c = st.c or {}
    for _, v in ipairs(a) do local q = tonumber(v) if q then st.c[#st.c + 1] = { k = COND[el], q = math.abs(q) } end end
  elseif el == "goto" or el == "waypoint" then
    if a[1] and not a[1]:find("/", 1, true) then
      local m, x, y = mapId(a[1]), tonumber(a[2]), tonumber(a[3])
      if m and x and y then st.map, st.x, st.y = m, x / 100, y / 100 end
    end
  elseif el == "target" and not st.npc then st.npc = a[1]
  elseif el == "fly" or el == "hs" or el == "home" or el == "fp" or el == "train" or el == "trainer" or el == "vendor"
      or el == "collect" or el == "xp" or el == "zone" or el == "deathskip" then
    if not st.act then st.act, st.arg = el, a[1] end
  end
end
--- lit une section (découpée en tranches de R.CHUNK lignes, une tranche par image) ; done(sec) à la fin
local parsing = {}
function R.Parse(h, done)
  if type(h) ~= "table" or h.steps or parsing[h] then if h and h.steps and done then done(h) end return end
  parsing[h] = true
  local s, pos, cur, steps, quests, ms, frames = h.text, 1, nil, {}, {}, 0, 0
  local started = false
  local function close()
    if cur and not cur.skip and (cur.q or cur.act or cur.map or cur.raw) then
      steps[#steps + 1] = cur
      for _, e in ipairs(cur.q or {}) do if not quests[e.q] then quests[e.q] = #steps end end
    end
    cur = nil
  end
  local function slice()
    local t0 = clock()
    frames = frames + 1
    local n = 0
    while n < R.CHUNK do
      local a, b = s:find("[^\r\n]+", pos)
      if not a then break end
      pos = b + 1
      n = n + 1
      local line = s:sub(a, b):gsub("%-%-.*$", ""):gsub("^%s+", ""):gsub("%s+$", "")
      if line:sub(1, 4) == "step" then
        close()
        started = true
        local c = line:match("<<%s*(.+)$")
        cur = { skip = c ~= nil and not R.Applies(c) or nil }
      elseif started and cur and not cur.skip and line ~= "" then
        parseLine(line, cur)
      end
    end
    local t1 = t0 and clock()
    if t1 then ms = ms + (t1 - t0) end
    if n >= R.CHUNK then
      if T.Spread then T:Spread(A(), slice, nil, nil, nil, nil, "Addons:RestedXP") else slice() end
      return
    end
    close()
    h.steps, h.quests, h.ms, h.frames = steps, quests, ms, frames
    parsing[h] = nil
    R.lastParse = h
    if done then pcall(done, h) end
  end
  if T.Spread then T:Spread(A(), slice, nil, nil, nil, nil, "Addons:RestedXP") else slice() end
end

-- --------------------------------------------------------------------- où en es-tu dans une section
local function condOK(st, lg)
  for _, c in ipairs(st.c or {}) do
    local inLog, done = lg[c.q] ~= nil, turnedIn(c.q)
    local ok = (c.k == "on" and inLog) or (c.k == "done" and done) or (c.k == "ready" and inLog and lg[c.q].done == 1)
      or (c.k == "avail" and not inLog and not done) or (c.k == "noton" and not inLog)
    if not ok then return false end
  end
  return true
end
--- l'élément à faire d'une étape (nil = rien à faire) : prendre (pas encore pris), rendre / finir (dans le journal)
local function pendingOf(st, lg)
  for _, e in ipairs(st.q or {}) do
    local inLog, done = lg[e.q] ~= nil, turnedIn(e.q)
    if e.k == "accept" and not inLog and not done then return e end
    if e.k == "turnin" and inLog and not done then return e end
    if e.k == "complete" and inLog and lg[e.q].done ~= 1 and not done then return e end
  end
  return nil
end
--- 1re étape à faire d'une section → index, élément
function R.Progress(h, lg)
  for i, st in ipairs(h.steps or {}) do
    if st.q and condOK(st, lg) then
      local e = pendingOf(st, lg)
      if e then return i, e end
    end
  end
  return nil
end
local function byName(kind, name)
  local h = name and SRC[kind .. "|" .. name]
  return h
end
--- la section qui te va : ton niveau (« 39-40 » / « 40-41 » à 40 → 40-41), la précédente si elle a encore des quêtes
--- de ton journal, la suivante (#next) si celle-ci est finie. Lue à la demande ; nil tant que la lecture tourne.
function R.PickRoute()
  local kinds = { "forever", "survival" }
  local Dg = T.Dungeon
  local d = Dg and Dg.Planned and try(Dg.Planned)
  if d then table.insert(kinds, 1, "dungeon") end
  local lv = level()
  for _, kind in ipairs(kinds) do
    local list = sectionsOf(kind)
    local pick
    for _, h in ipairs(list) do if h.lo and h.hi and h.lo <= lv and lv < h.hi then pick = h end end
    if not pick then for _, h in ipairs(list) do if h.lo and h.hi and h.lo <= lv and lv <= h.hi then pick = h end end end
    if pick then
      local prev
      for _, h in ipairs(list) do if h.next == pick.name then prev = h end end
      return pick, prev, kind
    end
  end
  return nil
end

-- ===================================================================== état (mémo : recalculé quand quelque chose change)
local memo, memoSig, memoGen = nil, nil, -1
R.gen = 0
local function wantFollow() local Ad = A() return Ad and Ad.Wanted and Ad.Wanted("rxp", "follow") and Ad._active and Ad.Has and Ad.Has("rxp") end
local function guideMismatch(gd, st, lg)
  local grp, name = tostring(rg(gd, "group") or ""), tostring(rg(gd, "name") or "")
  local fac = faction()
  local other = (fac == "Horde" and (grp:find("Alliance") or grp:find("%(A%)"))) or (fac == "Alliance" and (grp:find("Horde") or grp:find("%(H%)")))
  if other then return "fac", fmt("Le guide RestedXP est pour l'%s", fac == "Horde" and "Alliance" or "Horde") end
  local lo, hi = name:match("^0?(%d+)%-0?(%d+)")
  lo, hi = tonumber(lo), tonumber(hi)
  local lv = level()
  if lo and hi and (lv > hi + 2 or lv < lo - 3) then return "lvl", fmt("Le guide RestedXP (%d-%d) ne colle pas à ton niveau (%d)", lo, hi, lv) end
  local q, k = st.q, st.kind
  if q and (k == "turnin" or k == "complete") and lg[q] == nil then
    if turnedIn(q) then return "done:" .. q, fmt("RestedXP attend « %s », déjà rendue", cut(st.title, 30)) end
    return "log:" .. q, fmt("RestedXP attend « %s », absente de ton journal", cut(st.title, 30))
  end
  if q and k == "accept" and lg[q] == nil and turnedIn(q) then return "done:" .. q, fmt("RestedXP propose « %s », déjà faite", cut(st.title, 30)) end
  return nil
end
local PRIMARY = { accept = 1, turnin = 1, complete = 1, fly = 2, hs = 2, home = 2, fp = 2, train = 2, trainer = 2, vendor = 2, collect = 2, xp = 2 }
local function readGuide(gd, lg)
  local steps = rg(gd, "steps")
  local count = type(steps) == "table" and #steps or 0
  local n = tonumber(rg(g("RXPCData"), "currentStep")) or 1
  n = max(1, min(n, count))
  local step = rg(steps, n)
  local els = rg(step, "elements")
  local st = { mode = "guide", index = n, count = count, guideName = latin(rg(gd, "displayname") or rg(gd, "name") or ""),
    group = latin(rg(gd, "group") or ""), quests = {}, tags = {} }
  local best, bestP
  if type(els) == "table" then
    for i = 1, #els do
      local e = els[i]
      local tag = rg(e, "tag")
      local p = PRIMARY[tag]
      if p and not rg(e, "completed") and not rg(e, "skip") and (not bestP or p < bestP) then best, bestP = e, p end
    end
  end
  -- où : la cible de SA flèche (étape active), sinon le 1er point de l'étape
  local ae = rg(arrowFrame(), "element")
  local function spot(e)
    local m, x, y = tonumber(rg(e, "zone")), tonumber(rg(e, "x")), tonumber(rg(e, "y"))
    if m and x and y then return m, x / 100, y / 100 end
  end
  if ae and rg(ae, "step") == step then st.map, st.x, st.y = spot(ae) end
  if not st.map and type(els) == "table" then
    for i = 1, #els do local m, x, y = spot(els[i]) if m then st.map, st.x, st.y = m, x, y break end end
  end
  if best then
    st.kind = rg(best, "tag")
    st.q = tonumber(rg(best, "questId"))
    if st.q then st.title = questTitle(st.q, best) end
    st.arg = rg(best, "location") or rg(best, "fpname")
    st.raw = latin(rg(best, "text") or "")
  else
    local e = type(els) == "table" and els[1]
    st.raw = latin(rg(e, "text") or rg(step, "text") or "")
    if st.map then st.kind = "goto" end
  end
  -- quêtes des prochaines étapes (protégées, en tête du trajet) et types d'éléments vus (sonde) : relus seulement quand
  -- le guide ou l'étape change (le journal bouge à chaque monstre)
  local win = R._win
  if win and win.gd == gd and win.n == n then st.quests, st.tags = win.quests, win.tags
  else R._win = { gd = gd, n = n, quests = st.quests, tags = st.tags } end
  for i = n, (win and win.gd == gd and win.n == n) and n - 1 or min(count, n + R.UPCOMING) do
    local es = rg(rg(steps, i), "elements")
    if type(es) == "table" then
      for j = 1, #es do
        local e = es[j]
        local tag = rg(e, "tag")
        if type(tag) == "string" then st.tags[tag] = (st.tags[tag] or 0) + 1 end
        local q = tonumber(rg(e, "questId"))
        if q and st.quests[q] == nil then st.quests[q] = i - n end
      end
    end
  end
  local mk, mt = guideMismatch(gd, st, lg)
  if mk then st.mismatch, st.note = mk .. ":" .. n, mt .. " : TreeAI reprend son trajet." end
  st.label = fmt("Guide RestedXP %s — étape %d/%d", cut(st.guideName ~= "" and st.guideName or "?", 40), n, count)
  return st
end
local function readRoute(lg)
  local pick, prev, kind = R.PickRoute()
  if not pick then return nil end
  for _, h in ipairs({ prev, pick }) do if h and not h.steps then R.Parse(h, function() R.Changed("trajet lu") end) end end
  if not pick.steps or (prev and not prev.steps) then return { mode = "route", loading = true, kind = kind } end
  local h = pick
  if prev then
    for _, st in ipairs(prev.steps) do
      local e = st.q and condOK(st, lg) and pendingOf(st, lg)
      if e and e.k ~= "accept" then h = prev break end
    end
  end
  local i, e = R.Progress(h, lg)
  local hops = 0
  while not i and h.next and hops < 3 do
    local nx = byName(kind, h.next)
    if not nx then break end
    if not nx.steps then R.Parse(nx, function() R.Changed("trajet lu") end) return { mode = "route", loading = true, kind = kind } end
    h, hops = nx, hops + 1
    i, e = R.Progress(h, lg)
  end
  if not i then return nil end
  local stp = h.steps[i]
  local st = { mode = "route", section = h, index = i, count = #h.steps, guideName = latin(h.name), group = latin(h.group), kind = e.k,
    q = e.q, map = stp.map, x = stp.x, y = stp.y, npc = stp.npc and latin(stp.npc) or nil, quests = {}, tags = {}, routeKind = kind }
  st.title = questTitle(e.q)
  for j = i, min(#h.steps, i + R.UPCOMING) do
    for _, qe in ipairs(h.steps[j].q or {}) do
      st.tags[qe.k] = (st.tags[qe.k] or 0) + 1
      if st.quests[qe.q] == nil then st.quests[qe.q] = j - i end
    end
  end
  local lab
  for _, k in ipairs(KINDS) do if k.kind == kind then lab = k.label end end
  st.label = fmt("Trajet RestedXP (%s) %s — étape %d/%d", lab or "?", cut(st.guideName, 40), i, #h.steps)
  st.note = fmt("Ce trajet est aussi dans RestedXP : ouvre son guide « %s » pour avoir sa flèche.", cut(st.guideName, 40))
  st.noteKey = "open:" .. h.name
  return st
end
--- l'état lu : { mode = "guide" | "route", label, index, count, kind, q, title, map, x, y, quests, mismatch, note } ou nil
local memoAt = -10
function R.State()
  if not R.present then return nil end
  -- (coût) la signature n'est relue qu'une fois par demi-seconde ; le journal / la zone / un lien remettent à zéro
  local t = now()
  if memo ~= nil and t - memoAt < 0.5 then return memo or nil end
  local sig = quickSig()
  memoAt = t
  if memo ~= nil and sig == memoSig then return memo or nil end
  local gen = 0
  local t0 = clock()
  local lg = log()
  local st
  if guideActive() then st = readGuide(curGuide(), lg)
  elseif wantFollow() then
    st = readRoute(lg)
    if not st and R.Addon() then
      st = { mode = "none", note = "RestedXP est chargé sans guide actif : TreeAI garde son trajet.", noteKey = "noguide", quests = {}, tags = {} }
    end
  end
  costed(t0)
  memo, memoSig, memoGen = st or false, sig, gen
  R.Arm()
  return st
end
--- TreeAI suit-il RestedXP en ce moment ? (lien allumé, guide actif sans désaccord, ou trajet enregistré lu)
function R.Following()
  if not (R.present and wantFollow()) then return false end
  local st = R.State()
  if not st or st.mismatch then return false end
  return (st.mode == "guide" or (st.mode == "route" and not st.loading and st.q ~= nil)) and true or false
end
--- rang de la quête q dans les prochaines étapes de RestedXP (0 = l'étape en cours) ; nil si TreeAI ne le suit pas
local wsAt, ws = -10, nil
function R.Wants(q)
  if not R.present then return nil end
  -- (coût) appelée pour chaque quête jugée par le trajet / le pilote : le jeu de quêtes est relu au plus 2 fois / s
  local t = now()
  if ws == nil or t - wsAt >= 0.5 then
    wsAt = t
    local st = R.Following() and R.State()
    ws = st and st.quests or false
  end
  return ws and ws[tonumber(q) or -1] or nil
end
--- la flèche de RestedXP guide-t-elle (TreeAI le suit, son guide est actif, sa flèche est à l'écran) ?
local aicAt, aic = -10, false
function R.ArrowInCharge()
  if not R.present then return false end
  local t = now()
  if t - aicAt < 6 then return aic end   -- (la boussole demande toutes les 2 s ; une nouvelle étape remet à zéro)
  aicAt = t
  local st = R.Following() and R.State()
  aic = (st and st.mode == "guide" and R.ArrowShown()) and true or false
  return aic
end

-- ===================================================================== ce que le joueur voit
local VERB = { accept = "Prendre", turnin = "Rendre", complete = "Finir" }
local ACT = { fly = "Vol", hs = "Pierre de foyer", home = "Lier ta pierre de foyer à l'auberge", fp = "Point de vol à découvrir",
  train = "Maître de classe : sorts à apprendre", trainer = "Maître de classe : sorts à apprendre", vendor = "Marchand",
  collect = "Objet à récupérer", xp = "Monter de niveau", zone = "Aller dans la zone", deathskip = "Mourir pour revenir au cimetière" }
local function whatText(st)
  if st.q and VERB[st.kind] then
    return fmt("%s « %s »", VERB[st.kind], cut(st.title or "?", 40)) .. (st.npc and st.kind ~= "complete" and (" à " .. cut(st.npc, 22)) or "")
  end
  if ACT[st.kind] then
    local a = st.arg and latin(st.arg) or ""
    if st.kind == "fly" and a ~= "" then return "Vol vers " .. cut(a, 30) end
    if st.kind == "xp" and tonumber(a) then return "Monter au niveau " .. a end
    return ACT[st.kind]
  end
  if st.raw and st.raw ~= "" then return cut(st.raw, 60) end
  if st.map then return "Aller à " .. (mapName(st.map) or "l'étape") .. fmt(" (%d, %d)", floor(st.x * 100 + 0.5), floor(st.y * 100 + 0.5)) end
  return nil
end
local function target(st)
  if not (st and st.map and st.x and st.y) then return nil end
  return { mapID = st.map, x = st.x, y = st.y, label = whatText(st), title = whatText(st), questID = st.q, key = "rxp:" .. tostring(st.index),
    source = "rxp" }
end
local function distText(t)
  local C = T.Compass
  local Geo = C and C.Geo
  if not (t and Geo and C.Player) then return nil end
  local me = try(C.Player)
  if type(me) ~= "table" then return mapName(t.mapID) end
  local sec = C.Travel and try(C.Travel, me, t)
  local d = Geo.Vector and try(Geo.Vector, me, t)
  local parts = {}
  if me.mapID ~= t.mapID then parts[#parts + 1] = mapName(t.mapID) end
  if d then parts[#parts + 1] = Geo.Dist(d, C.db and C.db.units) end
  if sec then parts[#parts + 1] = "~" .. (sec < 60 and (floor(sec + 0.5) .. " s") or (floor(sec / 60 + 0.5) .. " min")) .. " (Suivi Forever)" end
  return #parts > 0 and table.concat(parts, " · ") or nil
end
--- le danger que RestedXP ne dit pas : quête élite / de groupe, écart de niveau (quête du journal)
local function danger(q)
  if not q then return nil end
  local Qm = T.modules and T.modules.Quests
  for _, e in ipairs(Qm and Qm.lastList or {}) do
    if e.id == q then
      local gap = (tonumber(e.level) or 0) - level()
      if e.elite then return "élite (à 2+)" end
      if e.groupTag then return "quête de groupe" end
      if gap >= 3 then return fmt("+%d niveaux", gap) end
      return nil
    end
  end
  return nil
end
local function goVia(t)
  local Ad = A()
  if Ad and Ad.GoTo then return Ad.GoTo(t) end
end
--- la ligne de « Maintenant » quand TreeAI suit RestedXP (nil sinon)
local nlAt, nlSt, nlLine = -10, nil, nil
function R.NowLine()
  if not (R.present and R.Following()) then return nil end
  R.Arm()
  local st = R.State()
  -- (coût) la même ligne pendant une seconde pour le même état (« Maintenant » et la page Quêtes la lisent tour à tour)
  local tn = now()
  if st == nlSt and tn - nlAt < 1 then return nlLine end
  nlAt, nlSt = tn, st
  nlLine = R.BuildLine(st)
  return nlLine
end
function R.BuildLine(st)
  local what = st and whatText(st)
  if not what then return nil end
  local t = target(st)
  local dz = danger(st.q)
  local dt = t and distText(t)
  local text = what .. (dz and (" · " .. dz) or "") .. (dt and (" · " .. dt) or "")
  local Ad = A()
  local spf = Ad and Ad.Link and Ad.Link("spf", "arrow")
  local arrow = R.ArrowInCharge()
  local can = t and (spf or not arrow)
  local tip = { st.label }
  if dz then tip[#tip + 1] = "Prudence : " .. dz .. " — RestedXP ne le dit pas." end
  if arrow and not spf then tip[#tip + 1] = "La flèche de RestedXP t'y mène."
  elseif can then tip[#tip + 1] = "Un clic : " .. tostring(Ad and Ad.GoHow and Ad.GoHow() or "la boussole t'y mène") .. "." end
  tip[#tip + 1] = "« Suivre RestedXP » se coupe dans Réglages > Autres addons."
  return { id = "quest:rxp", text = latin(text), prio = 2, icon = st.kind == "turnin" and "Interface\\GossipFrame\\ActiveQuestIcon"
    or (st.kind == "accept" and "Interface\\GossipFrame\\AvailableQuestIcon" or "Interface\\Icons\\INV_Misc_Note_02"),
    btn = can and "Y aller" or nil, fn = can and function()
      if T.UserAction then T:UserAction(function() goVia(t) end) else goVia(t) end
    end or nil, tip = tip, rxp = st }
end
--- « Prochaine étape » de la page Quêtes
function R.NextItem()
  local l = R.NowLine()
  if not l then return nil end
  local st = l.rxp
  local what = latin(whatText(st))
  local t = target(st)
  local dt = t and distText(t)
  return { n = st.index, title = what, sub = latin(st.label .. (dt and (" · " .. dt) or "")), mark = st.kind == "turnin" and "turn" or nil,
    onClick = l.fn, actionText = l.btn and "y aller" or "la flèche de RestedXP t'y mène" }
end
--- cible de la boussole TreeAI (quand la flèche de RestedXP n'est pas là)
function R.Target()
  if not (R.present and R.Following()) then return nil end
  local t = target(R.State())
  if not t then return nil end
  local st = R.State()
  return { key = t.key, kind = st.kind == "turnin" and "turnin" or "objective", rxp = true, questID = st.q, title = t.title,
    label = cut(t.title or "RestedXP", 60), mapID = t.mapID, x = t.x, y = t.y, src = "rxp" }
end
--- la ligne « dite une fois » (désaccord, ou « ce trajet est aussi dans RestedXP ») : visible R.NOTE_S secondes
R.said = {}
function R.NoteLine()
  if not (R.present and wantFollow()) then return nil end
  local st = R.State()
  if not (st and st.note) then return nil end
  local key = st.mismatch or st.noteKey
  if not key then return nil end
  local t = now()
  local at = R.said[key]
  if not at then at = t R.said[key] = t end
  if t - at > R.NOTE_S then return nil end
  return { id = "rxp:note", text = latin(st.note), prio = 1, icon = "Interface\\Icons\\INV_Misc_Book_09",
    tip = { "RestedXP Guides et TreeAI ne sont pas d'accord ici : TreeAI le dit une fois et garde son propre trajet.",
      "Réglages > Autres addons : « Suivre RestedXP »." } }
end

-- ===================================================================== Shortest Path Forever : la destination de l'étape
R.spf = { calls = 0, ok = 0, fail = 0, skipped = 0, since = nil }
local spfPending = false
local function spfAPI()
  local S = g("ShortestPathForever")
  local api = rg(S, "API")
  return type(rg(api, "Navigate")) == "function" and api or nil
end
local function near(a, b) return a and b and math.abs(a - b) < 0.012 end
local function spfCall(api, fn, ...)
  local C = T.Compass
  if C and C.SPFCall then return C.SPFCall(api, fn, ...) end
  return try(rg(api, fn), ...)
end
--- confie la destination de la NOUVELLE étape à Shortest Path (une fois par étape, hors combat) → vrai si envoyée
function R.SendToSPF()
  local Ad = A()
  if not (R.present and Ad and Ad.Link and Ad.Link("rxp", "spf") and Ad.Link("spf", "arrow")) then return false end
  if inCombat() or not R.Following() then return false end
  local st = R.State()
  local t = target(st)
  local api = spfAPI()
  if not (t and api) then return false end
  local key = fmt("%s:%s:%d:%.3f:%.3f", tostring(st.guideName), tostring(st.index), t.mapID, t.x, t.y)
  local S = R.spf
  if S.key == key then return false end
  -- tu as choisi toi-même une autre destination dans SPF depuis notre dernier envoi : rien jusqu'à l'étape suivante
  local cs = type(rg(api, "CurrentStop")) == "function" and spfCall(api, "CurrentStop") or nil
  if type(cs) == "table" and S.last then
    local m, x, y = tonumber(rg(cs, "mapID") or rg(cs, "map")), tonumber(rg(cs, "x")), tonumber(rg(cs, "y"))
    if m and x and y then
      if x > 1 or y > 1 then x, y = x / 100, y / 100 end
      if m == t.mapID and near(x, t.x) and near(y, t.y) then S.key = key return false end   -- déjà dessus
      if not (m == S.last.mapID and near(x, S.last.x) and near(y, S.last.y)) and S.userKey ~= S.key then
        S.userKey, S.key, S.skipped = key, key, S.skipped + 1
        return false
      end
    end
  end
  S.key = key
  S.calls = S.calls + 1
  S.since = S.since or now()
  local ok = spfCall(api, "Navigate", "TreeAI", t.mapID, t.x, t.y, cut(t.title or "RestedXP", 60))
  if ok then S.ok, S.last, S.lastOk = S.ok + 1, { mapID = t.mapID, x = t.x, y = t.y }, true
  else S.fail, S.lastOk = S.fail + 1, false end
  local C = T.Compass
  if ok and C then C.guide = { key = t.key, how = "spf" } end
  return ok and true or false
end
local function spfSoon()
  if spfPending then return end
  spfPending = true
  T:After(1, function() spfPending = false pcall(R.SendToSPF) end)
end

-- ===================================================================== changements : un seul relais regroupé
local lastQSig, lastKey
function R.Changed(why)
  memo, aicAt, ws = nil, -10, nil
  -- rien ne change pour le joueur (même étape, même quête) : rien n'est relayé (le journal bouge à chaque monstre)
  local cs = R.State()
  local key = cs and fmt("%s:%s:%s:%s:%s:%s", tostring(cs.mode), tostring(cs.index), tostring(cs.q), tostring(cs.kind),
    tostring(cs.mismatch), tostring(cs.loading)) or "-"
  if key == lastKey and why ~= "lien" then R.Arm() return end
  lastKey = key
  R.gen = R.gen + 1
  local N = T.Now
  if N and N.Changed then pcall(N.Changed) end
  local C = T.Compass
  if C and C.RebuildSoon then pcall(C.RebuildSoon, "rxp") end
  -- le jeu de quêtes protégées a changé : le trajet se refait (ordre en tête, sans l'hystérésis de l'ancien)
  local st = R.Following() and R.State() or nil
  local parts = {}
  for q in pairs(st and st.quests or {}) do parts[#parts + 1] = q end
  table.sort(parts)
  local qs = table.concat(parts, ",")
  if qs ~= lastQSig then
    lastQSig = qs
    local Z = T.ZonePlan
    if Z and Z.Bump and Z._active ~= false then Z.lastKeys = nil pcall(Z.Bump, Z, "RestedXP") end
  end
  if st then spfSoon() end
  R.Arm()
end

-- ===================================================================== regard sur l'étape (guide actif + vue à l'écran)
local armed = false
local function uiVisible()
  -- les étapes partent à Shortest Path : sa colonne est la vue (sinon une étape finie en marchant n'y arriverait pas)
  local Ad = A()
  if Ad and Ad.Link and Ad.Link("rxp", "spf") and Ad.Link("spf", "arrow") and spfAPI() then return true end
  local W = T.Window
  if W and W.IsOpen and try(W.IsOpen) then return true end
  local N = T.Now
  local b = N and N.Block and try(N.Block)
  if b and meth(b, "IsShown") then return true end
  local C = T.Compass
  local wd = C and C.Widgets and try(C.Widgets)
  return (type(wd) == "table" and wd.frame and meth(wd.frame, "IsShown")) and true or false
end
local function tick()
  armed = false
  local Ad = A()
  if not (R.present and Ad and Ad._active and wantFollow() and guideActive() and uiVisible()) then return end
  local t0 = clock()
  local s = quickSig()
  costed(t0)
  if s ~= R._qsig then R._qsig = s R.Changed("étape") end
  armed = true
  T:After(R.TICK, tick)
end
function R.Arm()
  if armed or not R.present or not (T.After and guideActive()) then return end
  if not (wantFollow() and uiVisible()) then return end
  armed = true
  R._qsig = R._qsig or quickSig()
  T:After(R.TICK, tick)
end
R.Ticking = function() return armed end

-- ===================================================================== démarrage (rien quand RestedXP est absent)
function R.Start()
  if not R.Detect() then return false end
  R.Capture()
  local Ad = A()
  if R._started or not Ad then R.Arm() return true end
  R._started = true
  -- journal : une quête prise / rendue / retirée, ou l'étape de RestedXP qui a bougé ; un objectif qui avance ne relit rien
  if T.OnQuestLog then T:OnQuestLog(Ad, function(_, info)
    info = type(info) == "table" and info or {}
    if info.accepted or info.removed or info.turnedIn then R.Changed("journal") return end
    local s = quickSig()
    if s ~= R._jsig then R._jsig = s R.Changed("journal") end
  end) end
  if Ad.RegisterEvent then
    pcall(Ad.RegisterEvent, Ad, "ZONE_CHANGED_NEW_AREA", function() R.Changed("zone") end)
    pcall(Ad.RegisterEvent, Ad, "PLAYER_LEVEL_UP", function() R.Changed("niveau") end)
  end
  R.Changed("départ")
  return true
end
-- la file des guides de RestedXP n'existe que pendant le chargement : regardée dès maintenant (lecture seule)
if R.Detect() then pcall(R.Capture) end

-- ===================================================================== sonde (TreeAI-erreurs.txt)
function R.Probe()
  local out = {}
  local Ad = A()
  local inst = Ad and Ad.Installed and Ad.Installed()
  local e = inst and inst.rxp
  local X = R.Addon()
  if not (e or X or R.present) then return { "RestedXP : absent" } end
  local game, gv = rg(X, "game"), rg(X, "gameVersion")
  out[#out + 1] = fmt("RestedXP : %s%s, %s (jeu %s, interface %s)", e and ("dossier « " .. tostring(e.name) .. " »") or "globale RXP",
    rg(X, "release") and (" " .. tostring(rg(X, "release"))) or (e and e.version and (" v" .. e.version) or ""),
    (X and "chargé sur ce client") or ((e and e.loaded) and "chargé, table RXP illisible") or "installé, PAS chargé (version de jeu hors liste ?)",
    tostring(game), tostring(gv))
  local gd = curGuide()
  local cd = g("RXPCData")
  out[#out + 1] = fmt("RestedXP guide : %s (groupe %s) ; étape %s / %s ; nom gardé par RestedXP=%s",
    gd and (rg(gd, "empty") and "aucun (vide)" or tostring(rg(gd, "name"))) or "aucun", tostring(rg(gd, "group")),
    tostring(rg(cd, "currentStep")), tostring(type(rg(gd, "steps")) == "table" and #rg(gd, "steps") or "?"), tostring(rg(cd, "currentGuideName")))
  local st = R.State()
  local tags = {}
  for k, n in pairs(st and st.tags or {}) do tags[#tags + 1] = k .. "=" .. n end
  table.sort(tags)
  out[#out + 1] = fmt("RestedXP suivi : lien %s ; mode %s ; %s ; types vus : %s ; flèche RestedXP %s", (Ad and Ad.Link and Ad.Link("rxp", "follow")) and "branché"
    or "coupé/inactif", tostring(st and st.mode), st and (st.mismatch and ("désaccord " .. st.mismatch) or (st.label or "-")) or "-",
    #tags > 0 and table.concat(tags, ", ") or "-", R.ArrowShown() and "visible" or "cachée")
  local per = {}
  for _, k in ipairs(KINDS) do
    local l = sectionsOf(k.kind)
    if #l > 0 then per[#per + 1] = fmt("%s %d (%s … %s)", k.label, #l, l[1].name, l[#l].name) end
  end
  local en = rg(rg(X, "enabledLocale"), "frFR")
  local sample = R.lastParse and R.lastParse.text or ""
  local english = sample:find(">>%s*Accept") or sample:find(">>%s*Turn in") or sample:find("Talk to", 1, true)
  out[#out + 1] = fmt("RestedXP trajets enregistrés : %s ; lus %d fois ; enabledLocale.frFR=%s ; texte des étapes : %s", #per > 0 and table.concat(per, ", ")
    or "aucun (file déjà vidée ou aucun trajet de ta faction)", R.captureN or 0, tostring(en),
    sample == "" and "pas encore lu" or (english and "anglais" or "pas anglais (français ?)"))
  local lp = R.lastParse
  if lp then out[#out + 1] = fmt("RestedXP lecture : « %s » %d étapes en %.1f ms (%d images)", lp.name, #lp.steps, lp.ms or 0, lp.frames or 0) end
  local c, S = R.cost, R.spf
  out[#out + 1] = fmt("RestedXP coût des lectures : %d, moyenne %.3f ms, max %.3f ms ; regard 2 s %s", c.n, c.n > 0 and c.ms / c.n or 0, c.max,
    armed and "actif" or "arrêté")
  local hrs = S.since and max(1 / 60, (now() - S.since) / 3600) or nil
  out[#out + 1] = fmt("RestedXP > Shortest Path : %d envois (%d ok, %d refusés, %d laissés au joueur)%s ; dernier %s", S.calls, S.ok, S.fail, S.skipped,
    hrs and fmt(", %.1f / heure", S.calls / hrs) or "", S.lastOk == nil and "-" or (S.lastOk and "réussi" or "échoué"))
  return out
end
