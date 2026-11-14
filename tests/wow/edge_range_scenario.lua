-- Harness scenario (5.2 EDGE-A, item 1) : voyant de portée du chasseur en combat (Hunter.lua), profil par défaut « sur ».
-- C_Spell.IsSpellInRange simulée par bandes de distance (0–5 m au contact, 5–8 m rien, 8–35 m tir) : les trois états,
-- aucun cadre créé en combat, minuteur arrêté hors combat, valeur lisible même avec TREEAI_WOW_SECRET_RETURNS=always.
-- Noms factices. lua5.1 tests/wow/harness.lua --class HUNTER --scenario tests/wow/edge_range_scenario.lua wow_addon/TreeAI
return function(M, ctx)
  local T = TreeAI
  local check = ctx.check
  local H = T.Hunter
  check(H and H.enabled, "module Chasseur allumé (profil par défaut)")
  if not (H and H.enabled) then return end
  check(H.db and H.db.rangeLight == true, "option « Voyant de portée » allumée d'office")
  if M.inCombat then M.LeaveCombat() end
  M.spells[75].minRange, M.spells[75].maxRange = 8, 35
  M.spells[2974] = nil
  local RL = H._range
  RL.minRange = nil
  H.ReadMinRange()
  local CS = rawget(_G, "C_Spell")
  check(RL.minRange == 8 or not (CS and CS.GetSpellInfo), "portée minimale du tir lue dans le jeu : " .. tostring(RL.minRange))
  RL.minRange = RL.minRange or 8
  RL.sampled = false
  if TreeAIDB and TreeAIDB.diag then TreeAIDB.diag.range = nil end
  check(RL.frame ~= nil, "cadre du voyant construit hors combat")
  -- bandes de distance (id ou nom du sort : le client moderne passe par l'ancien IsSpellInRange(nom))
  local dist, petDist = 20, 10
  local calls = 0
  local NAME = { [75] = 75, [2973] = 2973, [136] = 136, ["Tir automatique"] = 75, ["Attaque du raptor"] = 2973,
    ["Guérison du familier"] = 136 }
  M.spellRange = function(s, u)
    calls = calls + 1
    local id = NAME[s]
    if u == "pet" then if id == 136 then return petDist <= 45 and 1 or 0 end return nil end
    if id == 75 then return (dist >= 8 and dist <= 35) and 1 or 0 end
    if id == 2973 then return dist <= 5 and 1 or 0 end
    return nil
  end
  local function txt() return RL.frame.text:GetText(), RL.frame:IsShown() end
  M.target = { exists = true, hostile = true, name = "Loup-test", guid = "Creature-0-0-0-0-3824-1", level = 26 }
  M.FireEvent("PLAYER_TARGET_CHANGED")
  check(RL.ticker == nil, "hors combat : pas de minuteur")
  local nFrames = #M.frames
  M.EnterCombat()
  M.Advance(0.3, 0.1)
  local t, shown = txt()
  check(shown and t == "À portée de tir", "20 m : « À portée de tir » (" .. tostring(t) .. ")")
  dist = 3 M.Advance(0.3, 0.1)
  t, shown = txt()
  check(shown and t == "Au contact : Attaque du raptor", "3 m : au contact (" .. tostring(t) .. ")")
  dist = 6 M.Advance(0.3, 0.1)
  t, shown = txt()
  check(shown and t == "ZONE MORTE : recule de 3 pas", "6 m après le contact : zone morte (" .. tostring(t) .. ")")
  dist = 12 M.Advance(0.3, 0.1)
  check(txt() == "À portée de tir", "12 m : de nouveau à portée")
  dist = 40 M.Advance(0.3, 0.1)
  t, shown = txt()
  check(not shown, "de « à portée » à « rien ne porte » (trop loin ou trop près ?) : voyant caché, jamais deviné ("
    .. tostring(t) .. ")")
  dist, petDist = 20, 60
  M.Advance(3.2, 0.1)   -- le familier est relu toutes les 3 s
  check(RL.frame.pet:GetText() == "Familier hors de portée de Guérison du familier", "familier trop loin : seconde ligne")
  petDist = 10
  M.Advance(3.2, 0.1)
  check(RL.frame.pet:GetText() == "", "familier revenu : ligne effacée")
  check(#M.frames == nFrames, "aucun cadre créé en combat (" .. (#M.frames - nFrames) .. ")")
  -- cible amie en combat : voyant éteint
  M.target = { exists = true, hostile = false, name = "Amie", guid = "Player-0-2" }
  M.FireEvent("PLAYER_TARGET_CHANGED")
  check(RL.ticker == nil and not RL.frame:IsShown(), "cible non hostile : minuteur arrêté, voyant caché")
  M.target = { exists = true, hostile = true, name = "Loup-test", guid = "Creature-0-0-0-0-3824-1", level = 26 }
  M.FireEvent("PLAYER_TARGET_CHANGED")
  check(RL.ticker ~= nil, "cible hostile en combat : minuteur relancé")
  -- client sans portée minimale (lue à 0) : jamais « zone morte »
  RL.minRange = 0
  M.target = { exists = true, hostile = false, name = "Amie", guid = "Player-0-2" }
  M.FireEvent("PLAYER_TARGET_CHANGED")
  M.target = { exists = true, hostile = true, name = "Loup-test", guid = "Creature-0-0-0-0-3824-1", level = 26 }
  M.FireEvent("PLAYER_TARGET_CHANGED")
  dist = 3 M.Advance(0.3, 0.1)
  dist = 6 M.Advance(0.3, 0.1)
  check(not RL.frame:IsShown(), "portée minimale 0 sur ce client : pas de zone morte annoncée")
  RL.minRange = 8
  M.LeaveCombat()
  check(RL.ticker == nil and not RL.frame:IsShown(), "fin du combat : minuteur arrêté, voyant caché")
  local c0 = calls
  M.Advance(3, 0.2)
  check(calls == c0, "hors combat : aucune lecture de portée (" .. (calls - c0) .. ")")
  -- la 1re lecture en combat est gardée pour le rapport d'erreurs
  local dg = TreeAIDB and TreeAIDB.diag and TreeAIDB.diag.range
  check(dg and dg.secret == false and dg.minRange == 8, "diag.range : lisible en combat, portée mini 8")
  -- option coupée : rien
  H.db.rangeLight = false
  if H.OnOptionChanged then H:OnOptionChanged("rangeLight", false) end
  M.EnterCombat()
  M.Advance(0.5, 0.1)
  check(RL.ticker == nil and not RL.frame:IsShown(), "option coupée : rien en combat")
  M.LeaveCombat()
  H.db.rangeLight = true
  M.spellRange = nil
  M.target = { exists = false }
  check(#M.blocked == 0, "aucune action bloquée (" .. #M.blocked .. ")")
end
