-- TreeAI — module Highlight (agent HIGHLIGHT) : surbrillance des objets et monstres de quête.
-- Ce que font déjà les addons connus, réunis et poussés plus loin :
--  * Bagnon / Baganator / AdiBags : bordure jaune + « ! » sur les objets de quête (GetContainerItemQuestInfo).
--    Ici : 6 états distincts (objectif x/y + barre de progression, objectif rempli « à rendre » ✓, objet qui
--    LANCE une quête « ! » or animé, objet utile pour une quête À VENIR (Questie : quêtes dispo + suites de
--    chaînes), objet de quête « inutile maintenant » assombri, objet à utiliser de la quête), « +1 » quand le
--    compteur monte.
--  * Questie / QuestPlates / Plater : icône sur la barre de nom des monstres d'objectif (scan d'infobulle).
--    Ici : monstres à tuer ET monstres qui lâchent l'objet (Questie npcDrops + taux de chute MESURÉS par
--    Predict), reste à faire, badge sur le cadre de cible, pulsation sur notre boussole quand un objectif est
--    proche, ligne d'infobulle « Quête : X — encore 4 » (hors combat seulement : Forever masque les données).
--  * fenêtre de butin + jets de dés : objets de quête en surbrillance, « pour la quête X (3/10) ».
-- Taint : uniquement NOS cadres (enfants d'UIParent), ANCRÉS (SetPoint) sur les boutons Blizzard / tiers, jamais
-- SetParent, jamais d'écriture de champ sur un cadre Blizzard, aucun clic intercepté (EnableMouse false),
-- hooksecurefunc / HookScript / API publiques des addons de sacs en lecture seule. Événementiel, budget ≤ 1 ms.
-- Lua 5.1, aucune globale, toutes les API testées.
local tonumber = function(v) return _G.tonumber(v) end   -- (4.0.8) tonumber(f()) : un 2e retour de f n'est jamais une base
local T = _G.TreeAI
-- (5.1 GLYPH) texte à l'écran : signes absents des polices du jeu (« ≈ », « → »…) remplacés (Core.SafeText ; une
-- valeur secrète passe telle quelle)
local function safe(s)
  s = tostring(s or "")
  local f, ok, hit = T.SafeText, pcall(string.find, s, "[\226\227]")   -- (le cas courant : rien à faire, sans appel au cœur)
  if not (f and ok and hit) then return s end
  ok, hit = pcall(f, s)
  return ok and hit or s
end
if not T or not T.RegisterModule then return end
local API = T.API or {}
local G = _G

local COLOR_HELP = "1 or · 2 vert · 3 bleu · 4 violet · 5 rouge · 6 orange · 7 cyan · 8 blanc"
local M = T:RegisterModule("Highlight", {
  title = "Surbrillance quêtes",
  defaults = {
    enabled = true, intensity = 8, anim = true, ants = true, popup = true, iconSize = 14,
    bags = true, bagNeed = true, bagDone = true, bagStarter = true, bagUpcoming = true, bagUseless = true,
    thirdParty = true,
    colNeed = 7, colDone = 2, colStarter = 1, colUpcoming = 4, colMob = 7, uselessDim = 6,
    loot = true, roll = true,
    plates = true, plateDrops = true, plateTooltipScan = true, target = true, plateTapped = true, aggroTip = false,
    compass = true,
    tooltip = true, tooltipWithQuestie = false,
  },
  options = {
    { key = "intensity", type = "range", label = "Intensité de la lueur", min = 1, max = 10, step = 1, section = "Général" },
    { key = "anim", type = "toggle", label = "Lueur animée (pulsation)" },
    { key = "ants", type = "toggle", label = "Contour qui tourne + halo pulsé (objets de quête, butin, infobulle)" },
    { key = "popup", type = "toggle", label = "« +1 » quand un objectif avance" },
    { key = "iconSize", type = "range", label = "Taille des icônes", min = 8, max = 24, step = 1 },
    { key = "bags", type = "toggle", label = "Sacs : surbrillance des objets", section = "Sacs" },
    { key = "bagNeed", type = "toggle", label = "Objets d'objectif (x/y + barre)" },
    { key = "bagDone", type = "toggle", label = "Objectif rempli : « à rendre »" },
    { key = "bagStarter", type = "toggle", label = "Objets qui lancent une quête « ! »" },
    { key = "bagUpcoming", type = "toggle", label = "Objets utiles pour une quête à venir (Questie)" },
    { key = "bagUseless", type = "toggle", label = "Assombrir les objets de quête devenus inutiles" },
    { key = "uselessDim", type = "range", label = "Assombrissement des inutiles", min = 1, max = 10, step = 1 },
    { key = "thirdParty", type = "toggle", label = "Aussi dans Baganator / Bagnon / AdiBags / ElvUI" },
    { key = "colNeed", type = "range", label = "Couleur objectif (" .. COLOR_HELP .. ")", min = 1, max = 8, step = 1, section = "Couleurs" },
    { key = "colDone", type = "range", label = "Couleur « à rendre »", min = 1, max = 8, step = 1 },
    { key = "colStarter", type = "range", label = "Couleur « lance une quête »", min = 1, max = 8, step = 1 },
    { key = "colUpcoming", type = "range", label = "Couleur « quête à venir »", min = 1, max = 8, step = 1 },
    { key = "colMob", type = "range", label = "Couleur des monstres d'objectif", min = 1, max = 8, step = 1 },
    { key = "loot", type = "toggle", label = "Fenêtre de butin : objets de quête", section = "Butin" },
    { key = "roll", type = "toggle", label = "Jets de dés (groupe) : objets de quête" },
    { key = "plates", type = "toggle", label = "Barres de nom : monstres à tuer", section = "Monstres" },
    { key = "plateDrops", type = "toggle", label = "Barres de nom : monstres qui lâchent l'objet (+ taux mesuré)" },
    { key = "plateTooltipScan", type = "toggle", label = "Lire l'infobulle du monstre (hors combat)" },
    { key = "plateTapped", type = "toggle", label = "Barres de nom : icône assombrie sur un monstre déjà tapé par un autre" },
    { key = "aggroTip", type = "toggle", label = "Infobulle : rayon d'aggro estimé d'un monstre hostile (règle Classic, à vérifier sur Forever)" },
    { key = "target", type = "toggle", label = "Badge sur le cadre de cible" },
    { key = "compass", type = "toggle", label = "Boussole : pulsation quand un objectif est proche", section = "Monde" },
    { key = "tooltip", type = "toggle", label = "Infobulles : « Quête : X — encore 4 » (hors combat)", section = "Infobulles" },
    { key = "tooltipWithQuestie", type = "toggle", label = "Même si Questie est installé" },
  },
})
T.Highlight = M

-- ------------------------------------------------------------------ utilitaires
local function pass(ok, ...) if ok then return ... end return nil end
local function try(fn, ...) if type(fn) ~= "function" then return nil end return pass(pcall(fn, ...)) end
local function meth(o, k, ...) if type(o) == "table" and type(o[k]) == "function" then return try(o[k], o, ...) end end
local function secret(v) local f = rawget(G, "issecretvalue") return type(f) == "function" and try(f, v) and true or false end
local function sv(v) if v == nil or secret(v) then return nil end return v end
local function low(s) return tostring(s or ""):lower() end
local cut = T.Cut   -- (4.0) Core : n caractères UTF-8 (« … » compris), jamais une lettre accentuée coupée
local function opt(k) return M.db and M.db[k] end
-- (LITE) profil essentiel : sacs + butin seulement (pas de barres de nom, badge de cible, boussole, infobulles)
local LITE_OFF = { plates = true, plateDrops = true, plateTooltipScan = true, target = true, compass = true,
  tooltip = true }
local function on(k)
  if LITE_OFF[k] and T.Lite and T:Lite() then return false end
  return M.db and M.db.enabled ~= false and M.db[k] ~= false
end
local function inCombat() return (T.InCombat and T:InCombat()) or try(G.InCombatLockdown) or false end
local function clock() return try(G.debugprofilestop) or ((try(G.GetTime) or 0) * 1000) end
local function mod(name) return T.GetModule and T:GetModule(name) or (T.modules and T.modules[name]) end
local function after(sec, fn) if T.After then T:After(sec, fn) else fn() end end

local COLORS = { { 1, 0.82, 0 }, { 0.25, 1, 0.3 }, { 0.3, 0.6, 1 }, { 0.75, 0.4, 1 }, { 1, 0.25, 0.2 },
  { 1, 0.55, 0.1 }, { 0.2, 1, 1 }, { 1, 1, 1 } }
M.COLORS = COLORS
local function color(key)
  local c = COLORS[math.floor(tonumber(opt(key)) or 1)] or COLORS[1]
  return c[1], c[2], c[3]
end
local function intensity() return math.max(0.1, math.min(1, (tonumber(opt("intensity")) or 8) / 10)) end

local TEX = {
  white = "Interface\\Buttons\\WHITE8X8",
  glow = "Interface\\Buttons\\UI-ActionButton-Border",
  bang = "Interface\\GossipFrame\\AvailableQuestIcon",
  ready = "Interface\\RaidFrame\\ReadyCheck-Ready",
  quest = "Interface\\GossipFrame\\ActiveQuestIcon",
  drop = "Interface\\Icons\\INV_Misc_Bag_08",
  kill = "Interface\\TargetingFrame\\UI-TargetingFrame-Skull",
}

local function itemIDOf(link)
  if type(link) == "number" then return link end
  return tonumber(tostring(link or ""):match("item:(%d+)"))
end
local function linkName(link) return tostring(link or ""):match("%[(.-)%]") end
local function classIDOf(itemID)
  local fn = (G.C_Item and G.C_Item.GetItemInfoInstant) or G.GetItemInfoInstant
  if not (fn and itemID) then return nil end
  local _, _, _, _, _, classID = try(fn, itemID)
  return classID
end
local function npcIDOf(guid)
  guid = sv(guid)
  if type(guid) ~= "string" then return nil end
  local kind, id = guid:match("^(%a+)%-%d+%-%d+%-%d+%-%d+%-(%d+)")
  if kind == "Creature" or kind == "Vehicle" then return tonumber(id) end
  return nil
end
local function questTitle(qid)
  local QL = G.C_QuestLog
  local t = QL and QL.GetTitleForQuestID and try(QL.GetTitleForQuestID, qid)
  if not t and QL and QL.GetQuestInfo then t = try(QL.GetQuestInfo, qid) end
  if not t then
    local db = T.Compass and T.Compass.Questie and T.Compass.Questie()
    t = db and try(db.QueryQuestSingle, qid, "name")
  end
  return type(t) == "string" and t or nil
end
local function questDone(qid)
  local QL = G.C_QuestLog
  if QL and QL.IsQuestFlaggedCompleted then return try(QL.IsQuestFlaggedCompleted, qid) and true or false end
  return try(G.IsQuestFlaggedCompleted, qid) and true or false
end
local function bagQuestInfo(bag, slot)
  if bag == nil or slot == nil then return nil end
  local C = G.C_Container
  if C and C.GetContainerItemQuestInfo then
    local t = try(C.GetContainerItemQuestInfo, bag, slot)
    if type(t) == "table" then return t.isQuestItem, t.questID, t.isActive end
    return nil
  end
  return try(G.GetContainerItemQuestInfo, bag, slot)
end

-- ------------------------------------------------------------------ données (reconstruites à QUEST_LOG_UPDATE)
-- entrée : { quest=titre, qid=, obj=nom, have=, need=, done=objectif rempli, ready=quête finie, use=objet à utiliser,
--            provided=objet fourni par la quête, item=itemID (pour les monstres qui le lâchent) }
local D = { byName = {}, byID = {}, upcoming = {}, mobName = {}, mobNpc = {}, ver = 0 }
M.Data = function() return D end
local kindCache = {}   -- itemID -> {kind, entry} pour la version D.ver
local lastHave = {}    -- clé objectif -> dernier « have » vu (pour « +1 »)
local bumped = {}      -- clé objectif -> GetTime() du dernier +1

local function mobKey(objName)
  local s = low(objName)
  s = s:gsub("%s+tu[ée]+s?$", ""):gsub("%s+slain$", ""):gsub("%s+tu[ée]+e?s?$", "")
  return s
end

-- relevé FRAIS du journal (DATA) : Quests.lastList peut avoir une demi-seconde de retard, ou rester figé si
-- le module Quêtes est coupé → un objectif fini / une quête rendue gardait son badge.
local function questList()
  local Q = mod("Quests")
  if not Q then return {} end
  local fresh = type(Q.Scan) == "function" and try(Q.Scan)
  if type(fresh) == "table" then return fresh end
  return type(Q.lastList) == "table" and Q.lastList or {}
end
local T2TYPE = { m = "monster", i = "item", o = "object", e = "event", r = "reputation" }
local function gameObjs(q)
  local out = {}
  for i, o in ipairs(q.obj or {}) do out[i] = { name = o.name, type = T2TYPE[o.t or ""] } end
  return out
end

local function better(old, new)  -- garde l'objectif non rempli en priorité
  if not old then return new end
  if old.done and not new.done then return new end
  return old
end

function M.Rebuild()
  local t0 = clock()
  local byName, byID, upcoming, mobName, mobNpc = {}, {}, {}, {}, {}
  local list = questList()
  for _, q in ipairs(list) do
    for oi, o in ipairs(q.obj or {}) do
      local e = { quest = q.title, qid = q.id, idx = oi, obj = o.name, have = o.have or 0, need = o.need or 1,
        done = o.finished and true or false, ready = q.complete and true or false, key = q.id .. ":" .. low(o.name) }
      local k = low(o.name)
      if k ~= "" then
        byName[k] = better(byName[k], e)
        if not e.done and (o.t == nil or o.t == "m") then mobName[mobKey(o.name)] = better(mobName[mobKey(o.name)], e) end
        local prev = lastHave[e.key]
        if prev and e.have > prev then bumped[e.key] = try(G.GetTime) or 0 end
        lastHave[e.key] = e.have
      end
    end
    if type(q.item) == "table" and q.item.id then
      byID[q.item.id] = { quest = q.title, qid = q.id, use = true, ready = q.complete, obj = linkName(q.item.link) }
    end
  end
  -- Questie (lecture seule) : IDs d'objets d'objectif, monstres qui les lâchent, objets fournis, quêtes à venir
  local C = T.Compass
  local db = C and C.Questie and C.Questie()
  local budget = 400
  local function qq(id, key) budget = budget - 1 if budget < 0 then return nil end return try(db.QueryQuestSingle, id, key) end
  if db then
    -- DATA : chaque entrée Questie est associée à SON objectif du jeu (Detect.MapObjectives : nom exact, puis
    -- rang) — plus de « premier objectif objet » au hasard, plus de créature d'une autre quête au même nom.
    local Dt = T.Detect
    for i, q in ipairs(list) do
      if i > 30 or budget < 0 then break end
      local map = (type(q.id) == "number" and type(Dt) == "table" and type(Dt.MapObjectives) == "function")
        and Dt.MapObjectives(q.id, gameObjs(q)) or {}
      for j, o in ipairs(q.obj or {}) do
        local z = map[j]
        local e = z and byName[low(o.name)]
        if e and e.qid ~= q.id then e = nil end
        if z and not e then
          e = { quest = q.title, qid = q.id, obj = o.name, have = o.have or 0, need = o.need or 1,
            done = o.finished and true or false, ready = q.complete and true or false, key = q.id .. ":" .. low(o.name) }
        end
        if z and z.kind == "item" and z.item then
          byID[z.item] = better(byID[z.item], e)
          if not e.done and not e.ready and db.QueryItemSingle then
            budget = budget - 1
            local de = { quest = e.quest, qid = e.qid, obj = e.obj, have = e.have, need = e.need, item = z.item, key = e.key }
            for n, npc in ipairs(try(db.QueryItemSingle, z.item, "npcDrops") or {}) do
              if n > 40 then break end
              if type(npc) == "number" and not mobNpc[npc] then mobNpc[npc] = de end
            end
          end
        elseif z and (z.kind == "monster" or z.kind == "credit") and not e.done and not e.ready then
          for _, id in ipairs(z.ids or {}) do mobNpc[id] = mobNpc[id] or e end
        end
      end
      for _, it in ipairs(type(q.id) == "number" and qq(q.id, "requiredSourceItems") or {}) do
        if type(it) == "number" and not byID[it] then
          byID[it] = { quest = q.title, qid = q.id, provided = true, ready = q.complete }
        end
      end
    end
    -- à venir : quêtes Questie disponibles ici + suites de chaînes des quêtes du journal
    local Q = mod("Quests")
    local ids = {}
    for _, e in ipairs((Q and Q.lastQuestie and Q.lastQuestie.here) or {}) do ids[#ids + 1] = e.id end
    for i, q in ipairs(list) do
      if i > 30 then break end
      local nx = type(q.id) == "number" and tonumber((qq(q.id, "nextQuestInChain")))
      if nx and nx > 0 then ids[#ids + 1] = nx end
    end
    for i, id in ipairs(ids) do
      if i > 40 or budget < 0 then break end
      if type(id) == "number" then
        local name = qq(id, "name")
        local items = {}
        for _, it in ipairs(qq(id, "requiredSourceItems") or {}) do items[#items + 1] = it end
        local objs = qq(id, "objectives")
        for _, it in ipairs(type(objs) == "table" and type(objs[3]) == "table" and objs[3] or {}) do
          items[#items + 1] = type(it) == "table" and it[1] or it
        end
        for _, itemID in ipairs(items) do
          if type(itemID) == "number" and not byID[itemID] and not upcoming[itemID] then
            upcoming[itemID] = { quest = name or ("#" .. id), qid = id }
          end
        end
      end
    end
  end
  -- (4.1 BUGHUNT) sans Questie (ou objet qu'il ne connaît pas) : les monstres qui ont VRAIMENT lâché l'objet d'un
  -- objectif non fini, appris au butin par Stats (corps fouillés par toi : TreeAIDB.stats.drops / names)
  local St = T.Stats
  local A = St and type(St.Account) == "function" and try(St.Account)
  if type(A) == "table" and type(A.drops) == "table" and type(A.names) == "table" then
    local want = {}
    for k, e in pairs(byName) do
      local item = not e.done and not e.ready and tonumber(A.names[k])
      if item then want[item] = e end
    end
    if next(want) then
      local n = 0
      for npc, d in pairs(A.drops) do
        n = n + 1
        if n > 3000 then break end
        if type(npc) == "number" and not mobNpc[npc] and type(d) == "table" and type(d.i) == "table" then
          for item, r in pairs(d.i) do
            local e = want[item]
            if e and type(r) == "table" and (tonumber(r[2]) or 0) > 0 then
              mobNpc[npc] = { quest = e.quest, qid = e.qid, obj = e.obj, have = e.have, need = e.need, item = item,
                key = e.key, learned = true }
              break
            end
          end
        end
      end
    end
  end
  D.byName, D.byID, D.upcoming, D.mobName, D.mobNpc = byName, byID, upcoming, mobName, mobNpc
  D.ver = D.ver + 1
  kindCache = {}
  M.rebuildCost = clock() - t0
  return D
end

-- kind : "need" | "done" | "use" | "starter" | "upcoming" | "useless" | nil
function M.Classify(itemID, name, bag, slot)
  itemID = itemIDOf(itemID)
  if not itemID and not name then return nil end
  local ck = itemID and kindCache[itemID]
  if ck and ck.k ~= "maybe" then return ck.k, ck.e end
  name = name or (itemID and API.ItemName and API.ItemName(itemID))
  local e = (itemID and D.byID[itemID]) or (name and D.byName[low(name)])
  local kind
  if e then
    if e.use then kind = "use"
    elseif e.ready or e.done then kind = "done"
    else kind = "need" end
  else
    local isQuest, qid, active = bagQuestInfo(bag, slot)
    if not isQuest and not qid and itemID then
      local Cn = G.C_Item
      if Cn and Cn.GetItemQuestInfo then isQuest, qid = try(Cn.GetItemQuestInfo, itemID) end
    end
    qid = tonumber(qid)
    if qid and qid > 0 and not active and not questDone(qid) then
      e = { quest = questTitle(qid) or "une nouvelle quête", qid = qid }
      kind = "starter"
    elseif itemID and D.upcoming[itemID] then
      e, kind = D.upcoming[itemID], "upcoming"
    elseif isQuest or (itemID and classIDOf(itemID) == 12) then
      e, kind = { quest = qid and questTitle(qid) or nil, qid = qid }, "useless"
    end
  end
  if itemID then kindCache[itemID] = { k = kind, e = e } end
  return kind, e
end

local KIND_OPT = { need = "bagNeed", use = "bagNeed", done = "bagDone", starter = "bagStarter",
  upcoming = "bagUpcoming", useless = "bagUseless", extra = "bagUseless" }
local KIND_COL = { need = "colNeed", use = "colNeed", done = "colDone", starter = "colStarter",
  upcoming = "colUpcoming", useless = "colUpcoming", extra = "colUpcoming" }

-- texte court « Quête : X — encore 4 » (infobulles, butin, cible)
function M.Describe(kind, e)
  if not kind or not e then return nil end
  local q = cut(e.quest or "?", 34)
  if kind == "need" then
    if e.provided then return ("Quête : %s — objet requis"):format(q) end
    local left = math.max(0, (e.need or 1) - (e.have or 0))
    return ("Quête : %s — encore %d (%d/%d)"):format(q, left, e.have or 0, e.need or 1)
  elseif kind == "done" then return ("Quête : %s — prêt, à rendre"):format(q)
  elseif kind == "use" then return ("Quête : %s — objet à utiliser"):format(q)
  elseif kind == "starter" then return ("Lance la quête : %s"):format(q)
  elseif kind == "upcoming" then return ("Utile pour une quête à venir : %s"):format(q)
  elseif kind == "useless" then return "Objet de quête inutile maintenant (quête rendue ou absente)" end
end

-- ------------------------------------------------------------------ calques (nos cadres, ancrés)
local overlays = setmetatable({}, { __mode = "k" })  -- bouton cible -> calque
local active = {}                                     -- calque -> bouton cible (visibles)
local driver
local function fontOf(fs, size)
  if fs and fs.SetFontObject and G.GameFontNormalSmall then pcall(fs.SetFontObject, fs, G.GameFontNormalSmall) end
  if fs and fs.SetFont then pcall(fs.SetFont, fs, "Fonts\\FRIZQT__.TTF", size or 11, "OUTLINE") end
end

-- TAINT : en combat, un calque ancré sur un cadre protégé (bouton sécurisé, barre de nom protégée…) est protégé
-- lui aussi : Show / Hide / SetPoint y sont bloqués par le jeu. On ne touche alors qu'à l'alpha (permis) et on
-- remet tout en ordre à la sortie du combat (PLAYER_REGEN_ENABLED → "rebuild").
local softHidden = setmetatable({}, { __mode = "k" })
local function locked(...) return (T.FrameLocked and T:FrameLocked(...)) or false end
local function softHide(f)
  if not f then return end
  if locked(f) then
    if f.SetAlpha then f:SetAlpha(0) end
    softHidden[f] = true
  else
    f:Hide()
    if softHidden[f] then softHidden[f] = nil if f.SetAlpha then f:SetAlpha(1) end end
  end
end
M.SoftHidden = function() return softHidden end
local function flushSoftHidden()
  for f in pairs(softHidden) do
    if not locked(f) then
      f:Hide()
      if f.SetAlpha then f:SetAlpha(1) end
      softHidden[f] = nil
    end
  end
end
M.FlushSoftHidden = flushSoftHidden

local function ensureDriver()
  if driver or not G.CreateFrame then return driver end
  driver = G.CreateFrame("Frame", nil, G.UIParent)
  local acc = 0
  driver:SetScript("OnUpdate", function(_, el)
    acc = acc + (el or 0)
    if acc < 0.2 then return end
    acc = 0
    local any = false
    for ov, owner in pairs(active) do
      local vis = meth(owner, "IsVisible")
      if not vis then softHide(ov) active[ov] = nil else any = true end
    end
    if not any then driver:Hide() end
  end)
  return driver
end

local function newOverlay(owner)
  local ov = G.CreateFrame("Frame", nil, G.UIParent)
  if ov.EnableMouse then ov:EnableMouse(false) end
  ov.edges = {}
  for i = 1, 4 do
    local t = ov:CreateTexture(nil, "OVERLAY")
    t:SetTexture(TEX.white)
    ov.edges[i] = t
  end
  ov.edges[1]:SetPoint("TOPLEFT", ov, "TOPLEFT") ov.edges[1]:SetPoint("TOPRIGHT", ov, "TOPRIGHT") ov.edges[1]:SetHeight(2)
  ov.edges[2]:SetPoint("BOTTOMLEFT", ov, "BOTTOMLEFT") ov.edges[2]:SetPoint("BOTTOMRIGHT", ov, "BOTTOMRIGHT") ov.edges[2]:SetHeight(2)
  ov.edges[3]:SetPoint("TOPLEFT", ov, "TOPLEFT") ov.edges[3]:SetPoint("BOTTOMLEFT", ov, "BOTTOMLEFT") ov.edges[3]:SetWidth(2)
  ov.edges[4]:SetPoint("TOPRIGHT", ov, "TOPRIGHT") ov.edges[4]:SetPoint("BOTTOMRIGHT", ov, "BOTTOMRIGHT") ov.edges[4]:SetWidth(2)
  ov.glow = ov:CreateTexture(nil, "OVERLAY")
  ov.glow:SetTexture(TEX.glow)
  if ov.glow.SetBlendMode then ov.glow:SetBlendMode("ADD") end
  ov.glow:SetPoint("TOPLEFT", ov, "TOPLEFT", -14, 14)
  ov.glow:SetPoint("BOTTOMRIGHT", ov, "BOTTOMRIGHT", 14, -14)
  ov.shade = ov:CreateTexture(nil, "ARTWORK")
  ov.shade:SetTexture(TEX.white)
  ov.shade:SetAllPoints(ov)
  ov.barBg = ov:CreateTexture(nil, "OVERLAY")
  ov.barBg:SetTexture(TEX.white)
  ov.barBg:SetPoint("BOTTOMLEFT", ov, "BOTTOMLEFT", 2, 2)
  ov.barBg:SetPoint("BOTTOMRIGHT", ov, "BOTTOMRIGHT", -2, 2)
  ov.barBg:SetHeight(3)
  ov.bar = ov:CreateTexture(nil, "OVERLAY")
  ov.bar:SetTexture(TEX.white)
  ov.bar:SetPoint("BOTTOMLEFT", ov.barBg, "BOTTOMLEFT")
  ov.bar:SetHeight(3)
  ov.badge = ov:CreateTexture(nil, "OVERLAY")
  ov.badge:SetPoint("TOPLEFT", ov, "TOPLEFT", -3, 3)
  ov.text = ov:CreateFontString(nil, "OVERLAY")
  fontOf(ov.text, 10)
  ov.text:SetPoint("TOPRIGHT", ov, "TOPRIGHT", 1, 1)
  ov.label = ov:CreateFontString(nil, "OVERLAY")
  fontOf(ov.label, 11)
  ov.label:SetPoint("BOTTOM", ov, "TOP", 0, 2)
  ov.pop = ov:CreateFontString(nil, "OVERLAY")
  fontOf(ov.pop, 14)
  ov.pop:SetPoint("CENTER", ov, "CENTER")
  ov.pop:SetText("+1")
  ov.pop:Hide()
  local ag = ov.glow.CreateAnimationGroup and ov.glow:CreateAnimationGroup()
  if ag then
    local a = ag.CreateAnimation and ag:CreateAnimation("Alpha")
    if a then
      if a.SetFromAlpha then a:SetFromAlpha(0.25) end
      if a.SetToAlpha then a:SetToAlpha(1) end
      if a.SetDuration then a:SetDuration(0.7) end
      if a.SetSmoothing then a:SetSmoothing("IN_OUT") end
    end
    if ag.SetLooping then ag:SetLooping("BOUNCE") end
    ov.ag = ag
  end
  local pg = ov.pop.CreateAnimationGroup and ov.pop:CreateAnimationGroup()
  if pg then
    local tr = pg.CreateAnimation and pg:CreateAnimation("Translation")
    if tr and tr.SetOffset then tr:SetOffset(0, 18) end
    if tr and tr.SetDuration then tr:SetDuration(0.9) end
    local fa = pg.CreateAnimation and pg:CreateAnimation("Alpha")
    if fa and fa.SetFromAlpha then fa:SetFromAlpha(1) fa:SetToAlpha(0) end
    if fa and fa.SetDuration then fa:SetDuration(0.9) end
    if pg.SetScript then pg:SetScript("OnFinished", function() ov.pop:Hide() end) end
    ov.pg = pg
  end
  ov:Hide()
  return ov
end

local function anchor(ov, owner)
  if locked(ov, owner) then return false end  -- combat + cadre protégé : rien (refait après le combat)
  if ov.owner ~= owner then
    ov:ClearAllPoints()
    ov:SetPoint("TOPLEFT", owner, "TOPLEFT")
    ov:SetPoint("BOTTOMRIGHT", owner, "BOTTOMRIGHT")
    ov.owner = owner
  end
  local strata = meth(owner, "GetFrameStrata")
  if strata and ov.SetFrameStrata then ov:SetFrameStrata(strata) end
  local lvl = tonumber(meth(owner, "GetFrameLevel")) or 1
  if ov.SetFrameLevel then ov:SetFrameLevel(lvl + 4) end
  return true
end

local function hideOverlay(owner)
  local ov = owner and overlays[owner]
  if ov then
    if ov.ag and ov.ag.Stop then ov.ag:Stop() end
    if T.Glow then T.Glow.Stop(ov) end
    softHide(ov)
    active[ov] = nil
  end
end
M.HideOverlay = hideOverlay

local function setEdges(ov, r, g, b, a)
  for i = 1, 4 do ov.edges[i]:SetVertexColor(r, g, b, a) ov.edges[i]:SetShown(a > 0) end
end

-- applique un état sur un bouton (sac, butin, jet de dés). label = texte au-dessus (facultatif).
function M.Apply(owner, kind, e, label)
  if not (owner and G.CreateFrame) then return nil end
  if not kind or (KIND_OPT[kind] and not on(KIND_OPT[kind]) and not label) then hideOverlay(owner) return nil end
  local ov = overlays[owner]
  if not ov then ov = newOverlay(owner) overlays[owner] = ov end
  if not anchor(ov, owner) then return nil end
  local I = intensity()
  local r, g, b = color(KIND_COL[kind] or "colNeed")
  local size = tonumber(opt("iconSize")) or 14
  ov.kind, ov.entry = kind, e
  ov.shade:Hide() ov.bar:Hide() ov.barBg:Hide() ov.badge:Hide() ov.glow:Hide()
  ov.text:SetText("") ov.label:SetText(label or "")
  local glow, animate = false, false
  if kind == "need" or kind == "use" then
    setEdges(ov, r, g, b, 0.9 * I)
    glow, animate = true, true
    if kind == "need" and not e.provided and (e.need or 1) > 1 then
      ov.text:SetText(("%d/%d"):format(e.have or 0, e.need or 1))
      ov.barBg:SetVertexColor(0, 0, 0, 0.7) ov.barBg:Show()
      local w = (tonumber(meth(owner, "GetWidth")) or 36) - 4
      ov.bar:SetWidth(math.max(1, w * math.min(1, (e.have or 0) / (e.need or 1))))
      ov.bar:SetVertexColor(r, g, b, 1) ov.bar:Show()
    elseif kind == "use" then
      ov.text:SetText("U")
    end
    ov.text:SetTextColor(r, g, b)
    ov.badge:SetTexture(TEX.quest)
    ov.badge:SetSize(size, size) ov.badge:Show()
  elseif kind == "done" then
    setEdges(ov, r, g, b, 0.8 * I)
    ov.badge:SetTexture(TEX.ready) ov.badge:SetSize(size, size) ov.badge:Show()
  elseif kind == "starter" then
    setEdges(ov, r, g, b, I)
    glow, animate = true, true
    ov.badge:SetTexture(TEX.bang) ov.badge:SetSize(size + 4, size + 4) ov.badge:Show()
  elseif kind == "upcoming" then
    setEdges(ov, r, g, b, 0.7 * I)
    ov.text:SetText("»") ov.text:SetTextColor(r, g, b)
  elseif kind == "useless" then
    setEdges(ov, 0.4, 0.4, 0.4, 0.5)
    local dim = math.max(0.1, math.min(0.9, (tonumber(opt("uselessDim")) or 6) / 10 * 0.85))
    ov.shade:SetVertexColor(0, 0, 0, dim) ov.shade:Show()
    ov.text:SetText("×") ov.text:SetTextColor(0.7, 0.7, 0.7)
  elseif kind == "extra" then   -- (4.1 CITYRUN) compo de métier en trop (ni plan, ni quête, ni recette d'ici 50 points)
    setEdges(ov, 0.6, 0.6, 0.6, 0.6)
    ov.text:SetText("trop") ov.text:SetTextColor(0.85, 0.85, 0.85)
  end
  -- (NAV) « hyper surbrillance » : contour qui tourne + halo pulsé, joués par le client (Glow.lua)
  local GL = T.Glow
  local hyper = GL and glow and animate and opt("anim") ~= false and opt("ants") ~= false
  if hyper then
    ov.glow:Hide()
    if ov.ag and ov.ag.Stop then ov.ag:Stop() end
    GL.Ants(ov, r, g, b, math.min(1, I + 0.2), meth(owner, "GetWidth"), meth(owner, "GetHeight"))
    GL.Pulse(ov, r, g, b, I)
  elseif glow then
    if GL then GL.Stop(ov) end
    ov.glow:SetVertexColor(r, g, b, I) ov.glow:Show()
    if ov.ag then
      if animate and opt("anim") ~= false then
        if not (ov.ag.IsPlaying and ov.ag:IsPlaying()) and ov.ag.Play then ov.ag:Play() end
      elseif ov.ag.Stop then ov.ag:Stop() end
    end
  else
    if GL then GL.Stop(ov) end
    if ov.ag and ov.ag.Stop then ov.ag:Stop() end
  end
  -- « +1 » quand le compteur vient de monter (≤ 3 s)
  if e and e.key and bumped[e.key] and opt("popup") ~= false then
    local t = try(G.GetTime) or 0
    if t - bumped[e.key] < 3 then
      ov.pop:SetTextColor(r, g, b) ov.pop:Show()
      if ov.pg and ov.pg.Play then ov.pg:Play() end
    end
    bumped[e.key] = nil
  end
  softHidden[ov] = nil
  if ov.SetAlpha then ov:SetAlpha(1) end
  ov:Show()
  active[ov] = owner
  local d = ensureDriver()
  if d then d:Show() end
  return ov
end
M.Overlays = function() return overlays end
M.Active = function() return active end

-- ------------------------------------------------------------------ sacs : Blizzard + tiers (lecture seule)
local ext = setmetatable({}, { __mode = "k" })   -- boutons d'addons tiers -> {bag, slot}
local function slotItem(bag, slot)
  local it = API.BagItem and API.BagItem(bag, slot)
  return it
end
local function applySlot(btn, bag, slot, stats)
  local it = slotItem(bag, slot)
  if not it or not it.itemID then hideOverlay(btn) return end
  local kind, e = M.Classify(it.itemID, nil, bag, slot)
  if not kind then   -- (4.1 CITYRUN) pastille « trop » sur une compo de métier en trop
    local CR = T.CityRun
    -- (5.0 INTEG) l'assistant d'inventaire pose déjà SA pièce (vendre / HV / banque) sur la case : pas de 2e avis ici
    local BG = T.Bags
    local bagsOwn = type(BG) == "table" and type(BG.OwnsOverlays) == "function" and BG.OwnsOverlays()
    if not bagsOwn and CR and type(CR.BagBadge) == "function" then
      local okB, v = pcall(CR.BagBadge, it.itemID)
      if okB and type(v) == "table" then kind, e = "extra", v end
    end
  end
  if kind and on(KIND_OPT[kind]) then
    M.Apply(btn, kind, e)
    if stats then stats[kind] = (stats[kind] or 0) + 1 end
  else hideOverlay(btn) end
end

-- boutons de sac Blizzard visibles : { {btn, bag, slot}, ... }
function M.BlizzardBagButtons()
  local out = {}
  local function add(btn, bag)
    if not (btn and meth(btn, "IsShown")) then return end
    local b = tonumber(meth(btn, "GetBagID")) or bag
    local s = tonumber(meth(btn, "GetID"))
    if b and s and s > 0 then out[#out + 1] = { btn, b, s } end
  end
  local frames = {}
  local n = tonumber(G.NUM_CONTAINER_FRAMES) or 13
  for i = 1, n do frames[#frames + 1] = rawget(G, "ContainerFrame" .. i) end
  frames[#frames + 1] = rawget(G, "ContainerFrameCombinedBags")
  for _, f in ipairs(frames) do
    if type(f) == "table" and meth(f, "IsShown") then
      local bag = tonumber(meth(f, "GetID"))
      local ok, iter, st, ctl = false, nil, nil, nil
      if type(f.EnumerateValidItems) == "function" then ok, iter, st, ctl = pcall(f.EnumerateValidItems, f) end
      if ok and type(iter) == "function" then  -- Mainline
        for _, btn in iter, st, ctl do add(btn, bag) end
      else  -- Classic : ContainerFrameNItemM
        local name = meth(f, "GetName")
        if name then
          for j = 1, 36 do
            local btn = rawget(G, name .. "Item" .. j)
            if not btn then break end
            add(btn, bag)
          end
        end
      end
    end
  end
  return out
end

M.stats = {}
function M.RefreshBags()
  if not on("bags") then
    for btn in pairs(overlays) do hideOverlay(btn) end
    return 0
  end
  local t0 = clock()
  local stats = {}
  for _, rec in ipairs(M.BlizzardBagButtons()) do applySlot(rec[1], rec[2], rec[3], stats) end
  if on("thirdParty") then
    M.ScanBagRoots()
    for btn, rec in pairs(ext) do
      if meth(btn, "IsVisible") then applySlot(btn, rec[1], rec[2], stats) end
    end
  end
  M.stats = stats
  M.bagCost = clock() - t0
  return M.bagCost
end

-- (5.2 EDGE-A) relevé des sacs PAR SAC, gardé jusqu'à ce que le jeu dise ce sac changé (BAG_UPDATE, notre propre
-- cadre : aucun coût pour le cœur) : un butin relit un sac, une quête prise / rendue n'en relit aucun (avant : les
-- cinq sacs, case par case, à chaque passage de l'onglet Quêtes)
local bagScan, bagWatch = {}, nil
M._bagScan = bagScan
local function watchBags()
  if bagWatch ~= nil then return bagWatch end
  bagWatch = false
  if not G.CreateFrame then return false end
  local f = G.CreateFrame("Frame")
  f:RegisterEvent("BAG_UPDATE")
  f:RegisterEvent("PLAYER_ENTERING_WORLD")
  f:SetScript("OnEvent", function(_, ev, bag)
    bag = sv(bag)
    if ev == "BAG_UPDATE" and type(bag) == "number" then bagScan[bag] = nil
    else for k in pairs(bagScan) do bagScan[k] = nil end end
  end)
  bagWatch = f
  return f
end
local function bagEntries(bag)
  local l = bagScan[bag]
  if l then return l end
  l = {}
  for slot = 1, tonumber(API.BagSlots(bag)) or 0 do
    local item = API.BagItem(bag, slot)
    if item and item.itemID then l[#l + 1] = { itemID = item.itemID, link = item.link, slot = slot } end
  end
  bagScan[bag] = l
  return l
end
-- résumé « Quêtes » : objets de quête dans les sacs (aussi sans fenêtre de sac ouverte)
function M.ScanBags()
  local res = { need = {}, done = {}, starter = {}, upcoming = {}, useless = {}, use = {} }
  if API.BagSlots and API.BagItem and API.NumBags and watchBags() then
    local ok = pcall(function()
      for bag = 0, API.NumBags() do
        for _, x in ipairs(bagEntries(bag)) do
          local kind, e = M.Classify(x.itemID, nil, bag, x.slot)
          if kind and res[kind] then
            res[kind][#res[kind] + 1] = { itemID = x.itemID, link = x.link, e = e, bag = bag, slot = x.slot }
          end
        end
      end
    end)
    if ok then return res end
    for k in pairs(bagScan) do bagScan[k] = nil end
    res = { need = {}, done = {}, starter = {}, upcoming = {}, useless = {}, use = {} }
  end
  if not API.IterBags then return res end
  local ok, iter, s, v = pcall(API.IterBagsShared or API.IterBags)   -- (4.0.1) relevé partagé dans l'image
  if not ok or type(iter) ~= "function" then return res end
  for bag, slot, item in iter, s, v do
    local kind, e = M.Classify(item and item.itemID, nil, bag, slot)
    if kind and res[kind] then
      res[kind][#res[kind] + 1] = { itemID = item.itemID, link = item.link, e = e, bag = bag, slot = slot }
    end
  end
  return res
end

local tabSent
function M.PushTab()
  if not T.SetTabLines then return end
  local r = M.ScanBags()
  local lines = {}
  local function nm(x) return linkName(x.link) or (API.ItemName and API.ItemName(x.itemID)) or ("objet " .. tostring(x.itemID)) end
  for _, x in ipairs(r.starter) do
    -- (QUESTQA) l'icône « ! » suffit ; objet et quête du même nom → dit une fois (« Commission d'artisan : …
    -- lance « Commission d'artisan : … » » répétait le titre)
    local item, quest = nm(x), tostring(x.e and x.e.quest or "")
    local same = quest == "" or item == quest or quest:sub(1, #item) == item or item:sub(1, #quest) == quest
    lines[#lines + 1] = { text = same and ("Clic droit sur « %s » (sac) : nouvelle quête"):format(cut(item, 40))
        or ("Clic droit sur « %s » (sac) : nouvelle quête « %s »"):format(cut(item, 26), cut(quest, 28)), prio = 2,
      icon = TEX.bang, pin = true }
  end
  if #r.useless > 0 then
    local names = {}
    for i, x in ipairs(r.useless) do if i <= 3 then names[#names + 1] = nm(x) end end
    lines[#lines + 1] = { text = ("Inutile maintenant : %s%s"):format(table.concat(names, ", "), #r.useless > 3 and "…" or ""),
      prio = 1, tooltip = "Objets de quête qui ne servent plus à aucune quête de ton journal : vends ou détruis-les." }
  end
  if #r.upcoming > 0 then
    lines[#lines + 1] = { text = ("Garde %s : pour « %s »"):format(nm(r.upcoming[1]), cut(r.upcoming[1].e.quest, 30)), prio = 1 }
  end
  local key = #lines .. ":" .. table.concat((function() local t = {} for i, l in ipairs(lines) do t[i] = l.text end return t end)(), "|")
  if key == tabSent then return lines end
  tabSent = key
  try(T.SetTabLines, T, "quests", lines, "Highlight")
  return lines
end

-- adaptateurs tiers : uniquement leurs API publiques / hooksecurefunc, aucun champ écrit chez eux
local hookedThird = {}
local function hookThirdParty()
  if not on("thirdParty") then return end
  local hsf = G.hooksecurefunc
  -- Baganator : widget de coin officiel (API.RegisterCornerWidget), classement par itemID
  local BG = rawget(G, "Baganator")
  if not hookedThird.baganator and type(BG) == "table" and type(BG.API) == "table" and type(BG.API.RegisterCornerWidget) == "function" then
    hookedThird.baganator = true
    pcall(BG.API.RegisterCornerWidget, "TreeAI : quête", "treeai_quest",
      function(widget, details)
        if not (on("bags") and on("thirdParty")) or type(details) ~= "table" then return false end
        local id = details.itemID or itemIDOf(details.itemLink)
        local kind, e = M.Classify(id, details.itemName)
        if not kind or not on(KIND_OPT[kind]) or kind == "useless" then return false end
        local r, g, b = color(KIND_COL[kind])
        if widget.tex then widget.tex:SetTexture(kind == "starter" and TEX.bang or kind == "done" and TEX.ready or TEX.quest) end
        if widget.txt then
          widget.txt:SetText(kind == "need" and not e.provided and (e.need or 1) > 1 and ((e.have or 0) .. "/" .. (e.need or 1)) or "")
          widget.txt:SetTextColor(r, g, b)
        end
        return true
      end,
      function(itemButton)
        local f = G.CreateFrame("Frame", nil, itemButton)
        f:SetSize(16, 16)
        f.tex = f:CreateTexture(nil, "OVERLAY") f.tex:SetAllPoints(f)
        f.txt = f:CreateFontString(nil, "OVERLAY") fontOf(f.txt, 10) f.txt:SetPoint("LEFT", f, "RIGHT", 0, 0)
        return f
      end, { corner = "top_left", priority = 1 })
  end
  -- AdiBags : message public AdiBags_UpdateButton (button.bag / button.slot)
  local LS = rawget(G, "LibStub")
  if not hookedThird.adibags and type(LS) == "table" and rawget(G, "AdiBags") then
    local AE = try(LS.GetLibrary or LS, LS, "AceEvent-3.0", true)
    if type(AE) == "table" and type(AE.Embed) == "function" then
      hookedThird.adibags = true
      local listener = {}
      pcall(AE.Embed, AE, listener)
      if type(listener.RegisterMessage) == "function" then
        pcall(listener.RegisterMessage, listener, "AdiBags_UpdateButton", function(_, btn)
          if type(btn) == "table" and tonumber(btn.bag) and tonumber(btn.slot) then
            ext[btn] = { btn.bag, btn.slot }
            if on("bags") and on("thirdParty") then applySlot(btn, btn.bag, btn.slot) end
          end
        end)
      end
    end
  end
  -- Bagnon (Wildpants) : hooksecurefunc sur la classe d'objet
  local BN = rawget(G, "Bagnon")
  if not hookedThird.bagnon and type(BN) == "table" and type(hsf) == "function" then
    local cls = type(BN.Item) == "table" and BN.Item or (type(BN.ItemSlot) == "table" and BN.ItemSlot)
    if cls and type(cls.Update) == "function" then
      hookedThird.bagnon = true
      pcall(hsf, cls, "Update", function(btn)
        local bag = tonumber(meth(btn, "GetBag")) or tonumber(type(btn) == "table" and btn.bag)
        local slot = tonumber(meth(btn, "GetID"))
        if bag and slot then
          ext[btn] = { bag, slot }
          if on("bags") and on("thirdParty") then applySlot(btn, bag, slot) end
        end
      end)
    end
  end
  -- ElvUI : B:UpdateSlot(frame, bagID, slotID)
  local EL = rawget(G, "ElvUI")
  local E = type(EL) == "table" and EL[1]
  if not hookedThird.elvui and type(E) == "table" and type(E.GetModule) == "function" and type(hsf) == "function" then
    local B = try(E.GetModule, E, "Bags", true)
    if type(B) == "table" and type(B.UpdateSlot) == "function" then
      hookedThird.elvui = true
      pcall(hsf, B, "UpdateSlot", function(_, frame, bag, slot)
        local bags = type(frame) == "table" and frame.Bags
        local btn = type(bags) == "table" and type(bags[bag]) == "table" and bags[bag][slot]
        if btn and slot then
          ext[btn] = { bag, slot }
          if on("bags") and on("thirdParty") then applySlot(btn, bag, slot) end
        end
      end)
    end
  end
end
M.HookThirdParty = hookThirdParty
M.External = function() return ext end

-- (NAV) addons de sacs sans API d'objet connue (BetterBags, ArkInventory…) + filet pour les autres : on parcourt
-- les enfants de LEUR cadre racine visible (lecture seule, profondeur ≤ 6, ≤ 400 cadres) et on retient les boutons
-- d'objet (GetBagID ou parent:GetID(), GetID() = case). Seulement à l'ouverture des sacs / BAG_UPDATE_DELAYED.
local BAG_ROOTS = { "BetterBagsBagBackpack", "BetterBagsBagBank", "ARKINV_Frame1", "ElvUI_ContainerFrame",
  "BagnonInventoryFrame1", "BagnonInventory1", "AdiBagsContainer1", "Baganator_SingleViewBackpackViewFrame",
  "Baganator_CategoryViewBackpackViewFrameelvui", "Baganator_CategoryViewBackpackViewFrameblizzard" }
M.BAG_ROOTS = BAG_ROOTS
local function walk(f, depth, seen)
  if seen.n > 400 or depth > 6 or type(f) ~= "table" then return end
  seen.n = seen.n + 1
  local slot = tonumber(meth(f, "GetID"))
  if slot and slot > 0 and (type(f.GetBagID) == "function" or meth(f, "GetObjectType") == "ItemButton"
      or meth(f, "GetObjectType") == "Button") then
    local bag = tonumber(meth(f, "GetBagID"))
    if not bag then bag = tonumber(meth(meth(f, "GetParent"), "GetID")) end
    if bag and bag >= -3 and bag <= 12 and not ext[f] and meth(f, "IsVisible") and slotItem(bag, slot) ~= nil then
      ext[f] = { bag, slot }
    end
  end
  if type(f.GetChildren) == "function" then
    local kids = { pcall(f.GetChildren, f) }
    for k = 2, #kids do walk(kids[k], depth + 1, seen) end
  end
end
function M.ScanBagRoots()
  local found = 0
  for _, name in ipairs(BAG_ROOTS) do
    local root = rawget(G, name)
    if type(root) == "table" and meth(root, "IsVisible") then
      local seen = { n = 0 }
      walk(root, 0, seen)
      found = found + seen.n
    end
  end
  return found
end

-- ------------------------------------------------------------------ butin + jets de dés
local lootInfo
local function lootPanel()
  if lootInfo or not G.CreateFrame then return lootInfo end
  lootInfo = G.CreateFrame("Frame", nil, G.UIParent)
  if lootInfo.EnableMouse then lootInfo:EnableMouse(false) end
  lootInfo:SetSize(260, 20)
  lootInfo.text = lootInfo:CreateFontString(nil, "OVERLAY")
  fontOf(lootInfo.text, 12)
  lootInfo.text:SetPoint("TOPLEFT", lootInfo, "TOPLEFT")
  if lootInfo.text.SetJustifyH then lootInfo.text:SetJustifyH("LEFT") end
  if T.Theme then T.Theme:Skin(lootInfo, "hud") end  -- thème commun (notre cadre, ancré seulement)
  lootInfo:Hide()
  return lootInfo
end

local function lootButtonFor(slot)
  -- Classic : LootButton1..N (champ .slot lu, jamais écrit)
  for i = 1, tonumber(G.LOOTFRAME_NUMBUTTONS) or 4 do
    local b = rawget(G, "LootButton" .. i)
    if type(b) == "table" and meth(b, "IsShown") and (b.slot == slot or (b.slot == nil and tonumber(meth(b, "GetID")) == slot)) then return b end
  end
  -- Mainline : LootFrame.ScrollBox (lecture des éléments)
  local LF = rawget(G, "LootFrame")
  local SB = type(LF) == "table" and LF.ScrollBox
  local found
  if type(SB) == "table" and type(SB.ForEachFrame) == "function" then
    pcall(SB.ForEachFrame, SB, function(f)
      local data = meth(f, "GetElementData")
      local idx = (type(data) == "table" and data.slotIndex) or tonumber(meth(f, "GetSlotIndex"))
      if idx == slot then found = f end
    end)
  end
  return found
end

function M.CheckLoot()
  local panel = lootPanel()
  local lines = {}
  if not on("loot") then softHide(panel) return lines end
  local n = try(G.GetNumLootItems) or 0
  for i = 1, n do
    local _, name, _, _, _, _, isQuestItem, questID, isActive = try(G.GetLootSlotInfo, i)
    name = sv(name)
    if name then
      local link = try(G.GetLootSlotLink, i)
      local id = itemIDOf(link)
      local kind, e = M.Classify(id, name)
      questID = tonumber(questID)
      if not kind and questID and questID > 0 and not isActive then
        kind, e = "starter", { quest = questTitle(questID) or "une nouvelle quête", qid = questID }
      elseif not kind and isQuestItem then
        kind, e = "need", { quest = "quête", provided = true }
      end
      if kind and kind ~= "useless" then
        local btn = lootButtonFor(i)
        if btn then M.Apply(btn, kind, e) end
        local nextTxt = ""
        if kind == "need" and not e.provided then
          nextTxt = (" (%d/%d, puis %d/%d)"):format(e.have or 0, e.need or 1, math.min(e.need or 1, (e.have or 0) + 1), e.need or 1)
        end
        lines[#lines + 1] = ("%s : %s%s"):format(name, M.Describe(kind, e) or "", nextTxt)
      end
    end
  end
  if panel then
    local LF = rawget(G, "LootFrame")
    if locked(panel, LF) then
      softHide(panel)
    elseif #lines > 0 and type(LF) == "table" and meth(LF, "IsShown") then
      panel:ClearAllPoints()
      panel:SetPoint("TOPLEFT", LF, "TOPRIGHT", 6, -6)
      panel.text:SetText(safe(table.concat(lines, "\n")))
      local r, g, b = color("colNeed")
      panel.text:SetTextColor(r, g, b)
      panel:Show()
      active[panel] = LF
      local d = ensureDriver() if d then d:Show() end
    else
      softHide(panel)
    end
  end
  M.lootLines = lines
  return lines
end

function M.OnLootClosed()
  if lootInfo then softHide(lootInfo) active[lootInfo] = nil end
end

local function rollFrameFor(rollID)
  for i = 1, tonumber(G.NUM_GROUP_LOOT_FRAMES) or 4 do
    local f = rawget(G, "GroupLootFrame" .. i)
    if type(f) == "table" and f.rollID == rollID then return f end
  end
  local C = rawget(G, "GroupLootContainer")
  if type(C) == "table" and type(C.rollFrames) == "table" then
    for _, f in pairs(C.rollFrames) do if type(f) == "table" and f.rollID == rollID then return f end end
  end
end

function M.OnRoll(rollID)
  if not on("roll") then return nil end
  local link = try(G.GetLootRollItemLink, rollID)
  local id = itemIDOf(link)
  if not id then return nil end
  local kind, e = M.Classify(id, linkName(link))
  if not kind or kind == "useless" then return nil end
  local f = rollFrameFor(rollID)
  local owner = f and (type(f.IconFrame) == "table" and f.IconFrame or f)
  local txt = M.Describe(kind, e)
  if owner then M.Apply(owner, kind, e, txt) end
  M.lastRoll = { rollID = rollID, kind = kind, text = txt }
  return M.lastRoll
end

-- ------------------------------------------------------------------ monstres : barres de nom, cible, boussole
local plates = {}       -- unit -> icône
local plateInfo = {}    -- unit -> {e, how}
local guidCache = {}    -- guid -> {e, how} | false (calculé hors combat)
local tipScanCache = {}

-- lecture d'infobulle (C_TooltipInfo, Mainline) : lignes d'objectif « 3/10 » non complètes. Hors combat.
-- DATA : l'infobulle du jeu liste aussi les quêtes des MEMBRES DU GROUPE (ligne « nom du joueur » avant leurs
-- objectifs) → ces lignes ne deviennent jamais « ta » quête : on les étiquette avec le membre (who). Un titre
-- de quête absent de ton journal n'est jamais pris pour le tien.
local function inLogByTitle(title)
  local Dt = T.Detect
  if title and type(Dt) == "table" and type(Dt.QuestByTitle) == "function" then return Dt.QuestByTitle(title) end
  return nil
end
local function tooltipObjective(unit)
  local TI = G.C_TooltipInfo
  if not (TI and TI.GetUnit) or inCombat() or not on("plateTooltipScan") then return nil end
  local data = try(TI.GetUnit, unit)
  if type(data) ~= "table" or type(data.lines) ~= "table" then return nil end
  local LT = G.Enum and G.Enum.TooltipDataLineType
  local QO = LT and LT.QuestObjective or 8
  local QT = LT and LT.QuestTitle or 17
  local QP = LT and LT.QuestPlayer or 18
  local title, who, member
  for _, l in ipairs(data.lines) do
    local txt = sv(l.leftText)
    if l.type == QT and txt then title, who = txt, nil end
    if l.type == QP and txt then who = txt end
    if l.type == QO and txt and not l.completed then
      local h, n = txt:match("(%d+)%s*/%s*(%d+)")
      h, n = tonumber(h), tonumber(n)
      if not (h and n and h >= n) then
        local nm = txt:gsub("^%s*%-%s*", ""):gsub("%d+%s*/%s*%d+", ""):gsub("^%s*:?%s*", ""):gsub("%s*:?%s*$", "")
        local me = sv(try(G.UnitName, "player"))
        if who and who ~= me then
          member = member or { quest = title or "quête", obj = nm, have = h or 0, need = n or 1, who = who }
        else
          local q = inLogByTitle(title)
          local e = D.byName[low(nm)]
          if e and (not q or e.qid == q.id) and not e.done and not e.ready then return e end
          if q and not q.complete then return { quest = q.title, qid = q.id, obj = nm, have = h or 0, need = n or 1 } end
        end
      end
    end
  end
  return member
end

function M.UnitObjective(unit)
  if try(G.UnitIsPlayer, unit) or try(G.UnitIsDead, unit) then return nil end
  local guid = sv(try(G.UnitGUID, unit))
  if guid and guidCache[guid] ~= nil then
    local c = guidCache[guid]
    if c and c.ver == D.ver then return c.e, c.how end
    if c == false and inCombat() then return nil end
  end
  local e, how
  local Dt = T.Detect
  -- signal du jeu : vrai / faux / nil (inconnu) ; « faux » interdit les correspondances par NOM
  local rel = type(Dt) == "table" and type(Dt.GameRelated) == "function" and Dt.GameRelated(unit) or nil
  local name = sv(try(G.UnitName, unit))
  local npc = npcIDOf(guid)
  if npc and D.mobNpc[npc] then   -- ID exact du PNJ, objectif non fini d'une quête du journal (Questie par questID)
    e = D.mobNpc[npc]
    how = e.item and "drop" or "kill"
    if how == "drop" and not on("plateDrops") then e, how = nil, nil end
    if how == "kill" and not on("plates") then e, how = nil, nil end
  end
  if not e and name and on("plates") and rel ~= false then
    e = D.mobName[low(name)]
    if e then how = "kill" end
  end
  if not e and name and on("plateDrops") and rel ~= false then  -- taux mesurés (nom du monstre -> objet)
    local P = T.Predict   -- (4.0) façade de Stats : taux MESURÉS (l'ancien module Predict est retiré)
    if P and type(P.DropRate) == "function" then
      for k, ent in pairs(D.byName) do
        if not ent.done and not ent.ready and not D.mobName[mobKey(k)] then
          local r = try(P.DropRate, name, k)
          if r and r > 0 then e, how = ent, "drop" break end
        end
      end
    end
  end
  if not e and guid and not tipScanCache[guid] then
    tipScanCache[guid] = true
    e = tooltipObjective(unit)
    if e then how = e.who and "party" or "kill" end
  end
  if not e then  -- TreeAI.Detect : C_QuestLog.UnitIsRelatedToActiveQuest / UnitIsQuestBoss (sans infobulle)
    local qi = type(Dt) == "table" and type(Dt.QuestUnit) == "function" and Dt.QuestUnit(unit)
    if type(qi) == "table" and qi.hostile and on("plates") then
      -- DATA : l'objectif doit être encore ouvert dans NOTRE relevé frais ; sinon seul le signal du jeu compte
      local own = qi.obj and D.byName[qi.obj]
      if own and not own.done and not own.ready then e = own
      elseif qi.related or qi.boss then
        e = { quest = qi.quest or "quête", obj = qi.name or "?", have = 0, need = 0 }
      end
      if e then how = "kill" end
    end
  end
  if e and how == "drop" and name then
    local P = T.Predict
    local r = P and type(P.DropRate) == "function" and try(P.DropRate, name, low(e.obj))
    e = setmetatable({ rate = r }, { __index = e })
  end
  if guid and not inCombat() then
    guidCache[guid] = e and { e = e, how = how, ver = D.ver } or false
  end
  return e, how
end

local function plateIcon(unit, plate)
  local f = plates[unit]
  if not f then
    f = G.CreateFrame("Frame", nil, G.UIParent)
    if f.EnableMouse then f:EnableMouse(false) end
    f.icon = f:CreateTexture(nil, "OVERLAY")
    f.icon:SetAllPoints(f)
    f.glow = f:CreateTexture(nil, "ARTWORK")
    f.glow:SetTexture(TEX.glow)
    if f.glow.SetBlendMode then f.glow:SetBlendMode("ADD") end
    f.glow:SetPoint("TOPLEFT", f, "TOPLEFT", -8, 8)
    f.glow:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", 8, -8)
    f.text = f:CreateFontString(nil, "OVERLAY")
    fontOf(f.text, 12)
    f.text:SetPoint("LEFT", f, "RIGHT", 1, 0)
    local ag = f.glow.CreateAnimationGroup and f.glow:CreateAnimationGroup()
    if ag then
      local a = ag.CreateAnimation and ag:CreateAnimation("Alpha")
      if a and a.SetFromAlpha then a:SetFromAlpha(0.2) a:SetToAlpha(1) end
      if a and a.SetDuration then a:SetDuration(0.6) end
      if ag.SetLooping then ag:SetLooping("BOUNCE") end
      f.ag = ag
    end
    plates[unit] = f
  end
  f:ClearAllPoints()
  f:SetPoint("RIGHT", plate, "LEFT", 4, 0)
  local strata = meth(plate, "GetFrameStrata")
  if strata and f.SetFrameStrata then f:SetFrameStrata(strata) end
  if f.SetFrameLevel then f:SetFrameLevel((tonumber(meth(plate, "GetFrameLevel")) or 1) + 10) end
  return f
end

function M.UpdatePlate(unit)
  plateInfo[unit] = nil
  -- (5.0 STABLE) foule : un joueur n'est jamais un objectif — une lecture, rien d'autre
  if try(G.UnitIsPlayer, unit) then softHide(plates[unit]) return nil end
  local NP = G.C_NamePlate
  local plate = NP and NP.GetNamePlateForUnit and try(NP.GetNamePlateForUnit, unit)
  if not (plate and (on("plates") or on("plateDrops"))) then softHide(plates[unit]) return nil end
  -- barre de nom protégée en combat (ou notre icône encore ancrée dessus) : on n'y touche pas
  if locked(plate, plates[unit]) then softHide(plates[unit]) return nil end
  local e, how = M.UnitObjective(unit)
  if not e then softHide(plates[unit]) return nil end
  local f = plateIcon(unit, plate)
  local size = (tonumber(opt("iconSize")) or 14) + 4
  f:SetSize(size, size)
  local r, g, b = color("colMob")
  f.icon:SetTexture(how == "drop" and TEX.drop or TEX.quest)
  local left = math.max(0, (e.need or 1) - (e.have or 0))
  local txt = left > 0 and tostring(left) or ""
  if how == "party" and e.who then   -- quête d'un membre du groupe : son nom, couleur atténuée
    txt = cut(e.who, 12) .. (left > 0 and (" " .. left) or "")
    r, g, b = r * 0.6 + 0.3, g * 0.6 + 0.3, b * 0.6 + 0.3
  end
  if how == "drop" and e.rate then txt = txt .. (" (%d %%)"):format(math.floor(e.rate * 100 + 0.5)) end
  f.text:SetText(txt) f.text:SetTextColor(r, g, b)
  f.glow:SetVertexColor(r, g, b, intensity())
  if f.ag then
    if opt("anim") ~= false then if f.ag.Play and not (f.ag.IsPlaying and f.ag:IsPlaying()) then f.ag:Play() end
    elseif f.ag.Stop then f.ag:Stop() end
  end
  softHidden[f] = nil
  -- (5.2 EDGE-A) déjà tapé par un autre (le jeu le dit : UnitIsTapDenied, sans secret) : icône assombrie, va au suivant
  local tapped = on("plateTapped") and sv(try(G.UnitIsTapDenied, unit)) and true or false
  if f.SetAlpha then f:SetAlpha(tapped and M.TAPPED_ALPHA or 1) end
  f:Show()
  plateInfo[unit] = { e = e, how = how, name = sv(try(G.UnitName, unit)), tapped = tapped }
  return f, e, how
end
M.TAPPED_ALPHA = 0.35
--- (5.2 EDGE-A) UNIT_FLAGS d'une barre marquée : seulement la transparence (permis en combat, comme PvPMark)
function M.UpdateTap(unit)
  local f, pi = plates[unit], plateInfo[unit]
  if not (f and pi) or not on("plateTapped") then return end
  local tapped = sv(try(G.UnitIsTapDenied, unit)) and true or false
  if tapped == pi.tapped then return end
  pi.tapped = tapped
  if f.SetAlpha then f:SetAlpha(tapped and M.TAPPED_ALPHA or 1) end
end
--- (5.2 EDGE-A, option) rayon d'aggro estimé (pur) : règle Classic publique, ~20 m à niveau égal, 1 de moins par
--- niveau d'écart en ta faveur, de 5 à 45 ; rien pour un niveau illisible
function M.AggroRadius(myLvl, mobLvl)
  myLvl, mobLvl = tonumber(myLvl), tonumber(mobLvl)
  if not (myLvl and mobLvl) or mobLvl <= 0 then return nil end
  return math.max(5, math.min(45, 20 - (myLvl - mobLvl)))
end
function M.AggroTipLine(unit)
  if not on("aggroTip") or inCombat() or not M:IsEnabled() then return nil end
  if try(G.UnitIsPlayer, unit) or sv(try(G.UnitIsDead, unit)) then return nil end
  local react = tonumber(sv(try(G.UnitReaction, unit, "player")))
  if not react or react > 3 then return nil end   -- neutre / amical : il n'attaque pas tout seul
  local r = M.AggroRadius(sv(try(G.UnitLevel, "player")), sv(try(G.UnitLevel, unit)))
  if not r then return nil end
  return ("Aggro à ~%d m (estimé, règle Classic)"):format(math.floor(r * 0.9144 + 0.5)), 1, 0.55, 0.4
end
M.Plates = function() return plates, plateInfo end

function M.RemovePlate(unit)
  softHide(plates[unit])
  plateInfo[unit] = nil
end

function M.RefreshPlates()
  for unit in pairs(plates) do M.UpdatePlate(unit) end
  local NP = G.C_NamePlate
  if NP and NP.GetNamePlates then
    for _, p in ipairs(try(NP.GetNamePlates) or {}) do
      local u = type(p) == "table" and (p.namePlateUnitToken or (p.UnitFrame and p.UnitFrame.unit))
      if type(u) == "string" and not plates[u] then M.UpdatePlate(u) end
    end
  end
  M.UpdateCompass()
end

-- badge du cadre de cible
local badge
-- coin haut-gauche de TargetFrame en coordonnées d'UIParent (nil si inconnu)
function M.TargetSpot(TF)
  if type(TF) ~= "table" then return nil end
  local l, t = tonumber(meth(TF, "GetLeft")), tonumber(meth(TF, "GetTop"))
  if not (l and t) then return nil end
  local s1 = tonumber(meth(TF, "GetEffectiveScale")) or 1
  local s2 = tonumber(meth(G.UIParent, "GetEffectiveScale")) or 1
  if s2 <= 0 then s2 = 1 end
  return l * s1 / s2, t * s1 / s2
end
function M.UpdateTarget()
  local TF = rawget(G, "TargetFrame")
  if not on("target") or not try(G.UnitExists, "target") then if badge then badge:Hide() end return nil end
  local e, how = M.UnitObjective("target")
  if not e then if badge then badge:Hide() end return nil end
  if not badge then
    badge = G.CreateFrame("Frame", nil, G.UIParent)
    if badge.EnableMouse then badge:EnableMouse(false) end
    badge:SetSize(18, 18)
    badge.icon = badge:CreateTexture(nil, "OVERLAY")
    badge.icon:SetAllPoints(badge)
    badge.text = badge:CreateFontString(nil, "OVERLAY")
    fontOf(badge.text, 11)
    badge.text:SetPoint("LEFT", badge, "RIGHT", 2, 0)
  end
  -- TAINT : TargetFrame est un bouton d'unité sécurisé ; ancrer le badge dessus le rendait protégé et chaque
  -- changement de cible en combat (ClearAllPoints / SetPoint / Show / Hide) était bloqué par le jeu. On lit sa
  -- position (lecture permise) et on ancre le badge sur UIParent.
  badge:ClearAllPoints()
  local x, y = M.TargetSpot(TF)
  if x then badge:SetPoint("BOTTOMLEFT", G.UIParent, "BOTTOMLEFT", x + 8, y - 4)
  else badge:SetPoint("TOP", G.UIParent, "TOP", 0, -120) end
  badge.icon:SetTexture(how == "drop" and TEX.drop or TEX.quest)
  local left = math.max(0, (e.need or 1) - (e.have or 0))
  local txt = left > 0 and ("%s — encore %d"):format(cut(e.quest, 28), left) or cut(e.quest, 28)
  if how == "party" and e.who then txt = ("Pour %s : %s"):format(cut(e.who, 14), txt) end
  if how == "drop" then txt = txt .. (e.rate and (" (chute %d %%)"):format(math.floor(e.rate * 100 + 0.5)) or " (butin)") end
  badge.text:SetText(txt)
  local r, g, b = color("colMob")
  badge.text:SetTextColor(r, g, b)
  badge:Show()
  if type(TF) == "table" then active[badge] = TF local d = ensureDriver() if d then d:Show() end end
  M.targetText = txt
  return txt
end

-- boussole (notre cadre TreeAICompassFrame uniquement) : pulsation + « Objectif proche : Loup ×3 »
local pulse, nearShown = nil, 0
function M.UpdateCompass()
  local CF = rawget(G, "TreeAICompassFrame")
  local count, first = 0, nil
  for _, inf in pairs(plateInfo) do
    if inf.how ~= "party" then   -- les quêtes des membres ne sont pas « ton » objectif proche
      count = count + 1
      first = first or inf
    end
  end
  M.nearCount = count
  if not (on("compass") and type(CF) == "table" and meth(CF, "IsShown")) or count == 0 then
    -- (5.0 STABLE) cachée = plus suivie : le veilleur de visibilité (OnUpdate) s'arrête au lieu de tourner sans fin
    if pulse then pulse:Hide() active[pulse] = nil end
    nearShown = 0
    return count
  end
  if not pulse then
    pulse = G.CreateFrame("Frame", nil, G.UIParent)
    if pulse.EnableMouse then pulse:EnableMouse(false) end
    pulse.ring = pulse:CreateTexture(nil, "OVERLAY")
    pulse.ring:SetTexture(TEX.glow)
    if pulse.ring.SetBlendMode then pulse.ring:SetBlendMode("ADD") end
    pulse.ring:SetPoint("TOPLEFT", pulse, "TOPLEFT", -10, 10)
    pulse.ring:SetPoint("BOTTOMRIGHT", pulse, "BOTTOMRIGHT", 10, -10)
    pulse.text = pulse:CreateFontString(nil, "OVERLAY")
    fontOf(pulse.text, 10)
    pulse.text:SetPoint("TOP", pulse, "BOTTOM", 0, -2)
    local ag = pulse.ring.CreateAnimationGroup and pulse.ring:CreateAnimationGroup()
    if ag then
      local a = ag.CreateAnimation and ag:CreateAnimation("Alpha")
      if a and a.SetFromAlpha then a:SetFromAlpha(0.15) a:SetToAlpha(1) end
      if a and a.SetDuration then a:SetDuration(0.5) end
      if ag.SetLooping then ag:SetLooping("BOUNCE") end
      pulse.ag = ag
    end
  end
  pulse:ClearAllPoints()
  pulse:SetPoint("TOPLEFT", CF, "TOPLEFT")
  pulse:SetPoint("BOTTOMRIGHT", CF, "BOTTOMRIGHT")
  if pulse.SetFrameLevel then pulse:SetFrameLevel((tonumber(meth(CF, "GetFrameLevel")) or 1) + 5) end
  local r, g, b = color("colMob")
  -- (4.1.4) plus d'encadré lumineux sur la boussole : juste une petite ligne discrète
  pulse.ring:SetVertexColor(r, g, b, 0)
  pulse.ring:Hide()
  local nm = first and (first.name or first.e.obj) or "?"
  pulse.text:SetText(("Objectif proche : %s%s"):format(cut(nm, 24), count > 1 and (" ×" .. count) or ""))
  pulse.text:SetTextColor(r, g, b)
  pulse:Show()
  pulse.text:SetAlpha(0.8)
  active[pulse] = CF
  local d = ensureDriver() if d then d:Show() end
  nearShown = count
  return count
end

-- ------------------------------------------------------------------ infobulles (hors combat)
function M.TooltipActive()
  if not on("tooltip") then return false end
  local questie = (type(rawget(G, "QuestieLoader")) == "table")
  if questie and not opt("tooltipWithQuestie") then return false end
  return true
end
local function addLine(tt, txt, r, g, b)
  if not (tt and tt.AddLine and txt) then return end
  pcall(tt.AddLine, tt, txt, r, g, b)
  if tt.Show then pcall(tt.Show, tt) end
end
function M.OnItemTooltip(tt, data)
  if not M.TooltipActive() or inCombat() then return nil end
  local id = type(data) == "table" and sv(data.id)
  local name, link
  if tt and tt.GetItem then name, link = try(tt.GetItem, tt) end
  id = id or itemIDOf(link)
  local kind, e = M.Classify(id, sv(name))
  if not kind then return nil end
  local txt = M.Describe(kind, e)
  local r, g, b = color(KIND_COL[kind] or "colNeed")
  if kind == "useless" then r, g, b = 0.6, 0.6, 0.6 end
  addLine(tt, txt, r, g, b)
  M.TooltipGlow(tt, kind, r, g, b)
  return txt
end
-- (NAV) l'infobulle d'un objet de quête s'entoure du même contour qui tourne (notre cadre, ancré sur l'infobulle)
local tipGlow
function M.TooltipGlow(tt, kind, r, g, b)
  local GL = T.Glow
  if not (GL and tt and G.CreateFrame and opt("ants") ~= false and opt("anim") ~= false) then return nil end
  if kind ~= "need" and kind ~= "use" and kind ~= "starter" then return nil end
  if not tipGlow then
    tipGlow = G.CreateFrame("Frame", nil, G.UIParent)
    if tipGlow.EnableMouse then tipGlow:EnableMouse(false) end
    if tt.HookScript then pcall(tt.HookScript, tt, "OnHide", function() if tipGlow then GL.Stop(tipGlow) tipGlow:Hide() end end) end
  end
  if locked(tipGlow, tt) then return nil end
  tipGlow:ClearAllPoints()
  tipGlow:SetPoint("TOPLEFT", tt, "TOPLEFT", 2, -2)
  tipGlow:SetPoint("BOTTOMRIGHT", tt, "BOTTOMRIGHT", -2, 2)
  if tipGlow.SetFrameStrata then tipGlow:SetFrameStrata("TOOLTIP") end
  if tipGlow.SetFrameLevel then tipGlow:SetFrameLevel((tonumber(meth(tt, "GetFrameLevel")) or 1) + 5) end
  tipGlow:Show()
  -- l'infobulle grandit encore après nous (lignes ajoutées) : marge, le surplus est découpé
  GL.Ants(tipGlow, r, g, b, 1, (tonumber(meth(tt, "GetWidth")) or 250) + 80, (tonumber(meth(tt, "GetHeight")) or 80) + 160)
  return tipGlow
end
--- la ligne d'infobulle d'une unité (texte, r, g, b) ou rien ; (5.2 EDGE-A) + le rayon d'aggro estimé (option)
function M.UnitTipLine(unit)
  local q, r, g, b = M.QuestTipLine(unit)
  local a, ar, ag, ab = M.AggroTipLine(unit)
  if q and a then return q .. "\n" .. a, r, g, b end
  if q then return q, r, g, b end
  return a, ar, ag, ab
end
function M.QuestTipLine(unit)
  if not M.TooltipActive() or inCombat() then return nil end
  if not try(G.UnitExists, unit) then return nil end
  local e, how = M.UnitObjective(unit)
  if not e or how == "party" then return nil end   -- le jeu affiche déjà la ligne du membre
  local left = math.max(0, (e.need or 1) - (e.have or 0))
  local txt = ("Quête : %s — encore %d"):format(cut(e.quest, 34), left)
  if how == "drop" then txt = txt .. (e.rate and (" (chute %d %%)"):format(math.floor(e.rate * 100 + 0.5)) or " (butin)") end
  return txt, color("colMob")
end
function M.OnUnitTooltip(tt)
  local _, unit = nil, nil
  if tt and tt.GetUnit then _, unit = try(tt.GetUnit, tt) end
  unit = sv(unit) or "mouseover"
  local txt, r, g, b = M.UnitTipLine(unit)
  if not txt then return nil end
  addLine(tt, txt, r, g, b)
  return txt
end
-- (4.0.2) infobulles d'objets : un seul propriétaire, le module « Infos objets » (il reprend cette ligne et le contour)
function M.ItemInfoOwns() local II = T.ItemInfo return (II and II.Owns and II.Owns()) and true or false end
local tipHooked = false
local function hookTooltips()
  if tipHooked then return end
  tipHooked = true
  -- (5.0 STABLE) infobulles d'unité : crochet unique du cœur (réponse gardée par monstre, rien pour les joueurs)
  local viaCore = T.OnUnitTip and T:OnUnitTip(M, function(_, unit) return M.UnitTipLine(unit) end)
  local TDP, E = G.TooltipDataProcessor, G.Enum
  if TDP and TDP.AddTooltipPostCall and E and E.TooltipDataType then
    pcall(TDP.AddTooltipPostCall, E.TooltipDataType.Item, function(tt, data) if (tt == G.GameTooltip or tt == G.ItemRefTooltip) and not M.ItemInfoOwns() then M.OnItemTooltip(tt, data) end end)
    if not viaCore then pcall(TDP.AddTooltipPostCall, E.TooltipDataType.Unit, function(tt) if tt == G.GameTooltip then M.OnUnitTooltip(tt) end end) end
  elseif G.GameTooltip and G.GameTooltip.HookScript then
    pcall(G.GameTooltip.HookScript, G.GameTooltip, "OnTooltipSetItem", function(tt) if not M.ItemInfoOwns() then M.OnItemTooltip(tt) end end)
    if not viaCore then pcall(G.GameTooltip.HookScript, G.GameTooltip, "OnTooltipSetUnit", function(tt) M.OnUnitTooltip(tt) end) end
  end
end

-- ------------------------------------------------------------------ orchestration (événementiel, regroupé)
local pending = {}
--- (4.3.6 V5H) un monstre tué (4/6 → 5/6) : seulement les nombres des marques déjà posées (barres de nom affichées,
--- cible, infobulle) — ni relecture de Questie, ni balayage des barres, ni sacs, ni onglet. Un objectif rempli change
--- la signature du journal : relecture complète (la marque disparaît).
function M.UpdateCounts()
  local t0 = clock()
  -- les seules quêtes marquées, lues directement (C_QuestLog.GetQuestObjectives) ; client sans : le journal relu
  local QL = rawget(G, "C_QuestLog")
  local direct = QL and type(QL.GetQuestObjectives) == "function"
  local objs, cur = {}, nil
  if not direct then
    cur = {}
    for _, q in ipairs(questList()) do
      for _, o in ipairs(q.obj or {}) do cur[tostring(q.id) .. ":" .. low(o.name)] = o end
    end
  end
  local function read(e)
    if not direct then local o = cur[e.key] return o and tonumber(o.have), o and tonumber(o.need) end
    local l = objs[e.qid]
    if l == nil then l = try(QL.GetQuestObjectives, e.qid) or false objs[e.qid] = l end
    local o = l and e.idx and l[e.idx]
    if type(o) ~= "table" then return nil end
    if secret(o.numFulfilled) or secret(o.numRequired) then return nil end
    return tonumber(o.numFulfilled), tonumber(o.numRequired)
  end
  local tnow = try(G.GetTime) or 0
  local function fix(tbl)
    for _, e in pairs(tbl or {}) do
      if type(e) == "table" and e.key and e.qid then
        local h, n = read(e)
        if h then
          if h > (tonumber(e.have) or 0) then bumped[e.key] = tnow end
          if n and h >= n and (tonumber(e.have) or 0) < n then M._filled = true end   -- objectif rempli : vraie relecture
          lastHave[e.key] = h
          e.have, e.need = h, n or e.need
        end
      end
    end
  end
  M._filled = false
  fix(D.byName) fix(D.mobName) fix(D.mobNpc)
  if M._filled and M.Schedule then M.Schedule("rebuild", 0.2) end
  for unit in pairs(plates) do M.UpdatePlate(unit) end
  M.UpdateTarget()
  M.countsCost = clock() - t0
end

local function schedule(what, delay)
  if pending[what] then return end
  pending[what] = true
  after(delay or 0.1, function()
    pending[what] = nil
    if not M:IsEnabled() then return end
    if what == "rebuild" then
      tipScanCache = {}   -- DATA : une quête prise / rendue change ce que dit l'infobulle
      flushSoftHidden()
      M.Rebuild()
      M.RefreshBags()
      M.RefreshPlates()
      M.UpdateTarget()
      M.PushTab()
    elseif what == "counts" then
      M.UpdateCounts()
    elseif what == "bags" then
      M.RefreshBags()
    elseif what == "tab" then
      -- (4.0.1) les lignes « objets de quête » de l'onglet Quêtes : un relevé des sacs par rafale (butin, munitions…)
      -- au lieu d'un par changement ; en combat, après (PLAYER_REGEN_ENABLED refait tout)
      if not (T.InCombat and T:InCombat()) then M.PushTab() end
    end
  end)
end
M.Schedule = schedule

function M.Cost() return { rebuild = M.rebuildCost or 0, bags = M.bagCost or 0 } end

local bagHooked = false
local function hookBagOpen()
  if bagHooked or type(G.hooksecurefunc) ~= "function" then return end
  bagHooked = true
  for _, fn in ipairs({ "ToggleBag", "OpenBag", "OpenAllBags", "ToggleAllBags", "OpenBackpack", "ToggleBackpack" }) do
    if type(rawget(G, fn)) == "function" then pcall(G.hooksecurefunc, fn, function() schedule("bags", 0.05) end) end
  end
end

function M:OnEnable()
  -- (4.0.1) l'onglet Quêtes (objets de quête des sacs) 2 s après le butin, avec les autres lecteurs des sacs
  self:RegisterEvent("BAG_UPDATE_DELAYED", function() schedule("bags", 0.05) schedule("tab", 2) end)
  -- (V5H) compteur qui avance : nombres seulement (0,1 s) ; quête / objectif rempli : relecture complète (0,8 s)
  local function logChanged()
    local sig = T.QuestLogSig and T:QuestLogSig(true)   -- frais : l'ordre des évènements ne doit pas servir un vieux cache
    if sig and sig == M._logSig and not pending.rebuild then
      schedule("counts", 0.1)
      schedule("rebuild", 3)   -- filet : un client qui cache les compteurs (Forever) — au plus une relecture par rafale
      return
    end
    M._logSig = sig
    schedule("rebuild", 0.8)
  end
  self:RegisterEvent("QUEST_LOG_UPDATE", logChanged)
  self:RegisterEvent("QUEST_ACCEPTED", function() schedule("rebuild", 0.8) end)
  self:RegisterEvent("QUEST_TURNED_IN", function() schedule("rebuild", 0.8) end)
  self:RegisterEvent("QUEST_REMOVED", function() schedule("rebuild", 0.8) end)
  -- (4.0.1) 0,8 s : après la relecture du journal par Quêtes (0,5 s), dans une autre image
  self:RegisterEvent("UNIT_QUEST_LOG_CHANGED", function(_, _, u) if u == "player" then logChanged() end end)
  -- (5.0 STABLE) infos d'objet : par dizaines quand un autre addon balaie l'HV / la banque / inspecte. Regroupées par
  -- le cœur, et seulement si l'un de ces objets a déjà été classé ici (dans tes sacs / le butin) — sinon rien
  if T.OnItemInfo then
    T:OnItemInfo(M, function(_, info)
      local hit = info.many
      if not hit then for id in pairs(info.items or {}) do if kindCache[id] ~= nil then hit = true break end end end
      if not hit then return end
      kindCache = {}
      schedule("bags", 0.05) schedule("tab", 2)
    end)
  else
    self:RegisterEvent("GET_ITEM_INFO_RECEIVED", function() kindCache = {} schedule("bags", 0.3) schedule("tab", 2) end)
  end
  if not (T.Lite and T:Lite()) then   -- (LITE) barres de nom / cible : seulement hors profil essentiel
    -- (5.0 STABLE) barres de nom regroupées par le cœur (T:OnPlates) : les nouvelles ensemble, 0,1 s après ; une barre
    -- qui part cache notre icône tout de suite (le jeu réutilise la barre pour une autre unité)
    if T.OnPlates then
      T:OnPlates(M, function(_, units)
        if T.Lite and T:Lite() then return end
        for unit in pairs(units) do M.UpdatePlate(unit) end
        M.UpdateCompass()
      end, function(_, unit)
        if plates[unit] or plateInfo[unit] then
          local had = plateInfo[unit]
          M.RemovePlate(unit)
          if had then M.UpdateCompass() end
        end
      end)
    else
      self:RegisterEvent("NAME_PLATE_UNIT_ADDED", function(_, _, unit) M.UpdatePlate(unit) M.UpdateCompass() end)
      self:RegisterEvent("NAME_PLATE_UNIT_REMOVED", function(_, _, unit) M.RemovePlate(unit) M.UpdateCompass() end)
    end
    self:RegisterEvent("PLAYER_TARGET_CHANGED", function() M.UpdateTarget() end)
  end
  self:RegisterEvent("PLAYER_REGEN_ENABLED", function() tipScanCache = {} schedule("rebuild", 0.5) end)
  -- (5.2 EDGE-A) un monstre de quête tapé / libéré : UNIT_FLAGS de sa barre, sur notre propre cadre (rien au cœur, O(1))
  if not M._flagFrame and G.CreateFrame then
    local ff = G.CreateFrame("Frame")
    ff:SetScript("OnEvent", function(_, _, u) if type(u) == "string" and plateInfo[u] then M.UpdateTap(u) end end)
    M._flagFrame = ff
  end
  if M._flagFrame then M._flagFrame:RegisterEvent("UNIT_FLAGS") end
  self:RegisterEvent("LOOT_OPENED", function() M.CheckLoot() end)
  self:RegisterEvent("LOOT_SLOT_CLEARED", function() M.CheckLoot() end)
  self:RegisterEvent("LOOT_CLOSED", function() M.OnLootClosed() end)
  self:RegisterEvent("START_LOOT_ROLL", function(_, _, rollID) M.OnRoll(rollID) end)
  self:RegisterEvent("PLAYER_ENTERING_WORLD", function() guidCache = {} tipScanCache = {} hookThirdParty() schedule("rebuild", 1) end)
  hookBagOpen()
  hookTooltips()
  hookThirdParty()
  schedule("rebuild", 1)
end

function M:OnDisable()
  if M._flagFrame then M._flagFrame:UnregisterEvent("UNIT_FLAGS") end
  for btn in pairs(overlays) do hideOverlay(btn) end
  for u in pairs(plates) do M.RemovePlate(u) end
  if badge then badge:Hide() end
  if pulse then pulse:Hide() end
  M.OnLootClosed()
end

function M:OnOptionChanged()
  if T.UnitTipsChanged then T:UnitTipsChanged() end
  kindCache, guidCache = {}, {}
  schedule("rebuild", 0.1)
end

if T.RegisterSlash then
  T:RegisterSlash("surbrillance", function()
    if not M:IsEnabled() then M:Print("Surbrillance désactivée (/tai module Highlight on).") return end
    M.Rebuild()
    M.RefreshBags()
    local r = M.ScanBags()
    M:Print(("Sacs : %d objectif(s), %d à rendre, %d lance(nt) une quête, %d pour plus tard, %d inutile(s). Monstres proches : %d. Coût %.2f ms + %.2f ms.")
      :format(#r.need + #r.use, #r.done, #r.starter, #r.upcoming, #r.useless, M.nearCount or 0, M.rebuildCost or 0, M.bagCost or 0))
  end, "surbrillance : état de la surbrillance des objets / monstres de quête")
end

-- ===================================================================== GARDE DES SACS (4.1 BUGHUNT)
-- « je peux plus bouger les trucs de l'inventaire » (4.0.4 → 4.0.6) : un cadre TreeAI qui prend la souris (Suivi
-- TreeAI posé à la place du suivi du jeu et qui descend le long du bord droit, encadré d'alerte « sacs pleins » sous
-- la minimap en strate HIGH, fenêtre « À faire » RIGHT -60, 40, suivi compact, radar, panneau placé en colonne du
-- bord…) se trouvait SUR les sacs du jeu (colonne en bas à droite, strate MEDIUM) : le clic / le glisser d'un objet
-- partait dans notre cadre. Les sacs sont fermés quand le placement automatique choisit les places : il ne pouvait pas
-- les éviter. Ici, à l'ouverture des sacs (et tant qu'ils restent ouverts, 2 contrôles / s, rien sacs fermés) :
-- chaque cadre TreeAI visible qui chevauche un sac passe SOUS les sacs (strate LOW, ses enfants aussi) et reprend
-- sa strate à la fermeture. Uniquement nos cadres ; jamais un cadre de Blizzard touché ; en combat les cadres
-- protégés attendent la fin du combat. Indépendant du module Surbrillance (toujours actif).
do
  local BG = { lowered = {}, checks = 0, moved = 0 }
  T.BagGuard = BG
  local RANK = { BACKGROUND = 1, LOW = 2, MEDIUM = 3, HIGH = 4, DIALOG = 5, FULLSCREEN = 6, FULLSCREEN_DIALOG = 7, TOOLTIP = 8 }
  -- jamais rabaissés : mode édition, visite guidée (bulles qui montrent un cadre du jeu), infobulles
  local SKIP = { TreeAIEditBar = true, TreeAITourCallout = true, TreeAITourGlow = true, TreeAITourArrow = true }
  local function scr(f)
    local l, b, w, h = meth(f, "GetRect")
    l, b, w, h = tonumber(l), tonumber(b), tonumber(w), tonumber(h)
    if not (l and b and w and h) or w <= 0 or h <= 0 then return nil end
    local s = tonumber(meth(f, "GetEffectiveScale")) or 1
    return { l = l * s, b = b * s, w = w * s, h = h * s }
  end
  local function hit(a, r) return a.l < r.l + r.w - 1 and r.l < a.l + a.w - 1 and a.b < r.b + r.h - 1 and r.b < a.b + a.h - 1 end
  --- sacs visibles (Blizzard : ContainerFrame1-13 + sacs combinés + banque ; tiers : racines connues) : { {rect, rang} }
  function BG.BagRects()
    local out = {}
    local function add(f)
      if type(f) == "table" and meth(f, "IsVisible") then
        local r = scr(f)
        if r then out[#out + 1] = { r = r, rank = RANK[meth(f, "GetFrameStrata") or "MEDIUM"] or 3 } end
      end
    end
    for i = 1, tonumber(rawget(G, "NUM_CONTAINER_FRAMES")) or 13 do add(rawget(G, "ContainerFrame" .. i)) end
    add(rawget(G, "ContainerFrameCombinedBags"))
    add(rawget(G, "BankFrame"))
    for _, n in ipairs(BAG_ROOTS) do add(rawget(G, n)) end
    return out
  end
  --- nos cadres du premier niveau (enfants d'UIParent nommés TreeAI…), relevés au plus toutes les 30 s
  --- (4.2 FIX42 : 3 s avant — un EnumerateFrames de toute l'interface toutes les 3 s tant que les sacs sont ouverts)
  local cache, cacheAt = nil, -100
  local function ours()
    local t = try(G.GetTime) or 0
    if cache and t - cacheAt < 30 then return cache end
    local list, UIP = {}, G.UIParent
    cache, cacheAt = list, t
    local enum = rawget(G, "EnumerateFrames")
    local function take(f)
      local n = meth(f, "GetName")
      if type(n) == "string" and n:sub(1, 6) == "TreeAI" and not SKIP[n] and meth(f, "GetParent") == UIP then list[#list + 1] = f end
    end
    if type(enum) == "function" then
      local f, guard = try(enum), 0
      while f and guard < 30000 do guard = guard + 1 take(f) f = try(enum, f) end
    else
      for k, v in pairs(G) do if type(k) == "string" and k:sub(1, 6) == "TreeAI" and type(v) == "table" and v.GetObjectType then take(v) end end
    end
    return list
  end
  local function lower(f, rank, depth)
    if depth > 6 then return end
    local st = meth(f, "GetFrameStrata")
    if st and (RANK[st] or 3) >= rank then   -- (re)passé dessous : un module qui remet sa strate est rattrapé
      if BG.lowered[f] == nil then BG.lowered[f] = st BG.moved = BG.moved + 1 end
      meth(f, "SetFrameStrata", "LOW")
    end
    if type(f.GetChildren) == "function" then
      local kids = { pcall(f.GetChildren, f) }
      for k = 2, math.min(#kids, 200) do lower(kids[k], rank, depth + 1) end
    end
  end
  local function restore(top)
    for f, st in pairs(BG.lowered) do
      local w, d, mine = f, 0, false
      while w and d < 8 do if w == top then mine = true break end w, d = meth(w, "GetParent"), d + 1 end
      if mine then meth(f, "SetFrameStrata", st) BG.lowered[f] = nil end
    end
  end
  BG.tops = {}
  --- un contrôle : ce qui chevauche un sac ouvert passe dessous ; le reste reprend sa strate
  function BG.Check()
    BG.checks = BG.checks + 1
    local bags = BG.BagRects()
    for top in pairs(BG.tops) do   -- cadres rabaissés : plus de sac dessous (ou cachés) → rendus, sinon gardés dessous
      local r = scr(top)
      local still
      if r and meth(top, "IsVisible") then for _, bg in ipairs(bags) do if hit(r, bg.r) then still = math.min(still or 9, bg.rank) end end end
      if not locked(top) then
        if still then lower(top, still, 0) else restore(top) BG.tops[top] = nil end
      end
    end
    if #bags == 0 then return false end
    for _, f in ipairs(ours()) do
      if meth(f, "IsVisible") and not BG.tops[f] then
        local r = scr(f)
        local rank
        if r then for _, bg in ipairs(bags) do if hit(r, bg.r) then rank = math.min(rank or 9, bg.rank) end end end
        if rank and not locked(f) then
          BG.tops[f] = true
          lower(f, rank, 0)
        end
      end
    end
    return true
  end
  -- sacs ouverts : un contrôle toutes les 0,5 s (un cadre qui apparaît sur les sacs passe dessous) ; fermés : rien
  local ticking = false
  local function tick()
    ticking = false
    if (not inCombat()) and BG.Check() or next(BG.tops) then
      ticking = true
      after(0.5, tick)
    end
  end
  function BG.Soon()
    if ticking then return end
    ticking = true
    after(0.05, tick)
  end
  local ev = G.CreateFrame and G.CreateFrame("Frame")
  if ev then
    for _, e in ipairs({ "BAG_UPDATE_DELAYED", "BANKFRAME_OPENED", "BANKFRAME_CLOSED", "MERCHANT_SHOW", "MAIL_SHOW",
      "PLAYER_REGEN_ENABLED", "PLAYER_ENTERING_WORLD" }) do pcall(ev.RegisterEvent, ev, e) end
    ev:SetScript("OnEvent", function() BG.Soon() end)
  end
  if type(G.hooksecurefunc) == "function" then
    for _, fn in ipairs({ "ToggleBag", "OpenBag", "CloseBag", "OpenAllBags", "CloseAllBags", "ToggleAllBags", "OpenBackpack",
      "CloseBackpack", "ToggleBackpack", "UpdateContainerFrameAnchors" }) do
      if type(rawget(G, fn)) == "function" then pcall(G.hooksecurefunc, fn, function() BG.Soon() end) end
    end
  end
end
