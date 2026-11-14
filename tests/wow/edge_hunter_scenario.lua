-- Harness scenario (5.2 EDGE-A, items 2, 5, 7) : Chasseur (Hunter.lua), profil par défaut « sur ».
--  2. « Cette bête t'apprend Morsure 4 » : infobulle (« à vérifier » tant que non vérifié) et patte sur la barre de nom ;
--     Connaissance des bêtes lue dans l'infobulle du jeu → « vérifié » pour toujours ; rien en combat.
--  5. Écurie lue (C_StableInfo simulée : 2 familiers, 0 place libre) → plan en 5 étapes, cochées sur les événements ;
--     « inutile » quand un familier en écurie a déjà le rang.
--  7. Fuyards appris : 3 émotes « tente de fuir » + 1 kill propre → « Fuit (3 fois sur 4) » ; charge secrète ignorée.
-- Noms factices. lua5.1 tests/wow/harness.lua --class HUNTER --scenario tests/wow/edge_hunter_scenario.lua wow_addon/TreeAI
return function(M, ctx)
  local T = TreeAI
  local check = ctx.check
  local H, F = T.Hunter, T.Finder
  check(H and H.enabled and F and F.TeachPlan, "Chasseur allumé, plan de Chercher présent")
  if not (H and H.enabled and F and F.TeachPlan) then return end
  for _, k in ipairs({ "beastTip", "fleeLearn", "stablePlan" }) do check(H.db[k] == true, "option " .. k .. " allumée d'office") end
  if M.inCombat then M.LeaveCombat() end
  local S = T._suggestions
  local function line(k) local e = S["Hunter:" .. k] return e and e.text, e end
  local known = { Morsure = 3 }
  local oldPK = F.PetKnown
  F.PetKnown = function() local o = {} for k, v in pairs(known) do o[k] = v end return o end
  local function petChanged() M.FireEvent("UNIT_PET", "player") end
  M.pet.exists, M.pet.name, M.pet.family, M.pet.level = true, "Crocdur", "Loup", 25
  petChanged()
  local GT = GameTooltip
  local function tip(unit)
    GT.GetUnit = function() return (M.units[unit] or M.target).name, unit end
    GT.__lines = {}
    if T.UnitTipsChanged then T:UnitTipsChanged() end
    T._OnUnitTip(GT)
    return table.concat(GT.__lines, "\n")
  end

  -- ---------------------------------------------------------------- 2. bête qui apprend un rang
  local beast = { exists = true, hostile = true, name = "Ravageur noir", guid = "Creature-0-0-0-0-628-11", level = 25,
    family = "Loup", creatureType = "Bête" }
  M.units.mouseover = beast
  local t = tip("mouseover")
  check(t:find("Apprivoisable : Morsure 4 (tu as 3) · à vérifier", 1, true), "infobulle : rang à gagner, approximatif : " .. t)
  local cat = { exists = true, hostile = true, name = "Rôdeur sélénien", guid = "Creature-0-0-0-0-2071-3", level = 15,
    family = "Félin", creatureType = "Bête" }
  M.units.mouseover = cat
  t = tip("mouseover")
  check(t:find("Apprivoisable : Griffe 2 · à vérifier", 1, true) and not t:find("nouveau", 1, true),
    "un loup n'apprend pas Griffe : pas annoncé comme un gain : " .. t)
  M.units.mouseover = { exists = true, hostile = true, name = "Kobold-test", guid = "Creature-0-0-0-0-40-1", level = 20,
    creatureType = "Humanoïde" }
  check(not tip("mouseover"):find("Apprivoisable", 1, true), "humanoïde : aucune ligne")
  -- Connaissance des bêtes : lignes brutes du jeu → vérifié
  local oldTI = rawget(_G, "C_TooltipInfo")
  rawset(_G, "C_TooltipInfo", setmetatable({ GetUnit = function(u)
    if u == "target" then return { lines = { { leftText = "Ravageur noir" }, { leftText = "Niveau 25 Bête" },
      { leftText = "Régime : Viande" }, { leftText = "Techniques : Morsure (Rang 5), Célérité (Rang 1)" } } } end
  end }, { __index = oldTI }))
  M.target = beast
  M.FireEvent("PLAYER_TARGET_CHANGED")
  M.FireEvent("UNIT_SPELLCAST_SUCCEEDED", "player", "Cast-1", 1462)
  M.Advance(0.5, 0.1)
  local L = TreeAIDB.learn and TreeAIDB.learn.beasts
  check(L and L[628] and L[628].src == "lore", "Connaissance des bêtes retenue par n° de PNJ")
  check(TreeAIDB.diag and TreeAIDB.diag.lore and #TreeAIDB.diag.lore.lines == 4, "lignes brutes gardées une fois (diag.lore)")
  M.units.mouseover = beast
  t = tip("mouseover")
  check(t:find("Apprivoisable : Célérité 1 (nouveau) · Morsure 5 (tu as 3) · vérifié", 1, true), "infobulle vérifiée : " .. t)
  M.EnterCombat()
  check(not tip("mouseover"):find("Apprivoisable", 1, true), "en combat : aucune ligne")
  M.LeaveCombat()
  -- barre de nom : patte (hors combat seulement) ; l'ancien client (legacy) n'a pas C_NamePlate
  local NP = rawget(_G, "C_NamePlate")
  if NP and NP.GetNamePlateForUnit then
  M.units.nameplate1 = beast
  M.FireEvent("NAME_PLATE_UNIT_ADDED", "nameplate1")
  M.Advance(0.5, 0.1)
  local b = H._badges.nameplate1
  check(b and b:IsShown() and b.icon:IsShown(), "patte sur la barre de nom de la bête")
  M.EnterCombat()
  M.units.nameplate2 = beast
  M.FireEvent("NAME_PLATE_UNIT_ADDED", "nameplate2")
  M.Advance(0.5, 0.1)
  check(H._badges.nameplate2 == nil, "en combat : barres de nom intouchées")
  M.LeaveCombat()
  M.FireEvent("NAME_PLATE_UNIT_REMOVED", "nameplate1")
  check(not b:IsShown(), "barre partie : patte cachée")
  M.units.nameplate1, M.units.nameplate2 = nil, nil
  end

  -- ---------------------------------------------------------------- 5. écurie + plan
  local stabled = { { slotID = 6, name = "Chat-test", familyName = "Félin", level = 24, petAbilities = { 16829 },
    creatureID = 2071, loyaltyLevel = 3 } }
  local active = { { slotID = 1, name = "Crocdur", familyName = "Loup", level = 25, petAbilities = { 17256 },
    creatureID = 1766, loyaltyLevel = 4 } }
  local slots = 1
  local oldSI = rawget(_G, "C_StableInfo")
  rawset(_G, "C_StableInfo", { GetStabledPetList = function() return stabled end, GetActivePetList = function() return active end,
    GetNumStableSlots = function() return slots end, GetNextStableSlotCost = function() return 30000 end,
    GetNumStablePets = function() return #stabled end })
  M.FireEvent("PET_STABLE_SHOW")
  local st = H.Stable()
  check(st and st.slots == 1 and #st.pets == 2 and st.pets[2].ab["Griffe"] == 3, "écurie retenue (2 familiers, techniques lues)")
  M.target = { exists = false }
  M.FireEvent("PLAYER_TARGET_CHANGED")
  M.target = beast
  M.FireEvent("PLAYER_TARGET_CHANGED")
  local txt, e = line("teach")
  check(txt == "Apprends Morsure 5 sans perdre ton Crocdur : 5 étapes (clic)", "ligne du plan : " .. tostring(txt))
  local tt = e and (type(e.tooltip) == "table" and table.concat(e.tooltip, "\n") or tostring(e.tooltip)) or ""
  check(tt:find("1) Range ton Crocdur à l'écurie (place libre : 0, achète-en une, 3 po)", 1, true), "étape 1 : " .. tt)
  check(tt:find("2) Apprivoise Ravageur noir", 1, true) and tt:find("5) Dressage des bêtes : Morsure 5 à ton Crocdur", 1, true),
    "étapes 2 et 5")
  if e and e.onClick then M.Hw(e.onClick) end
  txt = line("plan")
  check(txt and txt:find("^Morsure 5 %(étape 1/5%) : Range ton Crocdur"), "plan suivi, étape 1 : " .. tostring(txt))
  check(M.IsEventRegistered("CHAT_MSG_SYSTEM"), "« Vous avez appris » écouté seulement pendant un plan")
  -- il achète une place et range son loup
  slots = 2
  stabled = { stabled[1], { slotID = 7, name = "Crocdur", familyName = "Loup", level = 25, petAbilities = { 17256 }, creatureID = 1766 } }
  active = {}
  M.FireEvent("PET_STABLE_UPDATE")
  txt = line("plan")
  check(txt and txt:find("(étape 2/5) : Apprivoise Ravageur noir", 1, true), "étape 1 cochée par l'écurie : " .. tostring(txt))
  -- il apprivoise la bête
  M.pet.name, M.pet.family = "Ravageur noir", "Loup"
  known = { Morsure = 5 }
  petChanged()
  txt = line("plan")
  check(txt and txt:find("(étape 3/5)", 1, true), "étape 2 cochée (nouveau familier) : " .. tostring(txt))
  M.FireEvent("CHAT_MSG_SYSTEM", "Vous avez appris une nouvelle technique : Morsure (Rang 5).")
  txt = line("plan")
  check(txt and txt:find("(étape 4/5) : Reprends ton Crocdur", 1, true), "étape 3 cochée (« Vous avez appris ») : " .. tostring(txt))
  M.pet.name, M.pet.family = "Crocdur", "Loup"
  known = { Morsure = 3 }
  petChanged()
  txt = line("plan")
  check(txt and txt:find("(étape 5/5) : Dressage des bêtes", 1, true), "étape 4 cochée (ton loup revenu) : " .. tostring(txt))
  known = { Morsure = 5 }
  petChanged()
  check(line("plan") == nil and not H.PlanActive(), "rang appris par ton loup : plan terminé")
  check(not M.IsEventRegistered("CHAT_MSG_SYSTEM"), "plan fini : plus d'écoute du chat système")
  -- un familier en écurie a déjà le rang : inutile d'apprivoiser
  M.pet.name, M.pet.family = "Griffu", "Félin"
  known = { Griffe = 1 }
  stabled = { { slotID = 6, name = "Chat-test", familyName = "Félin", level = 24, petAbilities = { 16829 }, creatureID = 2071 } }
  active = { { slotID = 1, name = "Griffu", familyName = "Félin", level = 25, petAbilities = { 16827 }, creatureID = 2071 } }
  petChanged()
  M.FireEvent("PET_STABLE_SHOW")
  M.target = { exists = true, hostile = true, name = "Humar-test", guid = "Creature-0-0-0-0-5828-2", level = 23,
    family = "Félin", creatureType = "Bête" }
  M.FireEvent("PLAYER_TARGET_CHANGED")
  txt = line("teach")
  check(txt == "Inutile d'apprivoiser : ton Chat-test en écurie a déjà Griffe 3", "inutile : " .. tostring(txt))
  rawset(_G, "C_StableInfo", oldSI)
  rawset(_G, "C_TooltipInfo", oldTI)

  -- ---------------------------------------------------------------- 7. fuyards appris
  local function emote(guid) M.FireEvent("CHAT_MSG_MONSTER_EMOTE", "%s tente de fuir !", "Gnoll-test", "", "", "", "", 0, 0, "", 0, 0, guid) end
  for i = 1, 3 do emote("Creature-0-0-0-0-4321-" .. i) end
  emote("Creature-0-0-0-0-4321-3")   -- la même bête deux fois : comptée une fois
  local fl = TreeAIDB.learn.flee[4321]
  check(fl and fl.f == 3, "3 fuites retenues (n° de PNJ du GUID) : " .. tostring(fl and fl.f))
  local gnoll = { exists = true, hostile = true, name = "Gnoll-test", guid = "Creature-0-0-0-0-4321-9", level = 25,
    creatureType = "Humanoïde", dead = true }
  M.target = gnoll
  M.FireEvent("CHAT_MSG_COMBAT_XP_GAIN", "Gnoll-test meurt, vous gagnez 100 points d'expérience.")
  M.Advance(0.5, 0.1)
  check(fl.k == 1, "un kill sans fuite compté : " .. tostring(fl.k))
  M.target = { exists = true, hostile = true, name = "Gnoll-test", guid = "Creature-0-0-0-0-4321-2", dead = true }
  M.FireEvent("CHAT_MSG_COMBAT_XP_GAIN", "Gnoll-test meurt, vous gagnez 100 points d'expérience.")
  M.Advance(0.5, 0.1)
  check(fl.k == 1, "le kill d'un exemplaire qui a fui n'est pas « sans fuir »")
  gnoll.dead = false
  M.units.mouseover = gnoll
  t = tip("mouseover")
  check(t:find("Fuit (3 fois sur 4) : Trait de choc vers 25 %", 1, true), "infobulle du fuyard : " .. t)
  if M.flavor == "forever" then
    M.chatLockdown = true
    emote("Creature-0-0-0-0-4321-77")
    M.chatLockdown = nil
    check(fl.f == 3, "émote secrète (rencontre de boss) : ignorée")
  end
  F.PetKnown = oldPK
  M.target, M.units.mouseover = { exists = false }, nil
  check(#M.blocked == 0, "aucune action bloquée (" .. #M.blocked .. ")")
end
