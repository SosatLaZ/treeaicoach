"""5.5 ROUTE7 — TreeAI's quest tracking is the leveling route (data adapted from the free RestedXP guides, our engine).

  converter  tools/rxp_import.py is deterministic (same source, same bytes) and applies the Forever filters; the committed
             data match the source when it is available (RXP_SRC); licence header and no guide prose in the data;
  data       both factions' data load in wowmock, every section parses, no unknown element type, spread over frames;
  engine / see / group / farm / probe : tests/wow/route7_scenario.lua (one part per run).
"""
from __future__ import annotations

import os
import re
import shutil
import subprocess
import sys
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parents[2]
ADDON = ROOT / "wow_addon" / "TreeAI"
DATA = ADDON / "Data"
TOOL = ROOT / "tools" / "rxp_import.py"
FIXTURE = Path(__file__).resolve().parent / "fixtures" / "rxp_mini"
LUA = shutil.which("lua5.1")
needs_lua = pytest.mark.skipif(not LUA, reason="lua5.1 absent")
LICENCE = ("Adapté de RestedXP Guides (RestedXP) — CC BY-NC-SA 4.0 — https://creativecommons.org/licenses/by-nc-sa/4.0/ — "
           "modifié : converti en données, étapes réécrites")


def run_tool(src: Path, out: Path, *extra: str) -> subprocess.CompletedProcess:
    return subprocess.run([sys.executable, "-I", str(TOOL), str(src), "--out", str(out), *extra], capture_output=True,
                          text=True, timeout=600, cwd=ROOT)


def test_converter_deterministic_and_filters(tmp_path: Path) -> None:
    a, b = tmp_path / "a", tmp_path / "b"
    for d in (a, b):
        r = run_tool(FIXTURE, d)
        assert r.returncode == 0, r.stderr
    for name in ("RouteH.lua", "RouteA.lua", "RouteTalents.lua"):
        assert (a / name).read_bytes() == (b / name).read_bytes(), name
    h = (a / "RouteH.lua").read_text(encoding="utf-8")
    assert h.splitlines()[0] == "-- " + LICENCE
    # Forever filters: #som / #hardcore steps gone, class / race conditions kept as data
    assert "9198" not in h and "9197" not in h
    assert "?HUNTER;#W+;w1440,-4000,1500,;f58" in h and "?MAGE;r9999" in h and "a9102<Troll" in h
    # #next per class, French NPC name from the locale table, quest condition, xp skip, fallback label only when bare
    assert '"41-42 Invented Peak<!HUNTER;41-42 Invented Hunt<HUNTER"' in h
    assert "Personne Inventée" in h and "qc9101" in h and "x{41,0,1" in h and "only text" not in h
    # the dungeon variant shares the normal lines (#include expanded, then « =k,a,n »)
    assert "=1,1,6" in h and "DIV;a9160" in h
    assert "9150" in (a / "RouteA.lua").read_text(encoding="utf-8") and "9150" not in h
    assert '"1.1.2 2.3.1"' in (a / "RouteTalents.lua").read_text(encoding="utf-8")
    # --check: nothing differs, nothing written
    r = run_tool(FIXTURE, a, "--check")
    assert r.returncode == 0, r.stdout + r.stderr


def test_committed_data_match_source() -> None:
    src = Path(os.environ.get("RXP_SRC", "/nonexistent"))
    if not (src / "Guides" / "GuideList-forever.xml").exists():
        pytest.skip("source RestedXP absente (RXP_SRC)")
    r = run_tool(src, DATA, "--check")
    assert r.returncode == 0, r.stdout + r.stderr


def test_data_files_licence_and_no_prose() -> None:
    for name in ("RouteH.lua", "RouteA.lua", "RouteTalents.lua"):
        t = (DATA / name).read_text(encoding="utf-8")
        assert t.splitlines()[0] == "-- " + LICENCE, name
        # structured only: no step text of the guides (their markup / verbs), no RestedXP code
        for bad in (">>", "|cRXP_", "Turn in", "Talk to", "RegisterGuide", "function("):
            assert bad not in t, (name, bad)
    lic = (DATA / "RXP_LICENCE.txt").read_text(encoding="utf-8")
    assert LICENCE.split(" — modifié")[0] in lic and "pas affilié" in lic
    readme = (ROOT / "README.md").read_text(encoding="utf-8")
    assert "RestedXP Guides (RestedXP), CC BY-NC-SA 4.0" in readme
    toc = (ADDON / "TreeAI.toc").read_text(encoding="utf-8")
    assert "Data\\RouteH.lua\nData\\RouteA.lua\nData\\RouteTalents.lua\n" in toc and "Modules\\Steps.lua\n" in toc
    # fallback labels: a short label only (≤ 60 characters) and only on steps with nothing structured
    for name in ("RouteH.lua", "RouteA.lua"):
        for lab in re.findall(r"\$([^;\n]*)", (DATA / name).read_text(encoding="utf-8")):
            assert len(lab) <= 60, lab


def scenario(part: str, *extra: str) -> str:
    env = dict(os.environ, ROUTE7_PART=part)
    r = subprocess.run([LUA, str(ROOT / "tests/wow/harness.lua"), "-q", "--profile", "sur", "--flavor", "forever", "--class",
                        "HUNTER", "--level", "40", *extra, "--scenario", str(ROOT / "tests/wow/route7_scenario.lua"), str(ADDON)],
                       capture_output=True, text=True, timeout=600, cwd=ROOT, env=env)
    out = r.stdout
    assert r.returncode == 0 and "RESULT ok" in out, out[-7000:] + r.stderr[-2000:]
    return out


@needs_lua
def test_data_loads_in_wowmock() -> None:
    out = scenario("data")
    m = re.search(r"ROUTE7 Horde sections (\d+) / (\d+) étapes (\d+) images max (\d+) inconnus 0", out)
    assert m and m.group(1) == m.group(2) and int(m.group(3)) > 5000, out[-3000:]
    assert re.search(r"ROUTE7 Alliance sections (\d+) / \1 étapes \d+ images max \d+ inconnus 0", out), out[-3000:]


@needs_lua
def test_engine_resume_skip_next_section() -> None:
    out = scenario("engine")
    m = re.search(r"ROUTE7 reprise : étape (\d+) -> (\d+) sautées (\d+) -> (\d+)", out)
    assert m and int(m.group(2)) > int(m.group(1)) and int(m.group(4)) > int(m.group(3)), out[-3000:]
    assert re.search(r"ROUTE7 fin de section : (.+) -> (?!\1).+ étape \d+", out), out[-3000:]


@needs_lua
def test_what_the_player_sees() -> None:
    out = scenario("see")
    assert re.search(r"ROUTE7 prochaine étape : .+ — Trajet 40-41 .+ : étape \d+/\d+", out), out[-3000:]
    assert re.search(r"ROUTE7 boussole : .+ route", out) and "ROUTE7 macro étape : /targetexact " in out, out[-3000:]
    assert "RestedXP" not in "\n".join(l for l in out.splitlines() if l.startswith("ROUTE7 "))


@needs_lua
def test_hub_group_farm_probe() -> None:
    assert re.search(r"ROUTE7 camp : \d+ étapes", scenario("hub"))
    out = scenario("group")
    assert "ROUTE7 groupe : À partager avec Amie" in out and "ROUTE7 groupe : besoin = true" in out
    out = scenario("farm")
    assert re.search(r"ROUTE7 farm : En retard : farme ici jusqu.+\(.\s?\d+ monstres, 300 XP mesurés par monstre\)", out), out[-2000:]
    out = scenario("probe")
    assert "Trajet section : « " in out and "types inconnus : aucun" in out


@needs_lua
def test_engine_rules() -> None:
    """research/route7.md, one line each: absent quest never blocks, level conditions re-read, danger, hearthstone,
    talents never learned, trainer card reminder."""
    out = scenario("rules")
    assert "ROUTE7 danger : élite" in out and "Prochain point : Talent inventé B (rang 1)" in out
    assert "ROUTE7 guichet : Trajet : apprends tes sorts ici" in out


def test_engine_static_no_frame_cost_no_automation() -> None:
    for name in ("Steps.lua", "StepsView.lua"):
        src = (ADDON / "Modules" / name).read_text(encoding="utf-8")
        code = "\n".join(line.split("--", 1)[0] for line in src.splitlines())
        assert src.splitlines()[0].startswith("local tonumber = function(v) return _G.tonumber(v) end"), name
        # no per-frame work, no timers that tick at rest, no automation (talents, binding, CVars, casts, chat)
        for bad in ("OnUpdate", "NewTicker", "LearnTalent", "ConfirmBinder", "SetCVar", "CastSpell", "UseItemByName",
                    "SendChatMessage", "print(", "SetBinding", "AcceptQuest", "CompleteQuest", "SelectGossip"):
            assert bad not in code, (name, bad)
        assert "RestedXP" not in code.replace("RestedXP installé", "").replace("RestedXP Guides", ""), name
