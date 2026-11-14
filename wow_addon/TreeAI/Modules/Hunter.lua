-- TreeAI — module Chasseur (wow-D, CLEAN 4.0) : LE propriétaire de tout ce qui touche au chasseur.
--  • Familier : humeur (et ses vrais % de dégâts), nourriture du sac adaptée à son régime, loyauté (texte du jeu),
--    points de dressage LIBRES (total − utilisés), techniques à jour pour son niveau (tables du client Forever) et
--    où chercher une bête qui les apprend (« Chercher → Familier »). Mort / absent : une ligne.
--  • Munitions : nombre, type (flèches / balles), carquois, combien de temps elles durent à TON rythme (mesuré par
--    Stats sur au moins 10 min), alerte quand il en manque ; l'achat se fait d'un clic sur la barre de combat.
--  • Aspects : en combat, mauvais aspect (Guépard / Meute = hébété) ou aucun ; avant un pull (cible hostile hors
--    combat) sans aspect de combat. Marque du chasseur avant un élite ou un rare.
--  • Pièges : petite barre « posé · recharge » (le déclenchement n'est pas lisible en combat sur Forever : on ne le
--    devine pas) ; Feindre la mort réussi (tu sors vraiment du combat) → « pose ton piège maintenant ».
--  • Barre de tir automatique (Maj+glisser) et avertissement quand Visée / Flèches multiples retardent le tir.
--  • Onglet « Chasseur » (sous « Plus ») : la fiche du familier et des munitions, en lignes courtes.
-- INFORMATIF UNIQUEMENT : aucune action automatique, aucun sort, aucune macro écrite (la nourriture du familier
-- passe par la macro « TAI Familier » du panneau Macros : Ctrl+clic = nourrir).
-- Contrat cœur : wow_addon/README.md. Instantané pour TreeAI Coach : summary.hunter (treeaicoach/wow/classes/hunter.py).
-- Retiré (ne marchait pas dans le vrai jeu) : zone morte (CheckInteractDistance interdit en combat), PV du familier
-- en combat (valeur secrète), « 2 ennemis sur toi » (journal de combat interdit sur Forever).

local tonumber = function(v) return _G.tonumber(v) end   -- (4.0.8) tonumber(f()) : un 2e retour de f n'est jamais une base
local function _ns(v) local f = rawget(_G, "issecretvalue") if f and f(v) then return nil end return v end   -- valeurs secrètes (combat) → nil
local TreeAI = _G.TreeAI
if type(TreeAI) ~= "table" then return end
local M = { name = "Hunter" }

---------------------------------------------------------------------------
-- Nourriture de familier : { itemID, régime, niveau d'objet (approx.) }
-- Régimes : meat, fish, bread, cheese, fruit, fungus. Tenu en phase avec hunter.py (test).
---------------------------------------------------------------------------
local FOODS = {
  -- Viande (vendeurs puis crue/cuisinée)
  {117, "meat", 1}, {2287, "meat", 5}, {3770, "meat", 15}, {3771, "meat", 25},
  {4599, "meat", 35}, {8952, "meat", 45},
  {769, "meat", 5}, {2672, "meat", 5}, {2673, "meat", 10}, {2677, "meat", 12},
  {729, "meat", 12}, {1015, "meat", 15}, {2886, "meat", 15}, {5465, "meat", 10},
  {1081, "meat", 18}, {2924, "meat", 20}, {3173, "meat", 20}, {3731, "meat", 25},
  {3712, "meat", 30}, {3730, "meat", 30}, {12037, "meat", 35}, {12184, "meat", 40},
  {12203, "meat", 35}, {12205, "meat", 42}, {12208, "meat", 42},
  {2681, "meat", 5}, {2680, "meat", 10}, {724, "meat", 12}, {2888, "meat", 15},
  {3220, "meat", 20}, {3662, "meat", 22}, {3726, "meat", 30}, {3727, "meat", 30},
  {12209, "meat", 37}, {12210, "meat", 42},
  -- Poisson
  {787, "fish", 1}, {4592, "fish", 5}, {4593, "fish", 15}, {4594, "fish", 25},
  {21552, "fish", 35}, {8957, "fish", 45},
  {6291, "fish", 5}, {6303, "fish", 5}, {6289, "fish", 10}, {6308, "fish", 20},
  {6290, "fish", 5}, {4603, "fish", 35}, {5095, "fish", 25}, {6316, "fish", 15},
  {13930, "fish", 45}, {13933, "fish", 55},
  -- Pain
  {4540, "bread", 1}, {4541, "bread", 5}, {4542, "bread", 15}, {4544, "bread", 25},
  {4601, "bread", 35}, {8950, "bread", 45},
  -- Fromage
  {2070, "cheese", 1}, {414, "cheese", 5}, {422, "cheese", 15}, {1707, "cheese", 25},
  {3927, "cheese", 35}, {8932, "cheese", 45},
  -- Fruit
  {4536, "fruit", 1}, {4537, "fruit", 5}, {4538, "fruit", 15}, {4539, "fruit", 25},
  {4602, "fruit", 35}, {8953, "fruit", 45},
  -- Champignon
  {4604, "fungus", 1}, {4605, "fungus", 5}, {4606, "fungus", 15}, {4607, "fungus", 25},
  {4608, "fungus", 35}, {8948, "fungus", 45},
}
local FOOD_BY_ID = {}
for _, f in ipairs(FOODS) do FOOD_BY_ID[f[1]] = f end
-- Complément : table générée depuis les données du client (Data/PetFood.lua), si chargée.
do
  local extra = type(TreeAI.Data) == "table" and TreeAI.Data.PetFood
  if type(extra) == "table" then
    for _, f in ipairs(extra) do
      if type(f) == "table" and type(f[1]) == "number" and not FOOD_BY_ID[f[1]] then FOOD_BY_ID[f[1]] = f end
    end
  end
end
M.FOODS = FOODS

-- Noms de régime renvoyés par GetPetFoodTypes() (enUS / frFR) -> clé.
local DIET_KEYS = {
  meat = "meat", viande = "meat", fish = "fish", poisson = "fish",
  bread = "bread", pain = "bread", cheese = "cheese", fromage = "cheese",
  fruit = "fruit", fruits = "fruit", fungus = "fungus", champignon = "fungus",
  champignons = "fungus",
}
local DIET_FR = { meat = "viande", fish = "poisson", bread = "pain", cheese = "fromage",
  fruit = "fruit", fungus = "champignon" }

-- Sorts (ID de rang 1 : le nom localisé couvre tous les rangs)
local S = {
  AUTO = 75, FEED = 6991, FEED_EFFECT = 1539, LORE = 1462,
  MEND = 136, REVIVE = 982, CALL = 883, MARK = 1130, FEIGN = 5384,
  FREEZING = 1499, AIMED = 19434, MULTI = 2643, CONC = 5116,
  HAWK = 13165, MONKEY = 13163, CHEETAH = 5118, PACK = 13159, BEAST = 13161, WILD = 20043,
}
-- pièges (rang 1 et suivants) : givrant, immolation, givre, explosif — tous partagent une recharge de 15 s
local TRAPS = { 1499, 14310, 14311, 13795, 14302, 14303, 14304, 14305, 13809, 13813, 14316, 14317 }
local TRAP_FB = { ["Piège givrant"] = true, ["Piège d'immolation"] = true, ["Piège d'Immolation"] = true,
  ["Piège de givre"] = true, ["Piège explosif"] = true }
local MARK_IDS = { [1130] = true, [14323] = true, [14324] = true, [14325] = true }
local COMBAT_ASPECTS = { S.HAWK, S.MONKEY, S.WILD, S.BEAST }
local TRAVEL_ASPECTS = { S.CHEETAH, S.PACK }

---------------------------------------------------------------------------
-- Utilitaires défensifs
---------------------------------------------------------------------------
local function now() return (GetTime and GetTime()) or 0 end
-- Wrappers défensifs du cœur (Forever = famille Mainline : globales classiques possiblement absentes).
local function API() return type(TreeAI.API) == "table" and TreeAI.API or nil end
-- Forever 1.60.1 : les API du familier sont dans C_PetInfo (globales retirées) ; valeurs secrètes en combat.
local PetInfo = _G.C_PetInfo or {}
local GetPetHappiness = PetInfo.GetPetHappiness or _G.GetPetHappiness
local GetPetLoyalty = PetInfo.GetPetLoyalty or _G.GetPetLoyalty
local GetPetTrainingPoints = PetInfo.GetPetTrainingPoints or _G.GetPetTrainingPoints
local GetPetFoodTypes = PetInfo.GetPetFoodTypes or _G.GetPetFoodTypes
local function pub(v) local A = API() if A and A.Pub then return A.Pub(v) end return v end

local spellNameMemo, spellNameMiss = {}, {}   -- (LITE) un nom de sort ne change pas : lu une fois (absent : relu après 60 s)
local spellNameRaw
local function spellName(id)
  local c = spellNameMemo[id]
  if c then return c end
  local t = (GetTime and GetTime()) or 0
  if spellNameMiss[id] and t - spellNameMiss[id] < 60 then return nil end
  c = spellNameRaw(id)
  if c then spellNameMemo[id] = c else spellNameMiss[id] = t end
  return c
end
spellNameRaw = function(id)
  local A = API()
  if A and A.SpellName then
    local ok, n = pcall(A.SpellName, id)
    if ok and n then return n end
  end
  if C_Spell and C_Spell.GetSpellInfo then
    local ok, info = pcall(C_Spell.GetSpellInfo, id)
    if ok and type(info) == "table" and info.name then return info.name end
  end
  if GetSpellInfo then
    local n = GetSpellInfo(id)
    if n then return n end
  end
  return nil
end

local knowsRaw
local knownMemo = {}   -- (CLEAN) id -> { v, at } : le grimoire change rarement ; relu après 30 s
local function knows(id)
  local t = now()
  local c = knownMemo[id]
  if c and t - c.at < 30 then return c.v end
  local v = knowsRaw(id) and true or false
  knownMemo[id] = { v = v, at = t }
  return v
end
knowsRaw = function(id)
  local A = API()
  if A and A.IsSpellKnown then
    local ok, r = pcall(A.IsSpellKnown, id)
    if ok and r then return true end
  end
  if IsPlayerSpell then
    local ok, r = pcall(IsPlayerSpell, id)
    if ok and r then return true end
  end
  if IsSpellKnown then
    local ok, r = pcall(IsSpellKnown, id)
    if ok and r then return true end
  end
  -- Repli Classic : GetSpellInfo(nom) ne renvoie rien si le sort n'est pas dans le grimoire.
  local n = spellName(id)
  if n and GetSpellInfo and not IsPlayerSpell and not IsSpellKnown then
    return GetSpellInfo(n) ~= nil
  end
  return false
end
M.knows = knows

-- Renvoie name, spellId, source, expiration de la i-ème aura.
local function auraAt(unit, i, filter)
  if C_UnitAuras and C_UnitAuras.GetAuraDataByIndex then
    local ok, d = pcall(C_UnitAuras.GetAuraDataByIndex, unit, i, filter)
    if not ok or not d then return nil end
    return pub(d.name) or "?", pub(d.spellId), pub(d.sourceUnit), pub(d.expirationTime)
  end
  if UnitAura then
    local name, _, _, _, _, exp, source, _, _, sid = UnitAura(unit, i, filter)
    return name, sid, source, exp
  end
  return nil
end

-- names : set de noms localisés ; ids : set d'IDs. mine : ne garder que nos auras.
-- -> true, nom | false (absente) | nil (inconnu : des auras sont masquées par le jeu, elle est peut-être là)
-- (5.2 EDGE-A) la liste des auras d'une unité lue une fois par instant (l'aspect regarde deux ensembles de suite)
local auraList = { at = -1 }
local function hasAura(unit, filter, names, ids, mine)
  local A = API()
  if A and A.Auras then
    local t, ok, list, hidden = now(), true, nil, nil
    if auraList.at == t and auraList.unit == unit and auraList.filter == filter then
      list, hidden = auraList.list, auraList.hidden
    else
      ok, list, hidden = pcall(A.Auras, unit, filter)
      if ok and type(list) == "table" then
        auraList.at, auraList.unit, auraList.filter, auraList.list, auraList.hidden = t, unit, filter, list, hidden
      end
    end
    if ok and type(list) == "table" then
      for _, a in ipairs(list) do
        if (names and a.name and names[a.name]) or (ids and a.spellId and ids[a.spellId]) then
          if not mine or a.source == "player" or a.source == "pet" then return true, a.name end
        end
      end
      if (tonumber(hidden) or 0) > 0 then return nil end
      return false
    end
  end
  for i = 1, 40 do
    local name, sid, source = auraAt(unit, i, filter)
    if not name then return false end
    if (names and names[name]) or (ids and sid and ids[sid]) then
      if not mine or source == "player" or source == "pet" then return true, name end
    end
  end
  return false
end

local function nameSet(list)
  local t = {}
  for _, id in ipairs(list) do
    local n = spellName(id)
    if n then t[n] = id end
  end
  return t
end

local itemInstantRaw
local instantMemo = {}   -- (CLEAN) classe / sous-classe d'un objet : ne changent jamais
local function itemInstant(id)
  if not id then return nil end
  local c = instantMemo[id]
  if c then return c[1], c[2] end
  local a, b = itemInstantRaw(id)
  if a then instantMemo[id] = { a, b } end
  return a, b
end
itemInstantRaw = function(id)
  local A = API()
  if A and A.ItemInfo then
    local ok, c, sub = pcall(function() return select(12, A.ItemInfo(id)) end)
    if ok and c then return c, sub end
  end
  if C_Item and C_Item.GetItemInfoInstant then
    local ok, _, _, _, _, _, classID, subID = pcall(C_Item.GetItemInfoInstant, id)
    if ok then return classID, subID end
  end
  if GetItemInfoInstant then
    local _, _, _, _, _, classID, subID = GetItemInfoInstant(id)
    return classID, subID
  end
  return nil
end

local function itemCount(id)
  local A = API()
  if A and A.ItemCount then
    local ok, n = pcall(A.ItemCount, id)
    if ok and n then return n end
  end
  if C_Item and C_Item.GetItemCount then
    local ok, n = pcall(C_Item.GetItemCount, id)
    if ok and n then return n end
  end
  return (GetItemCount and GetItemCount(id)) or 0
end

local function numSlots(bag)
  if C_Container and C_Container.GetContainerNumSlots then return C_Container.GetContainerNumSlots(bag) or 0 end
  return (GetContainerNumSlots and GetContainerNumSlots(bag)) or 0
end

local function slotItemID(bag, slot)
  if C_Container and C_Container.GetContainerItemID then return C_Container.GetContainerItemID(bag, slot) end
  if GetContainerItemID then return GetContainerItemID(bag, slot) end
  if GetContainerItemLink then
    local link = GetContainerItemLink(bag, slot)
    if link then return tonumber(link:match("item:(%d+)")) end
  end
  return nil
end

-- (LITE) liste gardée jusqu'au prochain changement de sacs (BAG_UPDATE_DELAYED…) ou 30 s
local bagCache, bagCacheAt = nil, -100
local function bagItemIDsRaw()
  local seen, out = {}, {}
  -- (LITE) l'id seul suffit : GetContainerItemID (pas de table par case) quand le jeu l'a
  if (C_Container and C_Container.GetContainerItemID) or GetContainerItemID then
    local ok = pcall(function()
      for bag = 0, 4 do
        for slot = 1, numSlots(bag) do
          local id = slotItemID(bag, slot)
          if id and not seen[id] then seen[id] = true; out[#out + 1] = id end
        end
      end
    end)
    if ok then return out end
    seen, out = {}, {}
  end
  local A = API()
  if A and A.IterBags then
    local ok = pcall(function()
      for _, _, item in A.IterBags() do
        local id = type(item) == "table" and item.itemID
        if id and not seen[id] then seen[id] = true; out[#out + 1] = id end
      end
    end)
    if ok then return out end
    seen, out = {}, {}
  end
  for bag = 0, 4 do
    for slot = 1, numSlots(bag) do
      local id = slotItemID(bag, slot)
      if id and not seen[id] then seen[id] = true; out[#out + 1] = id end
    end
  end
  return out
end
-- (5.2 EDGE-A) avec le flux des sacs du cœur : un relevé PAR SAC, et seuls les sacs que le jeu dit changés (BAG_UPDATE)
-- sont relus (un butin = un sac, pas les cinq)
local bagIDs = {}
local function readBag(bag)
  local out = {}
  for slot = 1, numSlots(bag) do
    local id = slotItemID(bag, slot)
    if id then out[#out + 1] = id end
  end
  return out
end
local function bagItemIDs()
  local t = (GetTime and GetTime()) or 0
  if bagCache and (M._flow or t - bagCacheAt <= 30) then return bagCache end
  if M._flow and ((C_Container and C_Container.GetContainerItemID) or GetContainerItemID) then
    local seen, out = {}, {}
    local ok = pcall(function()
      for bag = 0, 4 do
        local l = bagIDs[bag]
        if not l then l = readBag(bag) bagIDs[bag] = l end
        for i = 1, #l do local id = l[i] if not seen[id] then seen[id] = true out[#out + 1] = id end end
      end
    end)
    if ok then bagCache, bagCacheAt = out, t return out end
    bagIDs = {}
  end
  bagCache, bagCacheAt = bagItemIDsRaw(), t
  return bagCache
end
--- sacs changés : info.bags = { [sac] = true } (flux du cœur) → seulement eux ; sinon tout
local function bagsChanged(info)
  bagCache = nil
  local b = type(info) == "table" and info.bags or nil
  if type(b) == "table" and next(b) ~= nil then
    for bag in pairs(b) do bagIDs[bag] = nil end
  elseif not (type(info) == "table" and info.equip and not info.delayed) then
    bagIDs = {}
  end
end

-- (5.1 CLEAN) une lecture directe (avant : pcall du cœur à chaque passage — 20 fois par événement de familier)
local function inCombat()
  if InCombatLockdown then return InCombatLockdown() and true or false end
  return (UnitAffectingCombat and UnitAffectingCombat("player")) and true or false
end

-- Réglages (compte) : M.db fourni par le cœur (defaults fusionnés), sinon repli TreeAIDB.modules.Hunter.
-- (4.2 FIX42) aides en plus (barre piège / Feindre la mort, ennemi qui fuit) : coupées par défaut, rien de plus à l'écran
-- (5.1 CLEAN) le module entre dans le profil par défaut sous sa forme légère : familier (mort / absent / mécontent /
-- points de dressage), munitions, aspect DANGEREUX en combat (Guépard / Meute). Les rappels « active le Faucon »,
-- « pose la Marque » avant chaque pull (pullTips) et la barre de tir (bar) sont des options, coupées d'office.
-- (5.1 CLEAN) l'onglet « Chasseur » de l'ancien panneau aussi (la fenêtre TreeAI a sa page Chasseur → Familier, lue
-- dans le jeu) : chaque onglet de plus se recalcule à chaque rendu du panneau
-- (5.2 EDGE-A) voyant de portée, bêtes qui t'apprennent un rang, fuyards appris, écurie lue : allumés pour le chasseur
local DEFAULTS = { enabled = true, bar = false, pullTips = false, trapBar = false, fdTimer = false, fleeAlert = false,
  ammoWarn = 200, tab = false, rangeLight = true, beastTip = true, fleeLearn = true, stablePlan = true, huntTrack = true, buffEnd = true }
local settingsDone
local function settings()
  local d = type(M.db) == "table" and M.db or nil
  if not d then
    local root = _G.TreeAIDB
    if type(root) ~= "table" then return nil end
    root.modules = type(root.modules) == "table" and root.modules or {}
    d = type(root.modules.Hunter) == "table" and root.modules.Hunter or {}
    root.modules.Hunter = d
  end
  -- (5.1 CLEAN) les défauts sont posés une fois par table (avant : la boucle à chaque lecture d'une option)
  if d ~= settingsDone then
    for k, v in pairs(DEFAULTS) do if d[k] == nil then d[k] = v end end
    settingsDone = d
  end
  return d
end

local function opt(k)
  local d = settings()
  if d then return d[k] end
  return DEFAULTS[k]
end

---------------------------------------------------------------------------
-- Suggestions (anti-spam par id)
---------------------------------------------------------------------------
local lastSaid = {}
local function suggest(id, text, prio, every, extra)
  if not opt("enabled") then return end
  local t = now()
  -- même texte redit trop tôt : rien (le cœur garde la ligne) ; texte changé (120 → 30 flèches) : mis à jour tout de suite
  local last = lastSaid[id]
  if last and last.text == text and t - last.at < (every or 30) then return end
  lastSaid[id] = { text = text, at = t }
  -- (5.1 CLEAN) la ligne vit plus longtemps que l'intervalle de rappel (+45 s : le tour de 30 s la redit avant) : elle ne
  -- disparaît plus une seconde pour réapparaître (deux rendus pour rien) ; clear() l'efface dès que c'est réglé
  local o = { cooldown = every or 30, ttl = (every or 30) + 45, module = "Hunter" }
  if type(extra) == "table" then for k, v in pairs(extra) do o[k] = v end end
  if type(M.Suggest) == "function" then
    pcall(M.Suggest, M, id, text, prio or 1, o)          -- id préfixé "Hunter:" par le cœur
  elseif type(TreeAI.Suggest) == "function" then
    pcall(TreeAI.Suggest, TreeAI, "Hunter:" .. id, text, prio or 1, o)
  end
end
local function clear(id)
  -- (5.1 CLEAN) rien dit = rien à effacer (avant : un appel au cœur par ligne possible, à chaque passage)
  if lastSaid[id] == nil then return end
  lastSaid[id] = nil
  if type(M.Clear) == "function" then
    pcall(M.Clear, M, id)
  elseif type(TreeAI.ClearSuggestion) == "function" then
    pcall(TreeAI.ClearSuggestion, TreeAI, "Hunter:" .. id)
  end
end

local function fmtNum(n) local F = TreeAI.Fmt return (F and F.Num) and F.Num(n) or tostring(math.floor((tonumber(n) or 0) + 0.5)) end
local function fmtTime(sec) local F = TreeAI.Fmt return (F and F.Time) and F.Time(sec) or (math.floor((sec or 0) / 60) .. " min") end

---------------------------------------------------------------------------
-- Familier : régime, meilleure nourriture
---------------------------------------------------------------------------
function M:GetDiet()
  local diet = {}
  if not GetPetFoodTypes then return diet end
  local types = { GetPetFoodTypes() }
  if type(types[1]) == "table" then types = types[1] end   -- C_PetInfo.GetPetFoodTypes() rend une table
  for _, t in ipairs(types) do
    local key = DIET_KEYS[tostring(t):lower()]
    if key then diet[key] = true end
  end
  return diet
end

-- Pure : choisit la nourriture. bag = liste d'itemIDs, diet = set, petLevel = nombre.
-- Préfère la moins chère qui donne l'effet plein (>= niv-10), sinon la plus haute mangeable (>= niv-30).
function M.PickFood(bag, diet, petLevel)
  local full, ok
  for _, id in ipairs(bag) do
    local f = FOOD_BY_ID[id]
    if f and diet[f[2]] then
      local lvl = f[3]
      if lvl >= petLevel - 10 then
        if not full or lvl < full[3] then full = f end
      elseif lvl >= petLevel - 30 then
        if not ok or lvl > ok[3] then ok = f end
      end
    end
  end
  local best = full or ok
  return best and best[1] or nil, best and (full and "full" or "partial") or nil
end

local foodMemo = { at = -100 }
function M:BestFood()
  if not (UnitExists and UnitExists("pet")) then return nil end
  local lvl = (UnitLevel and UnitLevel("pet")) or 1
  -- (CLEAN) mémo 20 s : la ligne « Nourris ton familier » et la barre de combat la demandent souvent
  local t = now()
  if foodMemo.lvl == lvl and t - foodMemo.at < 20 then return foodMemo.a, foodMemo.b end
  local a, b = M.PickFood(bagItemIDs(), self:GetDiet(), lvl)
  foodMemo.lvl, foodMemo.at, foodMemo.a, foodMemo.b = lvl, t, a, b
  return a, b
end
--- même choix pour la macro « TAI Familier » (Macros) et la barre de combat : un seul propriétaire
function M:GetBestPetFood() return (self:BestFood()) end

local function dietText(diet)
  local t = {}
  for k in pairs(diet) do t[#t + 1] = DIET_FR[k] or k end
  table.sort(t)
  return #t > 0 and table.concat(t, ", ") or "?"
end

local function itemName(id)
  local n
  if C_Item and C_Item.GetItemNameByID then n = C_Item.GetItemNameByID(id) end
  if not n and GetItemInfo then n = GetItemInfo(id) end
  return n or ("objet " .. id)
end

local MOOD = { [1] = "mécontent", [2] = "content", [3] = "heureux" }
local MOOD_DMG = { [1] = 75, [2] = 100, [3] = 125 }
--- humeur lue au jeu : niveau (1-3), % de dégâts (2e valeur du jeu, sinon la règle 75/100/125), loyauté qui baisse
function M.Mood()
  if not GetPetHappiness then return nil end
  local h, dmg, rate = GetPetHappiness()
  h, dmg, rate = tonumber(_ns(h)), tonumber(_ns(dmg)), tonumber(_ns(rate))
  if not h or not MOOD[h] then return nil end
  if not dmg or dmg <= 0 then dmg = MOOD_DMG[h] end
  return h, dmg, rate
end

local feedSet
local FEED_IDS = { [S.FEED_EFFECT] = true }
-- (5.1 CLEAN) un familier mort disparaît de l'écran peu après : « Appel du familier » échoue alors (« ton familier est
-- mort »). On retient qu'on l'a vu mort jusqu'à ce qu'il revienne vivant, pour conseiller le bon sort.
local function revivePet()
  suggest("petdead", "Ressuscite ton familier : « " .. (spellName(S.REVIVE) or "Ressusciter le familier") .. " » hors combat", 3, 60)
end
function M:CheckPet()
  if not (UnitExists and UnitExists("pet")) then
    if (knows(S.CALL) or M.petDead) and not inCombat() and not (IsMounted and IsMounted())
        and not (UnitOnTaxi and UnitOnTaxi("player")) and not (UnitIsDeadOrGhost and UnitIsDeadOrGhost("player")) then
      if M.petDead and knows(S.REVIVE) then clear("nopet") revivePet()
      elseif knows(S.CALL) then
        clear("petdead")
        suggest("nopet", "Appelle ton familier : « " .. (spellName(S.CALL) or "Appel du familier") .. " »", 1, 300)
      end
    end
    return
  end
  clear("nopet")
  if UnitIsDead and UnitIsDead("pet") then
    M.petDead = true
    revivePet()
    return
  end
  M.petDead = nil
  clear("petdead")
  local happy, dmg, loyaltyRate = M.Mood()
  if not happy then return end
  if happy >= 3 then clear("hungry"); return end
  if inCombat() then return end   -- on ne nourrit pas en combat : la ligne attend la fin du combat
  -- (5.1 CLEAN) l'effet « nourri » n'est lu que s'il change la réponse (familier pas heureux, hors combat)
  feedSet = feedSet or nameSet({ S.FEED_EFFECT })
  if hasAura("pet", "HELPFUL", feedSet, FEED_IDS) then clear("hungry"); return end
  -- une seule ligne « Nourris ton familier » : verbe d'abord, nourriture en clair ; le pourquoi dans l'infobulle
  local food, quality = self:BestFood()
  local what = food and (itemName(food) .. (quality == "partial" and " (un peu faible pour son niveau)" or ""))
  local tip = { ("Humeur : %s, %d %% de ses dégâts (heureux = 125 %%)."):format(MOOD[happy], dmg),
    "Macro « TAI Familier » (panneau Macros) : Ctrl+clic = nourrir avec la bonne nourriture du sac." }
  if not food then tip[#tip + 1] = "Rien de mangeable pour lui dans tes sacs (régime : " .. dietText(self:GetDiet()) .. ")." end
  if happy == 1 or (loyaltyRate and loyaltyRate < 0) then
    tip[#tip + 1] = "Mécontent, il perd de la loyauté : à la longue il peut s'enfuir."
    suggest("hungry", "Nourris ton familier mécontent : " .. (what or "achète de quoi le nourrir"), 3, 45, { tooltip = tip })
  else
    suggest("hungry", "Nourris ton familier (heureux = +25 % de dégâts) : " .. (what or "achète de quoi le nourrir"), 1, 240,
      { tooltip = tip })
  end
end

local function freeTrainingPoints()
  local A = API()
  local free = A and A.PetFreeTrainingPoints and A.PetFreeTrainingPoints()   -- nil = lecture pas fiable
  if free then return free end
  if not GetPetTrainingPoints then return nil end
  local total, used = GetPetTrainingPoints()
  total, used = tonumber(_ns(total)), tonumber(_ns(used))
  -- libres = total − utilisés ; « 0 utilisé » = le total brut (un familier a toujours des techniques) : on se tait
  if total and used and used > 0 and used <= total then return total - used end
  return nil
end
M.FreeTrainingPoints = freeTrainingPoints

--- (4.3.6 V5H) en combat : vie du familier (une lecture, pas de sac) — « Guérison » quand il va tomber
function M:CheckPetHealth()
  if not (inCombat() and UnitExists and UnitExists("pet")) or (UnitIsDead and UnitIsDead("pet")) then clear("petlow") return end
  local hp = tonumber(_ns(UnitHealth and UnitHealth("pet")))
  local mx = tonumber(_ns(UnitHealthMax and UnitHealthMax("pet")))
  if hp and mx and mx > 0 and hp / mx < 0.35 and knows(S.MEND) then
    suggest("petlow", ("Soigne ton familier : « %s » (%d %%)"):format(spellName(S.MEND) or "Guérison du familier",
      math.floor(hp / mx * 100)), 3, 8, { tooltip = "Macro « TAI Familier » : un clic = Guérison du familier." })
  else
    clear("petlow")
  end
end

function M:CheckTraining()
  if inCombat() or not (UnitExists and UnitExists("pet")) then return end
  local free = freeTrainingPoints()
  if free and free > 0 then
    suggest("tp", ("Dépense tes %d points de dressage : « Dressage des bêtes »"):format(free), 1, 900)
  else
    clear("tp")
  end
end

--- techniques de la famille du familier qui ont un rang de plus à son niveau (tables du client Forever,
--- Data/Pets.lua) -> { {name, rank, have, level} } ; nil si le grimoire du familier ne se lit pas (on se tait)
local abilityRaw
local abilityMemo = { at = -100 }
--- techniques du familier à apprendre (mémo 60 s : le grimoire du familier ne change qu'au dressage)
function M.AbilityUpgrades()
  local t = now()
  if t - abilityMemo.at < 60 then return abilityMemo.a, abilityMemo.b end
  local a, b = abilityRaw()
  abilityMemo.at, abilityMemo.a, abilityMemo.b = t, a, b
  return a, b
end
abilityRaw = function()
  local D = TreeAI.Data and TreeAI.Data.Pets
  local F = TreeAI.Finder
  if not (D and F and F.PetKnown and F.FamilyId and UnitExists and UnitExists("pet")) then return nil end
  local known = F.PetKnown()
  if not next(known) then return nil end                    -- grimoire illisible : jamais « rang 0 »
  local fam = D.families and D.families[F.FamilyId(_ns(UnitCreatureFamily and UnitCreatureFamily("pet")))]
  if not fam then return nil end
  local lvl = tonumber(UnitLevel and UnitLevel("pet")) or 1
  local out = {}
  for _, name in ipairs(fam.learn or {}) do
    local a = D.abilities and D.abilities[name]
    local best, at = 0, nil
    for r, l in ipairs(a and a.lv or {}) do if l > 0 and l <= lvl then best, at = r, l end end
    local have = known[name] or 0
    if best > have then out[#out + 1] = { name = name, rank = best, have = have, level = at } end
  end
  return out, fam.n
end

---------------------------------------------------------------------------
-- Munitions, carquois
---------------------------------------------------------------------------
-- Renvoie infos munitions : equipped (nombre), kind ("arrow"/"bullet"/nil), total compatible, mismatch, quiver
local ammoRaw
local ammoMemo = { at = -100 }
--- (CLEAN) une lecture partagée par passage (Chasseur + barre de combat la demandent dans la même seconde)
function M:AmmoInfo()
  local t = now()
  if ammoMemo.info and t - ammoMemo.at < 1.5 and t >= ammoMemo.at then return ammoMemo.info end
  -- (5.1 CLEAN) hors combat, avec le flux des sacs du cœur : rien ne change sans lui (M:OnBagsChanged remet à zéro)
  if ammoMemo.info and ammoMemo.ooc and M._flow and not inCombat() then return ammoMemo.info end
  local info = ammoRaw()
  ammoMemo.info, ammoMemo.at = info.kind and info or nil, t   -- sans arme à distance lue : pas gardé (arc équipé à l'instant)
  ammoMemo.ooc = not inCombat()
  return info
end
local quiverMemo = { at = -1e9 }
ammoRaw = function()
  local info = { equipped = 0, total = 0, kind = nil, mismatch = false, quiver = false, needs = false }
  local ranged = GetInventoryItemID and GetInventoryItemID("player", 18)
  local cls, sub = itemInstant(ranged)
  if cls == 2 and (sub == 2 or sub == 18) then info.kind = "arrow"
  elseif cls == 2 and sub == 3 then info.kind = "bullet" end
  info.needs = info.kind ~= nil
  local ammoID = GetInventoryItemID and GetInventoryItemID("player", 0)
  if ammoID then
    info.equipped = (GetInventoryItemCount and GetInventoryItemCount("player", 0)) or itemCount(ammoID)
    local _, asub = itemInstant(ammoID)
    if info.kind and asub and ((info.kind == "arrow" and asub ~= 2) or (info.kind == "bullet" and asub ~= 3)) then
      info.mismatch = true
    end
  end
  local want = info.kind == "arrow" and 2 or (info.kind == "bullet" and 3) or nil
  if want then
    for _, id in ipairs(bagItemIDs()) do
      local c, s = itemInstant(id)
      if c == 6 and s == want then info.total = info.total + itemCount(id) end
    end
  end
  -- (5.2 EDGE-A) carquois : relu au plus toutes les 60 s (les sacs équipés changent rarement ; avant : à chaque butin)
  local t = now()
  if quiverMemo.v == nil or t - quiverMemo.at > 60 or t < quiverMemo.at then
    local q = false
    local toInv = (C_Container and C_Container.ContainerIDToInventoryID) or ContainerIDToInventoryID
    for bag = 1, 4 do
      local inv = toInv and toInv(bag)
      local bid = inv and GetInventoryItemID and GetInventoryItemID("player", inv)
      if bid and itemInstant(bid) == 11 then q = true end
    end
    quiverMemo.v, quiverMemo.at = q, t
  end
  info.quiver = quiverMemo.v
  return info
end

--- munitions tirées par heure de jeu, mesurées par Stats (au moins 10 min) -> par heure, minutes mesurées ; nil sinon
function M.AmmoRate()
  local St = TreeAI.Stats
  if not (St and St.PerHour) then return nil end
  local ok, ph = pcall(St.PerHour, St, "ammo")
  ph = ok and tonumber(ph) or nil
  if not ph or ph < 20 then return nil end
  local played = St.Get and tonumber((select(2, pcall(St.Get, St, "played")))) or nil
  return ph, played
end

function M:CheckAmmo()
  local a = self:AmmoInfo()
  M.lastAmmo = a
  if not a.needs then return end
  local word = a.kind == "arrow" and "flèches" or "balles"
  if a.mismatch then
    suggest("ammotype", "Change de munitions : ton arme tire des " .. word, 3, 30,
      { tooltip = "Macro « TAI Munitions » (panneau Macros) : un clic équipe les bonnes." })
  else
    clear("ammotype")
  end
  local rate = M.AmmoRate()
  local left = rate and a.total / rate * 3600 or nil
  local tip = rate and ("À ton rythme : %s %s par heure de jeu (mesuré par Stats)."):format(fmtNum(rate), word) or nil
  if a.equipped == 0 and a.total > 0 then
    suggest("ammo", "Équipe tes " .. word .. " : l'emplacement de munitions est vide", 3, 20,
      { tooltip = "Macro « TAI Munitions » (panneau Macros) : un clic les équipe." })
  elseif a.total == 0 and a.equipped == 0 then
    suggest("ammo", "Achète des " .. word .. " : tu n'en as plus", 3, 30,
      { tooltip = "Chez un marchand : la barre de combat propose l'achat d'un clic." })
  elseif a.total < 50 then
    suggest("ammo", ("Rachète des %s vite : plus que %d"):format(word, a.total), 3, 60, { tooltip = tip })
  elseif a.total < (tonumber(opt("ammoWarn")) or 200) or (left and left < 1800) then
    suggest("ammo", ("Munitions basses : %s %s%s"):format(fmtNum(a.total), word,
      left and (", ≈ " .. fmtTime(left) .. " de jeu") or ""), 2, 300, { tooltip = tip })
  else
    clear("ammo")
  end
end

---------------------------------------------------------------------------
-- Aspects, Marque du chasseur (en combat, et juste avant un pull)
---------------------------------------------------------------------------
local function hostileTarget()
  return UnitExists and UnitExists("target") and UnitCanAttack and UnitCanAttack("player", "target")
    and not (UnitIsDead and UnitIsDead("target")) and not (UnitIsPlayer and UnitIsPlayer("target"))
end

-- (4.4 SMART) auras du joueur relues seulement si elles ont changé (UNIT_AURA « player » → auraGen) ou au plus toutes les
-- 5 s ; ensembles de noms d'aspects gardés (avant : 2 ensembles refaits + 2 parcours des auras à chaque cible / aura)
local aspectMemo = { gen = -1, at = -1e9 }
local auraGen = 0
function M.AuraChanged() auraGen = auraGen + 1 end
function M:CheckAspect()
  -- (5.1 CLEAN) rappels coupés : seul l'aspect dangereux EN COMBAT compte — hors combat, aucune lecture
  if not opt("pullTips") and not inCombat() then clear("aspect") return end
  local anyKnown = false
  for _, id in ipairs(COMBAT_ASPECTS) do if knows(id) then anyKnown = true end end
  if not anyKnown then return end
  local am, t = aspectMemo, now()
  if am.gen ~= auraGen or t - am.at >= 5 or t < am.at then
    if not am.cset or t - am.at >= 30 then am.cset, am.tset = nameSet(COMBAT_ASPECTS), nameSet(TRAVEL_ASPECTS) end
    am.combatOn = hasAura("player", "HELPFUL", am.cset)
    am.travelOn, am.travelName = hasAura("player", "HELPFUL", am.tset)
    am.gen, am.at = auraGen, t
  end
  local combatOn, travelOn, travelName = am.combatOn, am.travelOn, am.travelName
  local best = knows(S.HAWK) and spellName(S.HAWK) or spellName(S.MONKEY)
  local tips = opt("pullTips") and true or false
  if inCombat() then
    if travelOn then
      suggest("aspect", "Change d'aspect : « " .. travelName .. " » en combat = hébété à chaque coup", 3, 10)
    elseif tips and combatOn == false and travelOn == false then   -- nil = auras masquées par le jeu : on ne sait pas, on se tait
      suggest("aspect", "Active « " .. (best or "Aspect du faucon") .. " » (Singe si ça tape au corps à corps)", 2, 25)
    else
      clear("aspect")
    end
  elseif tips and combatOn == false and travelOn == false and hostileTarget() and not (UnitAffectingCombat and UnitAffectingCombat("target")) then
    suggest("aspect", "Active « " .. (best or "Aspect du faucon") .. " » avant le pull", 2, 60,
      { tooltip = "Macro « TAI Aspects » (panneau Macros) : clic = Faucon, Maj = Guépard pour voyager." })
  else
    clear("aspect")   -- hors combat en Guépard / Meute : normal, la ligne de combat s'efface
  end
end

local markedGUID
function M:CheckMark()
  if not opt("pullTips") then clear("mark") return end
  if inCombat() or not knows(S.MARK) or not hostileTarget() then clear("mark") return end
  if UnitAffectingCombat and UnitAffectingCombat("target") then return end
  local guid = UnitGUID and pub(UnitGUID("target"))
  local cls = UnitClassification and pub(UnitClassification("target")) or "normal"
  local big = cls == "elite" or cls == "rareelite" or cls == "worldboss" or cls == "rare"
  if not big then clear("mark") return end
  if guid and guid == markedGUID then return end
  if hasAura("target", "HARMFUL", nameSet({ S.MARK }), MARK_IDS) then markedGUID = guid clear("mark") return end
  suggest("mark", "Pose « " .. (spellName(S.MARK) or "Marque du chasseur") .. " » avant le pull : " ..
    (cls == "rare" and "c'est un rare" or "c'est un élite"), 1, 15,
    { tooltip = "Macro « TAI Marque » (panneau Macros) : marque puis envoie le familier." })
end

---------------------------------------------------------------------------
-- Pièges : barre « posé · recharge » ; Feindre la mort réussi → piège
---------------------------------------------------------------------------
local trapNames
local function isTrap(id)
  if not trapNames then
    trapNames = {}
    for k in pairs(TRAP_FB) do trapNames[k] = true end
    for _, i in ipairs(TRAPS) do local n = spellName(i) if n then trapNames[n] = true end end
  end
  local n = id and spellName(id)
  return n and trapNames[n] and n or nil
end
M.IsTrap = isTrap

local trap        -- { name, placed, armedUntil, cdUntil, fight } (fight = un combat a commencé depuis)
local trapBar
local TRAP_LIFE, TRAP_CD = 60, 15   -- Classic : un piège reste 1 min ; recharge commune de 15 s

--- texte de la barre (pur) : jamais « déclenché » (illisible en combat sur Forever), seulement ce qu'on sait
function M.TrapText(tr, t)
  if not tr then return nil end
  local cd = tr.cdUntil and math.max(0, math.ceil(tr.cdUntil - t)) or 0
  local cdTxt = cd > 0 and ("recharge %d s"):format(cd) or "pièges prêts"
  if tr.fight then return "Pièges : " .. cdTxt end
  local left = math.max(0, math.ceil(tr.armedUntil - t))
  return ("%s posé : %d s au plus · %s"):format(tr.name, left, cdTxt)
end

local function buildTrapBar(fd)
  if trapBar or not CreateFrame or not (opt("trapBar") or (fd and opt("fdTimer"))) then return trapBar end
  local f = CreateFrame("StatusBar", nil, UIParent)
  if f.SetClampedToScreen then f:SetClampedToScreen(true) end
  f:SetSize(190, 12)
  f:SetPoint("CENTER", UIParent, "CENTER", 0, -178)
  if f.SetStatusBarTexture then f:SetStatusBarTexture("Interface\\TargetingFrame\\UI-StatusBar") end
  if f.SetStatusBarColor then f:SetStatusBarColor(0.3, 0.7, 1) end
  f:SetMinMaxValues(0, TRAP_LIFE)
  f.text = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  f.text:SetPoint("CENTER", f, "CENTER")
  if TreeAI.Theme then TreeAI.Theme:Skin(f, "bar"); TreeAI.Theme:Font(f.text, "S") end
  if TreeAI.RegisterMovable then pcall(TreeAI.RegisterMovable, TreeAI, f, "huntertrap", "Barre de piège (chasseur)") end
  local acc = 0
  f:SetScript("OnUpdate", function(_, el) acc = acc + (el or 0) if acc >= 0.2 then acc = 0 M:TrapTick() end end)
  f:Hide()
  trapBar = f
  return f
end

-- (4.2 FIX42) Feindre la mort : recharge de 30 s (Classic), affichée dans la même petite barre (option, coupée par
-- défaut). Lue seulement quand le jeu donne le n° du sort (hors restriction « cast ») : rien n'est deviné.
local FD_CD = 30
local fdCdUntil = 0
function M.FDLeft(t) local l = fdCdUntil - (t or now()) return l > 0 and l or 0 end
function M.FDText(t)
  local l = M.FDLeft(t)
  return l > 0 and ("Feindre la mort : prêt dans %d s"):format(math.ceil(l)) or nil
end
function M:TrapTick()
  local t = now()
  local fdTxt = opt("fdTimer") and M.FDText(t) or nil
  if trap then
    local armedOver = trap.fight or t > trap.armedUntil
    if armedOver and t > (trap.cdUntil or 0) then trap = nil end
  end
  local trapTxt = (trap and opt("trapBar")) and M.TrapText(trap, t) or nil
  if not (trapTxt or fdTxt) then if trapBar and trapBar:IsShown() then trapBar:Hide() end return end
  if trapBar then
    if trapTxt then
      trapBar:SetMinMaxValues(0, TRAP_LIFE)
      trapBar:SetValue(trap.fight and 0 or math.max(0, trap.armedUntil - t))
    else
      trapBar:SetMinMaxValues(0, FD_CD)
      trapBar:SetValue(M.FDLeft(t))
    end
    trapBar.text:SetText(trapTxt and fdTxt and (trapTxt .. " · " .. fdTxt:gsub("^Feindre la mort", "FM")) or trapTxt or fdTxt)
    if not trapBar:IsShown() then trapBar:Show() end
  end
end
function M:OnFeign()
  local t = now()
  fdCdUntil = t + FD_CD
  if opt("fdTimer") then buildTrapBar(true) M:TrapTick() end
end

function M:OnTrapCast(name)
  local t = now()
  trap = { name = name, placed = t, armedUntil = t + TRAP_LIFE, cdUntil = t + TRAP_CD }
  if opt("trapBar") then buildTrapBar() end
  M:TrapTick()
end
function M.Trap() return trap end

local fdAt = nil
--- Feindre la mort a VRAIMENT marché quand le jeu te sort du combat juste après (résisté = tu restes en combat)
function M:OnLeaveCombat()
  if fdAt and now() - fdAt <= 2 and knows(S.FREEZING) then
    local cdLeft = trap and trap.cdUntil and (trap.cdUntil - now()) or 0
    if cdLeft <= 1 then
      suggest("fd", "Feindre la mort a marché : pose ton piège maintenant", 2, 10,
        { ttl = 8, tooltip = "Macro « TAI Feindre » (panneau Macros) : 2e clic = Piège givrant à tes pieds." })
    end
  end
  fdAt = nil
end

-- (4.2 FIX42) « Ennemi qui fuit » (option, coupée par défaut) : en Classic, un humanoïde à bout de vie s'enfuit et
-- ramène ses amis ; le jeu l'annonce par une émote de monstre (« … tente de fuir … »). Lue seulement quand le texte
-- est lisible (sur Forever, la restriction « chat » peut la rendre secrète : alors rien, jamais deviné).
local FLEE_WORDS = { "fuir", "enfuir", "s'enfuit", "panique", "flee", "run away", "runs away" }
function M.IsFleeText(txt)
  if type(txt) ~= "string" then return false end
  local l = txt:lower()
  for _, w in ipairs(FLEE_WORDS) do if l:find(w, 1, true) then return true end end
  return false
end
function M:OnMonsterEmote(text, who, ...)
  text, who = _ns(text), _ns(who)
  if not M.IsFleeText(text) then return end
  -- (5.2 EDGE-A) fuyards appris : le GUID de l'émetteur (12e champ, secret pendant un boss : alors rien) → n° de PNJ
  if opt("fleeLearn") then
    local guid = _ns((select(10, ...)))
    if type(guid) == "string" then M.LearnFlee(guid, who) end
  end
  if not (opt("fleeAlert") and inCombat()) then return end
  local name = type(who) == "string" and who ~= "" and who or nil
  local tgt = UnitName and _ns(UnitName("target"))
  if name and type(tgt) == "string" and tgt ~= name then return end   -- un autre que ta cible : pas ton affaire
  local what = knows(S.CONC) and "Trait de choc" or "achève-le"
  suggest("flee", ("« %s » s'enfuit : %s avant qu'il ramène des amis"):format(name or "ta cible", what), 2, 8, { ttl = 6 })
end

---------------------------------------------------------------------------
-- (5.2 EDGE-A) Voyant de portée en combat : « À portée de tir », « ZONE MORTE : recule de 3 pas », « Au contact :
-- Coupure d'ailes », et « Familier hors de portée de Guérison du familier ». C_Spell.IsSpellInRange est documentée
-- SANS drapeau secret (lisible en combat, contrairement à CheckInteractDistance, retirée pour ça) : Tir automatique
-- (75) et Attaque du raptor / Coupure d'ailes (2973 / 2974). Zone morte = rien ne porte, et seulement juste après
-- « au contact » (la cible était à moins de 5 m : elle ne peut pas être à plus de 35 m) ; une réponse ambiguë (de
-- « à portée » à « rien ne porte » : trop près ou trop loin ?) ou illisible (nil, secrète) = voyant caché, jamais
-- deviné. Portée minimale du tir lue dans le jeu (C_Spell.GetSpellInfo(75).minRange) : 0 = pas de zone morte sur
-- ce client, alors jamais « zone morte ». Minuteur de 0,2 s seulement en combat contre une cible hostile ; le cadre
-- est construit hors combat, en combat seuls le texte, la couleur et la transparence changent.
---------------------------------------------------------------------------
local RL = { state = nil, pet = false, frame = nil, ticker = nil, minRange = nil, sampled = false, same = 0, n = 0 }
M._range = RL
M.RANGE_TEXT = { shoot = "À portée de tir", dead = "ZONE MORTE : recule de 3 pas", melee = "Au contact : %s",
  pet = "Familier hors de portée de Guérison du familier" }
local RANGE_RGB = { shoot = { 0.45, 0.9, 0.45 }, dead = { 1, 0.3, 0.25 }, melee = { 1, 0.72, 0.2 } }
--- portée d'un sort sur une unité : true / false, nil = inconnu (sort absent, cible invalide, valeur secrète)
-- (lecture brute, sans pcall : le pas du voyant tourne déjà dans UN pcall) fonction du client et ses arguments, posés
-- au début de chaque combat : C_Spell.IsSpellInRange(n°) (Forever), sinon IsSpellInRange(nom) (anciens clients)
local function rangeRaw(id, unit)
  local fn = RL.fn
  if not fn then return nil end
  local v
  if RL.byName then
    local n = RL.names[id]
    if not n then return nil end
    v = fn(n, unit)
  else
    v = fn(id, unit)
  end
  local f = RL.isSecret
  if f and f(v) then RL.secret = true return nil end
  if v == nil then return nil end
  if v == true or v == 1 then return true end
  if v == false or v == 0 then return false end
  return nil
end
local function rangeSetup()
  local CS = _G.C_Spell
  RL.isSecret = rawget(_G, "issecretvalue") or false
  if CS and CS.IsSpellInRange then RL.fn, RL.byName = CS.IsSpellInRange, false
  elseif IsSpellInRange then
    RL.fn, RL.byName = IsSpellInRange, true
    RL.names = { [S.AUTO] = spellName(S.AUTO), [2973] = spellName(2973), [2974] = spellName(2974), [S.MEND] = spellName(S.MEND) }
  else RL.fn = nil end
end
--- portée d'un sort sur une unité : true / false, nil = inconnu (sort absent, cible invalide, valeur secrète)
local function spellInRange(id, unit)
  if RL.fn == nil then rangeSetup() end
  if RL.byName and not RL.names[id] then RL.names[id] = spellName(id) end
  local ok, v = pcall(rangeRaw, id, unit)
  if ok then return v end
  return nil
end
M.SpellInRange = spellInRange
--- état du voyant (pur) : shoot / melee = réponses de portée (true / false / nil), prev = état précédent,
--- hasMin = false si le tir n'a pas de portée minimale sur ce client → "shoot" | "melee" | "dead" | nil (caché)
function M.RangeState(shoot, melee, prev, hasMin)
  if shoot == true then return "shoot" end
  if melee == true then return "melee" end
  if shoot == nil or melee == nil or hasMin == false then return nil end
  if prev == "melee" or prev == "dead" then return "dead" end
  return nil
end
--- portée minimale du Tir automatique sur ce client (lue une fois, hors combat) : nombre, ou nil si illisible
local function readMinRange()
  if RL.minRange ~= nil or inCombat() then return RL.minRange end
  local CS = _G.C_Spell
  if CS and CS.GetSpellInfo then
    local ok, info = pcall(CS.GetSpellInfo, S.AUTO)
    if ok and type(info) == "table" then
      local mn, mx = _ns(info.minRange), _ns(info.maxRange)
      if type(mn) == "number" then RL.minRange, RL.maxRange = mn, mx end
    end
  end
  return RL.minRange
end
M.ReadMinRange = readMinRange
--- la première lecture en combat est gardée pour le rapport d'erreurs (TreeAIDB.diag.range) : secrète ou lisible
local function noteSample(v)
  if RL.sampled then return end
  RL.sampled = true
  local db = _G.TreeAIDB
  if type(db) ~= "table" then return end
  db.diag = type(db.diag) == "table" and db.diag or {}
  db.diag.range = { at = (time and time()) or 0, secret = RL.secret and true or false, value = tostring(v),
    minRange = RL.minRange, maxRange = RL.maxRange }
end
local function buildRangeFrame()
  if RL.frame or not CreateFrame or inCombat() then return RL.frame end
  local f = CreateFrame("Frame", nil, UIParent)
  if f.SetClampedToScreen then f:SetClampedToScreen(true) end
  f:SetSize(220, 30)
  f:SetPoint("CENTER", UIParent, "CENTER", 0, -132)
  if f.EnableMouse then f:EnableMouse(false) end
  f.text = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
  f.text:SetPoint("TOP", f, "TOP", 0, 0)
  f.pet = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  f.pet:SetPoint("TOP", f.text, "BOTTOM", 0, -2)
  if TreeAI.Theme then pcall(TreeAI.Theme.Font, TreeAI.Theme, f.text, "M") pcall(TreeAI.Theme.Font, TreeAI.Theme, f.pet, "S") end
  if TreeAI.RegisterMovable then pcall(TreeAI.RegisterMovable, TreeAI, f, "hunterrange", "Voyant de portée (chasseur)") end
  f:Hide()
  RL.frame = f
  return f
end
M.BuildRangeFrame = buildRangeFrame
local function meleeName() return (knows(2974) and spellName(2974)) or spellName(2973) or "Attaque du raptor" end
local function showRange(state, petFar)
  local f = RL.frame
  if state == RL.state and petFar == RL.pet then return end
  RL.state, RL.pet = state, petFar
  if not f then return end
  if not state and not petFar then f:Hide() return end
  if state then
    local c = RANGE_RGB[state]
    f.text:SetText(state == "melee" and M.RANGE_TEXT.melee:format(meleeName()) or M.RANGE_TEXT[state])
    f.text:SetTextColor(c[1], c[2], c[3])
  else
    f.text:SetText("")
  end
  f.pet:SetText(petFar and M.RANGE_TEXT.pet or "")
  if f.SetAlpha then f:SetAlpha(state == "dead" and 1 or 0.85) end
  f:Show()
end
--- un pas du voyant (minuteur de 0,2 s, combat seulement). Le moins de lectures possible : la cible est jugée
--- hostile au changement de cible (M.RangeTarget) ; ici la portée du tir, celle du corps à corps seulement quand le
--- tir ne porte pas, et une fois par seconde « cible morte ? » et le familier.
function M.RangeTick()
  local n = RL.n + 1
  RL.n = n
  -- même état depuis 1 s et tu ne bouges pas : une lecture par seconde ; tu bouges (tu recules pour sortir du contact)
  -- ou l'état change : toutes les 0,2 s
  local slow = n % 15 == 8   -- toutes les 3 s, décalé des lectures : cible morte ? familier à portée ?
  if slow and ((UnitIsDead and UnitIsDead("target")) or not M.enabled) then return M.RangeStop() end
  if RL.same >= 5 and not M.moving and n % 5 ~= 1 and not slow then return end
  local shoot = rangeRaw(75, "target")
  local melee = false
  if shoot ~= true then
    melee = rangeRaw(2973, "target")
    if melee ~= true and RL.wingClip then
      local wc = rangeRaw(2974, "target")
      if wc == true then melee = true elseif melee == nil then melee = wc end
    end
  end
  if not RL.sampled then noteSample(shoot) end
  local state = M.RangeState(shoot, melee, RL.prev, RL.hasMin)
  if state then RL.prev = state elseif shoot == false and melee == false then RL.prev = "gap" end
  local petFar = RL.pet
  if slow and RL.mend then
    petFar = false
    if UnitExists and UnitExists("pet") and not (UnitIsDead and UnitIsDead("pet")) then petFar = rangeRaw(S.MEND, "pet") == false end
  end
  if state ~= RL.state or petFar ~= RL.pet then RL.same = 0 showRange(state, petFar) elseif not slow then RL.same = RL.same + 1 end
end
local function rangeTickSafe()
  local ok, err = pcall(M.RangeTick)
  if not ok and TreeAI._errorHook then pcall(TreeAI._errorHook, err, "Hunter:portée") end
end
function M.RangeStart()
  if RL.ticker or not opt("rangeLight") or not RL.frame then return end
  -- cible attaquable et vivante (un joueur ennemi aussi : la zone morte vaut contre lui)
  if not (UnitCanAttack and UnitCanAttack("player", "target")) or (UnitIsDead and UnitIsDead("target")) then return end
  local CT = _G.C_Timer
  if not (CT and CT.NewTicker) then return end
  -- (pas de lecture rapide au début : la bête qui charge traverse la zone morte sans que tu y puisses rien ; tes
  -- déplacements et chaque changement d'état repassent à 0,2 s)
  RL.prev, RL.n, RL.pet, RL.same = nil, 0, false, 5
  -- lu au plus toutes les 10 min (pas à chaque combat) : Coupure d'ailes, Guérison du familier, fonction de portée
  local t = now()
  if not RL.knownAt or t - RL.knownAt > 600 or t < RL.knownAt then
    RL.knownAt = t
    RL.wingClip, RL.mend = knows(2974), knows(S.MEND)
    rangeSetup()
  end
  local mn = RL.minRange
  RL.hasMin = nil
  if type(mn) == "number" and mn <= 0 then RL.hasMin = false end
  RL.ticker = CT.NewTicker(0.2, rangeTickSafe)
end
function M.RangeStop()
  if RL.ticker then pcall(RL.ticker.Cancel, RL.ticker) end
  RL.ticker, RL.prev = nil, nil
  showRange(nil, false)
end
--- cible changée / entrée en combat : contre une cible hostile = minuteur ; hors combat = voyant éteint. Minuteur déjà
--- lancé : la nouvelle cible repart sans historique (une cible amie ne « porte » pas : voyant caché au pas suivant)
function M.RangeTarget(fight)
  if not opt("rangeLight") then return end
  if fight == nil then fight = inCombat() end
  if not fight then if RL.ticker or RL.state or RL.pet then M.RangeStop() end return end
  if RL.ticker then   -- la cible suivante : sans historique ; une cible qu'on ne peut pas attaquer éteint le voyant
    RL.prev, RL.same, RL.n = nil, 5, 0
    if not (UnitCanAttack and UnitCanAttack("player", "target")) then M.RangeStop() end
    return
  end
  M.RangeStart()
end

---------------------------------------------------------------------------
-- (5.2 EDGE-A) Mémoire du chasseur (compte : TreeAIDB.learn, bornée) : ce qu'une bête apprend VRAIMENT (Connaissance
-- des bêtes), les monstres qui fuient à bas PV (émote du jeu, n° de PNJ lu dans son GUID).
---------------------------------------------------------------------------
local function learnDB(key)
  local db = _G.TreeAIDB
  if type(db) ~= "table" then return nil end
  if type(db.learn) ~= "table" then db.learn = { v = 1 } end   -- même forme que l'export (v = 1) : jamais effacée par lui
  local t = db.learn[key]
  if type(t) ~= "table" then t = {} db.learn[key] = t end
  return t
end
M.LearnDB = learnDB
--- garde au plus `cap` entrées (la plus ancienne, champ `at`, part)
local function capTable(t, cap)
  local n, old, oldAt = 0, nil, nil
  for k, e in pairs(t) do
    n = n + 1
    local at = type(e) == "table" and tonumber(e.at) or 0
    if not oldAt or at < oldAt then old, oldAt = k, at end
  end
  if n > cap and old ~= nil then t[old] = nil end
end
local function npcOf(guid)
  if type(guid) ~= "string" or _ns(guid) == nil then return nil end
  return tonumber(guid:match("^Creature%-%d+%-%d+%-%d+%-%d+%-(%d+)") or guid:match("^Vehicle%-%d+%-%d+%-%d+%-%d+%-(%d+)"))
end
M.NpcOf = npcOf
local function pets() return TreeAI.Data and TreeAI.Data.Pets or nil end
local function epoch() return (time and time()) or 0 end

-- techniques du familier actif (grimoire du familier, via Chercher) : gardées 30 s, relues quand le familier change
local petKnownMemo = { at = -100 }
local function petKnown()
  local t = now()
  if petKnownMemo.v and t - petKnownMemo.at < 30 and t >= petKnownMemo.at then return petKnownMemo.v, petKnownMemo.learn end
  local F = TreeAI.Finder
  local v = {}
  if F and F.PetKnown and UnitExists and UnitExists("pet") then
    local ok, r = pcall(F.PetKnown)
    if ok and type(r) == "table" then v = r end
  end
  petKnownMemo.v, petKnownMemo.at = v, t
  -- ce que la famille du familier peut apprendre (un loup n'apprend jamais Griffe) ; nil = pas de familier lu
  local D, fam = pets(), UnitCreatureFamily and UnitExists and UnitExists("pet") and _ns(UnitCreatureFamily("pet")) or nil
  local fid = (F and F.FamilyId and type(fam) == "string") and F.FamilyId(fam) or nil
  local fl = D and fid and D.families and D.families[fid]
  local set = nil
  if fl then set = {} for _, n in ipairs(fl.learn or {}) do set[n] = true end end
  petKnownMemo.learn = set
  return v, set
end
M.PetKnownMemo = petKnown
local function petLearnable() petKnown() return petKnownMemo.learn end

--- ce qu'apprend la bête n° npc : liste { {technique, rang} }, source "lore" (vérifié, Connaissance des bêtes) |
--- "data" (liste Classic écrite à la main, approximative : « à vérifier ») | nil (inconnu : on ne devine pas)
function M.TeachOf(npc)
  local L = learnDB("beasts")
  local e = L and npc and L[npc]
  if type(e) == "table" and type(e.teach) == "table" and #e.teach > 0 then return e.teach, "lore" end
  local D = pets()
  if not (D and npc) then return nil end
  if not M._beastIdx then
    M._beastIdx = {}
    for _, b in ipairs(D.beasts or {}) do if b.npc then M._beastIdx[b.npc] = b end end
  end
  local b = M._beastIdx[npc]
  if b and type(b.teach) == "table" and b.teach[1] then return { { b.teach[1], tonumber(b.teach[2]) or 1 } }, "data" end
  return nil
end
--- ligne d'infobulle (pure) : teach, src, known = { [technique] = rang }, learnable = techniques de la famille de ton
--- familier (nil = inconnue) → texte, gain (un rang que ton familier n'a pas et qu'il peut apprendre)
function M.TeachText(teach, src, known, learnable)
  if type(teach) ~= "table" or #teach == 0 then return nil end
  local parts, gain = {}, false
  for _, t in ipairs(teach) do
    local have = (known or {})[t[1]] or 0
    if t[2] > have and (not learnable or learnable[t[1]]) then
      gain = true
      parts[#parts + 1] = have > 0 and ("%s %d (tu as %d)"):format(t[1], t[2], have) or ("%s %d (nouveau)"):format(t[1], t[2])
    else
      parts[#parts + 1] = ("%s %d"):format(t[1], t[2])
    end
  end
  return "Apprivoisable : " .. table.concat(parts, " · ") .. (src == "lore" and " · vérifié" or " · à vérifier"), gain
end
--- bête apprivoisable sous `unit` ? → npc, n° de famille, niveau (hors combat ; sinon nil)
local function tameable(unit, guid)
  local fam = UnitCreatureFamily and _ns(UnitCreatureFamily(unit))
  if type(fam) ~= "string" or inCombat() or (UnitPlayerControlled and UnitPlayerControlled(unit)) then return nil end
  local F = TreeAI.Finder
  local fid = (F and F.FamilyId) and F.FamilyId(fam) or nil
  if not fid then return nil end
  return npcOf(guid or (UnitGUID and UnitGUID(unit))), fid, tonumber(_ns(UnitLevel and UnitLevel(unit))) or 0
end

-- fuyards : learn.flee[npc] = { n, f (a fui), k (tué sans fuir), at }
local fled, fledN = {}, 0   -- [GUID] = moment (session) : cet exemplaire a fui, son kill ne compte pas « sans fuir »
function M.FleeHint(npc)
  local L = learnDB("flee")
  local e = L and npc and L[npc]
  if type(e) ~= "table" then return nil end
  local f, k = tonumber(e.f) or 0, tonumber(e.k) or 0
  if f < 2 or f / (f + k) < 0.3 then return nil end
  local what = knows(S.CONC) and "Trait de choc vers 25 %" or "achève-le vite vers 25 %"
  return ("Fuit (%d fois sur %d) : %s"):format(f, f + k, what)
end
function M.LearnFlee(guid, name)
  if not opt("fleeLearn") then return end
  local npc = npcOf(guid)
  if not npc or fled[guid] then return end
  if fledN > 200 then fled, fledN = {}, 0 end
  fled[guid], fledN = now(), fledN + 1
  local L = learnDB("flee")
  if not L then return end
  local e = L[npc]
  if type(e) ~= "table" then e = { f = 0, k = 0 } L[npc] = e capTable(L, 300) end
  e.f, e.at = (tonumber(e.f) or 0) + 1, epoch()
  if type(name) == "string" and name ~= "" then e.n = TreeAI.Cut and TreeAI.Cut(name, 40) or name end
  if TreeAI.UnitTipsChanged then pcall(TreeAI.UnitTipsChanged, TreeAI) end
end
--- un monstre est mort (Detect, message d'XP : nom seul) : « tué sans fuir » si c'est un fuyard connu qui n'a pas fui
function M.OnKillFlee(name)
  if not opt("fleeLearn") or type(name) ~= "string" then return end
  local L = learnDB("flee")
  if not (L and next(L)) then return end
  local guid = UnitGUID and _ns(UnitGUID("target"))
  local tname = UnitName and _ns(UnitName("target"))
  local npc = (tname == name) and npcOf(guid) or nil
  if not npc then for id, e in pairs(L) do if type(e) == "table" and e.n == name then npc = id break end end end
  local e = npc and L[npc]
  if type(e) ~= "table" or (guid and tname == name and fled[guid]) then return end
  e.k = (tonumber(e.k) or 0) + 1
end

-- infobulle d'une unité (crochet unique du cœur, réponse gardée 3 s, hors combat) : bête qui t'apprend un rang + fuyard
function M.UnitTip(unit, guid)
  if not M.enabled then return nil end
  if opt("huntTrack") then M.LearnType(unit, guid) end
  local lines, r, g, b = {}, 0.6, 0.85, 1
  if opt("beastTip") then
    local npc, fid = tameable(unit, guid)
    if fid then
      local teach, src = M.TeachOf(npc)
      local txt, gain = M.TeachText(teach, src, petKnown(), petLearnable())
      if txt then lines[#lines + 1] = txt if not gain then r, g, b = 0.7, 0.7, 0.7 end end
    end
  end
  if opt("fleeLearn") then
    local h = M.FleeHint(npcOf(guid))
    if h then lines[#lines + 1] = h end
  end
  if #lines == 0 then return nil end
  return table.concat(lines, "\n"), r, g, b
end

-- patte sur la barre de nom (rang que ton familier n'a pas) et « fuit » ; jamais en combat (barres protégées)
local badges = {}
M._badges = badges
local function plateBadge(unit)
  local NP = _G.C_NamePlate
  local plate
  if NP and NP.GetNamePlateForUnit then local ok, p = pcall(NP.GetNamePlateForUnit, unit) if ok then plate = p end end
  local f = badges[unit]
  if type(plate) ~= "table" or inCombat() or not CreateFrame or (TreeAI.FrameLocked and TreeAI:FrameLocked(plate, f)) then return nil end
  if not f then
    f = CreateFrame("Frame", nil, UIParent)
    if f.EnableMouse then f:EnableMouse(false) end
    f:SetSize(14, 14)
    f.icon = f:CreateTexture(nil, "OVERLAY")
    f.icon:SetAllPoints(f)
    f.icon:SetTexture("Interface\\Icons\\Ability_Hunter_BeastTaming")
    f.text = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    f.text:SetPoint("LEFT", f, "RIGHT", 1, 0)
    if TreeAI.Theme then pcall(TreeAI.Theme.Font, TreeAI.Theme, f.text, "S") end
    badges[unit] = f
  end
  f:ClearAllPoints()
  f:SetPoint("LEFT", plate, "RIGHT", -2, 0)
  if f.SetFrameLevel and plate.GetFrameLevel then f:SetFrameLevel((tonumber(plate:GetFrameLevel()) or 1) + 10) end
  return f
end
function M.UpdateBadge(unit)
  local f = badges[unit]
  if inCombat() then return f end
  if not M.enabled or (UnitIsPlayer and UnitIsPlayer(unit)) or (UnitIsDead and UnitIsDead(unit)) then
    if f then f:Hide() end
    return nil
  end
  local guid = UnitGUID and _ns(UnitGUID(unit))
  local paw, flee = false, nil
  if opt("huntTrack") then M.LearnType(unit, guid) end
  if opt("beastTip") then
    local npc, fid = tameable(unit, guid)
    if fid then
      local teach, src = M.TeachOf(npc)
      local _, gain = M.TeachText(teach, src, petKnown(), petLearnable())
      paw = gain and true or false
    end
  end
  if opt("fleeLearn") then flee = M.FleeHint(npcOf(guid)) end
  if not (paw or flee) then if f then f:Hide() end return nil end
  f = plateBadge(unit)
  if not f then return nil end
  if paw then f.icon:Show() else f.icon:Hide() end
  f:SetWidth(paw and 14 or 1)
  f.text:SetText(flee and "fuit" or "")
  f:Show()
  return f
end
function M.HideBadge(unit) local f = badges[unit] if f then f:Hide() end end

--- Connaissance des bêtes lancée : 0,3 s après, lecture de l'infobulle de la cible (techniques, rangs) → retenu
--- pour toujours par n° de PNJ (« vérifié ») ; la 1re fois, les lignes brutes vont dans diag.lore (format à vérifier)
function M.OnBeastLore()
  if not opt("beastTip") then return end
  local npc = npcOf(UnitGUID and UnitGUID("target"))
  if not npc then return end
  local function read()
    local TI = _G.C_TooltipInfo
    if not (TI and TI.GetUnit) then return end
    local ok, data = pcall(TI.GetUnit, "target")
    if not ok or type(data) ~= "table" or type(data.lines) ~= "table" then return end
    if npcOf(UnitGUID and UnitGUID("target")) ~= npc then return end
    local raw = {}
    for i, l in ipairs(data.lines) do
      local tx = type(l) == "table" and _ns(l.leftText) or nil
      if type(tx) == "string" and tx ~= "" and #raw < 12 then raw[#raw + 1] = TreeAI.Cut and TreeAI.Cut(tx, 80) or tx end
      if i >= 30 then break end
    end
    local db = _G.TreeAIDB
    if type(db) == "table" and #raw > 0 then
      db.diag = type(db.diag) == "table" and db.diag or {}
      if type(db.diag.lore) ~= "table" then db.diag.lore = { npc = npc, at = epoch(), lines = raw } end
    end
    local teach = M.ParseLore(raw)
    if #teach == 0 then return end
    local L = learnDB("beasts")
    if not L then return end
    L[npc] = { teach = teach, at = epoch(), src = "lore" }
    capTable(L, 500)
    if TreeAI.UnitTipsChanged then pcall(TreeAI.UnitTipsChanged, TreeAI) end
  end
  local CT = _G.C_Timer
  if CT and CT.After then CT.After(0.3, function() pcall(read) end) else pcall(read) end
end
--- techniques + rang dans les lignes de Connaissance des bêtes (pur) : « Morsure (Rang 6) », « Morsure 6 », « Bite 6 »
function M.ParseLore(lines)
  local D = pets()
  local out, seen = {}, {}
  if not (D and D.abilities) then return out end
  for _, tx in ipairs(lines or {}) do
    local low = tx:lower()
    for name in pairs(D.abilities) do
      local a, b = low:find(name:lower(), 1, true)
      if a and not seen[name] then
        local r = tonumber(low:sub(b + 1, b + 14):match("(%d+)"))
        if r and r >= 1 and r <= 12 then seen[name] = true out[#out + 1] = { name, r } end
      end
    end
  end
  table.sort(out, function(x, y) return x[1] < y[1] end)
  return out
end

---------------------------------------------------------------------------
-- (5.2 EDGE-A) Écurie lue (maître des écuries : C_StableInfo) et plan « apprendre un rang sans perdre ton familier ».
-- Les étapes viennent de Chercher (Finder.TeachPlan, pur) ; chacune se coche sur un événement du jeu (liste de
-- l'écurie, UNIT_PET, « Vous avez appris », nouveau sort). Rien n'est fait à ta place : tu ranges, tu apprivoises,
-- tu cliques chez le maître des écuries et dans « Dressage des bêtes ».
---------------------------------------------------------------------------
local abilById
local function abilityOf(id)
  if not id then return nil end
  if not abilById then
    abilById = {}
    for name, a in pairs((pets() or {}).abilities or {}) do
      for r, sid in ipairs(a.ids or {}) do abilById[sid] = { name, r } end
    end
  end
  return abilById[id]
end
local function petEntry(p, active)
  if type(p) ~= "table" then return nil end
  local ab = {}
  for i, sid in ipairs(type(p.petAbilities) == "table" and p.petAbilities or {}) do
    local a = abilityOf(tonumber(_ns(sid)))
    if a and (ab[a[1]] or 0) < a[2] then ab[a[1]] = a[2] end
    if i >= 20 then break end
  end
  local function s(v, n) v = _ns(v) return type(v) == "string" and (TreeAI.Cut and TreeAI.Cut(v, n) or v) or nil end
  return { slot = tonumber(_ns(p.slotID)), name = s(p.name, 30), family = s(p.familyName, 30),
    level = tonumber(_ns(p.level)), ab = ab, npc = tonumber(_ns(p.creatureID)), loy = tonumber(_ns(p.loyaltyLevel)),
    active = active or nil }
end
--- lit l'écurie (fenêtre ouverte) : M.char.stable = { at, slots, nextCost, pets = { … } }
function M.ReadStable()
  if not opt("stablePlan") then return end
  local SI = _G.C_StableInfo
  if not (SI and SI.GetStabledPetList) then return end
  local function call(fn) if type(fn) ~= "function" then return nil end local ok, v = pcall(fn) return ok and _ns(v) or nil end
  local stabled, active = call(SI.GetStabledPetList), call(SI.GetActivePetList)
  if type(stabled) ~= "table" and type(active) ~= "table" then return end
  local st = { at = epoch(), slots = tonumber(call(SI.GetNumStableSlots)), nextCost = tonumber(call(SI.GetNextStableSlotCost)), pets = {} }
  for _, p in ipairs(type(active) == "table" and active or {}) do local e = petEntry(p, true) if e and #st.pets < 12 then st.pets[#st.pets + 1] = e end end
  for _, p in ipairs(type(stabled) == "table" and stabled or {}) do local e = petEntry(p, false) if e and #st.pets < 12 then st.pets[#st.pets + 1] = e end end
  if type(M.char) == "table" then M.char.stable = st end
  M.PlanEvent("STABLE")
  return st
end
function M.Stable() return type(M.char) == "table" and type(M.char.stable) == "table" and M.char.stable or nil end

local function activePet()
  if not (UnitExists and UnitExists("pet")) then return nil end
  local F = TreeAI.Finder
  local fam = UnitCreatureFamily and _ns(UnitCreatureFamily("pet"))
  return { name = UnitName and _ns(UnitName("pet")) or nil, fam = (F and F.FamilyId and fam) and F.FamilyId(fam) or nil,
    famName = fam, ab = petKnown() }
end
local function plan() return type(M.char) == "table" and type(M.char.plan) == "table" and M.char.plan or nil end
function M.PlanActive() return plan() ~= nil end

--- la cible (hors combat) est une bête qui apprend un rang que ton familier n'a pas : UNE ligne, clic = le plan
function M.CheckTeachTarget(fight)
  if fight == nil then fight = inCombat() end
  if not opt("stablePlan") or fight or plan() then return clear("teach") end
  local npc, fid = tameable("target")
  if not fid then return clear("teach") end
  local pet = activePet()
  local F = TreeAI.Finder
  if not (pet and pet.name and F and F.TeachPlan) or (UnitIsDead and UnitIsDead("target")) then return clear("teach") end
  local teach, src = M.TeachOf(npc)
  local best
  local learnable = petLearnable()
  for _, t in ipairs(teach or {}) do
    if t[2] > ((pet.ab or {})[t[1]] or 0) and (not learnable or learnable[t[1]]) and (not best or t[2] > best[2]) then best = t end
  end
  if not best then return clear("teach") end
  local beast = { n = UnitName and _ns(UnitName("target")) or "cette bête", npc = npc, fam = fid }
  local p = F.TeachPlan(best[1], best[2], { pet = pet, stable = M.Stable(), beast = beast })
  if not p then return clear("teach") end
  if p.useless then
    return suggest("teach", p.useless, 1, 120, { ttl = 60, tooltip = "Ton familier en écurie l'a déjà : appelle-le et bats-toi avec lui jusqu'à « Vous avez appris »." })
  end
  local tip = {}
  for i, st in ipairs(p.steps) do tip[#tip + 1] = ("%d) %s"):format(i, st.text) end
  tip[#tip + 1] = (src == "lore" and "Rang vérifié (Connaissance des bêtes)." or "Rang approximatif : lance Connaissance des bêtes sur elle pour en être sûr.")
  tip[#tip + 1] = "Clic : suivre ces étapes (elles se cochent toutes seules)."
  suggest("teach", ("Apprends %s %d sans perdre ton %s : %d étapes (clic)"):format(best[1], best[2], pet.name, #p.steps), 1, 120,
    { ttl = 60, tooltip = tip, onClick = function()
      if type(M.char) ~= "table" then return end
      M.char.plan = { abil = best[1], rank = best[2], beast = beast, pet = pet.name, done = {}, at = epoch(), steps = p.steps }
      clear("teach")
      pcall(M.SyncEvents, M)
      M.ShowPlan()
    end })
end

--- un événement du jeu coche une étape du plan
function M.PlanEvent(ev, a1)
  local pl = plan()
  if not pl then return end
  pl.done = type(pl.done) == "table" and pl.done or {}
  local d = pl.done
  if epoch() - (tonumber(pl.at) or 0) > 7200 then M.char.plan = nil clear("plan") pcall(M.SyncEvents, M) return end
  local pet = activePet()
  if ev == "STABLE" then
    for _, p in ipairs((M.Stable() or {}).pets or {}) do
      if not p.active and p.name == pl.pet then d.stable = true end
      if p.active and p.name == pl.pet and d.learn then d.swap = true end
    end
  elseif ev == "UNIT_PET" then
    petKnownMemo.at = -100
    pet = activePet()
    if pet and pet.name ~= pl.pet and pet.fam == (pl.beast and pl.beast.fam) then d.stable, d.tame = true, true end
    if pet and pet.name == pl.pet and d.learn then d.swap = true end
  elseif ev == "CHAT_MSG_SYSTEM" then
    local msg = _ns(a1)
    if type(msg) == "string" and msg:find(pl.abil, 1, true) and (msg:find("appris", 1, true) or msg:find("learned", 1, true)) then d.learn = true end
  elseif ev == "LEARNED_SPELL_IN_SKILL_LINE" then
    local id = tonumber(_ns(a1))
    local a = abilityOf(id)
    if (a and a[1] == pl.abil) or (id and spellName(id) == pl.abil) then d.learn = true end
  end
  if pet and pet.name == pl.pet and ((pet.ab or {})[pl.abil] or 0) >= pl.rank then d.train = true end
  if d.train then M.char.plan = nil clear("plan") pcall(M.SyncEvents, M) return end
  M.ShowPlan()
end
--- la ligne du plan : l'étape en cours, le détail dans l'infobulle
function M.ShowPlan()
  local pl = plan()
  if not pl or type(pl.steps) ~= "table" then return clear("plan") end
  local d, cur, tip = pl.done or {}, nil, {}
  for i, st in ipairs(pl.steps) do
    local ok = d[st.kind] and true or false
    if not ok and not cur then cur = i end
    tip[#tip + 1] = ("%d) %s%s"):format(i, st.text, ok and " (fait)" or "")
  end
  if not cur then return clear("plan") end
  local st = pl.steps[cur]
  tip[#tip + 1] = "Les étapes se cochent toutes seules (écurie, nouveau familier, « Vous avez appris »)."
  local F = TreeAI.Finder
  suggest("plan", ("%s %d (étape %d/%d) : %s"):format(pl.abil, pl.rank, cur, #pl.steps, st.text), 2, 300,
    { ttl = 900, tooltip = tip, onClick = (st.kind == "tame" and F and F.GoToBeast) and function()
      pcall(F.GoToBeast, pl.beast and pl.beast.npc)
    end or nil })
end

---------------------------------------------------------------------------
-- Barre de tir automatique
---------------------------------------------------------------------------
local bar, autoOn, lastShot, shotSpeed = nil, false, nil, 2.0
M.clips = 0
-- (4.2 FIX42, étude §8.1) la durée du tir vient de PLAYER_SWING(durée, type 2 = distance) : jamais secret, même en
-- combat. UnitRangedDamage est secret pendant TOUT le combat sur Forever (repli 2,0 s faux) et le n° de sort de
-- UNIT_SPELLCAST_SUCCEEDED aussi (restriction « cast ») : on garde la DERNIÈRE vitesse lisible (hors combat, ou le
-- dernier PLAYER_SWING), jamais 2,0 s inventé tant qu'une vraie valeur a été vue.
local readSpeed, swingAt = nil, -100
M.SWING_RANGED = 2

local function rangedSpeed()
  if UnitRangedDamage then
    local s = _ns(UnitRangedDamage("player"))
    if type(s) == "number" and s > 0 and s < 10 then readSpeed = s return s end
  end
  return readSpeed or 2.0
end
M.RangedSpeed = rangedSpeed
--- les barres de swing natives de Forever (« Main droite / Main gauche / À distance », CVar showSwingTimer) sont
--- affichées : la nôtre se tait (jamais deux barres pour la même chose)
local function nativeSwing()
  local C = rawget(_G, "C_CVar")
  local get = (type(C) == "table" and C.GetCVar) or rawget(_G, "GetCVar")
  if type(get) ~= "function" then return false end
  local ok, v = pcall(get, "showSwingTimer")
  v = ok and _ns(v) or nil
  return v == "1" or v == 1 or v == true
end
M.NativeSwing = nativeSwing
local function barWanted() return opt("bar") and not nativeSwing() end

local function buildBar()
  if bar or not CreateFrame or not barWanted() then return end
  local f = CreateFrame("StatusBar", nil, UIParent)
  if f.SetClampedToScreen then f:SetClampedToScreen(true) end
  f:SetSize(160, 10)
  local d = settings()
  local p = d and d.barPos
  f:ClearAllPoints()
  if type(p) == "table" and p.point then f:SetPoint(p.point, UIParent, p.point, p.x or 0, p.y or 0)
  else f:SetPoint("CENTER", UIParent, "CENTER", 0, -160) end
  f:SetStatusBarTexture("Interface\\TargetingFrame\\UI-StatusBar")
  f:SetMinMaxValues(0, 1)
  f:SetValue(0)
  local bg = f:CreateTexture(nil, "BACKGROUND")
  bg:SetAllPoints(f)
  bg:SetColorTexture(0, 0, 0, 0.5)
  f.text = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  f.text:SetPoint("CENTER", f, "CENTER")
  if TreeAI and TreeAI.Theme then TreeAI.Theme:Skin(f, "bar", { bg = bg }); TreeAI.Theme:Font(f.text, "S") end
  f:SetMovable(true)
  f:EnableMouse(true)
  f:RegisterForDrag("LeftButton")
  -- (PLACEBUG 4.0.1) glissée = posée par le joueur (ancrage explicite sur UIParent, le placement auto la laisse)
  if TreeAI._HookMoves then TreeAI._HookMoves(f, "barPos") end
  f:SetScript("OnDragStart", function(s) if IsShiftKeyDown and IsShiftKeyDown() then s:StartMoving() end end)
  f:SetScript("OnDragStop", function(s)
    s:StopMovingOrSizing()
    local dd = settings()
    if dd then
      local point, _, _, x, y = s:GetPoint()
      dd.barPos = { point = point, x = x, y = y }
    end
  end)
  f:SetScript("OnUpdate", function(s)
    if not lastShot then s:SetValue(0); s.text:SetText(""); return end
    local el = now() - lastShot
    local frac = math.min(el / shotSpeed, 1)
    s:SetValue(frac)
    local left = shotSpeed - el
    -- (Forever) GetUnitSpeed est secret en combat : on suit PLAYER_STARTED/STOPPED_MOVING (jamais secrets)
    local moving = M.moving
    if left <= 0.5 then
      if moving then s:SetStatusBarColor(1, 0.2, 0.2); s.text:SetText("Ne bouge pas !")
      else s:SetStatusBarColor(1, 0.85, 0.2); s.text:SetText(left > 0 and (("%.1f"):format(left):gsub("%.", ",")) or "Tir") end
    else
      s:SetStatusBarColor(0.3, 0.8, 0.3); s.text:SetText((("%.1f"):format(left):gsub("%.", ",")))
    end
    if not autoOn and el > shotSpeed + 1 then lastShot = nil; s:Hide() end
  end)
  f:Hide()
  bar = f
end

function M:OnAutoShot()
  if now() - swingAt < 0.4 then return end   -- PLAYER_SWING vient de donner le vrai départ et la vraie durée
  lastShot = now()
  -- un PLAYER_SWING récent (même combat) : sa durée (vitesse réelle, carquois compris) ; sinon la vitesse lue
  shotSpeed = (now() - swingAt < 15 and readSpeed) or rangedSpeed()
  if bar and barWanted() then bar:Show() end
end
--- PLAYER_SWING(durée, type) : type 2 = tir à distance (Tir auto) ; durée lisible même en combat
function M:OnSwing(dur, kind)
  dur, kind = tonumber(_ns(dur)), tonumber(_ns(kind))
  if kind ~= M.SWING_RANGED or not dur or dur <= 0.3 or dur > 10 then return end
  readSpeed, shotSpeed = dur, dur
  lastShot = now()
  swingAt = lastShot
  if barWanted() then buildBar() if bar then bar:Show() end end
end
function M.ShotState() return lastShot, shotSpeed, readSpeed end

local CLIPPERS = { [S.AIMED] = true, [S.MULTI] = true }
function M:OnCastStart(spellID)
  if not autoOn or not lastShot then return end
  local nameAimed, nameMulti = spellName(S.AIMED), spellName(S.MULTI)
  local name, startMS, endMS
  if UnitCastingInfo then
    local n, _, _, s, e = UnitCastingInfo("player"); name, startMS, endMS = pub(n), pub(s), pub(e)
  elseif CastingInfo then
    local n, _, _, s, e = CastingInfo(); name, startMS, endMS = n, s, e
  end
  if not (CLIPPERS[spellID] or (name and (name == nameAimed or name == nameMulti))) then return end
  if not (startMS and endMS) then return end
  local cast = (endMS - startMS) / 1000
  local left = shotSpeed - (now() - lastShot)
  if cast > left + 0.15 then
    M.clips = M.clips + 1
    suggest("clip", "Lance « " .. (name or "ce sort") .. " » juste après un tir auto : là, il retarde le suivant", 1, 20)
  end
end

---------------------------------------------------------------------------
-- Onglet « Chasseur » : la fiche (familier, munitions), lignes courtes, verbe d'abord quand il y a quelque chose à faire
---------------------------------------------------------------------------
local TAB = "hunter"
function M:TabLines()
  local out = {}
  local function add(text, prio, tip, click) out[#out + 1] = { text = text, prio = prio or 1, tooltip = tip, onClick = click } end
  if UnitExists and UnitExists("pet") then
    local fam = _ns(UnitCreatureFamily and UnitCreatureFamily("pet"))
    local name = _ns(UnitName and UnitName("pet"))
    local lvl = tonumber(UnitLevel and UnitLevel("pet"))
    local happy, dmg = M.Mood()
    local head = ("Familier : %s%s%s"):format(type(name) == "string" and name or "?",
      type(fam) == "string" and (" (" .. fam .. (lvl and (", niv " .. lvl) or "") .. ")") or "",
      happy and (" · " .. MOOD[happy] .. ", " .. dmg .. " % de ses dégâts") or "")
    add(head, (UnitIsDead and UnitIsDead("pet")) and 3 or ((happy or 3) == 1 and 2 or 1))
    local food, quality = self:BestFood()
    local diet = dietText(self:GetDiet())
    if food then
      add(("Nourriture : %s ×%d%s"):format(itemName(food), itemCount(food), quality == "partial" and " (un peu faible)" or ""), 1,
        { "Régime : " .. diet,
          "Choisie dans tes sacs pour son niveau (la moins chère qui le rend heureux).",
          "Macro « TAI Familier » : Ctrl+clic = nourrir avec elle." })
    else
      add("Achète de quoi le nourrir : rien dans tes sacs (régime : " .. diet .. ")", 2)
    end
    local loyalty = GetPetLoyalty and _ns(GetPetLoyalty())
    local free = freeTrainingPoints()
    local parts = {}
    if type(loyalty) == "string" and loyalty ~= "" then parts[#parts + 1] = loyalty end
    if free then parts[#parts + 1] = free > 0 and (free .. " points de dressage libres") or "aucun point de dressage libre" end
    if #parts > 0 then add(table.concat(parts, " · "), (free or 0) > 0 and 2 or 1,
      (free or 0) > 0 and "Dépense-les avec « Dressage des bêtes » (grimoire)." or nil) end
    local ups, famName = M.AbilityUpgrades()
    for i, u in ipairs(ups or {}) do
      if i > 3 then break end
      add(("Technique à monter : %s rang %d (niv %d), il a le rang %d"):format(u.name, u.rank, u.level or 0, u.have), 1,
        { ("Tables du client Forever pour la famille « %s »."):format(famName or "?"),
          "Si tu connais déjà ce rang : « Dressage des bêtes ». Sinon apprivoise une bête qui l'a.",
          "Clic : Chercher → Familier (les bêtes à ta portée)." },
        function()
          local F = TreeAI.Finder
          if F and F.Show then F.lastQuery = "familier" pcall(F.Show, true) end
        end)
    end
  elseif knows(S.CALL) then
    add("Pas de familier : « " .. (spellName(S.CALL) or "Appel du familier") .. " »", 1)
  end
  local a = M.lastAmmo or self:AmmoInfo()
  if a.needs then
    local word = a.kind == "arrow" and "flèches" or "balles"
    local rate, played = M.AmmoRate()
    local txt = ("Munitions : %s %s"):format(fmtNum(a.total), word)
    if rate and a.total > 0 then txt = txt .. (" · ≈ %s de jeu à ton rythme"):format(fmtTime(a.total / rate * 3600)) end
    local tip = { "Compte : toutes tes " .. word .. " (sacs + emplacement)." }
    if rate then tip[#tip + 1] = ("Rythme : %s par heure de jeu, mesuré sur %s."):format(fmtNum(rate),
      played and fmtTime(played * 60) or "au moins 10 min") end
    tip[#tip + 1] = "Chez un marchand : la barre de combat les achète d'un clic."
    add(txt, a.total < 50 and 3 or (a.total < (tonumber(opt("ammoWarn")) or 200) and 2 or 1), tip)
    if not a.quiver and (tonumber(UnitLevel and UnitLevel("player")) or 1) >= 10 then
      add("Équipe un " .. (a.kind == "arrow" and "carquois" or "giberne") .. " : tir plus rapide et place pour tes " .. word, 1)
    end
  end
  return out
end

local tabSig
local lastPush = -100
local tabBuilt = false
function M:PushTab(force)
  if not (TreeAI.SetTabLines and opt("tab")) then return end
  local t = now()
  -- (5.1 CLEAN) la fiche n'est refaite que si quelqu'un la regarde (onglet du panneau affiché ; le tour de 30 s la
  -- rattrape) — la première construction, à la connexion, a toujours lieu : l'onglet doit exister
  if not force and tabBuilt and TreeAI.TabShown and not TreeAI:TabShown(TAB) then return end
  if not force and t - lastPush < 10 then return end   -- la fiche suit sans courir : au plus toutes les 10 s
  lastPush, tabBuilt = t, true
  local ok, lines = pcall(self.TabLines, self)
  if not ok or type(lines) ~= "table" then return end
  local parts = {}
  for _, l in ipairs(lines) do parts[#parts + 1] = l.text end
  local sig = table.concat(parts, "\n")
  if sig == tabSig and not force then return end
  tabSig = sig
  pcall(TreeAI.SetTabLines, TreeAI, TAB, lines, "Hunter")
end

---------------------------------------------------------------------------
-- Instantané pour TreeAI (lu après /reload ou déconnexion)
---------------------------------------------------------------------------
-- Écrit TreeAIDB.chars[clé].summary.hunter (lu par TreeAI Coach : treeaicoach/wow/classes/hunter.py).
function M:Snapshot()
  local s = { t = time and time() or 0, level = UnitLevel and UnitLevel("player") or 0, clips = M.clips }
  if UnitExists and UnitExists("pet") then
    s.pet = { level = UnitLevel("pet"), family = UnitCreatureFamily and _ns(UnitCreatureFamily("pet")) or nil,
      dead = UnitIsDead and UnitIsDead("pet") or false }
    local h, dmg, loy = M.Mood()
    s.pet.happiness, s.pet.damagePct, s.pet.loyaltyRate = h, dmg, loy
    if GetPetLoyalty then s.pet.loyalty = _ns(GetPetLoyalty()) end
    s.pet.tpFree = freeTrainingPoints()
    local diet = {}
    for k in pairs(self:GetDiet()) do diet[#diet + 1] = k end
    table.sort(diet)
    s.pet.diet = diet
    s.pet.food = self:BestFood()
  end
  local a = self:AmmoInfo()
  local rate = M.AmmoRate()
  s.ammo = { kind = a.kind, total = a.total, equipped = a.equipped, quiver = a.quiver, mismatch = a.mismatch,
    perHour = rate and math.floor(rate + 0.5) or nil }
  local summary
  if type(TreeAI.Summary) == "function" then
    local ok, t = pcall(TreeAI.Summary, TreeAI); if ok and type(t) == "table" then summary = t end
  end
  if not summary then
    local root = _G.TreeAIDB
    if type(root) ~= "table" then return end
    local key
    if type(TreeAI.CharKey) == "function" then
      local ok, k = pcall(TreeAI.CharKey, TreeAI); if ok then key = k end
    end
    if not key and UnitName then key = (UnitName("player") or "?") .. "-" .. ((GetRealmName and GetRealmName()) or "?") end
    if not key then return end
    root.chars = type(root.chars) == "table" and root.chars or {}
    root.chars[key] = type(root.chars[key]) == "table" and root.chars[key] or {}
    local c = root.chars[key]
    c.summary = type(c.summary) == "table" and c.summary or {}
    summary = c.summary
  end
  summary.hunter = s
end

---------------------------------------------------------------------------
-- (5.2 INTEG) pistage conseillé (venu d'Avantages, où il n'existait qu'en « Complet ») : tes objectifs « à tuer » sont
-- surtout du même type (appris sur ta cible, le survol, les barres de nom, hors combat) → un clic active le pistage
-- correspondant. Et les bêtes quand la boussole vise une bête à apprivoiser (Chercher) ou un rare connu comme bête.
-- Aucun événement de plus : la cible, l'infobulle et les barres de nom passent déjà par ce module ; le conseil se
-- recalcule au tour de 30 s hors combat (2 min immobile).
---------------------------------------------------------------------------
local HUNT_TRACK = { ["bête"] = 1494, beast = 1494, ["humanoïde"] = 19883, humanoid = 19883, ["mort-vivant"] = 19884,
  undead = 19884, ["élémentaire"] = 19880, elemental = 19880, ["démon"] = 19878, demon = 19878, ["géant"] = 19882,
  giant = 19882, ["draconien"] = 19879, dragonkin = 19879 }
local HUNT_FR = { [1494] = { "Pistage des bêtes", "des bêtes" }, [19883] = { "Pistage des humanoïdes", "des humanoïdes" },
  [19884] = { "Pistage des morts-vivants", "des morts-vivants" }, [19880] = { "Pistage des élémentaires", "des élémentaires" },
  [19878] = { "Pistage des démons", "des démons" }, [19882] = { "Pistage des géants", "des géants" },
  [19879] = { "Pistage des draconiens", "des draconiens" } }
M.HUNT_TRACK = HUNT_TRACK
local CTYPE_CAP = 800
local ctypeN, byName
--- type de créature appris : TreeAIDB.learn.ctype[n° de PNJ] = { t = type (minuscules), n = nom }
function M.LearnType(unit, guid)
  if not opt("huntTrack") or inCombat() or (UnitIsPlayer and UnitIsPlayer(unit)) then return end
  local npc = npcOf(guid or (UnitGUID and _ns(UnitGUID(unit))))
  local ct = npc and UnitCreatureType and _ns(UnitCreatureType(unit))
  if type(ct) ~= "string" then return end
  ct = ct:lower()
  if not HUNT_TRACK[ct] then return end
  local L = learnDB("ctype")
  if not L then return end
  local e = L[npc]
  if type(e) == "table" and e.t == ct then return end
  if not ctypeN then ctypeN = 0 for _ in pairs(L) do ctypeN = ctypeN + 1 end end
  if e == nil then
    if ctypeN >= CTYPE_CAP then return end
    ctypeN = ctypeN + 1
  end
  local nm = UnitName and _ns(UnitName(unit))
  L[npc] = { t = ct, n = type(nm) == "string" and (TreeAI.Cut and TreeAI.Cut(nm, 40, "") or nm) or nil }
  byName = nil
  M._ctypeGen = (M._ctypeGen or 0) + 1
end
local function typeOfName(name)
  if type(name) ~= "string" then return nil end
  if not byName then
    byName = {}
    for _, e in pairs(learnDB("ctype") or {}) do if type(e) == "table" and e.n then byName[e.n] = e.t end end
  end
  return byName[name]
end
M.TypeOfName = typeOfName
local function objName(o)
  local s = TreeAI.ObjectiveName and TreeAI.ObjectiveName(o) or tostring(o or "")
  s = s:gsub("%s+tuée?s?$", ""):gsub("%s+slain$", ""):gsub("%s+killed$", "")
  return s
end
local function questCreatures(id)
  local Q = TreeAI.modules and TreeAI.modules.Quests
  local db = Q and Q.QuestieDB and Q.QuestieDB()
  if not (db and db.QueryQuestSingle) then return nil end
  local ok, qo = pcall(db.QueryQuestSingle, id, "objectives")
  return ok and type(qo) == "table" and type(qo[1]) == "table" and qo[1] or nil
end
--- types des objectifs « à tuer » non finis (n° de PNJ par QuestieDB, sinon le nom) → { [type] = n }, nombre lu
--- (gardé tant que le journal et les types appris ne changent pas : le tour de 30 s ne relit rien pour rien)
local otMemo = {}
function M.ObjectiveTypes()
  local Q = TreeAI.modules and TreeAI.modules.Quests
  local key = tostring(Q and Q.lastList) .. ":" .. tostring(TreeAI._questGen) .. ":" .. tostring(M._ctypeGen or 0)
  if otMemo.key == key then return otMemo.count, otMemo.read end
  local count, read = M.ObjectiveTypesRaw()
  otMemo.key, otMemo.count, otMemo.read = key, count, read
  return count, read
end
function M.ObjectiveTypesRaw()
  local L = learnDB("ctype") or {}
  local Q = TreeAI.modules and TreeAI.modules.Quests
  local count, read = {}, 0
  for _, q in ipairs(Q and type(Q.lastList) == "table" and Q.lastList or {}) do
    if type(q) == "table" and not q.complete then
      local creatures
      for i, o in ipairs(q.obj or {}) do
        if not o.finished and o.name and o.t ~= "i" and o.t ~= "o" then
          if creatures == nil then creatures = (q.id and questCreatures(q.id)) or false end
          local t
          for _, c in ipairs(creatures or {}) do
            local id = type(c) == "table" and tonumber(c[1]) or tonumber(c)
            if id and type(L[id]) == "table" then t = L[id].t break end
          end
          t = t or typeOfName(objName(o.name))
          if t then count[t] = (count[t] or 0) + 1 read = read + 1 end
        end
        if i >= 10 then break end
      end
    end
  end
  return count, read
end
--- la boussole vise une bête : à apprivoiser (Chercher), ou un rare dont le type appris est « bête »
local function compassBeast()
  local Cm = TreeAI.Compass
  local cur = Cm and Cm.Current and Cm.Current()
  if type(cur) ~= "table" then return nil end
  if cur.source == "tame" then return "la bête à apprivoiser" end
  if cur.source == "rare" then
    local nm = tostring(cur.name or cur.label or ""):gsub("^[^:]+:%s*", "")
    if HUNT_TRACK[typeOfName(nm) or ""] == 1494 then return "le rare" end
  end
  return nil
end
function M.CheckHuntTrack()
  if not (M.enabled and opt("huntTrack")) or inCombat() or (IsInInstance and IsInInstance()) then return clear("huntTrack") end
  local id, why
  local beast = compassBeast()
  if beast then
    id, why = 1494, "la boussole vise " .. beast
  else
    local count, read = M.ObjectiveTypes()
    local best, bn = nil, 0
    for t, n in pairs(count) do if n > bn or (n == bn and best and t < best) then best, bn = t, n end end
    id = best and HUNT_TRACK[best]
    if not id or bn < 2 or bn * 2 < read then return clear("huntTrack") end
    why = (bn == read and ("tes %d objectifs"):format(bn) or ("%d de tes %d objectifs"):format(bn, read)) .. " sont " .. HUNT_FR[id][2]
  end
  if not knows(id) then return clear("huntTrack") end
  local MM = _G.C_Minimap
  if not (MM and MM.GetNumTrackingTypes and MM.GetTrackingInfo) then return clear("huntTrack") end
  local idx
  local ok, n = pcall(MM.GetNumTrackingTypes)
  for i = 1, math.min(tonumber(ok and _ns(n)) or 0, 40) do
    local ok2, info = pcall(MM.GetTrackingInfo, i)
    if ok2 and type(info) == "table" and _ns(info.spellID) == id then
      if _ns(info.active) then return clear("huntTrack") end
      idx = i
      break
    end
  end
  if not idx then return clear("huntTrack") end
  local A = API()
  local label = (A and A.SpellName and A.SpellName(id)) or HUNT_FR[id][1]
  suggest("huntTrack", ("Active « %s » (mini-carte) : %s"):format(TreeAI.Cut and TreeAI.Cut(tostring(label), 32, "") or tostring(label), why), 2, 900,
    { ttl = beast and 45 or 120, sound = false, tooltip = { "Tes monstres de quête apparaissent en points sur la mini-carte.",
      "Clic : le pistage s'active (un sort du chasseur, sur ton clic)." },
      onClick = MM.SetTracking and function()
        if TreeAI.UserAction then TreeAI:UserAction(function() MM.SetTracking(idx, true) end) end
        clear("huntTrack")
      end or nil })
end

-- (5.2 INTEG) buffs qui finissent avant le pull (5.2 EDGE-A : Combat, « Complet » seulement) : tu cibles un hostile
-- hors combat et un de tes buffs LONGS (≥ 5 min : Bien nourri, élixir, parchemin…) finit dans moins d'une minute.
-- Le moteur pur reste dans Combat (Fight.EndingBuff / BuffText) ; ici une lecture des auras au changement de cible.
function M.CheckBuffs(fight)
  if not (M.enabled and opt("buffEnd")) or fight or not (UnitExists and UnitExists("target"))
      or not (UnitCanAttack and UnitCanAttack("player", "target")) or (UnitIsDead and UnitIsDead("target"))
      or (UnitIsPlayer and UnitIsPlayer("target")) or (UnitAffectingCombat and _ns(UnitAffectingCombat("target"))) then
    return clear("buffEnd")
  end
  local F, A = TreeAI.Fight, API()
  if not (F and F.EndingBuff and F.BuffText and A and A.Auras) then return clear("buffEnd") end
  local ok, list = pcall(A.Auras, "player", "HELPFUL")
  local name, left = F.EndingBuff(ok and type(list) == "table" and list or {}, now())
  if not name then return clear("buffEnd") end
  suggest("buffEnd", F.BuffText(name, left), 2, 30, { ttl = math.max(5, math.floor(left)), sound = false,
    tooltip = "Un buff long qui tombe en plein combat ne se remet pas : renouvelle-le avant d'engager." })
end

---------------------------------------------------------------------------
-- Événements
---------------------------------------------------------------------------
local frame
local EVENTS = {
  "PLAYER_ENTERING_WORLD", "PLAYER_REGEN_DISABLED", "PLAYER_REGEN_ENABLED", "PLAYER_TARGET_CHANGED",
  "UNIT_PET", "UNIT_HAPPINESS", "PET_BAR_UPDATE", "BAG_UPDATE_DELAYED", "UNIT_INVENTORY_CHANGED",
  "START_AUTOREPEAT_SPELL", "STOP_AUTOREPEAT_SPELL", "UNIT_SPELLCAST_SUCCEEDED", "UNIT_SPELLCAST_START",
  "UNIT_AURA", "PLAYER_LOGOUT", "PLAYER_LEAVING_WORLD", "PLAYER_STARTED_MOVING", "PLAYER_STOPPED_MOVING",
  "PLAYER_SWING", "CHAT_MSG_MONSTER_EMOTE",
  "PET_STABLE_SHOW", "PET_STABLE_UPDATE", "PET_STABLE_CLOSED", "CHAT_MSG_SYSTEM", "LEARNED_SPELL_IN_SKILL_LINE",
}

-- (5.1 CLEAN) chaque événement n'est écouté que si une aide allumée s'en sert : au défaut (familier, munitions, aspect
-- dangereux en combat), ni les déplacements, ni les sorts, ni les auras de tout le groupe ne passent par le module
local EVENT_NEED = {
  START_AUTOREPEAT_SPELL = "bar", STOP_AUTOREPEAT_SPELL = "bar", PLAYER_SWING = "bar", UNIT_SPELLCAST_START = "bar",
  PLAYER_STARTED_MOVING = "move", PLAYER_STOPPED_MOVING = "move",
  UNIT_SPELLCAST_SUCCEEDED = "cast", UNIT_AURA = "pullTips", PLAYER_TARGET_CHANGED = "target",
  CHAT_MSG_MONSTER_EMOTE = "flee",
  -- (5.2 EDGE-A) écurie lue à l'ouverture ; message « Vous avez appris » et nouveau sort seulement pendant un plan
  PET_STABLE_SHOW = "stablePlan", PET_STABLE_UPDATE = "stablePlan", PET_STABLE_CLOSED = "stablePlan",
  CHAT_MSG_SYSTEM = "plan", LEARNED_SPELL_IN_SKILL_LINE = "plan",
}
M.EVENT_NEED = EVENT_NEED
-- événements d'unité : le joueur et son familier seulement (filtrés par le jeu avec RegisterUnitEvent)
local UNIT_ONLY = { UNIT_PET = { "player" }, UNIT_HAPPINESS = { "pet" }, UNIT_INVENTORY_CHANGED = { "player" },
  UNIT_SPELLCAST_SUCCEEDED = { "player" }, UNIT_SPELLCAST_START = { "player" }, UNIT_AURA = { "player" } }
local function needOn(need)
  if not need then return true end
  -- (5.2 EDGE-A) Connaissance des bêtes : écouté aussi pour elle seule (chemin court en tête de M:OnEvent)
  if need == "cast" then return (opt("bar") or opt("trapBar") or opt("fdTimer") or opt("pullTips") or (opt("beastTip") and not inCombat())) and true or false end
  -- (5.2 EDGE-A) déplacements : pour la barre de tir, ou EN COMBAT pour le voyant de portée (M.CombatEvents)
  if need == "move" then return (opt("bar") or (opt("rangeLight") and inCombat())) and true or false end
  if need == "target" then return (opt("pullTips") or opt("rangeLight") or opt("stablePlan") or opt("huntTrack") or opt("buffEnd")) and true or false end
  if need == "flee" then return (opt("fleeAlert") or opt("fleeLearn")) and true or false end
  if need == "plan" then return (opt("stablePlan") and M.PlanActive and M.PlanActive()) and true or false end
  return opt(need) and true or false
end
--- (5.1 CLEAN) (dés)inscrit les événements selon les aides allumées ; rappelé quand une option change
function M:SyncEvents()
  if not (frame and self.enabled) then return end
  M._evOn = M._evOn or {}
  -- (5.2 EDGE-A) sorts du joueur écoutés pour Connaissance des bêtes seule : chemin court (pas de barre de tir…)
  M._castFull = (opt("bar") or opt("trapBar") or opt("fdTimer") or opt("pullTips")) and true or false
  for _, e in ipairs(EVENTS) do
    local want = needOn(EVENT_NEED[e]) and not (M._flow and (e == "BAG_UPDATE_DELAYED" or e == "UNIT_INVENTORY_CHANGED"))
      and not (TreeAI.EventAllowed and not TreeAI:EventAllowed(e))
    if want and not M._evOn[e] then
      local u = UNIT_ONLY[e]
      if u and frame.RegisterUnitEvent then pcall(frame.RegisterUnitEvent, frame, e, u[1], u[2])
      else pcall(frame.RegisterEvent, frame, e) end
      M._evOn[e] = true
    elseif not want and M._evOn[e] then
      if frame.UnregisterEvent then pcall(frame.UnregisterEvent, frame, e) end
      M._evOn[e] = nil
    end
  end
end

--- (5.2 EDGE-A) entrée / sortie de combat : les seuls événements qui en dépendent, inscrits / retirés directement
--- (pas toute la liste) : déplacements en combat (voyant de portée), sorts du joueur hors combat (Connaissance des bêtes)
local function toggle(e, want)
  if not frame or not M._evOn or (not want) == (not M._evOn[e]) then return end
  if want then
    if e == "UNIT_SPELLCAST_SUCCEEDED" and frame.RegisterUnitEvent then pcall(frame.RegisterUnitEvent, frame, e, "player")
    else pcall(frame.RegisterEvent, frame, e) end
    M._evOn[e] = true
  else
    pcall(frame.UnregisterEvent, frame, e)
    M._evOn[e] = nil
  end
end
function M.CombatEvents(fight)
  local d = settings() or DEFAULTS
  if d.rangeLight and not d.bar then
    toggle("PLAYER_STARTED_MOVING", fight) toggle("PLAYER_STOPPED_MOVING", fight)
    if not fight then M.moving = false end
  end
  if d.beastTip and not M._castFull then toggle("UNIT_SPELLCAST_SUCCEEDED", not fight) end
end
local UNIT_EVENTS = { UNIT_PET = true, UNIT_HAPPINESS = true, UNIT_INVENTORY_CHANGED = true,
  UNIT_SPELLCAST_SUCCEEDED = true, UNIT_SPELLCAST_START = true, UNIT_AURA = true }
local coal = { till = -1, pending = false }   -- (4.4 SMART) événements regroupés (voir la fin de M:OnEvent)
local combatTicker
function M:OnEvent(ev, ...)
  if ev == "PLAYER_TARGET_CHANGED" then   -- (5.2 EDGE-A) en tête : 4 à 6 par combat
    local d = settings() or DEFAULTS
    if d.pullTips then self:CheckMark(); self:CheckAspect() end
    local fight = inCombat()
    if d.rangeLight then M.RangeTarget(fight) end
    if d.stablePlan and (lastSaid.teach ~= nil or not fight) then M.CheckTeachTarget(fight) end
    if d.huntTrack and not fight then
      M.LearnType("target")
      if lastSaid.huntTrack ~= nil then M.CheckHuntTrack() end   -- la ligne affichée est-elle encore vraie ?
    end
    if d.buffEnd and (not fight or lastSaid.buffEnd ~= nil) then M.CheckBuffs(fight) end
    return
  end
  if ev == "PLAYER_STARTED_MOVING" then M.moving = true RL.same = 0 return end   -- barre de tir : « Ne bouge pas ! » ; voyant de portée
  if ev == "UNIT_SPELLCAST_SUCCEEDED" and not M._castFull then   -- (5.2 EDGE-A) seule Connaissance des bêtes compte
    local unit, _, sid = ...
    if unit == "player" and _ns(sid) == S.LORE then M.OnBeastLore() end
    return
  end
  if ev == "PLAYER_STOPPED_MOVING" then M.moving = false return end
  if ev == "UNIT_PET" or ev == "PET_BAR_UPDATE" then abilityMemo.at, foodMemo.at, petKnownMemo.at = -100, -100, -100 end   -- autre familier
  -- (5.2 EDGE-A) écurie (fenêtre du maître des écuries) et étapes du plan « apprendre un rang »
  if ev == "PET_STABLE_SHOW" or ev == "PET_STABLE_UPDATE" then return M.ReadStable() end
  if ev == "PET_STABLE_CLOSED" then return end
  if ev == "CHAT_MSG_SYSTEM" or ev == "LEARNED_SPELL_IN_SKILL_LINE" then return M.PlanEvent(ev, ...) end
  if ev == "UNIT_PET" and (...) == "player" and M.PlanActive() then M.PlanEvent(ev) end
  if ev == "BAG_UPDATE_DELAYED" or ev == "UNIT_INVENTORY_CHANGED" or ev == "PLAYER_REGEN_DISABLED" then   -- munitions relues
    ammoMemo.at, ammoMemo.ooc = -100, false
  end
  -- (LITE) événements d'unité : seulement le joueur et son familier (pas tout le groupe à chaque sort)
  if UNIT_EVENTS[ev] then
    local unit = ...
    if unit ~= nil and unit ~= "player" and unit ~= "pet" then return end
    if ev == "UNIT_AURA" then
      if unit == "player" then auraGen = auraGen + 1 end
      -- seulement pour effacer la ligne « Active … avant le pull » dès que l'aspect est mis (pas un scan à chaque buff)
      if unit == "player" and lastSaid.aspect and not inCombat() then self:CheckAspect() end
      return
    end
  end
  if ev == "BAG_UPDATE_DELAYED" or ev == "UNIT_INVENTORY_CHANGED" or ev == "PLAYER_ENTERING_WORLD" then bagsChanged() end
  if ev == "PLAYER_SWING" then return self:OnSwing(...) end
  if ev == "CHAT_MSG_MONSTER_EMOTE" then return self:OnMonsterEmote(...) end
  if ev == "START_AUTOREPEAT_SPELL" then autoOn = true; buildBar(); return end
  if ev == "STOP_AUTOREPEAT_SPELL" then autoOn = false; return end
  if ev == "UNIT_SPELLCAST_SUCCEEDED" then
    local unit, _, spellID = ...
    if unit ~= "player" then return end
    spellID = pub(spellID)
    if spellID == S.AUTO then return self:OnAutoShot() end
    if spellID == S.LORE then return M.OnBeastLore() end
    if spellID == S.FEIGN or (spellID and spellName(spellID) == spellName(S.FEIGN)) then fdAt = now() self:OnFeign() return end
    local tn = isTrap(spellID)
    if tn then self:OnTrapCast(tn) end
    return
  end
  if ev == "UNIT_SPELLCAST_START" then
    local unit, _, spellID = ...
    if unit == "player" then self:OnCastStart(pub(spellID)) end
    return
  end
  if ev == "PLAYER_LOGOUT" or ev == "PLAYER_LEAVING_WORLD" then return pcall(self.Snapshot, self) end
  if ev == "PLAYER_REGEN_DISABLED" then
    if trap then trap.fight = true end
    clear("mark")
    combatTicker(true)
    self:CheckAspect()
    M.CombatEvents(true)
    M.RangeTarget(true)
    return
  end
  if ev == "PLAYER_REGEN_ENABLED" then
    combatTicker(false) self:OnLeaveCombat()
    M.RangeStop()
    M.CombatEvents(false)
    if opt("rangeLight") then buildRangeFrame() readMinRange() end
  end
  -- (4.4 SMART) rafales (sacs, inventaire, bonheur / barre du familier : 5 à 20 par combat ou par butin) : le premier
  -- événement est traité tout de suite, les suivants des 0,4 s qui suivent en UN seul passage à la fin de la fenêtre
  -- (5.1 CLEAN) avec le flux des sacs du cœur, les flèches tirées pendant le combat arrivent par M:OnBagsChanged
  -- (sacs retenus pendant le combat, relâchés à la fin) : la sortie du combat ne relit plus les sacs une 2e fois
  if ev == "BAG_UPDATE_DELAYED" or ev == "UNIT_INVENTORY_CHANGED" or ev == "PLAYER_ENTERING_WORLD"
      or (ev == "PLAYER_REGEN_ENABLED" and not M._flow) then
    coal.ammo = true
  end
  if ev == "PLAYER_REGEN_ENABLED" or ev == "PLAYER_ENTERING_WORLD" then coal.train = true end
  -- (5.1 CLEAN) les sacs passent par le flux regroupé du cœur (M:OnBagsChanged) : ici, il ne reste que le familier
  -- et le combat ; un rappel n'est posé que pour une vraie rafale (avant : un minuteur après CHAQUE événement)
  local t = now()
  if t < coal.till and t >= coal.till - M.COALESCE then
    -- la suite d'une rafale : UN passage à la fin de la fenêtre (un seul rappel par rafale)
    if not coal.pending and TreeAI.After then
      TreeAI:After(coal.till - t + 0.05, function() if coal.pending then pcall(M.FlushEvents, M) end end)
    end
    coal.pending = true
    return
  end
  coal.till = t + M.COALESCE
  self:FlushEvents()
end
M.COALESCE = 0.4
--- les sacs ont changé (flux regroupé du cœur) : munitions recomptées, nourriture du familier relue si elle sert
function M:OnBagsChanged(info)
  ammoMemo.at, ammoMemo.ooc, foodMemo.at = -100, false, -100
  bagsChanged(info)
  self:CheckAmmo()
  if lastSaid.hungry then self:CheckPet() end   -- la ligne « Nourris ton familier » nomme la nourriture du sac
  self:PushTab()
end
function M:FlushEvents()
  if not self.enabled then return end
  coal.pending = false
  if coal.ammo then coal.ammo = false self:CheckAmmo() end
  self:CheckPet()
  if coal.train then coal.train = false self:CheckTraining(); self:CheckAspect() end
  self:PushTab()
end

function M:Enable()
  if self.enabled or not CreateFrame then return end
  local cls
  if type(TreeAI.PlayerClass) == "function" then
    local ok, c = pcall(TreeAI.PlayerClass, TreeAI); if ok then cls = c end
  end
  if not cls and UnitClass then cls = select(2, UnitClass("player")) end
  if cls ~= "HUNTER" then return end
  self.enabled = true
  settings()
  if TreeAI.RegisterTab and opt("tab") then pcall(TreeAI.RegisterTab, TreeAI, TAB, "Chasseur", 4.6) end
  if type(TreeAI.TAB_OWNER) == "table" then TreeAI.TAB_OWNER[TAB] = "Hunter" end
  if type(TreeAI.MODULE_TAB) == "table" then TreeAI.MODULE_TAB.Hunter = TAB end
  frame = frame or CreateFrame("Frame")
  -- (5.1 CLEAN) sacs : le flux regroupé du cœur (un appel ≥ 0,3 s après la rafale, jamais dans l'image du butin, relevé
  -- des sacs partagé avec Sacs / Équipement) au lieu de notre propre BAG_UPDATE_DELAYED
  local flow = type(TreeAI.OnBags) == "function"
  if flow and not M._bagFlow then
    M._bagFlow = true
    pcall(TreeAI.OnBags, TreeAI, M, function(_, info) if M.enabled then pcall(M.OnBagsChanged, M, info) end end)
  end
  M._flow, M._evOn = flow, {}
  M:SyncEvents()
  -- (5.2 EDGE-A) voyant de portée (cadre construit hors combat), infobulles et barres de nom des bêtes / fuyards,
  -- kills de Detect (fuyards « tués sans fuir »)
  if opt("rangeLight") and not inCombat() then buildRangeFrame() readMinRange() end
  if not M._tipHooked and TreeAI.OnUnitTip then
    M._tipHooked = true
    pcall(TreeAI.OnUnitTip, TreeAI, M, function(_, unit, _, guid) return M.UnitTip(unit, guid) end)
  end
  if not M._plateHooked and TreeAI.OnPlates then
    M._plateHooked = true
    pcall(TreeAI.OnPlates, TreeAI, M, function(_, units)
      if not M.enabled or inCombat() or not (opt("beastTip") or opt("fleeLearn") or opt("huntTrack")) then return end
      for u in pairs(units) do M.UpdateBadge(u) end
    end, function(_, u) M.HideBadge(u) end)
  end
  local Dt = TreeAI.Detect
  if not M._killHooked and type(Dt) == "table" and type(Dt.OnChange) == "function" then
    M._killHooked = true
    pcall(Dt.OnChange, Dt, function(kind, data)
      if kind == "kill" and M.enabled and type(data) == "table" then pcall(M.OnKillFlee, data.name) end
    end)
  end
  if M.PlanActive() then pcall(M.ShowPlan) end
  frame:SetScript("OnEvent", function(_, ev, ...)
    local ok, err = pcall(M.OnEvent, M, ev, ...)
    if not ok and TreeAI.Debug then pcall(TreeAI.Debug, TreeAI, "Hunter: " .. tostring(err)) end
    if not ok and TreeAI._errorHook then pcall(TreeAI._errorHook, err, "Hunter:" .. tostring(ev)) end
  end)
  -- (5.1 CLEAN) le minuteur de 5 s n'existe QUE pendant un combat (créé à l'entrée, annulé à la sortie) : hors
  -- combat, les événements du familier / des sacs et le cycle du cœur suffisent — aucun réveil de l'ordonnanceur
  combatTicker = function(on)
    if on and not M._slowTicker and TreeAI.NewTicker and M.enabled then
      M._slowTicker = TreeAI:NewTicker(5, function()
        if not M.enabled then return end
        if not inCombat() then combatTicker(false) clear("petlow") return end
        pcall(M.CheckPet, M)
        -- (V5H) en combat : le strict nécessaire continue (cible / aspect, vie du familier, munitions toutes les 10 s)
        pcall(M.CheckAspect, M) pcall(M.CheckPetHealth, M)
        M._ammoTick = (M._ammoTick or 0) + 1
        if M._ammoTick % 2 == 0 then pcall(M.CheckAmmo, M) end
      end, M)
    elseif not on and M._slowTicker then
      M._slowTicker:Cancel()
      M._slowTicker = nil
      clear("petlow")
    end
  end
  if inCombat() then combatTicker(true) end
  if not M._fullTicker and TreeAI.NewTicker then
    M._fullTicker = TreeAI:NewTicker(30, function() pcall(M.FullCheck) end, M)
    if M._fullTicker and M._fullTicker.IdleStretch then M._fullTicker:IdleStretch(4) end
  end
  if type(self.On) == "function" and not self.summaryHooked then
    self.summaryHooked = true
    -- (5.1 CLEAN) l'instantané pour l'appli : écrit à la déconnexion (PLAYER_LOGOUT ci-dessus) ; le résumé du cœur
    -- (chaque pièce ramassée, chaque zone) ne le refait qu'au plus toutes les 5 min
    local lastSnap = -1e9
    pcall(self.On, self, "SUMMARY", function()
      local t = now()
      if M.enabled and (t - lastSnap >= 300 or t < lastSnap) then lastSnap = t pcall(M.Snapshot, M) end
    end)
  end
  if IsLoggedIn and IsLoggedIn() then pcall(M.OnEvent, M, "PLAYER_ENTERING_WORLD") end
end
M.OnEnable = M.Enable

function M:OnDisable()
  self.enabled = false
  if frame then
    if frame.UnregisterAllEvents then frame:UnregisterAllEvents() end
    frame:SetScript("OnUpdate", nil)
  end
  M._evOn = {}
  if self._slowTicker then self._slowTicker:Cancel(); self._slowTicker = nil end
  if self._fullTicker then self._fullTicker:Cancel(); self._fullTicker = nil end
  if bar then bar:Hide() end
  if trapBar then trapBar:Hide() end
  pcall(M.RangeStop)
  for _, f in pairs(M._badges or {}) do f:Hide() end
  trap = nil
  if TreeAI.SetTabLines and TreeAI.tabs and TreeAI.tabs[TAB] then pcall(TreeAI.SetTabLines, TreeAI, TAB, {}, "Hunter") end
  tabSig = nil
end

function M:OnOptionChanged(key, value)
  if key == "bar" and not value and bar then bar:Hide() end
  if key == "pullTips" and not value then clear("mark") clear("aspect") end
  if key == "fleeAlert" and not value then clear("flee") end
  if key == "rangeLight" then if value then if not inCombat() then buildRangeFrame() end M.RangeTarget() else M.RangeStop() end end
  if (key == "beastTip" or key == "fleeLearn") then
    if TreeAI.UnitTipsChanged then pcall(TreeAI.UnitTipsChanged, TreeAI) end
    if not value then for u in pairs(M._badges or {}) do pcall(M.UpdateBadge, u) end end
  end
  if key == "stablePlan" and not value then clear("teach") clear("plan") end
  if key == "huntTrack" and not value then clear("huntTrack") end
  if key == "buffEnd" and not value then clear("buffEnd") end
  if (key == "trapBar" or key == "fdTimer") and not value and trapBar then M:TrapTick() end
  if key == "tab" then
    tabSig = nil
    if value and TreeAI.RegisterTab then pcall(TreeAI.RegisterTab, TreeAI, TAB, "Chasseur", 4.6) end
    if value then M:PushTab(true)
    elseif TreeAI.SetTabLines and TreeAI.tabs and TreeAI.tabs[TAB] then pcall(TreeAI.SetTabLines, TreeAI, TAB, {}, "Hunter") end
  end
  pcall(M.SyncEvents, M)   -- (5.1 CLEAN) une aide allumée / coupée : ses événements suivent
end

-- Déclaration auprès du cœur (agent B) : défauts, classe, options auto-rendues.
M.defaults = { enabled = true, bar = false, pullTips = false, trapBar = false, fdTimer = false, fleeAlert = false,
  ammoWarn = 200, tab = false, rangeLight = true, beastTip = true, fleeLearn = true, stablePlan = true, huntTrack = true, buffEnd = true }
M.classes = { HUNTER = true }
M.title = "Chasseur"
M.options = {
  { key = "tab", type = "toggle", label = "Onglet « Chasseur » : fiche du familier et des munitions" },
  { key = "pullTips", type = "toggle", label = "Rappels avant le pull : « active le Faucon », « pose la Marque » sur un élite" },
  { key = "bar", type = "toggle", label = "Barre de tir automatique (se tait si les barres de swing du jeu sont affichées)" },
  { key = "trapBar", type = "toggle", label = "Barre de piège : posé, recharge (mode édition pour déplacer)" },
  { key = "fdTimer", type = "toggle", label = "Feindre la mort : recharge de 30 s dans la barre de piège" },
  { key = "fleeAlert", type = "toggle", label = "Alerte « ennemi qui fuit » (il ramène des amis)" },
  { key = "rangeLight", type = "toggle", label = "Voyant de portée en combat : à portée de tir, zone morte, au contact, familier trop loin" },
  { key = "beastTip", type = "toggle", label = "Bêtes : le rang qu'elles apprennent à ton familier (infobulle, patte sur la barre de nom)" },
  { key = "fleeLearn", type = "toggle", label = "Fuyards : retenir les monstres qui fuient à bas PV (infobulle)" },
  { key = "stablePlan", type = "toggle", label = "Écurie : retenir tes familiers et le plan pour apprendre un rang sans perdre le tien" },
  { key = "buffEnd", type = "toggle", label = "Avant le pull : un buff long (Bien nourri, élixir, parchemin…) finit dans moins d'une minute" },
  { key = "huntTrack", type = "toggle", label = "Pistage conseillé : celui du type de tes monstres de quête (ou des bêtes pour une bête à apprivoiser)" },
  { key = "ammoWarn", type = "range", label = "Alerte munitions sous", min = 50, max = 2000, step = 50 },
}

TreeAI.Hunter = M
if type(TreeAI.RegisterModule) == "function" then
  local ok, r = pcall(TreeAI.RegisterModule, TreeAI, "Hunter", M)
  if ok and type(r) == "table" then M = r; TreeAI.Hunter = r end
elseif CreateFrame then
  -- Sans cœur : activation autonome à la connexion.
  local boot = CreateFrame("Frame")
  boot:RegisterEvent("PLAYER_LOGIN")
  boot:SetScript("OnEvent", function() pcall(M.Enable, M) end)
end

-- (5.1 CLEAN, entrée dans le profil par défaut) plus de passage dans le cycle du cœur (toutes les 3 s en marchant) :
-- un tour complet toutes les 30 s hors combat (2 min immobile), voir M:Enable ; les événements du familier, des sacs
-- et du combat font le reste.
function M.FullCheck()
  if not M.enabled or inCombat() then return end
  pcall(M.CheckPet, M); pcall(M.CheckAmmo, M); pcall(M.CheckAspect, M); pcall(M.CheckTraining, M)
  pcall(M.CheckHuntTrack)
  pcall(M.PushTab, M)
end
