local tonumber = function(v) return _G.tonumber(v) end   -- (4.0.8) tonumber(f()) : un 2e retour de f n'est jamais une base
-- TreeAI — Trajet, ce que le joueur voit (5.5, ROUTE7) : les phrases françaises des étapes (noms du jeu, de Questie, des
-- données), le danger (élite, groupe, écart de niveau), la ligne de « Maintenant », la cible de la boussole, la
-- « Prochaine étape », « tout ce qu'il y a à faire ici », le groupe (ce que tes amis ont encore à faire, quêtes à
-- partager), le farm en retard de niveau (XP mesurée par monstre), la pierre de foyer / les vols, l'envoi à Shortest
-- Path, l'objet de l'étape (bouton du module Quêtes), la macro « TAI Cible étape », le prochain point de talent, les
-- rappels marchand / maître / aubergiste / vols. Aucun texte d'un autre addon : c'est TreeAI. Rien par image : tout est
-- lu quand l'étape change ou qu'une vue le demande (≤ 1 / s). Lua 5.1, aucune globale.
local T = _G.TreeAI
local S = T and T.Steps
if not S then return end
local G = _G

local fmt, floor, min, max = string.format, math.floor, math.min, math.max
local tconcat = table.concat
local function pass(ok, ...) if ok then return ... end local sw = _G.TreeAI and _G.TreeAI.Swallow if sw then sw((...), "Steps") end return nil end
local function try(fn, ...) if type(fn) ~= "function" then return nil end return pass(pcall(fn, ...)) end
local function g(n) return rawget(G, n) end
local function now() local f = g("GetTime") return type(f) == "function" and (tonumber(f()) or 0) or 0 end
local function inCombat() return T.InCombat and T:InCombat() or false end
local function cut(s, n) return T.Cut and T.Cut(s, n) or tostring(s):sub(1, n) end
local function safe(s) s = tostring(s or "") if T.SafeText then s = T.SafeText(s) end return s end
local function opt(k) return not (S.db and S.db[k] == false) end
local function plural(n, one, many) return fmt("%d %s", n, n > 1 and many or one) end
local W, D, P = S.W, S.D, S.P
local ICON = "Interface\\Icons\\"

-- ===================================================================== noms (jeu > Questie > données)
local titleIdx, titleSrc
--- titre français d'une quête : ton journal, puis la base de quêtes de TreeAI (Questie), puis les données
function S.Title(q, ctx)
  if not q then return "?" end
  local l = ctx and ctx.log and ctx.log[q]
  if l and type(l.title) == "string" and l.title ~= "" then return l.title end
  local CQ = g("C_QuestLog")
  local t = type(CQ) == "table" and try(CQ.GetTitleForQuestID, q) or nil
  if type(t) == "string" and t ~= "" then return t end
  local X = T.Export
  local data = X and X.Data and try(X.Data, X)
  local qs = type(data) == "table" and data.quests or nil
  if type(qs) == "table" then
    if titleSrc ~= qs then
      titleSrc, titleIdx = qs, {}
      for _, r in ipairs(qs) do if type(r) == "table" and r.id and type(r.t) == "string" then titleIdx[r.id] = r end end
    end
    local r = titleIdx[q]
    if r and r.t ~= "" then return r.t end
  end
  t = D.title(q)
  if t then return t end
  local QB = T.QuestBrain
  t = QB and QB.LearnedTitle and try(QB.LearnedTitle, q)
  if type(t) == "string" and t ~= "" then return t end
  return "quête n°" .. tostring(q)
end
--- niveau d'une quête (journal, sinon base de quêtes) → niveau, élite, groupe
function S.QuestInfo(q, ctx)
  local l = ctx and ctx.log and ctx.log[q]
  if l then return tonumber(l.level), l.elite, l.group end
  if titleIdx and titleIdx[q] then local r = titleIdx[q] return tonumber(r.lv), r.elite == 1, (tonumber(r.grp) or 0) > 1 end
  return nil
end
--- nom d'un PNJ : Questie (traduit) par son numéro, sinon le nom des données (français quand il est connu)
local npcCache = {}
function S.Npc(i)
  if not i then return nil end
  local c = npcCache[i]
  if c ~= nil then return c or nil end
  local nm, id = D.name(i)
  local X = T.Export
  if id and X and X.NpcName and X.Source then
    local db = try(X.Source, X)
    local q = db and try(X.NpcName, db, id)
    if type(q) == "string" and q ~= "" then nm = q end
  end
  nm = nm and safe(nm) or nil
  npcCache[i] = nm or false
  return nm
end
--- nom français d'un point de vol (tables du client, Data/Travel.lua)
function S.TaxiName(node)
  local Tr = T.Data and T.Data.Travel
  local e = node and Tr and Tr.taxi and Tr.taxi[node]
  return e and e[1] or nil
end
function S.ItemName(id)
  if not id then return nil end
  local f = g("GetItemInfo") or (type(g("C_Item")) == "table" and g("C_Item").GetItemInfo)
  local n = try(f, id)
  return type(n) == "string" and n ~= "" and n or nil
end
local function objText(q, o, ctx)
  local Qm = T.modules and T.modules.Quests
  for _, e in ipairs(Qm and Qm.lastList or {}) do
    if e.id == q then
      local ob = e.obj and e.obj[o or 1]
      if ob and type(ob.name) == "string" then
        return fmt("%s %d/%d", ob.name:gsub("%s*:%s*%d+%s*/%s*%d+%s*$", ""), tonumber(ob.have) or 0, tonumber(ob.need) or 1)
      end
    end
  end
  return nil
end

-- ===================================================================== la phrase d'une étape
local ORDER = { t = 1, a = 2, c = 3, X = 4, f = 5, h = 6, b = 7, p = 8, R = 9, r = 9, V = 10, o = 11, x = 12, k = 13, z = 14,
  s = 14, m = 15, n = 16, g = 17, ["$"] = 18 }
local KIND_ICON = { t = "Interface\\GossipFrame\\ActiveQuestIcon", a = "Interface\\GossipFrame\\AvailableQuestIcon",
  c = ICON .. "INV_Misc_Note_02", X = ICON .. "INV_Misc_Note_02", f = ICON .. "Ability_Mount_Wyvern_01", h = ICON .. "INV_Misc_Rune_01",
  b = ICON .. "INV_Misc_Rune_01", p = ICON .. "Ability_Mount_Wyvern_01", R = ICON .. "INV_Misc_Book_09", r = ICON .. "INV_Misc_Book_09",
  V = ICON .. "INV_Misc_Coin_01", o = ICON .. "INV_Misc_Bag_08", x = ICON .. "Spell_Holy_SurgeOfLight", k = ICON .. "Ability_Rogue_FeignDeath",
  z = ICON .. "INV_Misc_Map_01", s = ICON .. "INV_Misc_Map_01", m = ICON .. "Ability_DualWield", n = ICON .. "INV_Misc_Note_02",
  g = ICON .. "INV_Misc_Map_01" }
--- élément principal d'une étape (ce qu'il y a à faire)
function S.Main(o, ctx)
  local best, bo
  for _, e in ipairs(o.els) do
    local r = ORDER[e.k]
    if r and not (e.cond and not S.Applies(e.cond)) then
      local st = S.R.element(e, ctx or S.Ctx())
      if st ~= "done" and st ~= "skip" and (not bo or r < bo) then best, bo = e, r end
    end
  end
  if not best then
    for _, e in ipairs(o.els) do local r = ORDER[e.k] if r and (not bo or r < bo) then best, bo = e, r end end
  end
  return best
end
local function quests(o, kind, ctx)
  local out = {}
  for _, e in ipairs(o.els) do
    if e.k == kind and e.q and not (e.cond and not S.Applies(e.cond)) then
      local st = S.R.element(e, ctx)
      if st ~= "done" and st ~= "skip" then out[#out + 1] = "« " .. cut(S.Title(e.q, ctx), 34) .. " »" end
    end
  end
  return out
end
local function who(o)
  for _, e in ipairs(o.els) do if e.k == "n" then return S.Npc(e.nm) end end
  return nil
end
local function mobs(o)
  local out = {}
  for _, e in ipairs(o.els) do if e.k == "m" then local n = S.Npc(e.nm) if n then out[#out + 1] = n end end end
  return out
end
--- la phrase (française) d'une étape → texte, icône, élément principal
function S.Text(o, ctx)
  ctx = ctx or S.Ctx()
  local e = S.Main(o, ctx)
  if not e then return nil end
  local k, npc = e.k, who(o)
  local txt
  if k == "t" or k == "a" then
    local qs = quests(o, k, ctx)
    if #qs == 0 then qs = { "« " .. cut(S.Title(e.q, ctx), 34) .. " »" } end
    txt = (k == "t" and "Rendre " or "Prendre ") .. tconcat(qs, " et ", 1, min(2, #qs)) .. (#qs > 2 and fmt(" (+%d)", #qs - 2) or "")
      .. (npc and ((k == "t" and " à " or " auprès de ") .. cut(npc, 26)) or "")
  elseif k == "c" then
    local ob = objText(e.q, e.o, ctx)
    local ms = mobs(o)
    txt = "Finir « " .. cut(S.Title(e.q, ctx), 34) .. " »" .. (ob and (" : " .. ob) or (#ms > 0 and (" : " .. cut(ms[1], 26)) or ""))
  elseif k == "X" then txt = "Abandonner « " .. cut(S.Title(e.q, ctx), 34) .. " » (plus utile)"
  elseif k == "f" then
    local dest = S.TaxiName(e.node) or (e.nm and S.Npc(e.nm))
    txt = dest and ("Vol vers " .. dest) or "Prendre un vol"
  elseif k == "h" then
    local bind = try(g("GetBindLocation"))
    txt = "Pierre de foyer" .. (type(bind) == "string" and bind ~= "" and (" vers " .. bind) or "")
  elseif k == "b" then
    local place = (e.area and W.areaName(e.area)) or (e.nm and S.Npc(e.nm))
    txt = "Lier ta pierre de foyer" .. (place and (" à " .. place) or " ici") .. (npc and (" (" .. cut(npc, 22) .. ")") or "")
  elseif k == "p" then
    txt = "Point de vol à découvrir" .. ((S.TaxiName(e.node) or (e.nm and S.Npc(e.nm))) and (" : " .. (S.TaxiName(e.node) or S.Npc(e.nm))) or "")
  elseif k == "R" or k == "r" then txt = "Maître de classe : sorts à apprendre" .. (npc and (" (" .. cut(npc, 22) .. ")") or "")
  elseif k == "V" then txt = "Marchand : vends, refais tes vivres" .. (npc and (" (" .. cut(npc, 22) .. ")") or "")
  elseif k == "o" then
    local nm = S.ItemName(e.item) or "l'objet"
    txt = fmt("Récupérer %s (%d/%d)", cut(nm, 30), min(W.itemCount(e.item), e.n or 1), e.n or 1)
  elseif k == "x" then
    if (e.fr or 0) > 0 and e.fr < 1 then txt = fmt("Monter à %d %% du niveau %d", floor(e.fr * 100 + 0.5), e.lv)
    elseif (e.fr or 0) < 0 then txt = fmt("Monter presque au niveau %d (encore %d XP)", e.lv, -e.fr)
    else txt = fmt("Monter au niveau %d", e.lv or 0) end
  elseif k == "k" then txt = "Mourir et revenir à l'esprit (plus rapide)"
  elseif k == "z" then txt = "Aller : " .. (W.mapName(e.m) or "zone suivante")
  elseif k == "s" then txt = "Aller : " .. (W.areaName(e.area) or "endroit suivant")
  elseif k == "m" then
    local ms = mobs(o)
    txt = "Tuer : " .. cut(tconcat(ms, ", ", 1, min(2, #ms)), 50)
  elseif k == "n" then txt = "Parler à " .. cut(npc or "?", 30)
  elseif k == "g" then
    local sp = W.spot(e)
    local zone = sp and W.mapName(sp.mapID)
    txt = "Aller à " .. (zone or "l'étape") .. (sp and fmt(" (%d, %d)", floor(sp.x * 100 + 0.5), floor(sp.y * 100 + 0.5)) or "")
  elseif k == "$" then txt = cut(e.text, 60) end
  if not txt then return nil end
  return safe(txt), KIND_ICON[k] or (ICON .. "INV_Misc_Note_02"), e
end

--- le danger que les données ne disent pas : élite, quête de groupe, écart de niveau
function S.Danger(o, ctx)
  ctx = ctx or S.Ctx()
  for _, e in ipairs(o.els) do
    if (e.k == "a" or e.k == "c" or e.k == "t") and e.q then
      local lv, elite, grp = S.QuestInfo(e.q, ctx)
      if elite then return "élite (à 2 ou plus)" end
      if grp then return "quête de groupe" end
      if lv and lv - ctx.level >= 3 then return fmt("+%d niveaux", lv - ctx.level) end
    end
    if e.k == "G" then return "quête de groupe" end
  end
  return nil
end

-- ===================================================================== où, combien de temps
function S.Spot(o)
  local st = S.State()
  return o and S.StepSpot(o, st and st.steps or {}) or nil
end
local function minutes(sec) sec = tonumber(sec) or 0 return sec < 60 and (floor(sec + 0.5) .. " s") or (floor(sec / 60 + 0.5) .. " min") end
S.Minutes = minutes
function S.Where(o)
  local sp = S.Spot(o)
  if not sp then return nil end
  local me = P.pos()
  local parts = {}
  if not me or me.mapID ~= sp.mapID then local n = W.mapName(sp.mapID) if n then parts[#parts + 1] = n end end
  local sec, how = S.Travel(me, sp)
  if me and sec then parts[#parts + 1] = "~" .. minutes(sec) .. (how == "spf" and " (Suivi Forever)" or "") end
  return #parts > 0 and tconcat(parts, " · ") or nil, sec
end

-- ===================================================================== groupe : ce que tes amis ont encore à faire
local function members()
  local Gm = T.modules and T.modules.Group
  local out = {}
  if not (Gm and Gm._active and type(Gm.members) == "table") then return out end
  for name, m in pairs(Gm.members) do if type(m) == "table" and type(m.quests) == "table" then out[#out + 1] = { name = name, m = m } end end
  table.sort(out, function(a, b) return a.name < b.name end)
  return out
end
local function short(name) return (tostring(name):gsub("%-.*$", "")) end
--- notes de groupe d'une étape : { « Untel en a encore besoin » , « à partager avec Untel » }
function S.GroupNotes(o, ctx)
  ctx = ctx or S.Ctx()
  local out = {}
  for _, mb in ipairs(members()) do
    local has = {}
    for _, q in ipairs(mb.m.quests) do if q.id then has[q.id] = q end end
    for _, e in ipairs(o.els) do
      local mq = e.q and has[e.q]
      if e.k == "a" and e.q and not mq and ctx.log[e.q] then
        out[#out + 1] = { kind = "share", q = e.q, who = short(mb.name), text = fmt("À partager avec %s", short(mb.name)) }
      elseif e.k == "c" and mq and not mq.done then
        local ob = e.o and mq.obj and mq.obj[e.o]
        if not ob or (tonumber(ob.have) or 0) < (tonumber(ob.need) or 1) then
          out[#out + 1] = { kind = "need", q = e.q, who = short(mb.name), text = fmt("%s en a encore besoin", short(mb.name)) }
        end
      elseif e.k == "t" and mq and mq.done then
        out[#out + 1] = { kind = "turn", q = e.q, who = short(mb.name), text = fmt("%s peut la rendre aussi", short(mb.name)) }
      end
    end
  end
  return out
end
--- quêtes du trajet (étapes à venir) que tu as et qu'un ami n'a pas : à partager
function S.Shares(st)
  st = st or S.State()
  local out = {}
  if not (st and st.steps and st.cur) then return out end
  local ctx = st.ctx or S.Ctx()
  local seen = {}
  for i = st.cur.i, min(#st.steps, st.cur.i + 30) do
    for _, n in ipairs(S.GroupNotes(st.steps[i], ctx)) do
      if n.kind == "share" and not seen[n.q .. n.who] then
        seen[n.q .. n.who] = true
        out[#out + 1] = { q = n.q, who = n.who, text = fmt("Partager « %s » avec %s", cut(S.Title(n.q, ctx), 30), n.who) }
      end
    end
  end
  return out
end

-- ===================================================================== en retard de niveau : farm mesuré
--- niveau attendu par le trajet ici : l'étape « monter au niveau », sinon le début de la section, sinon la quête
function S.Expected(st)
  st = st or S.State()
  if not (st and st.cur) then return nil end
  local ctx = st.ctx or S.Ctx()
  for _, e in ipairs(st.cur.els) do
    if e.k == "x" and not e.skip and not e.rev and S.R.element(e, ctx) == "todo" then return e.lv, e.fr or 0, "step" end
  end
  if st.sec and st.sec.lo and ctx.level < st.sec.lo then return st.sec.lo, 0, "section" end
  local e = S.Main(st.cur, ctx)
  local lv = e and e.q and S.QuestInfo(e.q, ctx)
  if lv and lv - ctx.level >= 3 then return lv - 2, 0, "quest" end
  return nil
end
--- « farme ici jusqu'à X % du niveau N (≈ k monstres) » ; nil si tu es à niveau ou sans mesure
function S.FarmLine(st)
  if not opt("farm") then return nil end
  st = st or S.State()
  local lv, fr, why = S.Expected(st)
  if not lv then return nil end
  local ctx = st.ctx or S.Ctx()
  local need
  local mx = ctx.xpMax
  if fr and fr > 0 and fr < 1 then
    if ctx.level > lv then return nil end
    need = (lv - ctx.level) * mx + mx * fr - ctx.xp
  else
    if ctx.level >= lv then return nil end
    need = (lv - ctx.level - 1) * mx + (mx - ctx.xp)
  end
  if need <= 0 then return nil end
  local Sm = T.modules and T.modules.Stats
  local per = Sm and Sm.KillXP and try(Sm.KillXP, ctx.level, false, ctx.group and 2 or 1)
  local rest = tonumber(try(g("GetXPExhaustion"))) or 0
  local kills = per and Sm.KillsToLevel and try(Sm.KillsToLevel, need, per, rest)
  local target
  if fr and fr > 0 and fr < 1 then target = fmt("%d %% du niveau %d", floor(fr * 100 + 0.5), lv)
  elseif lv == ctx.level + 1 then target = fmt("niveau %d", lv)
  else target = fmt("niveau %d", lv) end
  local txt = fmt("En retard : farme ici jusqu'au %s", target)
  if fr and fr > 0 and fr < 1 then txt = fmt("En retard : farme ici jusqu'à %s", target) end
  if kills then txt = txt .. fmt(" (≈ %d monstres, %d XP mesurés par monstre)", kills, per)
  else txt = txt .. fmt(" (encore %d XP)", floor(need)) end
  return safe(txt), why, kills
end

-- ===================================================================== pierre de foyer / vols
function S.HearthNote(o)
  local e = o and S.Main(o)
  if not e then return nil end
  local cd = W.hsCooldown()
  if e.k == "h" then
    if cd > 0 then
      local st = S.State()
      local nx
      for i = (o.i or 0) + 1, min(#(st and st.steps or {}), (o.i or 0) + 6) do
        local sp = st.steps[i] and S.Spot(st.steps[i])
        if sp then nx = sp break end
      end
      local sec = nx and S.Travel(P.pos(), nx)
      return fmt("Pierre en recharge (%s)%s", minutes(cd), sec and (" : à pied / vol ~" .. minutes(sec)) or "")
    end
    return "Pierre prête : 10 s d'incantation"
  elseif e.k == "f" and cd == 0 then
    return nil
  end
  return nil
end

-- ===================================================================== ce que le joueur voit
local function target(o, txt)
  local sp = S.Spot(o)
  if not sp then return nil end
  local e = S.Main(o)
  return { mapID = sp.mapID, x = sp.x, y = sp.y, label = txt, title = txt, questID = e and e.q, key = "route:" .. tostring(o.key),
    source = "route" }
end
--- RestedXP installé avec un guide actif, et le réglage le demande : TreeAI suit SON étape (5.3)
function S.FollowRXP()
  local R = T.RXP
  return opt("rxp") and R and R.present and R.GuideActive and try(R.GuideActive) and R.Following and try(R.Following) and true or false
end
--- le trajet est-il ce que TreeAI montre maintenant ?
function S.On()
  if not (S._active and opt("follow")) then return false end
  local st = S.State()
  return st ~= nil and not st.none and (st.cur ~= nil or st.loading == true) and not S.FollowRXP()
end
local function headLabel(st)
  return fmt("Trajet %s : étape %d/%d", tostring(st.label or "?"), tonumber(st.n) or 0, tonumber(st.count) or 0)
end
S.HeadLabel = headLabel
local lineAt, lineGen, lineOut = -10, -1, nil
--- la ligne de « Maintenant » (nil si le trajet ne montre rien)
function S.NowLine()
  if not S.On() then return nil end
  local st = S.State()
  if st.loading then return { id = "quest:route", text = "Trajet : lecture de la section…", prio = 1, icon = ICON .. "INV_Misc_Map_01" } end
  local t = now()
  if lineGen == S.gen and t - lineAt < 1 and lineOut then return lineOut end
  lineAt, lineGen = t, S.gen
  local o = st.lead or st.cur
  local ctx = st.ctx or S.Ctx()
  local txt, icon = S.Text(o, ctx)
  if not txt then lineOut = nil return nil end
  local dz = S.Danger(o, ctx)
  local where = S.Where(o)
  local tg = target(o, txt)
  local tip = { headLabel(st) }
  local hub = st.hub or {}
  if #hub > 1 then tip[#tip + 1] = fmt("Ici : %s (page Trajet, « Tout ce qu'il y a à faire ici »)", plural(#hub, "étape", "étapes")) end
  if dz then tip[#tip + 1] = "Prudence : " .. dz .. "." end
  for _, n in ipairs(S.GroupNotes(o, ctx)) do tip[#tip + 1] = "Groupe : " .. n.text .. "." end
  local farm = S.FarmLine(st)
  if farm then tip[#tip + 1] = farm .. "." end
  local hn = S.HearthNote(o)
  if hn then tip[#tip + 1] = hn .. "." end
  local Ad = T.Addons
  if tg then tip[#tip + 1] = "Un clic : " .. tostring(Ad and Ad.GoHow and Ad.GoHow() or "la boussole t'y mène") .. "." end
  local text = txt .. (dz and (" · " .. dz) or "") .. (where and (" · " .. where) or "")
  -- pas de position lisible (carte inconnue) : le clic ouvre la page Trajet (jamais une ligne sans action)
  if not tg then tip[#tip + 1] = "Un clic : la page Trajet." end
  lineOut = { id = "quest:route", text = safe(text), prio = 2, icon = icon, btn = tg and "Y aller" or "Voir",
    fn = function()
      local function go()
        if tg and Ad and Ad.GoTo then Ad.GoTo(tg) return end
        local Wn = T.Window
        if Wn and Wn.Open then Wn.Open("route") end
      end
      if T.UserAction then T:UserAction(go) else go() end
    end, tip = tip, route = st, step = o }
  return lineOut
end
--- « Prochaine étape » (page Quêtes, carte de la fenêtre)
function S.NextItem()
  local l = S.NowLine()
  if not (l and l.step) then return nil end
  local st = l.route
  local where = S.Where(l.step)
  return { n = st.n, title = S.Text(l.step, st.ctx), sub = headLabel(st) .. (where and (" · " .. where) or ""),
    mark = S.Main(l.step) and S.Main(l.step).k == "t" and "turn" or nil, onClick = l.fn,
    actionText = l.btn == "Y aller" and "y aller" or "voir le trajet" }
end
--- cible de la boussole (rang de l'arrêt 1 du trajet)
function S.Target()
  if not S.On() then return nil end
  local st = S.State()
  local o = st and (st.lead or st.cur)
  if not o then return nil end
  local txt = S.Text(o, st.ctx)
  local tg = target(o, txt)
  if not tg then return nil end
  local e = S.Main(o)
  return { key = tg.key, kind = (e and e.k == "t") and "turnin" or "objective", route = true, plan = true, questID = tg.questID,
    title = txt, label = cut(txt or "Trajet", 60), mapID = tg.mapID, x = tg.x, y = tg.y, src = "route" }
end
--- rang d'une quête dans les étapes à venir (0 = l'étape en cours) ; nil si le trajet ne la cite pas
function S.Wants(q)
  if not S.On() then return nil end
  local st = S.State()
  if not (st and st.steps and st.cur) then return nil end
  if st._wq ~= S.gen then
    st._wq, st._wset = S.gen, {}
    for i = st.cur.i, min(#st.steps, st.cur.i + 30) do
      for _, qq in ipairs(st.steps[i].qs or {}) do if st._wset[qq] == nil then st._wset[qq] = i - st.cur.i end end
    end
  end
  return st._wset[tonumber(q) or -1]
end

--- l'étape en tête du camp puis l'étape en cours (sans trou : ipairs s'arrête au premier nil)
function S.LeadCur(st)
  local out = {}
  if st and st.lead then out[#out + 1] = st.lead end
  if st and st.cur and st.cur ~= st.lead then out[#out + 1] = st.cur end
  return out
end

-- ===================================================================== objet de l'étape (bouton du module Quêtes)
--- objet à utiliser maintenant (l'étape en cours ou du camp, et tu l'as) → itemID
function S.ItemWanted()
  if not (S.On() and opt("item")) then return nil end
  local st = S.State()
  for _, o in ipairs(S.LeadCur(st)) do
    for _, e in ipairs(o and o.els or {}) do
      if e.k == "U" and e.item and W.itemCount(e.item) > 0 then return e.item end
    end
  end
  return nil
end
--- cibles de l'étape (macro « TAI Cible étape ») : PNJ à qui parler, monstres à tuer
function S.Targets()
  local out = {}
  if not S.On() then return out end
  local st = S.State()
  local seen = {}
  for _, o in ipairs(S.LeadCur(st)) do
    for _, e in ipairs(o and o.els or {}) do
      if (e.k == "m" or e.k == "n") and e.nm then
        local nm = S.Npc(e.nm)
        if nm and not seen[nm] then seen[nm] = true out[#out + 1] = nm end
      end
    end
  end
  return out
end

-- ===================================================================== talents : prochain point (jamais appris tout seul)
local function talentGuide()
  local R = T.RouteData and T.RouteData.talents
  local cls = P.class()
  local list = type(R) == "table" and R[cls] or nil
  if type(list) ~= "table" then return nil end
  local lv = P.level()
  local best
  for _, gd in ipairs(list) do
    if not gd[4] and lv >= (gd[2] or 10) - 1 and lv <= (gd[3] or 60) then
      if not best or (gd[5] or 0) < (best[5] or 0) then best = gd end
    end
  end
  return best
end
--- « Prochain point : Nom (rang r) » ; nil si rien (ou talents illisibles)
function S.NextTalent()
  if not opt("talents") then return nil end
  local gd = talentGuide()
  if not gd then return nil end
  local info = g("GetTalentInfo")
  local nt = g("GetNumTalents")
  if type(info) ~= "function" or type(nt) ~= "function" then return nil end
  local spent, idx = 0, {}
  for tab = 1, 3 do
    for i = 1, tonumber(try(nt, tab)) or 0 do
      local name, _, tier, col, rank = try(info, tab, i)
      rank = tonumber(rank) or 0
      spent = spent + rank
      if name then idx[tab .. "." .. tostring(tier) .. "." .. tostring(col)] = { name = name, rank = rank } end
    end
  end
  local seq = {}
  for v in tostring(gd[7] or ""):gmatch("%S+") do seq[#seq + 1] = v end
  -- le point suivant du parcours que tu n'as pas encore : on rejoue l'ordre en comptant tes rangs
  local have = {}
  for k, v in pairs(idx) do have[k] = v.rank end
  for _, key in ipairs(seq) do
    if key ~= "-" then
      if (have[key] or 0) > 0 then have[key] = have[key] - 1
      else
        local t = idx[key]
        if not t then return nil end
        local free = tonumber(try(g("UnitCharacterPoints"), "player")) or 0
        return fmt("Prochain point : %s (rang %d)", safe(t.name), t.rank + 1), free, spent
      end
    end
  end
  return nil
end

-- ===================================================================== rappels aux guichets (marchand, maître, aubergiste, vols)
--- une ligne courte pour la carte d'un guichet ouvert (« merchant », « trainer », « innkeeper », « taxi ») ; nil sinon
function S.ServiceNote(kind)
  if not S.On() then return nil end
  local st = S.State()
  for _, o in ipairs(S.LeadCur(st)) do
    for _, e in ipairs(o and o.els or {}) do
      if kind == "merchant" and e.k == "V" then return "Trajet : vends et refais tes vivres ici" end
      if kind == "trainer" and (e.k == "R" or e.k == "r") then return "Trajet : apprends tes sorts ici" end
      if kind == "innkeeper" and e.k == "b" then return "Trajet : lie ta pierre de foyer ici" end
      if kind == "taxi" and (e.k == "f" or e.k == "p") then
        local dest = e.k == "f" and (S.TaxiName(e.node) or (e.nm and S.Npc(e.nm)))
        return dest and ("Trajet : vol vers " .. dest) or "Trajet : point de vol à prendre ici"
      end
    end
  end
  return nil
end

-- ===================================================================== Shortest Path : la destination de chaque NOUVELLE étape
S.spf = { calls = 0, ok = 0, fail = 0, skipped = 0 }
local function spfAPI()
  local SP = g("ShortestPathForever")
  local api = type(SP) == "table" and rawget(SP, "API") or nil
  return type(api) == "table" and type(rawget(api, "Navigate")) == "function" and api or nil
end
local function near(a, b) return a and b and math.abs(a - b) < 0.012 end
function S.SendToSPF()
  local Ad = T.Addons
  if not (opt("spf") and S.On() and Ad and Ad.Link and Ad.Link("spf", "arrow")) or inCombat() then return false end
  local tg = S.Target()
  local api = spfAPI()
  if not (tg and api) then return false end
  local key = fmt("%s:%d:%.3f:%.3f", tostring(tg.key), tg.mapID, tg.x, tg.y)
  local sp = S.spf
  if sp.key == key then return false end
  local Cm = T.Compass
  local function call(fn, ...)
    if Cm and Cm.SPFCall then return Cm.SPFCall(api, fn, ...) end
    return try(rawget(api, fn), ...)
  end
  -- tu as choisi toi-même une autre destination dans Suivi Forever depuis notre dernier envoi : rien jusqu'à l'étape suivante
  local cs = type(rawget(api, "CurrentStop")) == "function" and call("CurrentStop") or nil
  if type(cs) == "table" and sp.last then
    local m, x, y = tonumber(rawget(cs, "mapID") or rawget(cs, "map")), tonumber(rawget(cs, "x")), tonumber(rawget(cs, "y"))
    if m and x and y then
      if x > 1 or y > 1 then x, y = x / 100, y / 100 end
      if m == tg.mapID and near(x, tg.x) and near(y, tg.y) then sp.key = key return false end
      if not (m == sp.last.mapID and near(x, sp.last.x) and near(y, sp.last.y)) then
        sp.key, sp.skipped = key, sp.skipped + 1
        return false
      end
    end
  end
  sp.key = key
  sp.calls = sp.calls + 1
  local ok = call("Navigate", "TreeAI", tg.mapID, tg.x, tg.y, cut(tg.title or "Trajet", 60))
  if ok then sp.ok, sp.last = sp.ok + 1, { mapID = tg.mapID, x = tg.x, y = tg.y } else sp.fail = sp.fail + 1 end
  if ok and Cm then Cm.guide = { key = tg.key, how = "spf" } end
  return ok and true or false
end

-- ===================================================================== à chaque nouvelle étape (relais du moteur)
local spfPend = false
function S.OnStep(st)
  lineOut = nil
  if not (st and st.cur) then return end
  if not spfPend then
    spfPend = true
    T:After(1, function() spfPend = false pcall(S.SendToSPF) end)
  end
  -- bouton de l'objet de l'étape (module Quêtes) et texte de la macro « TAI Cible étape » : hors combat seulement
  local Qm = T.modules and T.modules.Quests
  if Qm and Qm._active and Qm.UpdateButton then pcall(Qm.UpdateButton) end
  local Mc = T.modules and T.modules.Macros
  if Mc and Mc._active and Mc.UpdateClickButtons and T.RunOutOfCombat then
    T:RunOutOfCombat("Steps:macro", function() pcall(Mc.UpdateClickButtons, Mc) end)
  end
end

-- ===================================================================== sonde : la suite
function S.ProbeMore()
  local out = {}
  local sp = S.spf
  out[#out + 1] = fmt("Trajet > Shortest Path : %d envois (%d ok, %d refusés, %d laissés au joueur)", sp.calls, sp.ok, sp.fail, sp.skipped)
  local st = S.State()
  if st and st.cur then
    local txt = S.Text(st.lead or st.cur, st.ctx)
    out[#out + 1] = fmt("Trajet étape : %s ; ici %d ; à côté %d ; guide externe suivi : %s", tostring(txt), #(st.hub or {}), #(st.side or {}),
      S.FollowRXP() and "oui (RXP, son guide est actif)" or "non")
  end
  return out
end
