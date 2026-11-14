local tonumber = function(v) return _G.tonumber(v) end   -- tonumber(f()) : un 2e retour de f n'est jamais une base
-- TreeAI — « Annonces » (5.2 EDGE-B) : ce que le monde annonce et qui te concerne. LECTURE SEULE.
--  B9 « Quelqu'un cherche du monde pour ton donjon » : les canaux publics (CHAT_MSG_CHANNEL, lus hors verrou du chat)
--     sont écoutés SEULEMENT quand un donjon est prévu ou que ton journal a une quête élite / de donjon. Un message
--     compte s'il annonce un groupe (« LFM », « cherche », « tank / heal / dps »…) ET nomme ton donjon (nom, mot-clé,
--     abréviation courante) ou une de tes quêtes élites. En mémoire seulement (10 dernières, 5 min), rien de sauvé, rien
--     d'écrit. Le clic ouvre la zone de saisie avec « /w Nom » (ChatFrameUtil.SendTell) : c'est TOI qui écris et envoies.
--     Jamais SendChatMessage. Plafond : 5 messages lus par seconde.
--  B20 Foire de Sombrelune et fêtes : le calendrier du jeu (C_Calendar), une lecture par jour, s'il existe sur le client.
-- Lua 5.1, aucune globale, toutes les API sous pcall, valeurs secrètes écartées.
local T = _G.TreeAI
if not (T and T.RegisterModule) then return end
local G = _G

local M = T:RegisterModule("Annonces", {
  title = "Annonces",
  description = "Groupes cherchés sur les canaux pour ton donjon (clic = /w prêt, c'est toi qui envoies), Foire de Sombrelune et fêtes.",
  defaults = { enabled = true, lfg = true, fetes = true },
  charDefaults = {},
  options = {
    { key = "lfg", type = "toggle", label = "Canaux : quelqu'un cherche du monde pour ton donjon ou ta quête élite (clic = /w prêt)", section = "Groupe" },
    { key = "fetes", type = "toggle", label = "Calendrier : Foire de Sombrelune et fêtes en cours", section = "Monde" },
  },
})
T.Annonces = M

local floor, max, min = math.floor, math.max, math.min
local fmt = string.format
local function pass(ok, ...) if ok then return ... end local sw = _G.TreeAI and _G.TreeAI.Swallow if sw then sw((...), "Annonces") end return nil end
local function try(fn, ...) if type(fn) ~= "function" then return nil end return pass(pcall(fn, ...)) end
local function secret(v) local f = rawget(G, "issecretvalue") return v ~= nil and f ~= nil and f(v) and true or false end
local function str(v) if secret(v) or type(v) ~= "string" or v == "" then return nil end return v end
local function num(v) if secret(v) then return nil end return tonumber(v) end
local function clock() return num(try(G.GetTime)) or 0 end
local function cfg(k) return not (M.db and M.db[k] == false) end

-- ===================================================================== B9 : groupes cherchés
local TTL, KEEP, RATE = 300, 10, 5
-- abréviations courantes (canaux FR / EN) par clé de Data/Dungeons ; mots entiers seulement
local ALIAS = { RFC = { "rfc" }, WC = { "wc", "lam" }, SFK = { "sfk", "ombrecroc" }, BFD = { "bfd" }, RFK = { "rfk", "kraul" },
  GNOMER = { "gnomer" }, SM = { "sm", "cathé", "cathe", "cath", "armu", "biblio", "cimetière", "cimetiere" }, RFD = { "rfd" },
  ULDA = { "ulda" }, ZF = { "zf" }, MARA = { "mara" }, ST = { "temple" }, BRD = { "brd" }, BRS = { "lbrs", "ubrs", "brs" },
  DIREMAUL = { "dm", "hache" }, STRAT = { "strat" }, SCHOLO = { "scholo" } }
M.ALIAS = ALIAS
-- un message qui annonce un groupe
local LF = { "lfm", "lf1m", "lf2m", "lf3m", "lf4m", "lfg", "lf", "cherche", "cherchons", "recrute", "besoin", "need", "manque" }
local ROLE = { { "tank", "un tank" }, { "heal", "un soigneur" }, { "soigneur", "un soigneur" }, { "healer", "un soigneur" },
  { "dps", "un DPS" }, { "dd", "un DPS" } }
-- mot entier (texte brut) : rien de lettre / chiffre ASCII juste avant ni juste après (les accents comptent comme bord)
local function word(text, w)
  local i = 1
  while true do
    local a, b = text:find(w, i, true)
    if not a then return false end
    if not text:sub(a - 1, a - 1):find("^%w") and not text:sub(b + 1, b + 1):find("^%w") then return true end
    i = a + 1
  end
end
M.Word = word

--- ce que TU cherches : { {label, words = {..}} } — donjon prévu, donjons de ton niveau, quêtes élites / de donjon
function M.Targets()
  local out = {}
  local Dg = T.modules and T.modules.Dungeon
  local planned = Dg and Dg.Planned and try(Dg.Planned)
  local lvl = num(try(G.UnitLevel, "player")) or 0
  local list = T.Data and T.Data.Dungeons and T.Data.Dungeons.list or {}
  local eliteQ = {}
  local Q = T.modules and T.modules.Quests
  for _, q in ipairs(Q and type(Q.lastList) == "table" and Q.lastList or {}) do
    if type(q) == "table" and (q.elite or q.dungeon or q.groupTag) and type(q.title) == "string" and #q.title >= 6 then
      eliteQ[#eliteQ + 1] = q
    end
  end
  if not planned and #eliteQ == 0 then return out end   -- rien en jeu : on n'écoute pas
  for _, d in ipairs(list) do
    if type(d) == "table" and (d == planned or (lvl >= (d.min or 1) - 2 and lvl <= (d.max or 60) + 2)) then
      local words = { (d.n or ""):lower() }
      for _, k in ipairs(d.kw or {}) do words[#words + 1] = tostring(k):lower() end
      for _, a in ipairs(ALIAS[d.key or ""] or {}) do words[#words + 1] = a end
      out[#out + 1] = { label = d.n, words = words, planned = d == planned }
    end
  end
  for _, q in ipairs(eliteQ) do out[#out + 1] = { label = q.title, words = { q.title:lower() }, quest = true } end
  return out
end
--- un message de canal → { label, role } si quelqu'un cherche du monde pour une de tes cibles ; nil sinon (pure)
function M.Match(text, targets)
  if type(text) ~= "string" or #text < 4 then return nil end
  local t = text:lower()
  local lf = false
  for _, w in ipairs(LF) do if word(t, w) then lf = true break end end
  local role
  for _, r in ipairs(ROLE) do if word(t, r[1]) then role = role or r[2] lf = true end end
  if not lf then return nil end
  for _, tg in ipairs(targets or {}) do
    for _, w in ipairs(tg.words) do
      if w ~= "" and ((#w <= 6 and word(t, w)) or (#w > 6 and t:find(w, 1, true))) then return { label = tg.label, role = role } end
    end
  end
  return nil
end

M.recent = {}
local bucket, bucketAt = RATE, 0
local targetsC, targetsAt
local function targets()
  local t = clock()
  if not targetsC or t - targetsAt > 30 then targetsC, targetsAt = M.Targets(), t end
  return targetsC
end
--- CHAT_MSG_CHANNEL(text, sender, …, channelNumber (8), …, channelBaseName (9)) : lu, jamais écrit
function M.OnChannel(text, sender, _, _, _, _, _, chanNum, chanName)
  if not cfg("lfg") or secret(text) or secret(sender) then return end
  local t = clock()
  bucket = min(RATE, bucket + (t - bucketAt) * RATE)
  bucketAt = t
  if bucket < 1 then return end
  bucket = bucket - 1
  local who = str(sender)
  if not who then return end
  local m = M.Match(str(text), targets())
  if not m then return end
  local short = who
  local amb = rawget(G, "Ambiguate")
  if amb then short = str(try(amb, who, "short")) or who end
  for i = #M.recent, 1, -1 do if M.recent[i].who == who then table.remove(M.recent, i) end end
  M.recent[#M.recent + 1] = { who = who, name = short, label = m.label, role = m.role, at = t, chan = num(chanNum) or str(chanName) }
  while #M.recent > KEEP do table.remove(M.recent, 1) end
  M.ShowLFG()
end
--- « Canal 4 : Truc cherche un DPS pour Kraul (il y a 1 min) »
function M.LFGText(e, t)
  local ago = floor(((t or clock()) - e.at) / 60)
  return fmt("%s%s cherche %s pour %s (%s)", e.chan and ("Canal " .. tostring(e.chan) .. " : ") or "", T.Cut and T.Cut(e.name, 20, "") or e.name,
    e.role or "du monde", T.Cut and T.Cut(e.label, 34, "") or e.label, ago < 1 and "à l'instant" or ("il y a " .. ago .. " min"))
end
function M.ShowLFG()
  local t = clock()
  for i = #M.recent, 1, -1 do if t - M.recent[i].at > TTL then table.remove(M.recent, i) end end
  local e = M.recent[#M.recent]
  if not e then if M.Clear then M:Clear("lfg") end return end
  M:Suggest("lfg", M.LFGText(e, t), 2, { ttl = max(10, TTL - (t - e.at)), onClick = function() M.Whisper(e.who) end,
    tooltip = { "Chuchoter", "Ouvre la zone de saisie avec « /w " .. e.name .. " ».", "C'est toi qui écris et envoies : rien n'est envoyé tout seul." } })
end
--- ouvre la zone de saisie prête à chuchoter (le joueur écrit et envoie) ; jamais d'envoi
function M.Whisper(who)
  if type(who) ~= "string" then return false end
  local U = rawget(G, "ChatFrameUtil")
  if type(U) == "table" and type(U.SendTell) == "function" then return pcall(U.SendTell, who) end
  local f = rawget(G, "ChatFrame_SendTell")
  if type(f) == "function" then return pcall(f, who) end
  return false
end
local listening = false
--- (5.2 INTEG) en jeu ? test bon marché d'abord (donjon choisi, quête élite / de donjon au journal) : le détail des
--- cibles (donjons de ton niveau, mots-clés) n'est construit que si oui — le flux du journal passe ici à chaque quête
local function inPlay()
  local Dg = T.modules and T.modules.Dungeon
  if Dg and type(Dg.char) == "table" and Dg.char.planned then return true end
  local Q = T.modules and T.modules.Quests
  for _, q in ipairs(Q and type(Q.lastList) == "table" and Q.lastList or {}) do
    if type(q) == "table" and (q.elite or q.dungeon or q.groupTag) then return true end
  end
  return false
end
M.InPlay = inPlay
function M.UpdateListen()
  targetsC = nil
  local want = M._active and cfg("lfg") and inPlay() and #targets() > 0
  if want and not listening then
    listening = true
    M:RegisterEvent("CHAT_MSG_CHANNEL", function(_, _, ...) M.OnChannel(...) end)
  elseif not want and listening then
    listening = false
    M:UnregisterEvent("CHAT_MSG_CHANNEL")
  end
  return listening
end
function M.Listening() return listening end

-- ===================================================================== B20 : Foire de Sombrelune et fêtes
local WEEKDAY = { "dimanche", "lundi", "mardi", "mercredi", "jeudi", "vendredi", "samedi" }
local function dmf(title) local l = title:lower() return l:find("sombrelune", 1, true) or l:find("darkmoon", 1, true) end
--- événement du calendrier → ligne (pure) ; nil si ce n'est pas une fête
function M.FeteText(ev)
  if type(ev) ~= "table" or ev.calendarType ~= "HOLIDAY" then return nil end
  local title = str(ev.title)
  if not title then return nil end
  local e = type(ev.endTime) == "table" and ev.endTime or nil
  local untilTxt = ""
  local wd = e and num(e.weekday)
  if wd and WEEKDAY[wd] then untilTxt = " jusqu'à " .. WEEKDAY[wd]
  elseif e and num(e.monthDay) then untilTxt = " jusqu'au " .. num(e.monthDay) end
  if dmf(title) then
    return fmt("%s%s : buff de Sayge et tickets de la foire", T.Cut and T.Cut(title, 40, "") or title, untilTxt)
  end
  return fmt("Fête en cours : %s%s", T.Cut and T.Cut(title, 40, "") or title, untilTxt)
end
function M.ReadCalendar()
  if not cfg("fetes") then return nil end
  local C, D = rawget(G, "C_Calendar"), rawget(G, "C_DateAndTime")
  if not (type(C) == "table" and type(C.GetNumDayEvents) == "function" and type(C.GetDayEvent) == "function") then return nil end
  local now_ = type(D) == "table" and try(D.GetCurrentCalendarTime)
  local day = type(now_) == "table" and num(now_.monthDay)
  if not day then return nil end
  local n = num(try(C.GetNumDayEvents, 0, day)) or 0
  local best
  for i = 1, min(n, 20) do
    local ev = try(C.GetDayEvent, 0, day, i)
    local txt = M.FeteText(ev)
    if txt and (not best or dmf(txt)) then best = txt end
  end
  if M.char then M.char.calDay = (num(now_.year) or 0) * 400 + (num(now_.month) or 0) * 32 + day end
  if best then M:Suggest("fete", best, 1, { ttl = 3600 }) elseif M.Clear then M:Clear("fete") end
  return best
end
function M.OpenCalendarOnce()
  if not cfg("fetes") then return end
  local C, D = rawget(G, "C_Calendar"), rawget(G, "C_DateAndTime")
  if not (type(C) == "table" and type(C.OpenCalendar) == "function") then return end
  local now_ = type(D) == "table" and try(D.GetCurrentCalendarTime)
  local key = type(now_) == "table" and ((num(now_.year) or 0) * 400 + (num(now_.month) or 0) * 32 + (num(now_.monthDay) or 0)) or nil
  if key and M.char and M.char.calDay == key and not M.calStale then return end   -- une lecture par jour
  try(C.OpenCalendar)   -- demande les données (aucune fenêtre) ; réponse : CALENDAR_UPDATE_EVENT_LIST
end

function M:OnEnable()
  if T.OnQuestLog then T:OnQuestLog(M, function() M.UpdateListen() end) end
  M:RegisterEvent("CALENDAR_UPDATE_EVENT_LIST", function() pcall(M.ReadCalendar) end)
  M:RegisterEvent("PLAYER_ENTERING_WORLD", function(_, _, login, reload) if login or reload then T:After(8, M.OpenCalendarOnce) end end)
  T:After(1, M.UpdateListen)
  T:After(8, M.OpenCalendarOnce)
end
function M:OnDisable()
  listening = false
  M.recent = {}
end
