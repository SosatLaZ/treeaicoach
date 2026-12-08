"""5.3 RXP53 — TreeAI connected to RestedXP Guides, read-only, at run time (tests/wow/rxp53_scenario.lua, synthetic guide).

  guide     a guide active in RestedXP: « Maintenant » / « Prochaine étape » follow its step; its next quests are never
            dismissed and are ranked first; no TreeAI compass while its arrow guides; the 2-s look only with a view open.
  spf       each NEW step's destination goes to Shortest Path once (never again, not after the player picked another
            destination, never in combat, not with the sub-switch off).
  off       « TreeAI décide »: the same « Maintenant » as without RestedXP (5.2).
  mismatch  one calm line, once; TreeAI's own route back.
  route     no guide: RestedXP's registered leveling route read by our parser (Forever filters), spread over frames.
  absent    nothing subscribed, nothing changes.
  perf      60-min session with RestedXP followed: under the « sur » budget (890) and the per-module caps.
Static: read-only (no hook, no frame touched, nothing written in RestedXP's tables), no per-frame work, no guide text.
"""
from __future__ import annotations

import re
import shutil
import subprocess
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parents[2]
ADDON = ROOT / "wow_addon" / "TreeAI"
LUA = shutil.which("lua5.1")
needs_lua = pytest.mark.skipif(not LUA, reason="lua5.1 absent")


def code(path: Path) -> str:
    return "\n".join(line.split("--", 1)[0] for line in path.read_text(encoding="utf-8").splitlines())


@needs_lua
@pytest.mark.parametrize("flavor", ["forever", "modern"])
def test_rxp_scenario(flavor: str) -> None:
    r = subprocess.run([LUA, str(ROOT / "tests/wow/harness.lua"), "-q", "--no-storm", "--allow", "RXP", "--allow", "RXPCData",
                        "--allow", "RXPGuides", "--allow", "ShortestPathForever", "--profile", "sur", "--flavor", flavor,
                        "--class", "HUNTER", "--level", "40", "--scenario", str(ROOT / "tests/wow/rxp53_scenario.lua"), str(ADDON)],
                       capture_output=True, text=True, timeout=300, cwd=ROOT)
    out = r.stdout
    assert r.returncode == 0 and "RESULT ok" in out, out[-7000:] + r.stderr[-2000:]
    assert "RXP53 guide : « Maintenant » = Prendre « Quête inventée A »" in out
    assert "RXP53 guide : boussole TreeAI = cachée (dup, rxp)" in out
    assert "RXP53 spf : envois = 1 (TreeAI, carte 1440, 0.52, 0.48)" in out
    # (5.5 ROUTE7) no guide active: RestedXP's registered routes are read (probe, tests) but never shown — TreeAI's own route
    assert "RXP53 route : lecteur = 40-41 Vallée Inventée (forever)" in out
    assert "RestedXP > Shortest Path : 2 envois (2 ok, 0 refusés, 1 laissés au joueur)" in out


@needs_lua
def test_rxp_session_perf() -> None:
    r = subprocess.run([LUA, str(ROOT / "tests/wow/session_sim.lua"), "--class", "HUNTER", "--flavor", "forever", "--profile", "sur",
                        "--rxp", "--addon", str(ADDON)], capture_output=True, text=True, timeout=900, cwd=ROOT)
    out = r.stdout
    assert r.returncode == 0 and "RESULT ok" in out, out[-6000:]
    m = re.search(r"total addon\s+(\d+) kinstr/min", out)
    assert m and int(m.group(1)) <= 890, out[:1500]
    m = re.search(r"^  RXP\s+(\d+)", out, re.M)
    assert m and int(m.group(1)) <= 10, out[:1500]


def test_rxp_read_only_static() -> None:
    src = code(ADDON / "Modules" / "RXP.lua")
    for bad in ("hooksecurefunc", "SetParent(", ":Hide()", ":Show()", "SetPoint", "ClearAllPoints", "OnUpdate", "NewTicker",
                "SetScript", "RXPCData.", "SavedVariables"):
        assert bad not in src, bad
    # nothing assigned into RestedXP's tables: every read goes through rg() / rawget
    assert not re.search(r"\b(RXP|RXPCData|RXPGuides|RXPFrame|RXPG_ARROW)\b[^\n]*\]\s*=[^=]", src)
    assert not re.search(r"\brawset\b", src)
    assert "local function rg(t, k)" in src and "rawget(t, k)" in src
    assert src.splitlines()[0].startswith("local tonumber = function(v) return _G.tonumber(v) end")
    toc = (ADDON / "TreeAI.toc").read_text(encoding="utf-8")
    assert "Modules\\Addons.lua\nModules\\RXP.lua\n" in toc and "RXPGuides" in toc
    # no guide text in the repository (synthetic fixtures only): no RestedXP step line shape outside the scenario
    for p in list((ADDON).rglob("*.lua")):
        t = p.read_text(encoding="utf-8")
        assert ">>Accept" not in t and ">>Turn in" not in t and "|cRXP_FRIENDLY_" not in t, p.name
