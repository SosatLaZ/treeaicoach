local tonumber = function(v) return _G.tonumber(v) end   -- tonumber(f()) : un 2e retour de f n'est jamais une base
-- TreeAI — « Zones chaudes JcJ » (5.2 EDGE-B, B12). Seulement quand des joueurs peuvent t'attaquer (drapeau JcJ :
-- serveur JcJ en zone contestée, ou mode guerre). Données vraies, à toi seulement :
--  * joueurs ennemis VUS (barres de nom, via T:OnPlates ; un même joueur compté une fois par 10 min), rangés dans la case
--    de 200 m où TU étais (leur position n'est pas lisible) ; compte « ce soir » = les 6 dernières heures ;
--  * « sûrement tué par un joueur » : PLAYER_DEAD alors qu'un joueur ennemi te ciblait (barre de nom « te cible ») dans
--    les 10 s, ou était ta cible à ta mort : une DÉDUCTION (pas de journal de combat sur Forever), dite comme telle ;
--  * oublié après 3 jours.
-- Le trajet de route6 n'a pas d'entrée pour un autre danger que tes morts : ici une ligne à part, quand la droite vers
-- la cible de ta boussole (ou ta case) traverse une case chaude. Rien en combat, rien dans le chat, lecture seule.
local T = _G.TreeAI
if not (T and T.RegisterModule) then return end
local G = _G

local M = T:RegisterModule("PvPZones", {
  title = "Zones chaudes JcJ",
  description = "Serveur JcJ : où tu as vu des ennemis ce soir et où tu as sûrement été tué par un joueur, avant que ton trajet y passe.",
  defaults = { enabled = true, warn = true },
  charDefaults = { heat = {} },
  options = {
    { key = "warn", type = "toggle", label = "Prévenir avant d'entrer dans une zone chaude JcJ (ennemis vus ce soir, mort récente)", section = "JcJ" },
  },
})
T.PvPZones = M

local floor, max, min, sqrt = math.floor, math.max, math.min, math.sqrt
local fmt = string.format
local CELL, KEEP_S, NIGHT_S, SEEN_S, HOSTILE_S, CAP = 200, 3 * 86400, 6 * 3600, 600, 10, 300
M.CELL = CELL
local function pass(ok, ...) if ok then return ... end local sw = _G.TreeAI and _G.TreeAI.Swallow if sw then sw((...), "PvPZones") end return nil end
local function try(fn, ...) if type(fn) ~= "function" then return nil end return pass(pcall(fn, ...)) end
local function secret(v) local f = rawget(G, "issecretvalue") return v ~= nil and f ~= nil and f(v) and true or false end
local function ns(v) if secret(v) then return nil end return v end
local function num(v) if secret(v) then return nil end return tonumber(v) end
local function clock() return num(try(G.GetTime)) or 0 end
local function epoch() return num(try(G.GetServerTime)) or num(try(G.time)) or floor(clock()) end
local function inCombat() return try(G.InCombatLockdown) and true or false end

--- des joueurs peuvent-ils t'attaquer ? (drapeau JcJ, ou mode guerre) — sinon le module ne fait rien
function M.PvPOn()
  local P = rawget(G, "C_PvP")
  if type(P) == "table" and type(P.IsWarModeActive) == "function" and ns(try(P.IsWarModeActive)) then return true end
  return ns(try(G.UnitIsPVP, "player")) and true or false
end
local function heat()
  local c = M.char
  if type(c) ~= "table" then return nil end
  c.heat = type(c.heat) == "table" and c.heat or {}
  return c.heat
end
local function myCell()
  local y, x, _, inst = try(G.UnitPosition, "player")
  y, x, inst = num(y), num(x), num(inst)
  if not (x and y and inst) then return nil end
  local ii, kind = try(G.IsInInstance)
  if ii and kind and kind ~= "none" then return nil end
  return inst .. ":" .. floor(y / CELL) .. ":" .. floor(x / CELL), inst, y, x
end
M.MyCell = myCell
local function cellRec(key, create)
  local H = heat()
  if not (H and key) then return nil end
  local e = H[key]
  if type(e) ~= "table" and create then
    local n, oldK, oldT = 0, nil, nil
    for k, v in pairs(H) do n = n + 1 local t = type(v) == "table" and (tonumber(v.last) or 0) or 0 if not oldT or t < oldT then oldK, oldT = k, t end end
    if n >= CAP and oldK then H[oldK] = nil end
    e = { e = 0, k = 0 }
    H[key] = e
  end
  return e
end
--- oubli : 3 jours sans rien ; « ce soir » = 6 h
function M.Prune()
  local H = heat()
  local t = epoch()
  for k, v in pairs(H or {}) do
    if type(v) ~= "table" or t - (tonumber(v.last) or 0) > KEEP_S then H[k] = nil
    elseif v.since and t - v.since > NIGHT_S then v.e, v.since, v.fac = 0, nil, nil end
  end
end

local seen, seenN = {}, 0
local hostileAt = -1e9
--- un joueur ennemi visible (barre de nom) : compté dans TA case, une fois par 10 min ; « te cible » noté
function M.OnEnemyUnit(unit)
  if type(unit) ~= "string" or not M.PvPOn() then return end
  if not (ns(try(G.UnitIsPlayer, unit)) and ns(try(G.UnitCanAttack, "player", unit))) then return end
  if ns(try(G.UnitIsUnit, unit .. "target", "player")) then hostileAt = clock() end
  if inCombat() then return end                          -- GUID secret en combat : rien de rangé
  local guid = ns(try(G.UnitGUID, unit))
  if type(guid) ~= "string" then return end
  local t = clock()
  if seen[guid] and t - seen[guid] < SEEN_S then return end
  if not seen[guid] then seenN = seenN + 1 if seenN > 400 then seen, seenN = {}, 1 end end
  seen[guid] = t
  local key = myCell()
  local e = key and cellRec(key, true)
  if not e then return end
  local now_ = epoch()
  if e.since and now_ - e.since > NIGHT_S then e.e, e.since = 0, nil end
  e.e, e.since, e.last = (e.e or 0) + 1, e.since or now_, now_
  local fac = ns(try(G.UnitFactionGroup, unit))
  if type(fac) == "string" then e.fac = fac end
  local z = ns(try(G.GetSubZoneText))
  if type(z) ~= "string" or z == "" then z = ns(try(G.GetZoneText)) end
  if type(z) == "string" and z ~= "" then e.z = T.Cut and T.Cut(z, 30, "") or z end
end
function M.OnTarget()
  if ns(try(G.UnitIsPlayer, "target")) and ns(try(G.UnitCanAttack, "player", "target")) then hostileAt = clock() end
end
--- mort : un joueur ennemi te ciblait ou était ta cible dans les 10 s → « sûrement tué par un joueur » dans cette case
function M.OnDead()
  M.OnTarget()   -- (5.2 INTEG) ta cible au moment de la mort (plus d'écoute de chaque changement de cible)
  if not M.PvPOn() or clock() - hostileAt > HOSTILE_S then return false end
  local key = myCell()
  local e = key and cellRec(key, true)
  if not e then return false end
  e.k, e.lk, e.last = (e.k or 0) + 1, epoch(), epoch()
  local z = ns(try(G.GetSubZoneText))
  if type(z) == "string" and z ~= "" then e.z = T.Cut and T.Cut(z, 30, "") or z end
  return true
end
--- une case est « chaude » : ≥ 3 ennemis vus ce soir, ou tué par un joueur il y a moins de 2 h
function M.Hot(e, t)
  if type(e) ~= "table" then return false end
  t = t or epoch()
  return ((e.e or 0) >= 3 and e.since and t - e.since <= NIGHT_S) or (e.lk and t - e.lk <= 2 * 3600) or false
end
--- « Attention : 7 Alliance vus ce soir autour de Camp des harpies, sûrement tué par un joueur là il y a 20 min »
function M.Text(e, t)
  t = t or epoch()
  local parts = {}
  if (e.e or 0) >= 3 and e.since and t - e.since <= NIGHT_S then
    parts[#parts + 1] = fmt("%d %s vus ce soir", e.e, e.fac or "ennemis")
  end
  local where = e.z and (" autour de " .. e.z) or " par ici"
  local txt = "Attention : " .. (parts[1] and (parts[1] .. where) or ("zone chaude" .. where))
  if e.lk and t - e.lk <= 2 * 3600 then
    txt = txt .. fmt(", sûrement tué par un joueur là il y a %d min", max(1, floor((t - e.lk) / 60)))
  end
  return txt
end
--- la case chaude sur ton chemin : la droite vers la cible de la boussole (même continent), sinon ta case et ses voisines
function M.OnPath()
  local H = heat()
  if not (H and next(H)) then return nil end
  local key, inst, y, x = myCell()
  if not key then return nil end
  local t = epoch()
  local pts = {}
  local Cm = T.Compass
  local cur = Cm and Cm.Current and try(Cm.Current)
  if type(cur) == "table" and cur.mapID and cur.x and Cm.Geo and Cm.Geo.World then
    local tx, ty = tonumber(cur.x), tonumber(cur.y)
    if tx and ty and tx <= 1 and ty <= 1 then tx, ty = tx * 100, ty * 100 end
    local c, wy, wx = try(Cm.Geo.World, cur.mapID, tx, ty)
    if c == inst and wy and wx then
      local d = sqrt((wy - y) ^ 2 + (wx - x) ^ 2)
      local steps = min(60, max(1, floor(d / 70)))
      for i = 0, steps do local f = i / steps pts[#pts + 1] = { y + (wy - y) * f, x + (wx - x) * f } end
    end
  end
  if #pts == 0 then pts[1] = { y, x } end
  local done = {}
  for _, p in ipairs(pts) do
    local cy, cx = floor(p[1] / CELL), floor(p[2] / CELL)
    for dy = -1, 1 do
      for dx = -1, 1 do
        local k = inst .. ":" .. (cy + dy) .. ":" .. (cx + dx)
        if not done[k] then
          done[k] = true
          local e = H[k]
          if M.Hot(e, t) then return e, k end
        end
      end
    end
  end
  return nil
end
local warned = {}
function M.Check()
  if not (M.db and M.db.warn ~= false) or inCombat() or not M.PvPOn() then return nil end
  local e, k = M.OnPath()
  if not e then return nil end
  local t = clock()
  if warned[k] and t - warned[k] < 600 then return nil end
  warned[k] = t
  local txt = M.Text(e)
  M:Suggest("hot", txt, 2, { ttl = 120, tooltip = { "Zone chaude JcJ", "Ennemis vus par toi ce soir dans cette zone, et ta dernière mort avec un joueur ennemi sur toi.",
    "« Sûrement tué par un joueur » est une déduction : le jeu ne dit pas qui t'a tué." } })
  return txt
end

function M:OnEnable()
  M.Prune()
  if T.OnPlates then
    T:OnPlates(M, function(_, units)
      if not M.PvPOn() then return end
      for unit in pairs(units) do M.OnEnemyUnit(unit) end
    end)
  end
  M:RegisterEvent("PLAYER_DEAD", function() M.OnDead() end)
  M:RegisterEvent("ZONE_CHANGED", function() pcall(M.Check) end)
  M:RegisterEvent("ZONE_CHANGED_NEW_AREA", function() pcall(M.Check) end)
end
function M:OnDisable() seen, seenN = {}, 0 end
