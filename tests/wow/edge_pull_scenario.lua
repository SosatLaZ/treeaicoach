-- Harness scenario (5.2 EDGE-A, item 17) : « Avant le pull » (Fight.lua, profil « tout » : le module Combat est coupé
-- dans le profil par défaut) — un buff long qui finit dans moins d'une minute quand tu cibles un hostile hors combat.
-- (5.2 INTEG) un chasseur l'a par le module Chasseur (profil « sur » aussi : integ52_scenario.lua) : en « tout », la
-- ligne vient du Chasseur et jamais deux fois (Combat se tait) ; les autres classes l'ont par Combat.
-- Noms factices. lua5.1 tests/wow/harness.lua --profile tout --scenario tests/wow/edge_pull_scenario.lua wow_addon/TreeAI
return function(M, ctx)
  local T = TreeAI
  local check = ctx.check
  local F = T.Fight
  check(F and F.EndingBuff and F:IsEnabled(), "module Combat chargé et allumé (profil tout)")
  if not (F and F.EndingBuff) then return end
  if M.inCombat then M.LeaveCombat() end
  local S = T._suggestions
  local hunter = T:PlayerClass() == "HUNTER"
  local KEY, OTHER = hunter and "Hunter:buffEnd" or "Fight:buffEnd", hunter and "Fight:buffEnd" or "Hunter:buffEnd"
  local OPT = hunter and T.Hunter.db or F.db
  -- moteur pur
  local n, l = F.EndingBuff({ { name = "Bien nourri", duration = 900, expires = 1040 }, { name = "Aspect du faucon", duration = 0, expires = 0 },
    { name = "Élixir-test", duration = 3600, expires = 1100 }, { name = "Court", duration = 30, expires = 1010 } }, 1000)
  check(n == "Bien nourri" and l == 40, "le buff long le plus pressé (jamais un aspect sans fin, jamais un buff court)")
  check(F.BuffText("Bien nourri", 40) == "Bien nourri finit dans 40 s : remange avant ce pull", "texte : remange")
  check(F.BuffText("Élixir-test", 52) == "Élixir-test finit dans 50 s : renouvelle-le avant ce pull", "texte : renouvelle")
  -- en jeu
  local now = M.now
  M.auras.player = { { name = "Bien nourri", duration = 900, expirationTime = now + 40, spellId = 19705, kind = "buff" },
    { name = "Aspect du faucon", duration = 0, expirationTime = 0, spellId = 13165, kind = "buff" } }
  M.target = { exists = true, hostile = true, name = "Loup-test", guid = "Creature-0-0-0-0-99-1", level = 26 }
  M.FireEvent("PLAYER_TARGET_CHANGED")
  local e = S[KEY]
  check(e and e.text == "Bien nourri finit dans 40 s : remange avant ce pull", "cible hostile hors combat : " .. tostring(e and e.text))
  check(not S[OTHER], "une seule ligne (pas de doublon " .. OTHER .. ")")
  M.auras.player[1].expirationTime = now + 600
  M.FireEvent("PLAYER_TARGET_CHANGED")
  check(not S[KEY], "encore 10 min : rien")
  M.auras.player[1].expirationTime = M.now + 30
  M.EnterCombat()
  M.FireEvent("PLAYER_TARGET_CHANGED")
  check(not S[KEY], "en combat : rien (durées secrètes sur Forever)")
  M.LeaveCombat()
  M.target = { exists = true, hostile = false, name = "Amie", guid = "Player-0-3" }
  M.FireEvent("PLAYER_TARGET_CHANGED")
  check(not S[KEY], "cible amie : rien")
  OPT.buffEnd = false
  M.target = { exists = true, hostile = true, name = "Loup-test", guid = "Creature-0-0-0-0-99-1", level = 26 }
  M.FireEvent("PLAYER_TARGET_CHANGED")
  check(not S[KEY], "option coupée : rien")
  OPT.buffEnd = true
  M.auras.player, M.target = {}, { exists = false }
  check(#M.blocked == 0, "aucune action bloquée (" .. #M.blocked .. ")")
end
