"""5.2 EDGE-A: the « legal edge » items of research EDGE.md section B, each checked by a harness scenario in the player's
default module profile (« sur ») when the feature is on by default there, on the modern, legacy and faithful Forever mocks.

  1. range light (Hunter.lua) — edge_range_scenario.lua (also with TREEAI_WOW_SECRET_RETURNS=always: no secret predicate)
  2. beast teacher tooltip / plate paw + Beast Lore capture, 5. stable memory + rank-learning plan, 7. learned runners
     (Hunter.lua + Finder.TeachPlan) — edge_hunter_scenario.lua
  6. hunter tracking advice (5.2 INTEG: Hunter.lua, « sur ») — integ52_scenario.lua (test_integ52.py)
 10. rare memory + group share (Detect.lua, Group.lua « E;rare »), 15. exact graveyards (Speed.lua), 19. « TAI Rares
     Zone » macro (Macros.lua + Data/Macros.lua) — edge_world_scenario.lua
 13. free / tapped quest mobs on nameplates, 18. aggro radius (option) (Highlight.lua) — highlight_scenario.lua
 17. buffs ending before the pull (5.2 INTEG: Hunter.lua for a hunter, « sur »; Fight.lua for the others, « Complet »)
     — edge_pull_scenario.lua (hunter and mage), integ52_scenario.lua
"""
import os
import re
import shutil
import subprocess
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parents[2]
ADDON = ROOT / "wow_addon" / "TreeAI"
MODS = ADDON / "Modules"

pytestmark = pytest.mark.skipif(not shutil.which("lua5.1"), reason="lua5.1 absent")


def _run(scenario, flavor, cls="HUNTER", profile=None, env=None):
    args = ["lua5.1", str(ROOT / "tests/wow/harness.lua"), "-q", "--flavor", flavor, "--class", cls]
    if profile:
        args += ["--profile", profile]
    args += ["--scenario", str(ROOT / "tests/wow" / scenario), str(ADDON)]
    e = dict(os.environ)
    e.update(env or {})
    r = subprocess.run(args, capture_output=True, text=True, timeout=180, cwd=ROOT, env=e)
    assert r.returncode == 0 and "RESULT ok" in r.stdout, r.stdout[-3000:] + r.stderr[-2000:]


@pytest.mark.parametrize("flavor", ["modern", "legacy", "forever"])
def test_range_light(flavor):
    _run("edge_range_scenario.lua", flavor)


def test_range_light_readable_when_every_documented_secret_is_secret():
    _run("edge_range_scenario.lua", "forever", env={"TREEAI_WOW_SECRET_RETURNS": "always"})


@pytest.mark.parametrize("flavor", ["modern", "legacy", "forever"])
def test_hunter_beasts_stable_runners(flavor):
    _run("edge_hunter_scenario.lua", flavor)


def test_range_light_api_is_documented_without_secret_flag():
    ref = (ROOT / "tests/wow/forever_ref.lua").read_text(encoding="utf-8")
    assert re.search(r"^C_Spell\.IsSpellInRange$", ref, re.M)          # no « s: » flag: readable in combat
    assert re.search(r"^CheckInteractDistance A$", ref, re.M)
    src = (MODS / "Hunter.lua").read_text(encoding="utf-8")
    assert "CheckInteractDistance(" not in src                          # forbidden in combat: never used again
    assert "C_Timer" in src and "NewTicker(0.2" in src


def test_hunter_never_automates():
    src = (MODS / "Hunter.lua").read_text(encoding="utf-8") + (MODS / "Finder.lua").read_text(encoding="utf-8")
    for bad in ("CastSpellByName", "CastSpellByID", "TargetUnit", "PetAttack", "BuyStableSlot", "PickupStablePet",
                "SetPetSlot", "SendChatMessage", "SetRaidTarget("):
        assert bad not in src, bad


@pytest.mark.parametrize("flavor", ["modern", "legacy", "forever"])
def test_rares_graveyards_zone_macro(flavor):
    _run("edge_world_scenario.lua", flavor)


@pytest.mark.parametrize("flavor,cls", [("modern", "HUNTER"), ("legacy", "MAGE"), ("forever", "HUNTER"), ("forever", "MAGE")])
def test_buffs_ending_before_the_pull(flavor, cls):
    _run("edge_pull_scenario.lua", flavor, cls=cls, profile="tout")


def test_zone_rares_macro_is_one_try_per_press():
    data = (ADDON / "Data" / "Macros.lua").read_text(encoding="utf-8")
    assert '/click TreeAIMacro_zoneRares' in data and 'n="TAI Rares Zone"' in data
    src = (MODS / "Macros.lua").read_text(encoding="utf-8")
    body = src.split("function CLICK_SRC.zoneRares()", 1)[1].split("\nend\n", 1)[0]
    for bad in ("C_Timer", "NewTicker", "OnUpdate", "/castsequence", "RunMacro"):
        assert bad not in body, bad
    assert "M.ZONE_RARES_MAX = 255" in src


def test_rare_share_is_bounded_on_receive():
    grp = (MODS / "Group.lua").read_text(encoding="utf-8")
    block = grp.split('elseif ev == "rare" then', 1)[1].split("elseif", 1)[0]
    assert "x >= 0 and x <= 1000" in block and "int(a[2], 1, 10000000, nil)" in block and "clean(a[6], 40)" in block
