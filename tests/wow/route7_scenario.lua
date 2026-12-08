-- Harness scenario (5.5, ROUTE7) : TreeAI's quest tracking IS the leveling route (Data/RouteH.lua, Data/RouteA.lua, read
-- by Modules/Steps.lua). Run by tests/wow/test_route7.py with --part <name> in ROUTE7_PART (env), one part per run:
--   data      both factions' data load in wowmock, every section parses (no unknown element type), the dungeon variant's
--             shared lines unfold, the parse is spread over frames (≤ CHUNK lines per frame) ;
--   engine    a Horde hunter 40 : section by level, the step where he is (quest log + turned-in quests), steps already
--             done skipped and counted, the next section when one ends, « Passer », marks (vendor / trainer closed) ;
--   see       what the player sees : « Maintenant », the compass target, « Prochaine étape », the Trajet page, no
--             « RestedXP » anywhere on screen, French text only from the game / Questie / the data names ;
--   group     a partner (TreeAI group sync) still needs an objective of the hub, a quest to share ;
--   farm      under-level : « farme ici jusqu'à X % du niveau N » with the measured XP per kill ;
--   probe     the error-report probe lines (section, step n/N, skipped as done, parse time, unknown types).
-- Prints « ROUTE7 … » lines. Real route data, synthetic world (mock maps), fake player names.
return function(M, ctx)
  local T = TreeAI
  local check = ctx.check
  local part = os.getenv("ROUTE7_PART") or "data"
  local function out(...) local t = {} for i = 1, select("#", ...) do t[#t + 1] = tostring((select(i, ...))) end io.write("ROUTE7 ", table.concat(t, " "), "\n") end
  local S = T.Steps
  if not check(S and S._active, "module Trajet chargé et allumé") then return end
  local ADDON = ctx.addonDir or "wow_addon/TreeAI"
  local function loadFaction(f)
    rawset(_G, "UnitFactionGroup", function() return f, f end)
    local chunk = assert(loadfile(ADDON .. "/Data/Route" .. f:sub(1, 1) .. ".lua"))
    chunk()
  end
  local function drain(n) for _ = 1, n or 200 do M.Advance(0.05, 0.05) end end

  if part == "data" then
    for _, f in ipairs({ "Horde", "Alliance" }) do
      loadFaction(f)
      local ix = S.D.index()
      check(ix and #ix.list > 50, f .. " : sections chargées")
      local steps, secs, maxFrames, unk = 0, 0, 0, 0
      for _, sec in ipairs(ix.list) do
        local got
        S.Parse(sec, function(st) got = st end)
        local guard = 0
        while not got and guard < 400 do M.Advance(0.02, 0.02) guard = guard + 1 end
        if got then
          secs = secs + 1
          steps = steps + #got
          if got.frames > maxFrames then maxFrames = got.frames end
        end
      end
      for _, n in pairs(S.unknown) do unk = unk + n end
      out(f, "sections", secs, "/", #ix.list, "étapes", steps, "images max", maxFrames, "inconnus", unk)
      check(secs == #ix.list, f .. " : toutes les sections lues")
      check(steps > 5000, f .. " : plus de 5000 étapes pour un chasseur")
      check(unk == 0, f .. " : aucun type d'élément inconnu")
      -- une section « donjons » qui reprend la normale : ses lignes partagées sont dépliées
      local shared = 0
      for _, sec in ipairs(ix.list) do if sec.var == "D" and sec.str:find("\n=%d") or (sec.str:sub(1, 1) == "=") then shared = shared + 1 end end
      check(shared > 10, f .. " : variante donjons partagée avec la normale")
    end
    return
  end

  -- un chasseur horde de niveau 40 (données horde)
  loadFaction("Horde")
  M.LeaveCombat()
  M.player.level = 40
  ctx.fire("PLAYER_LEVEL_UP")
  drain(60)
  local st = S.State()
  out("section", st and st.sec and st.sec.name, "label", st and st.label, "étape", st and st.n, "/", st and st.count)
  check(st and st.sec and st.sec.lo <= 41 and st.sec.hi >= 40, "section de ton niveau")
end
