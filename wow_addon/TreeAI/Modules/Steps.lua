local tonumber = function(v) return _G.tonumber(v) end   -- (4.0.8) tonumber(f()) : un 2e retour de f n'est jamais une base
-- TreeAI — module Steps « Trajet » (5.5, ROUTE7) : LE suivi de quêtes de TreeAI est un trajet de leveling écrit à
-- l'avance (données : Data/RouteH.lua, Data/RouteA.lua, adaptées des guides gratuits RestedXP, CC BY-NC-SA 4.0, voir
-- Data/RXP_LICENCE.txt ; aucun code repris : ce moteur est le nôtre). Ce qu'il fait :
--  * étapes typées (prendre, rendre, finir un objectif, aller, voler, pierre de foyer, lier la pierre, point de vol,
--    maître, marchand, niveau / XP, objet à récupérer, zone, conditions de quête, niveau max, donjon, mort, abandon,
--    groupe / solo, or, recharge de la pierre) et leurs règles de fin, mêmes filtres de classe / race / niveau ;
--  * activation : la 1re étape à faire après la dernière étape prouvée faite (journal + quêtes rendues), à n'importe
--    quel niveau, sans rien d'enregistré (rien à « reprendre ») ; étapes faites sautées et comptées ; #next enchaîné
--    (la suite écrite, sinon la section qui commence à ton niveau) ; étapes « avec la suivante » et « collantes » ;
--  * « tout ce qu'il y a à faire ici » : les étapes du même camp (≤ 350 m) dans l'ordre le plus court (temps de
--    trajet de Shortest Path Forever quand il répond, sinon le modèle de TreeAI), sans casser prendre → finir → rendre ;
--  * groupe : ce que tes amis (synchro TreeAI) ont encore à faire sur ces quêtes, quêtes à partager ;
--  * en retard de niveau : « farme ici jusqu'à X % du niveau N » avec l'XP mesurée par monstre (Stats) ;
--  * pierre de foyer / vol : recharge, temps du trajet à pied comparé ; envoi de chaque étape à Shortest Path ;
--  * en français partout (noms du jeu, de Questie, des données), danger (élite, groupe, écart de niveau).
-- Coût : RIEN par image. Une section est lue à la demande (quelques centaines de lignes par image, T:Spread) ; l'état
-- est recalculé sur événements regroupés (journal, niveau, zone, marchand, maître, vol, mort), jamais en combat pour
-- l'affichage ; la seule attente en marchant (étape « aller à » avec rayon) est un regard toutes les 2 s pendant que
-- tu bouges. Lua 5.1, aucune globale.
local T = _G.TreeAI
if not (T and T.RegisterModule) then return end
local G = _G

-- mode sûr : ce que le joueur a demandé, allumé d'office (une fois, SAFE_V 7 : migration de la 5.4)
if type(T.SAFE_MODULES) == "table" then T.SAFE_MODULES.Steps = true end
if type(T.SAFE_ADDED) == "table" then T.SAFE_ADDED.Steps = 7 end
if (tonumber(T.SAFE_V) or 0) < 7 then T.SAFE_V = 7 end
-- l'ancien planificateur (ordre des arrêts, zone de travail, pilote, chemin dessiné) DORT tant que le trajet guide : ni
-- événement ni minuteur (même mécanique que l'HV à la demande) ; il revient si tu coupes « Suivre le trajet »
-- (tous les profils de modules)
T.ROUTE_GATE = { ZonePlan = "noroute", Planner = "noroute", Route = "noroute", Brain = "noroute", PathDraw = "noroute" }

local S = T:RegisterModule("Steps", {
  title = "Trajet",
  description = "Le trajet de leveling étape par étape : prendre, finir, rendre, voler, pierre de foyer, maître, marchand. "
    .. "Reprise automatique à la bonne étape, tout ce qu'il y a à faire ici dans le meilleur ordre, mode groupe.",
  defaults = { enabled = true, follow = true, dungeons = false, spf = true, item = true, talents = true, farm = true,
    hub = true, rxp = true },
  charDefaults = { marks = {}, at = nil, skips = 0 },
  options = {
    { section = "Trajet", key = "follow", type = "toggle", label = "Suivre le trajet (Maintenant, boussole, page Trajet)" },
    { key = "dungeons", type = "toggle", label = "Trajet avec les donjons (variante donjons)" },
    { key = "hub", type = "toggle", label = "Ordre le plus court dans un même camp (temps de trajet)" },
    { key = "spf", type = "toggle", label = "Envoyer chaque étape à Shortest Path Forever (une fois par étape)" },
    { key = "item", type = "toggle", label = "Bouton de l'objet de l'étape (clic = utiliser)" },
    { key = "farm", type = "toggle", label = "En retard de niveau : où et combien farmer" },
    { key = "talents", type = "toggle", label = "Prochain point de talent (jamais appris tout seul)" },
    { key = "rxp", type = "toggle", label = "RestedXP installé avec un guide actif : suivre son étape (sinon le trajet TreeAI)" },
  },
})
if not S then return end
T.Steps = S
S.autoIdleSafe = true
S.CHUNK = 20           -- lignes lues par image
S.HUB_YD = 350         -- « ici » : même camp
S.HUB_MAX = 12
S.LOOK = 6             -- étapes à venir montrées
S.TICK = 2             -- regard d'arrivée (étape « aller à » avec rayon, en marchant)

local fmt, floor, min, max, abs = string.format, math.floor, math.min, math.max, math.abs
local tinsert, tconcat, tsort = table.insert, table.concat, table.sort
local function pass(ok, ...) if ok then return ... end local sw = _G.TreeAI and _G.TreeAI.Swallow if sw then sw((...), "Steps") end return nil end
local function try(fn, ...) if type(fn) ~= "function" then return nil end return pass(pcall(fn, ...)) end
local function g(n) return rawget(G, n) end
local function secret(v) local f = g("issecretvalue") return type(f) == "function" and try(f, v) and true or false end
local function sv(v) if secret(v) then return nil end return v end
local function now() local f = g("GetTime") return type(f) == "function" and (tonumber(f()) or 0) or 0 end
local function clock() return tonumber(try(g("debugprofilestop"))) end
local function inCombat() return T.InCombat and T:InCombat() or false end
local function cut(s, n) return T.Cut and T.Cut(s, n) or tostring(s):sub(1, n) end
local function safe(s) s = tostring(s or "") if T.SafeText then s = T.SafeText(s) end return s end
local function C(ns, fn) local t = g(ns) return type(t) == "table" and t[fn] or nil end
local function opt(k) return not (S.db and S.db[k] == false) end
local function mod(name) local m = T.modules and T.modules[name] return (m and m._active) and m or nil end

-- ===================================================================== le personnage (lu une fois par état)
local P = {}
S.P = P
function P.level() return tonumber(sv(try(g("UnitLevel"), "player"))) or 1 end
function P.faction() local f = sv(try(g("UnitFactionGroup"), "player")) return type(f) == "string" and f or nil end
function P.class() local _, c = try(g("UnitClass"), "player") c = sv(c) return type(c) == "string" and c or "" end
function P.race() local _, r = try(g("UnitRace"), "player") r = sv(r) r = type(r) == "string" and r or "" return r == "Undead" and "Scourge" or r end
function P.sex() return tonumber(sv(try(g("UnitSex"), "player"))) or 0 end
function P.inGroup() return (tonumber(sv(try(g("GetNumGroupMembers")))) or 0) > 1 or (tonumber(sv(try(g("GetNumPartyMembers")))) or 0) > 0 end
function P.money() return tonumber(sv(try(g("GetMoney")))) or 0 end
function P.xp() return tonumber(sv(try(g("UnitXP"), "player"))) or 0, tonumber(sv(try(g("UnitXPMax"), "player"))) or 1 end
function P.map() local m = T.Here and T:Here() return m end
function P.pos()
  local m, x, y = T.Here and T:Here()
  if m and x and y then return { mapID = m, x = x, y = y } end
  return nil
end

-- ===================================================================== conditions (« A B/!C ») : / = ou, espaces = et
local condCache, condLv = {}, -1
--- vrai si la condition s'applique à ce personnage (classe, race, niveau n = « au moins n », sexe, langue)
function S.Applies(cond)
  if cond == nil or cond == "" then return true end
  local lv = P.level()
  if lv ~= condLv then condCache, condLv = {}, lv end
  local c = condCache[cond]
  if c ~= nil then return c end
  local cls, race, sex, loc = P.class(), P.race(), P.sex(), tostring(try(g("GetLocale")) or "")
  local res = false
  for alt in tostring(cond):gmatch("[^/]+") do
    local ok = true
    for tok in alt:gmatch("!?[%w_]+") do
      local neg = tok:sub(1, 1) == "!"
      if neg then tok = tok:sub(2) end
      local up = tok:upper()
      local n = tonumber(tok)
      local hit = up == cls or tok == race or (n ~= nil and lv >= n) or tok == loc or (up == "MALE" and sex == 2)
        or (up == "FEMALE" and sex == 3) or up == "FOREVER" or tok == (P.faction() or "")
      if hit == neg then ok = false break end
    end
    if ok then res = true break end
  end
  condCache[cond] = res
  return res
end

-- ===================================================================== données (lazy)
local D = {}
S.D = D
function D.raw()
  local R = T.RouteData
  if type(R) ~= "table" then return nil end
  local f = P.faction()
  local d = R[f == "Alliance" and "A" or "H"]
  if type(d) ~= "table" or (f and d.faction ~= f) then return nil end
  return d
end
local IDX
--- index des sections : { list = { {var, name, lo, hi, nexts, cond, str, i} }, by = { ["F|nom"] = i } }
function D.index()
  local d = D.raw()
  if not d then return nil end
  if IDX and IDX.src == d then return IDX end
  IDX = { src = d, list = {}, by = {} }
  for i, s in ipairs(d.sections or {}) do
    local e = { var = s[1], name = s[2], lo = s[3], hi = s[4], nexts = s[5], cond = s[6], str = s[7], i = i }
    IDX.list[i] = e
    IDX.by[e.var .. "|" .. e.name] = i
  end
  return IDX
end
-- noms et titres : jamais découpés en tables (≈ 150 Ko) ; une liste de positions, et seuls les noms demandés sont gardés
local NAMES, TITLES
function D.name(i)
  i = tonumber(i)
  if not i or i < 1 then return nil end
  local d = D.raw()
  if not d then return nil end
  if not (NAMES and NAMES.src == d) then NAMES = { src = d } end
  local e = NAMES[i]
  if not e then
    local k = 0
    for line in tostring(d.names or ""):gmatch("([^\n]*)\n?") do
      k = k + 1
      if k == i then
        local nm, id = line:match("^(.-)#(%d+)$")
        e = { nm or line, tonumber(id) }
        break
      end
    end
    if not e then return nil end
    NAMES[i] = e
  end
  return e[1] ~= "" and e[1] or nil, e[2]
end
function D.title(q)
  q = tonumber(q)
  local d = D.raw()
  if not (d and q) then return nil end
  if not (TITLES and TITLES.src == d) then TITLES = { src = d } end
  local t = TITLES[q]
  if t == nil then
    local str = "\n" .. tostring(d.titles or "")
    t = str:match("\n" .. q .. "=([^\n]+)") or false
    TITLES[q] = t
  end
  return t or nil
end
--- lignes d'une section (le temps d'une lecture : rien n'est gardé)
function D.lines(sec)
  local l = {}
  for line in tostring(sec.str or ""):gmatch("[^\n]+") do l[#l + 1] = line end
  return l
end

-- ===================================================================== lecture d'une section (une tranche par image)
local E = {}       -- lecteurs d'éléments : code -> fonction(args) -> élément
S.E = E
local function nums(s) local t = {} for v in tostring(s or ""):gmatch("[^,]+") do t[#t + 1] = v end return t end
local function cmpOp(s) local o = s:sub(1, 1) if o == "{" then return -1, s:sub(2) elseif o == "}" then return 1, s:sub(2) end return 0, s end
E.a = function(a) return { k = "a", q = tonumber(a) } end
E.t = function(a) return { k = "t", q = tonumber(a) } end
E.c = function(a) local p = nums(a) return { k = "c", q = tonumber(p[1]), o = tonumber(p[2]) } end
local function gotoEl(a, world, wp)
  local p = nums(a .. ",")
  local e = { k = "g", m = tonumber(p[1]), world = world or nil, wp = wp or nil, r = tonumber(p[4]) }
  if world then e.wy, e.wx = tonumber(p[2]), tonumber(p[3]) else e.x, e.y = (tonumber(p[2]) or 0) / 100, (tonumber(p[3]) or 0) / 100 end
  return e
end
E.g = function(a) return gotoEl(a, false) end
E.w = function(a) return gotoEl(a, true) end
E.W = function(a) local c = a:sub(1, 1) return gotoEl(a:sub(2), c == "w", true) end
E.n = function(a) return { k = "n", nm = tonumber(a) } end
E.m = function(a) return { k = "m", nm = tonumber(a) } end
E.U = function(a) return { k = "U", item = tonumber(a) } end
E.f = function(a) return { k = "f", node = tonumber(a) } end
E.F = function(a) return { k = "f", nm = tonumber(a) } end
E.p = function(a) return { k = "p", node = tonumber(a) } end
E.P = function(a) return { k = "p", nm = tonumber(a) } end
E.h = function() return { k = "h" } end
E.b = function(a) return { k = "b", area = tonumber(a) } end
E.B = function(a) return { k = "b", nm = tonumber(a) } end
E.r = function(a) return { k = "r", spell = tonumber(a) } end
E.R = function() return { k = "R" } end
E.V = function() return { k = "V" } end
E.x = function(a)
  local p = nums(a .. ",,")
  local o, lv = cmpOp(p[1] or "")
  return { k = "x", rev = o < 0 or nil, lv = tonumber(lv), fr = tonumber(p[2]) or 0, skip = tonumber(p[3]) }
end
E.o = function(a) local p = nums(a .. ",,") return { k = "o", item = tonumber(p[1]), n = tonumber(p[2]) or 1, q = tonumber(p[3]) } end
E.i = function(a) local p = nums(a) local o, n = cmpOp(p[2] or "") return { k = "i", item = tonumber(p[1]), op = o, n = tonumber((n:gsub("=", ""))) or 1 } end
E.z = function(a) return { k = "z", m = tonumber(a) } end
E.Z = function(a)
  local p = nums(a .. ",")
  local ms = {}
  for v in tostring(p[1] or ""):gmatch("%d+") do ms[#ms + 1] = tonumber(v) end
  return { k = "Z", maps = ms, rev = p[2] == "1" or nil }
end
E.s = function(a) return { k = "s", area = tonumber(a) } end
E.S = function(a) local p = nums(a .. ",") return { k = "S", area = tonumber(p[1]), flags = tonumber(p[2]) or 0 } end
E.q = function(a)
  local ids = {}
  for v in a:sub(2):gmatch("%d+") do ids[#ids + 1] = tonumber(v) end
  return { k = "q", kind = a:sub(1, 1), ids = ids }
end
E.l = function(a) return { k = "l", lv = tonumber(a) } end
E.D = function(a) local neg = a:sub(1, 1) == "!" return { k = "D", tag = neg and a:sub(2) or a, neg = neg or nil } end
E.k = function() return { k = "k" } end
E.X = function(a) return { k = "X", q = tonumber(a) } end
E.G = function(a) return { k = "G", n = tonumber(a) } end
E.O = function() return { k = "O" } end
E.M = function(a) local o, v = cmpOp(a) return { k = "M", op = o, gold = tonumber(v) or 0 } end
E.H = function(a) local o, v = cmpOp(a) return { k = "H", op = o, s = tonumber(v) or 0 } end
E.e = function() return { k = "e" } end
E["$"] = function(a) return { k = "$", text = a } end

S.unknown = {}
--- une ligne de données → étape (nil = rien pour ce personnage : classe / race d'une autre)
function S.ParseStep(line)
  local st = { els = {} }
  for tok in line:gmatch("[^;]+") do
    local c1 = tok:sub(1, 1)
    if c1 == "?" then
      st.cond = tok:sub(2)
      local lvOnly = not st.cond:find("[%a_]")
      if not lvOnly and not st.cond:find("%d") and not S.Applies(st.cond) then return nil end
    elseif c1 == "#" then
      local f, v = tok:sub(2, 2), tok:sub(3)
      if f == "o" then st.opt = true elseif f == "s" then st.sticky = true elseif f == "l" then st.loop = true
      elseif f == "h" then st.hide = true elseif f == "L" then st.label = v elseif f == "W" then st.cw = v
      elseif f == "Q" then st.req = v elseif f == "v" then st.lvl = tonumber(v) end
    else
      local code, cond = tok:match("^(.-)<(.+)$")
      code = code or tok
      local keep = true
      if cond and not cond:find("%d") then keep = S.Applies(cond) end
      if keep then
        local fn = E[code:sub(1, 1)]
        if fn then
          local e = fn(code:sub(2))
          if e then e.cond = cond and cond:find("%d") and cond or nil st.els[#st.els + 1] = e end
        else
          S.unknown[code:sub(1, 1)] = (S.unknown[code:sub(1, 1)] or 0) + 1
        end
      end
    end
  end
  if #st.els == 0 and not st.label then return nil end
  -- résumé utile : quêtes, premier point, ce que l'étape fait
  for _, e in ipairs(st.els) do
    if e.q and (e.k == "a" or e.k == "t" or e.k == "c") then st.qs = st.qs or {} st.qs[#st.qs + 1] = e.q end
    if e.k == "g" and not st.pt and not (e.wp and e.r == 0) then st.pt = e end
  end
  return st
end

local parsing = {}
S.parsed = {}
S.KEEP = 1            -- sections lues gardées en mémoire (l'en cours) ; les autres partent
local parsedOrder = {}
local function keepParsed(sec, out)
  S.parsed[sec] = out
  for i = #parsedOrder, 1, -1 do if parsedOrder[i] == sec then table.remove(parsedOrder, i) end end
  parsedOrder[#parsedOrder + 1] = sec
  local cur = S.State and S.State()
  local i = 1
  while #parsedOrder > S.KEEP and i <= #parsedOrder do
    local old = parsedOrder[i]
    if old ~= sec and not (cur and cur.sec == old) then
      S.parsed[old] = nil
      table.remove(parsedOrder, i)
    else i = i + 1 end
  end
end
S.lastParse = nil
--- lit une section (tranches de S.CHUNK lignes, une par image) ; done(steps) à la fin
function S.Parse(sec, done)
  if not sec then return end
  local have = S.parsed[sec]
  if have then if done then done(have) end return end
  if parsing[sec] then
    if done then tinsert(parsing[sec], done) end
    return
  end
  parsing[sec] = { done }
  local ix = D.index()
  local src = D.lines(sec)
  local pos, out, ms, frames, total = 1, {}, 0, 0, 0
  local expanded
  -- les lignes « =k,a,n » (même suite que la section k) sont dépliées avant la lecture
  local function expand()
    expanded = {}
    for _, line in ipairs(src) do
      if line:sub(1, 1) == "=" then
        local k, a, n = line:match("^=(%d+),(%d+),(%d+)")
        local other = ix and ix.list[tonumber(k)]
        local ol = other and D.lines(other) or {}
        for j = tonumber(a), tonumber(a) + tonumber(n) - 1 do if ol[j] then expanded[#expanded + 1] = ol[j] end end
      else
        expanded[#expanded + 1] = line
      end
    end
    total = #expanded
  end
  local function slice()
    local t0 = clock()
    frames = frames + 1
    if not expanded then expand() end
    local n = 0
    while pos <= total and n < S.CHUNK do
      local st = S.ParseStep(expanded[pos])
      if st then st.src = pos out[#out + 1] = st end
      pos, n = pos + 1, n + 1
    end
    local t1 = t0 and clock()
    if t1 then ms = ms + (t1 - t0) end
    if pos <= total then
      if T.Spread then T:Spread(S, slice, nil, nil, nil, nil, "Steps:lecture") else slice() end
      return
    end
    for i, st in ipairs(out) do st.i = i end
    local labels = {}
    for i, st in ipairs(out) do if st.label and not labels[st.label] then labels[st.label] = i end end
    out.labels, out.sec, out.ms, out.frames = labels, sec, ms, frames
    keepParsed(sec, out)
    S.lastParse = out
    local list = parsing[sec]
    parsing[sec] = nil
    for _, fn in ipairs(list or {}) do pcall(fn, out) end
  end
  if T.Spread then T:Spread(S, slice, nil, nil, nil, nil, "Steps:lecture") else slice() end
end

-- ===================================================================== état du monde (une lecture par calcul)
local W = {}
S.W = W
local doneCache = {}
S.doneCache = doneCache
--- quête rendue ? (le jeu ; gardé jusqu'au prochain rendu / à la connexion)
function W.turnedIn(q)
  if not q then return false end
  local v = doneCache[q]
  if v ~= nil then return v end
  local X = T.Export
  if X and X.IsQuestDone then v = try(X.IsQuestDone, q) and true or false
  else
    local f = C("C_QuestLog", "IsQuestFlaggedCompleted") or g("IsQuestFlaggedCompleted")
    v = try(f, q) and true or false
  end
  doneCache[q] = v
  return v
end
--- le journal : [id] = { complete, obj = { [i] = fini }, level, elite, group, title }
function W.log()
  local out = {}
  local Qm = T.modules and T.modules.Quests
  if Qm and type(Qm.lastList) == "table" then
    for _, e in ipairs(Qm.lastList) do
      if e.id then
        local ob = {}
        for i, o in ipairs(e.obj or {}) do ob[i] = o.finished and true or false end
        out[e.id] = { complete = e.complete and true or false, obj = ob, level = e.level, elite = e.elite, group = e.groupTag,
          title = e.title, item = e.item }
      end
    end
    return out
  end
  local X = T.Export
  local l = X and X.LogSnapshot and try(X.LogSnapshot)
  for id, e in pairs(type(l) == "table" and l or {}) do
    if type(id) == "number" then out[id] = { complete = type(e) == "table" and e.done == 1, obj = {} } end
  end
  return out
end
-- (coût) objets, sorts, noms de lieux : lus une fois par calcul (W.fresh() à chaque nouvel état), les noms une fois tout court
local itemC, spellC, areaC = {}, {}, {}
function W.fresh() itemC, spellC = {}, {} end
function W.itemCount(id)
  local v = itemC[id or 0]
  if v then return v end
  local f = g("GetItemCount") or C("C_Item", "GetItemCount")
  v = tonumber(sv(try(f, id))) or 0
  itemC[id or 0] = v
  return v
end
function W.known(spell)
  if not spell then return false end
  local v = spellC[spell]
  if v ~= nil then return v end
  local f = g("IsPlayerSpell") or g("IsSpellKnown")
  v = try(f, spell) and true or false
  spellC[spell] = v
  return v
end
function W.hsCooldown()
  local f = C("C_Container", "GetItemCooldown") or g("GetItemCooldown")
  local s, d = try(f, 6948)
  s, d = tonumber(sv(s)), tonumber(sv(d))
  if not (s and d) or d <= 0 then return 0 end
  return max(0, s + d - now())
end
function W.subzone() local s = sv(try(g("GetSubZoneText"))) return type(s) == "string" and s or "" end
function W.zoneText() local s = sv(try(g("GetZoneText"))) return type(s) == "string" and s or "" end
function W.areaName(id)
  if not id then return nil end
  local c = areaC[id]
  if c ~= nil then return c or nil end
  local f = C("C_Map", "GetAreaInfo")
  local n = sv(try(f, id))
  n = type(n) == "string" and n ~= "" and n or nil
  areaC[id] = n or false
  return n
end
function W.mapName(m)
  local i = m and try(C("C_Map", "GetMapInfo"), m)
  return type(i) == "table" and type(i.name) == "string" and i.name ~= "" and i.name or nil
end
--- carte : coin haut-gauche et taille en coordonnées monde (via la boussole) → conversion monde → carte (gardée)
local rect = {}
function W.forgetMaps() rect = {} end
function W.toMap(m, wy, wx)
  local r = rect[m]
  if r == nil then
    local Geo = T.Compass and T.Compass.Geo
    local c1, ax, ay, c2, bx, by
    if Geo and Geo.World then
      c1, ax, ay = Geo.World(m, 0, 0)
      c2, bx, by = Geo.World(m, 1, 1)
    end
    if c1 and c2 and ax and bx and ax ~= bx and ay ~= by then r = { ax = ax, ay = ay, dx = ax - bx, dy = ay - by } else r = false end
    rect[m] = r
  end
  if not r then return nil end
  return (r.ay - wy) / r.dy, (r.ax - wx) / r.dx
end
--- position (carte, x, y en 0..1) d'un élément « aller à » ; nil si la carte est illisible
function W.spot(e)
  if not (e and e.m) then return nil end
  if e.world then
    if e.x == nil then
      local x, y = W.toMap(e.m, e.wy, e.wx)
      if not x then return nil end
      e.x, e.y = x, y
    end
  end
  if not (e.x and e.y) then return nil end
  return { mapID = e.m, x = e.x, y = e.y }
end
function W.yards(a, b)
  local Geo = T.Compass and T.Compass.Geo
  local d = a and b and Geo and Geo.Vector and try(Geo.Vector, a, b)
  return tonumber(d)
end
--- dungeon prévu ? (module Donjons) ; variante donjons du trajet : tous les donjons du trajet
function W.dungeonOn(tag)
  if S.Variant() == "D" then return true end
  local Dg = T.Dungeon
  local d = Dg and Dg.Planned and try(Dg.Planned)
  return d ~= nil and d ~= false and (type(d) ~= "string" or d:upper():find(tostring(tag):upper(), 1, true) ~= nil)
end

-- ===================================================================== règles d'une étape (ce que RestedXP fait, en mieux)
-- état d'un élément : "done" (prouvé fait), "todo" (à faire, vérifiable), "skip" (impossible ici : jamais bloquant),
-- "neutral" (rien à vérifier : aller, parler, voler, marchand… — fait quand tu l'as fait ou que la suite le prouve)
local R = {}
S.R = R
function R.element(e, ctx)
  local k = e.k
  if k == "a" then
    if ctx.log[e.q] or W.turnedIn(e.q) then return "done" end
    return "todo"
  elseif k == "t" then
    if W.turnedIn(e.q) then return "done" end
    if not ctx.log[e.q] then return "skip" end          -- (RestedXP attendait une quête absente du journal)
    return "todo"
  elseif k == "c" then
    if W.turnedIn(e.q) then return "done" end
    local l = ctx.log[e.q]
    if not l then return "skip" end
    if l.complete or (e.o and l.obj[e.o]) then return "done" end
    return "todo"
  elseif k == "x" then
    if e.skip then return "neutral" end
    local lv, xp, mx = ctx.level, ctx.xp, ctx.xpMax
    local fr = e.fr or 0
    local reached
    if fr < 0 then reached = lv >= e.lv or (lv == e.lv - 1 and xp >= mx + fr)
    elseif fr >= 1 then reached = lv > e.lv or (lv == e.lv and xp >= fr)
    else reached = lv > e.lv or (lv == e.lv and xp >= mx * fr) end
    if e.rev then reached = not reached end
    return reached and "done" or "todo"
  elseif k == "o" then
    if e.q and (W.turnedIn(e.q) or (ctx.log[e.q] and ctx.log[e.q].complete)) then return "done" end
    if e.item and W.itemCount(e.item) >= (e.n or 1) then return "done" end
    return "todo"
  elseif k == "r" then
    if e.spell and W.known(e.spell) then return "done" end
    return "neutral"
  elseif k == "X" then
    return ctx.log[e.q] and "todo" or "done"
  elseif k == "z" then
    return ctx.map == e.m and "done" or "neutral"
  elseif k == "s" then
    local n = W.areaName(e.area)
    return (n and (n == ctx.subzone or n == ctx.zone)) and "done" or "neutral"
  elseif k == "p" then
    local Rt = T.Route
    local tx = Rt and Rt.char and Rt.char.taxi
    if e.node and type(tx) == "table" and tx[e.node] then return "done" end
    return "neutral"
  end
  return nil       -- élément sans fin propre (aller, parler, tuer, objet, voler, pierre, marchand…)
end
--- conditions d'une étape (vrai = l'étape compte pour ce personnage, maintenant)
function R.shown(st, ctx)
  if st.cond and not S.Applies(st.cond) then return false end
  if st.lvl and ctx.level < st.lvl then return false end
  for _, e in ipairs(st.els) do
    local k = e.k
    if e.cond and not S.Applies(e.cond) then -- (élément d'un autre niveau : ignoré)
    elseif k == "q" then
      local any, all, inLog, comp = false, true, false, false
      for _, q in ipairs(e.ids) do
        local d, l = W.turnedIn(q), ctx.log[q]
        if l then inLog = true if l.complete then comp = true end end
        local hit = (e.kind == "o" and l ~= nil) or (e.kind == "n" and l == nil) or (e.kind == "d" and d)
          or (e.kind == "a" and not d and l == nil) or (e.kind == "c" and l ~= nil and l.complete)
          or (e.kind == "C" and l ~= nil and not l.complete)
        any = any or hit
        all = all and hit
      end
      if e.kind == "n" and not all then return false end
      if e.kind ~= "n" and not any then return false end
    elseif k == "l" then if e.lv and ctx.level > e.lv then return false end
    elseif k == "x" and e.skip then
      local s = R.element({ k = "x", lv = e.lv, fr = e.fr, rev = e.rev }, ctx)
      if s == "done" then return false end
    elseif k == "M" then
      local gold = ctx.money / 10000
      if e.op < 0 and gold < e.gold then return false end
      if e.op > 0 and gold >= e.gold then return false end
    elseif k == "i" then
      local n = W.itemCount(e.item)
      if (e.op < 0 and not (n < e.n)) or (e.op > 0 and not (n > e.n)) or (e.op == 0 and not (n >= e.n)) then return false end
    elseif k == "H" then
      local cd = W.hsCooldown()
      if e.op > 0 and cd > e.s then return false end
      if e.op < 0 and cd <= e.s then return false end
    elseif k == "Z" then
      local hit = false
      for _, m in ipairs(e.maps) do if m == ctx.map then hit = true end end
      if hit ~= (e.rev == true) then return false end
    elseif k == "S" then
      local n = W.areaName(e.area)
      local hit = n ~= nil and (n == ctx.subzone or n == ctx.zone)
      if hit ~= (floor(e.flags or 0) % 2 == 1) then return false end
    elseif k == "D" then
      local on = W.dungeonOn(e.tag)
      if on == (e.neg == true) then return false end
    elseif k == "G" then
      if not ctx.group then return false end
    elseif k == "O" then
      if ctx.group then return false end
    end
  end
  return true
end
local PROOF = { a = true, t = true, c = true, o = true }
--- état d'une étape : "hide" | "done" | "todo" | "neutral" (+ preuve : l'étape a un élément vérifiable fait)
function R.step(st, ctx, marks)
  if not R.shown(st, ctx) then return "hide" end
  if marks and st.key and marks[st.key] then return "done", true end
  local todo, done, skip, neutral, proof = 0, 0, 0, 0, false
  for _, e in ipairs(st.els) do
    if not (e.cond and not S.Applies(e.cond)) then
      local s = R.element(e, ctx)
      if s == "todo" then todo = todo + 1
      elseif s == "done" then
        done = done + 1
        -- preuve d'avancée : seulement une quête (prise, finie, rendue, objet de quête) ; être dans une zone, connaître un
        -- sort, avoir le niveau ou ne pas avoir une quête n'en sont pas
        if PROOF[e.k] then proof = true end
      elseif s == "skip" then skip = skip + 1
      elseif s == "neutral" then neutral = neutral + 1 end
    end
  end
  if todo > 0 then return "todo" end
  if done > 0 then return "done", proof end
  if skip > 0 then return "hide" end      -- rien de faisable (quête absente) : sautée
  return "neutral"
end

-- ===================================================================== où en es-tu
S.Variant = function() return opt("dungeons") and "D" or "F" end
local function ctxNow()
  W.fresh()
  local lv = P.level()
  local xp, mx = P.xp()
  return { level = lv, xp = xp, xpMax = mx, log = W.log(), map = P.map(), subzone = W.subzone(), zone = W.zoneText(),
    group = P.inGroup(), money = P.money() }
end
S.Ctx = ctxNow
local function stepKey(sec, st) return fmt("%s|%s|%d", sec.var, sec.name, st.src or 0) end
--- états des étapes lo..hi d'une section lue (gardés dans steps.states : seuls les changés sont recalculés)
function S.EvalRange(steps, ctx, lo, hi)
  local sec = steps.sec
  local marks = S.char and S.char.marks or {}
  steps.states, steps.proof = steps.states or {}, steps.proof or {}
  local states, proof = steps.states, steps.proof
  for i = max(1, lo), min(#steps, hi) do
    local st = steps[i]
    st.key = st.key or stepKey(sec, st)
    local s, pr = R.step(st, ctx, marks)
    states[i], proof[i] = s, pr or nil
  end
end
--- l'étape en cours d'après les états gardés (sans rien relire du jeu) → { cur, vis, firstTodo, lastDone, skipped, left }
function S.Derive(steps)
  local states, proof = steps.states or {}, steps.proof or {}
  local vis = {}
  local firstTodo, lastDone
  for i, st in ipairs(steps) do
    local s = states[i]
    if s and s ~= "hide" then
      vis[#vis + 1] = st
      st.vi = #vis
      if s == "todo" and not st.opt and not firstTodo then firstTodo = i end
      if s == "done" and proof[i] and not firstTodo then lastDone = i end
    end
  end
  -- requis : une étape « #Q étiquette » ne compte que si l'étape nommée n'est pas sautée
  local labels = steps.labels or {}
  for i, st in ipairs(steps) do
    if st.req and states[i] ~= "hide" then
      local j = labels[st.req]
      if j and states[j] == "hide" then states[i] = "hide" end
    end
  end
  -- la preuve la plus loin : la dernière étape faite (journal, quêtes rendues) entourée d'autres preuves (au moins 2 sur
  -- les 20 étapes d'avant) ; une quête faite seule plus loin (un autre chemin, un ami) ne fait pas sauter le trajet.
  -- Les étapes à faire laissées derrière elle sont comptées (« laissées derrière »), pas imposées.
  local far
  for i = #steps, (firstTodo or #steps) + 1, -1 do
    if proof[i] and states[i] == "done" then
      local n = 0
      for j = max(1, i - 20), i - 1 do if proof[j] and states[j] == "done" then n = n + 1 end end
      if n >= 2 then far = i break end
    end
  end
  local behind = 0
  if far then
    for i = 1, far - 1 do if states[i] == "todo" and not steps[i].opt then behind = behind + 1 end end
    lastDone, firstTodo = far, nil
    for i = far + 1, #steps do if states[i] == "todo" and not steps[i].opt then firstTodo = i break end end
  end
  local cur
  local stop = firstTodo or #steps
  for i = (lastDone or 0) + 1, stop do
    local s = states[i]
    local st = steps[i]
    if st and (s == "todo" or s == "neutral") and not st.opt and not (st.cw and s == "neutral" and i < stop) then cur = i break end
  end
  if not cur and firstTodo then cur = firstTodo end
  local skipped = 0
  for i = 1, (cur or #steps) - 1 do if states[i] == "done" then skipped = skipped + 1 end end
  local left = 0
  for i = cur or #steps + 1, #steps do if states[i] == "todo" or states[i] == "neutral" then left = left + 1 end end
  return { cur = cur, states = states, vis = vis, firstTodo = firstTodo, lastDone = lastDone, skipped = skipped, left = left,
    behind = behind }
end
--- évalue toute une section (tests, sonde) → comme S.Derive
function S.Eval(steps, ctx)
  S.EvalRange(steps, ctx, 1, #steps)
  return S.Derive(steps)
end

-- --------------------------------------------------------------------- choix de la section
--- quêtes citées par une section (sans la lire : recherche dans le texte)
local function questScore(sec, ctx)
  local s = sec.str or ""
  local n = 0
  for q in pairs(ctx.log) do
    if s:find(";[atc]" .. q .. "[;,<\n]") or s:find("\n[atc]" .. q .. "[;,<\n]") or s:find("^[atc]" .. q .. "[;,<\n]") then n = n + 1 end
  end
  return n
end
--- section du trajet à suivre pour ce niveau (et les quêtes du journal) → sec
function S.PickSection(ctx)
  local ix = D.index()
  if not ix then return nil end
  local var = S.Variant()
  local lv = ctx.level
  local best, bestScore
  for _, sec in ipairs(ix.list) do
    if (sec.var == var or (var == "D" and not ix.by["D|" .. sec.name] and sec.var == "F")) and S.Applies(sec.cond)
        and sec.lo > 0 and sec.lo <= lv + 1 and sec.hi >= lv - 2 then
      local score = questScore(sec, ctx) * 10
      if sec.lo <= lv and lv < max(sec.hi, sec.lo + 1) then score = score + 5 end
      if sec.lo == lv then score = score + 1 end
      -- départ : la zone de départ de ta race / classe (1-12) passe par la condition de la section
      if not bestScore or score > bestScore or (score == bestScore and sec.lo > best.lo) then best, bestScore = sec, score end
    end
  end
  return best
end
--- section suivante : #next écrit (le premier qui existe et s'applique), sinon celle qui commence à la fin de celle-ci
function S.NextSection(sec)
  local ix = D.index()
  if not (ix and sec) then return nil end
  for part in tostring(sec.nexts or ""):gmatch("[^;]+") do
    local name, cond = part:match("^(.-)<(.+)$")
    name = name or part
    if not cond or S.Applies(cond) then
      local i = ix.by[sec.var .. "|" .. name] or ix.by["F|" .. name]
      if i and S.Applies(ix.list[i].cond) then return ix.list[i] end
    end
  end
  -- (#next cassé dans la source, ou fin de branche) : la section de la même variante qui commence là
  local best
  for _, o in ipairs(ix.list) do
    if o.var == sec.var and o ~= sec and o.lo >= sec.lo and o.lo <= sec.hi + 1 and o.hi > sec.hi and S.Applies(o.cond) then
      if not best or o.lo < best.lo then best = o end
    end
  end
  return best
end

-- ===================================================================== l'état (recalculé sur événements, mémorisé)
S.gen = 0
S.stats = { evals = 0, ms = 0, max = 0, parses = 0, skippedDone = 0 }
local state
--- l'état en cours : { sec, steps, ev, cur (étape), hub = {…}, label, loading } ou nil (aucune donnée / coupé)
function S.State() return state end
--- oublie ce qui est gardé du jeu (quêtes rendues) : connexion, tests ; all = aussi l'état et les sections lues
function S.ResetCache(all)
  for k in pairs(doneCache) do doneCache[k] = nil end
  W.fresh()
  if all then state = nil for k in pairs(S.parsed) do S.parsed[k] = nil end W.forgetMaps() end
end

local function sectionLabel(sec, steps)
  -- « 40-41 Strangleronce » : les noms français des cartes les plus présentes de la section
  local count, order = {}, {}
  for _, st in ipairs(steps or {}) do
    local m = st.pt and st.pt.m
    if m and m ~= 1454 and m ~= 1456 and m ~= 1458 and m ~= 1453 and m ~= 1455 and m ~= 1457 then
      if not count[m] then order[#order + 1] = m end
      count[m] = (count[m] or 0) + 1
    end
  end
  tsort(order, function(a, b) if count[a] ~= count[b] then return count[a] > count[b] end return a < b end)
  local names = {}
  for i = 1, min(2, #order) do
    local nm = W.mapName(order[i])
    if nm and (i == 1 or count[order[i]] * 3 >= count[order[1]]) then names[#names + 1] = nm end
  end
  local range = sec.lo == sec.hi and tostring(sec.lo) or fmt("%d-%d", sec.lo, sec.hi)
  if #names == 0 then
    local nm = tostring(sec.name):gsub("^[%d%-_]+%s*", "")
    return range .. " " .. nm
  end
  return range .. " " .. tconcat(names, " / ")
end
S.SectionLabel = sectionLabel

local building = false
local pend, pendWhy = false, nil
local FULL = { ["départ"] = true, niveau = true, variante = true, journal = true, lu = true, passer = true }
--- recalcule (regroupé : au plus une fois par 0,3 s)
function S.Update(why)
  if pendWhy == nil or FULL[why] then pendWhy = why end
  if pend then return end
  pend = true
  T:After(0.3, function()
    pend = false
    local w = pendWhy
    pendWhy = nil
    S.Compute(w)
  end)
end
S.SLICE = 25       -- étapes évaluées par image pour une relecture complète
S.WIN = 30         -- fenêtre relue autour de l'étape en cours (changement de compteur, zone, marque)
--- relecture complète d'une section, en tranches (une par image) ; done() à la fin
local function fullEval(steps, ctx, done)
  local i = 1
  local function slice()
    local t0 = clock()
    S.EvalRange(steps, ctx, i, i + S.SLICE - 1)
    i = i + S.SLICE
    local t1 = t0 and clock()
    if t1 then S.stats.ms = S.stats.ms + (t1 - t0) end
    if i <= #steps then T:Spread(S, slice, nil, nil, nil, nil, "Steps:état") return end
    steps.evalGen = (steps.evalGen or 0) + 1
    done()
  end
  T:Spread(S, slice, nil, nil, nil, nil, "Steps:état")
end
local function finish(sec, steps, ctx)
  local ev = S.Derive(steps)
  local st = { sec = sec, steps = steps, ev = ev, ctx = ctx, cur = ev.cur and steps[ev.cur] or nil, done = not ev.cur }
  steps.label = steps.label or S.SectionLabel(sec, steps)
  st.label = steps.label
  st.count = #ev.vis
  st.n = st.cur and st.cur.vi or #ev.vis
  st.hub = S.Hub(st, ctx)
  if st.hub and st.hub[1] and st.hub[1] ~= st.cur then st.lead = st.hub[1] end
  S.stats.skippedDone = ev.skipped
  return st
end
function S.Compute(why)
  if not (S._active and opt("follow")) then state = nil return nil end
  -- le guide actif de RestedXP est suivi (réglage) : rien à calculer, rien n'est montré du trajet
  if S.FollowRXP and S.FollowRXP() then S.Gates() return state end
  local ix = D.index()
  if not ix then state = nil return nil end
  if building then pendWhy = pendWhy or why return state end
  local t0 = clock()
  local ctx = ctxNow()
  local sec = state and state.sec
  if why == "départ" or why == "niveau" or why == "variante" or not sec then
    -- au départ / au passage de niveau : la section qui te va (quêtes du journal, niveau)
    local pick = S.PickSection(ctx)
    if pick and (not sec or pick ~= sec) then
      if not sec or why ~= "niveau" or ctx.level > sec.hi or questScore(pick, ctx) > questScore(sec, ctx) then sec = pick end
    end
  end
  if not sec then state = { none = true } S.Changed() return state end
  local steps = S.parsed[sec]
  local function again() building = false T:Spread(S, function() S.Compute(pendWhy or "lu") pendWhy = nil end, nil, nil, nil, nil, "Steps:état") end
  if not steps then
    building = true
    state = { sec = sec, loading = true }
    S.Parse(sec, function() S.stats.parses = S.stats.parses + 1 again() end)
    return state
  end
  -- relecture complète (nouvelle section, niveau, quête prise / rendue) en tranches ; sinon la fenêtre de l'étape
  if FULL[why] or not steps.evalGen or not (state and state.steps == steps and state.cur) then
    if why ~= "lu" or not steps.evalGen then
      building = true
      if not (state and state.steps == steps) then state = { sec = sec, loading = true } end
      fullEval(steps, ctx, again)
      if why ~= "lu" then return state end
      return state
    end
  elseif why ~= "fin" then
    -- la fenêtre de l'étape cette image-ci, la suite (étape en cours, camp, ordre) à l'image suivante
    local c = state.cur.i
    S.EvalRange(steps, ctx, c - 10, c + S.WIN)
    building = true
    T:Spread(S, function()
      building = false
      S.Compute("fin")
      local w = pendWhy
      if w then pendWhy = nil S.Update(w) end
    end, nil, nil, nil, nil, "Steps:état")
    return state
  end
  local st = finish(sec, steps, ctx)
  -- section finie : la suivante (#next), lue à son tour
  local hops = 0
  while st.done and hops < 3 do
    local nx = S.NextSection(sec)
    if not nx then break end
    local ns = S.parsed[nx]
    if not (ns and ns.evalGen) then
      building = true
      state = { sec = nx, loading = true }
      if not ns then S.Parse(nx, function() again() end)
      else fullEval(ns, ctx, again) end
      return state
    end
    sec, steps, hops = nx, ns, hops + 1
    st = finish(sec, steps, ctx)
  end
  local t1 = t0 and clock()
  if t1 then
    local d = t1 - t0
    S.stats.evals, S.stats.ms, S.stats.max = S.stats.evals + 1, S.stats.ms + d, max(S.stats.max, d)
  end
  -- une autre section : celles d'avant quittent la mémoire
  if not (state and state.sec == sec) then for k in pairs(S.parsed) do if k ~= sec then S.parsed[k] = nil end end end
  state = st
  if S.char then S.char.at = sec.var .. "|" .. sec.name end
  S.Changed()
  return st
end

-- --------------------------------------------------------------------- « ici » : le camp et son meilleur ordre
local function stepSpot(st, steps, upTo)
  if st.pt then return W.spot(st.pt) end
  -- sans point : celui de l'étape précédente la plus proche (même endroit)
  for j = (st.i or 1) - 1, max(1, (st.i or 1) - 3), -1 do
    local o = steps[j]
    if o and o.pt and (not upTo or j >= upTo) then return W.spot(o.pt) end
  end
  return nil
end
S.StepSpot = stepSpot
local function travel(a, b)
  if not (a and b) then return nil end
  local N = T.NavTime
  local s = N and N.SPFSec and try(N.SPFSec, a, b)
  if s then return s, "spf" end
  s = N and N.Estimate and try(N.Estimate, a, b)
  if s then return s, "modèle" end
  local yd = W.yards(a, b)
  return yd and yd / 7 or nil, "ligne droite"
end
S.Travel = travel
--- les étapes à faire du même camp (≤ S.HUB_YD de l'étape en cours), dans l'ordre le plus court qui garde
--- prendre → finir → rendre d'une même quête ; + les étapes « avec la suivante » / « collantes » encore ouvertes
function S.Hub(st, ctx)
  local steps, ev = st.steps, st.ev
  local cur = st.cur
  if not (steps and cur) then return nil end
  local here = stepSpot(cur, steps)
  local hereMap = cur.pt and cur.pt.m
  if not hereMap then
    for j = cur.i - 1, max(1, cur.i - 3), -1 do if steps[j].pt then hereMap = steps[j].pt.m break end end
  end
  local cand = {}
  local limit = min(#steps, cur.i + 40)
  for i = cur.i, limit do
    local s = ev.states[i]
    local o = steps[i]
    if s == "todo" or s == "neutral" or (o.opt and s ~= "hide" and s ~= "done") then
      local sp = stepSpot(o, steps, cur.i)
      local om = o.pt and o.pt.m
      if i > cur.i and om and hereMap and om ~= hereMap then break end
      if i > cur.i and here and sp and sp.mapID == here.mapID then
        local d = W.yards(here, sp)
        if d and d > S.HUB_YD then break end
      end
      if not o.opt or (o.opt and s == "todo") then cand[#cand + 1] = o end
      if #cand >= S.HUB_MAX then break end
    end
  end
  -- étapes ouvertes avant : « avec la suivante » / collantes (tuer en chemin, objet à ramasser…)
  st.side = {}
  for i = max(1, cur.i - 25), cur.i - 1 do
    local o = steps[i]
    local s = ev.states[i]
    if o and (o.sticky or o.cw) and s == "todo" then
      local tgt = o.cw == "+" and (i + 1) or (o.cw and steps.labels and steps.labels[o.cw])
      if o.sticky or (tgt and tgt >= cur.i) then st.side[#st.side + 1] = o end
    end
  end
  if not opt("hub") or #cand < 2 then return cand end
  -- ordre : du joueur, l'étape prête la plus proche (temps de trajet), puis de là la suivante…
  local me = P.pos()
  local need = {}
  for _, o in ipairs(cand) do
    for _, q in ipairs(o.qs or {}) do need[q] = need[q] or o end
  end
  local out, used = {}, {}
  local from = me or here
  for _ = 1, #cand do
    local best, bestT
    for _, o in ipairs(cand) do
      if not used[o] then
        -- prête : aucune étape plus tôt et non faite ne touche la même quête
        local ready = true
        for _, q in ipairs(o.qs or {}) do
          local first = need[q]
          if first ~= o and not used[first] and first.i < o.i then ready = false end
        end
        if o.cw then ready = false end
        if ready then
          local sp = stepSpot(o, steps, cur.i)
          -- 1re jambe (depuis toi) : le temps de trajet (Shortest Path / modèle) ; dans le camp : la ligne droite à pied
          local tt
          if sp and from then
            if #out == 0 then tt = travel(from, sp) else local yd = W.yards(from, sp) tt = yd and yd / 7 end
          end
          tt = tt or (o.i - cur.i) * 30
          tt = (tt or 600) + (o.i - cur.i) * 2      -- à temps égal, l'ordre du trajet
          if not bestT or tt < bestT then best, bestT = o, tt end
        end
      end
    end
    if not best then
      for _, o in ipairs(cand) do if not used[o] then best = o break end end
    end
    if not best then break end
    used[best] = true
    out[#out + 1] = best
    from = stepSpot(best, steps, cur.i) or from
  end
  return out
end

--- l'étape en cours (ou ses voisines) dépend-elle de la sous-zone ? (sinon ZONE_CHANGED, fréquent, ne relit rien)
function S.WantsSubzone()
  local st = state
  if not (st and st.steps and st.cur) then return false end
  for i = st.cur.i, min(#st.steps, st.cur.i + 6) do
    for _, e in ipairs(st.steps[i].els) do if e.k == "s" or e.k == "S" then return true end end
  end
  return false
end

-- ===================================================================== marques (fin d'une étape sans preuve dans le jeu)
--- l'étape en cours (ou la 1re du camp) est faite : vol pris, marchand vu, maître vu, pierre utilisée, arrivée…
function S.Mark(kind)
  local st = state
  if not (st and st.cur and S.char) then return false end
  if type(S.char.marks) ~= "table" then S.char.marks = {} end
  local hit = false
  local list = { st.cur }
  for _, o in ipairs(st.hub or {}) do list[#list + 1] = o end
  for _, o in ipairs(list) do
    for _, e in ipairs(o.els) do
      if e.k == kind or (kind == "arrive" and (e.k == "g" or e.k == "n")) then
        if st.ev.states[o.i] == "neutral" and not S.char.marks[o.key] then S.char.marks[o.key] = true hit = true end
        break
      end
    end
    if hit then break end
  end
  if hit then
    -- (taille bornée : les marques d'une autre section partent)
    local prefix = st.sec.var .. "|" .. st.sec.name .. "|"
    local n = 0
    for k in pairs(S.char.marks) do
      n = n + 1
      if n > 400 or k:sub(1, #prefix) ~= prefix and n > 200 then S.char.marks[k] = nil end
    end
    S.Update("marque")
  end
  return hit
end
--- « Passer » (clic) : l'étape en cours est marquée faite
function S.Skip()
  local st = state
  if not (st and st.cur and S.char) then return false end
  if type(S.char.marks) ~= "table" then S.char.marks = {} end
  S.char.marks[st.cur.key] = true
  S.char.skips = (tonumber(S.char.skips) or 0) + 1
  S.Compute("passer")
  return true
end

-- ===================================================================== le trajet guide-t-il ? (porte de l'ancien planificateur)
--- vrai tant que le trajet a des données pour toi, que « Suivre le trajet » est coché et qu'il n'a pas fini (niveau 60)
function S.Owns()
  if not ((S._active or (S.IsEnabled and S:IsEnabled())) and opt("follow") and D.index()) then return false end
  if S.FollowRXP and S.FollowRXP() then return false end
  local st = state
  if st and (st.none or (st.done and not st.cur)) then return false end
  return true
end
--- l'ancien planificateur dort-il ? (le trajet guide, ou TreeAI suit le guide actif de RestedXP : ni l'un ni l'autre ne
--- montre ses arrêts)
function S.Sleeps()
  if S.Owns() then return true end
  return (S.FollowRXP and S.FollowRXP()) and true or false
end
local lastOwns
local function gates()
  local o = S.Sleeps()
  if o ~= lastOwns then
    lastOwns = o
    S.stats.gates = (S.stats.gates or 0) + 1
    if T._EvalGates then T:Spread(nil, T._EvalGates, T, nil, nil, nil, nil, "Steps:porte") end
  end
end
S.Gates = gates

-- ===================================================================== relais (une seule fois par changement réel)
local lastSig
function S.Changed()
  local st = state
  local sig = st and fmt("%s:%s:%s:%s", tostring(st.sec and st.sec.name), tostring(st.cur and st.cur.i),
    tostring(st.lead and st.lead.i), tostring(st.loading)) or "-"
  gates()
  if sig == lastSig then return end
  lastSig = sig
  S.gen = S.gen + 1
  if S.OnStep then pcall(S.OnStep, st) end
  local N = T.Now
  if N and N.Changed then pcall(N.Changed) end
  local Cm = T.Compass
  if Cm and Cm.RebuildSoon then pcall(Cm.RebuildSoon, "trajet") end
  S.Arm()
end

-- ===================================================================== arrivée (étape « aller à » avec rayon, en marchant)
local armed = false
local function radiusTarget()
  local st = state
  local o = st and (st.lead or st.cur)
  if not o then return nil end
  for _, e in ipairs(o.els) do
    if e.k == "g" and e.r and e.r > 0 and not e.wp then return e, o end
  end
  return nil
end
local function look()
  armed = false
  if not S._active then return end
  local e = radiusTarget()
  if not e then return end
  local me, sp = P.pos(), W.spot(e)
  local d = me and sp and W.yards(me, sp)
  if d and d <= e.r then S.Mark("arrive") return end
  if T.Moving and T:Moving(4) then armed = true T:After(S.TICK, look) end
end
function S.Arm()
  if armed or not radiusTarget() then return end
  armed = true
  T:After(S.TICK, look)
end

-- ===================================================================== démarrage
function S:OnEnable()
  -- (5.5) une seule migration de la 5.4 : les quêtes « écartées » / en pause par l'ancien planificateur ne cachent plus
  -- rien (le trajet décide) ; rien d'autre n'est effacé
  local db = T.db
  if type(db) == "table" and not db.route7 then
    db.route7 = 1
    local QB = T.QuestBrain
    local ch = QB and QB.char
    if type(ch) == "table" then
      for _, k in ipairs({ "dismissed", "paused", "skip", "phantom" }) do if type(ch[k]) == "table" then ch[k] = {} end end
    end
  end
  if type(S.char.marks) ~= "table" then S.char.marks = {} end
  if T.OnQuestLog then T:OnQuestLog(S, function(_, info)
    info = type(info) == "table" and info or {}
    for q in pairs(info.turnedIn or {}) do doneCache[q] = true end
    for q in pairs(info.removed or {}) do doneCache[q] = nil end
    if info.accepted or info.removed or info.turnedIn or info.structure then S.Update("journal")
    elseif info.counts then S.Update("compteur") end
  end) end
  local function ev(name, fn) self:RegisterEvent(name, fn) end
  ev("PLAYER_LEVEL_UP", function() S.Update("niveau") end)
  ev("ZONE_CHANGED_NEW_AREA", function() S.Update("zone") end)
  ev("ZONE_CHANGED", function() if S.WantsSubzone() then S.Update("zone") end end)
  ev("MERCHANT_CLOSED", function() S.Mark("V") end)
  ev("TRAINER_CLOSED", function() S.Mark("R") S.Update("maître") end)
  ev("PLAYER_CONTROL_GAINED", function() S.Mark("f") end)       -- fin d'un vol
  ev("TAXIMAP_OPENED", function() S.Mark("p") end)
  ev("PLAYER_UNGHOST", function() S.Mark("k") end)
  ev("HEARTHSTONE_BOUND", function() S.Mark("b") end)
  ev("PLAYER_ENTERING_WORLD", function() S.Mark("h") S.Update("zone") end)
  ev("LEARNED_SPELL_IN_TAB", function() S.Update("sort") end)
  local wasGroup
  ev("GROUP_ROSTER_UPDATE", function() local gp = P.inGroup() if gp ~= wasGroup then wasGroup = gp S.Update("groupe") end end)
  if T.OnMotion then T:OnMotion(S, function() S.Arm() end) end
  T:After(1.5, function() S.Compute("départ") end)
end
function S:OnDisable() state = nil S.Changed() end
function S:OnOptionChanged(key)
  if key == "follow" or key == "dungeons" then state = nil S.Changed() S.Update(key == "dungeons" and "variante" or "départ") end
  if key == "rxp" then S.Changed() end
end

-- ===================================================================== sonde (TreeAI-erreurs.txt)
function S.Probe()
  local out = {}
  local ix = D.index()
  local d = D.raw()
  if not ix then
    out[#out + 1] = fmt("Trajet : aucune donnée pour cette faction (%s)", tostring(P.faction()))
    return out
  end
  local st = state
  local nF, nD = 0, 0
  for _, s in ipairs(ix.list) do if s.var == "F" then nF = nF + 1 else nD = nD + 1 end end
  out[#out + 1] = fmt("Trajet : données %s, %d sections (%d normales, %d donjons), variante %s, suivi %s",
    tostring(d and d.faction), #ix.list, nF, nD, S.Variant(), opt("follow") and "allumé" or "coupé")
  if st and st.sec then
    out[#out + 1] = fmt("Trajet section : « %s » (%s) ; étape %s/%s ; sautées car faites %d ; restantes %d%s",
      tostring(st.sec.name), tostring(st.label), tostring(st.n), tostring(st.count), st.ev and st.ev.skipped or 0,
      st.ev and st.ev.left or 0, st.loading and " ; lecture en cours" or "")
  else
    out[#out + 1] = "Trajet section : aucune (" .. (st and st.none and "rien pour ton niveau" or "pas encore calculé") .. ")"
  end
  local lp = S.lastParse
  if lp then out[#out + 1] = fmt("Trajet lecture : « %s » %d étapes en %.1f ms (%d images)", tostring(lp.sec and lp.sec.name), #lp, lp.ms or 0, lp.frames or 0) end
  local unk = {}
  for k, n in pairs(S.unknown) do unk[#unk + 1] = k .. "=" .. n end
  tsort(unk)
  local c = S.stats
  out[#out + 1] = fmt("Trajet calculs : %d, moyenne %.2f ms, max %.2f ms ; types inconnus : %s ; étapes passées à la main : %d",
    c.evals, c.evals > 0 and c.ms / c.evals or 0, c.max, #unk > 0 and tconcat(unk, ", ") or "aucun", tonumber(S.char and S.char.skips) or 0)
  if S.ProbeMore then for _, l in ipairs(try(S.ProbeMore) or {}) do out[#out + 1] = l end end
  return out
end
