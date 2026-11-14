"""5.2 EDGE-B: drop rates on the real 1.60.1 client (GetLootSourceInfo / GetItemInfo absent), measured kill XP and
« encore N comme lui », measured grind spots, vendor → AH deals with restock memory, LFG chat watcher, PvP hot zones,
boat waits, Auctionator list, holidays, faction vs neutral AH gap — scenario on the real addon (forever first)."""
import shutil
import subprocess
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parents[2]
ADDON = ROOT / "wow_addon" / "TreeAI"
SCEN = ROOT / "tests/wow/edgeb_scenario.lua"


def _run(flavor, profile="tout", only=None, cls="HUNTER"):
    env = None
    if only:
        import os
        env = dict(os.environ, EDGEB_ONLY=only)
    return subprocess.run(["lua5.1", str(ROOT / "tests/wow/harness.lua"), "-q", "--profile", profile, "--flavor", flavor,
                           "--class", cls, "--scenario", str(SCEN), str(ADDON)],
                          capture_output=True, text=True, timeout=180, cwd=ROOT, env=env)


@pytest.mark.skipif(not shutil.which("lua5.1"), reason="lua5.1 absent")
@pytest.mark.parametrize("flavor", ["forever", "modern", "legacy"])
def test_edgeb_scenario(flavor):
    r = _run(flavor)
    assert r.returncode == 0, r.stdout + r.stderr
    assert "RESULT ok" in r.stdout


@pytest.mark.skipif(not shutil.which("lua5.1"), reason="lua5.1 absent")
def test_edgeb_default_profile():
    """the player's profile (« sur »): every part that is on by default there works, nothing errors."""
    r = _run("forever", profile="sur", only="sur")
    assert r.returncode == 0, r.stdout + r.stderr
    assert "RESULT ok" in r.stdout


def test_forever_ref_lacks_what_was_used():
    ref = (ROOT / "tests/wow/forever_ref.lua").read_text(encoding="utf-8")
    api = {ln.split()[0] for ln in ref.split("api = [[", 1)[1].split("]]", 1)[0].splitlines() if ln.strip()}
    assert "GetLootSourceInfo" not in api and "GetItemInfo" not in api and "C_Item.GetItemInfo" in api
    stats = (ADDON / "Modules/Stats.lua").read_text(encoding="utf-8")
    assert 'g("GetItemInfo")' not in stats
