"""5.2 INTEG — the 5.2 features in the player's profile (« sur »), on demand and silent at rest.

* integ52_scenario.lua: AH + desk asleep until the AH / a merchant / the mailbox is open (vendor → AH deal with prices
  of 20 h said in the line, none with thin evidence), PvP hot zones until PvP-flagged, the light part of Stats (kill XP
  tooltip, drop rates, no ticker), Annonces deaf until an elite quest, the hunter's tracking advice and long buff ending
  before the pull, « Si tu meurs ici » before a risky pull. Prints every line the player sees (« VOIT: »).
* migrate52_scenario.lua: a 5.1 player gets them ONCE, never what he switched off himself.
* The « no cost at rest » half lives in test_session_sim.py (sur-idle: per-module caps of 1 for the new ones)."""
from __future__ import annotations

import shutil
import subprocess
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parents[2]
ADDON = ROOT / "wow_addon" / "TreeAI"
HARNESS = ROOT / "tests" / "wow" / "harness.lua"
needs_lua = pytest.mark.skipif(not shutil.which("lua5.1"), reason="lua5.1 absent")


def _run(name, *extra, flavor="forever", cls="HUNTER"):
    r = subprocess.run(["lua5.1", str(HARNESS), "--no-storm", "--profile", "sur", "--flavor", flavor, "--class", cls,
                        "--level", "30", *extra, "--scenario", str(ROOT / "tests" / "wow" / name), str(ADDON)],
                       capture_output=True, text=True, timeout=300, cwd=ROOT)
    assert r.returncode == 0 and "RESULT ok" in r.stdout, r.stdout[-5000:] + r.stderr[-2000:]
    return r.stdout


@needs_lua
@pytest.mark.parametrize("flavor", ["forever", "modern"])
def test_integ52_sur_on_demand(flavor):
    out = _run("integ52_scenario.lua", flavor=flavor)
    seen = [ln.split("VOIT: ", 1)[1] for ln in out.splitlines() if "VOIT: " in ln]
    assert len(seen) >= 7, seen


@needs_lua
def test_migrate52_once_never_what_he_switched_off():
    _run("migrate52_scenario.lua", "--savedvars", str(ROOT / "tests" / "wow" / "fixtures" / "sv51_default_sv.lua"))


def test_core_demand_table_and_safe_v():
    core = (ADDON / "Core.lua").read_text(encoding="utf-8")
    assert 'TreeAI.SAFE_DEMAND = { Auction = "trade", AHDesk = "trade", PvPZones = "pvp" }' in core
    assert "TreeAI.SAFE_V = 6" in core
    for n in ("Auction = 6", "AHDesk = 6", "PvPZones = 6", "Stats = 6", "Annonces = 6"):
        assert n in core


@needs_lua
def test_see52_what_the_player_sees():
    """« Ce que le joueur voit » in « sur »: town, a beast to tame, combat in the dead zone, a merchant deal, the AH, a
    rare, a risky pull, death — no line said twice, the expected line at each moment (see52_scenario.lua)."""
    out = _run("see52_scenario.lua")
    moments = {ln.split("]", 1)[0] for ln in out.splitlines() if ln.startswith("VU[")}
    assert len(moments) >= 8, moments
