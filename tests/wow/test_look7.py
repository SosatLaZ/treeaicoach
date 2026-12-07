"""5.3 LOOK7 — lighter display, one visual language, five doors, zero feature lost (tests/wow/look7_scenario.lua).

* at rest (« sur », the player's real screen, tools/wow_render.lua idle_town): the calm strip + the quiet « Maintenant »
  block draw at most 25 visible elements and 12 text lines (5.3.0: 42 and 19 — at least −40 %);
* the scenario: calm strip (a button comes back when it has something to say), quiet block, five doors with their
  header tabs, Réglages grouped by theme, the one 5.2 → 5.3 migration, and the INVENTORY of every page, alias, display
  toggle, option, strip action, key binding, slash command and macro — each one still reachable;
* a 5.1 / 5.2 player's saved variables load cleanly through the migration.
"""
from __future__ import annotations

import json
import os
import re
import shutil
import subprocess
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parents[2]
ADDON = ROOT / "wow_addon" / "TreeAI"
MODS = ADDON / "Modules"
LUA = shutil.which("lua5.1")
needs_lua = pytest.mark.skipif(not LUA, reason="lua5.1 absent")


def run(savedvars: Path | None = None) -> str:
    cmd = [LUA, str(ROOT / "tests/wow/harness.lua"), "-q", "--no-storm", "--allow", "ShortestPathForever",
           "--geometry", "ready=1,w=2000,h=1125", "--profile", "sur", "--flavor", "forever", "--class", "HUNTER", "--level", "30"]
    if savedvars:
        cmd += ["--savedvars", str(savedvars)]
    cmd += ["--scenario", str(ROOT / "tests/wow/look7_scenario.lua"), str(ADDON)]
    env = dict(os.environ)
    env.pop("TREEAI_WOW_FORCE_FLAVOR", None)
    r = subprocess.run(cmd, capture_output=True, text=True, timeout=300, cwd=ROOT, env=env)
    assert r.returncode == 0 and "RESULT ok" in r.stdout, r.stdout[-6000:] + r.stderr[-2000:]
    assert "LOOK7 chat:" not in r.stdout
    return r.stdout


@needs_lua
def test_rest_display_is_at_least_40_percent_lighter(tmp_path: Path) -> None:
    dump = tmp_path / "idle.json"
    r = subprocess.run([LUA, str(ROOT / "tools/wow_render.lua"), "--scene", "idle_town", "--out", str(dump)],
                       capture_output=True, text=True, timeout=300, cwd=ROOT)
    assert r.returncode == 0 and dump.exists(), r.stdout[-3000:] + r.stderr[-2000:]
    d = json.loads(dump.read_text(encoding="utf-8"))
    visible = texts = 0
    for o in d["ops"]:
        if o["k"] == "schem":
            continue
        a = o.get("a", 1)
        if o["k"] == "tex":
            a *= o["c"][3] if len(o["c"]) > 3 else 1
        if o["k"] == "bd":
            a = 1
        if a > 0.01:
            visible += 1
            texts += o["k"] == "text"
    # 5.3.0 (before LOOK7): 42 visible elements, 19 text lines at rest on the player's screen
    assert visible <= 25 and texts <= 12, (visible, texts)
    assert "TreeAIStrip" in r.stdout and "TreeAINow" in r.stdout


@needs_lua
def test_calm_doors_migration_and_inventory() -> None:
    out = run()
    assert re.search(r"LOOK7 bande au repos : .*fenetre", out)
    assert "LOOK7 portes : home trip perso hv settings" in out
    assert "LOOK7 onglets de Perso : Équipement | Sacs* | Métiers | Chasseur" in out
    assert "LOOK7 Réglages par thème : Écran · Autres addons · Touches et macros · Avancé" in out
    inv = re.findall(r"LOOK7 INV (\w+) (.+?) → (.*)", out)
    kinds = {}
    for k, _, _ in inv:
        kinds[k] = kinds.get(k, 0) + 1
    for k, n in {"page": 25, "alias": 15, "display": 15, "option": 300, "strip": 11, "binding": 20, "slash": 90, "macro": 100}.items():
        assert kinds.get(k, 0) >= n, (k, kinds)
    assert not [i for i in inv if "ABSENT" in i[2]], [i for i in inv if "ABSENT" in i[2]]


@needs_lua
def test_old_saved_variables_migrate_once() -> None:
    out = run(ROOT / "tests" / "wow" / "fixtures" / "sv51_default_sv.lua")
    assert "LOOK7 portes : home trip perso hv settings" in out


def test_static_design_rules() -> None:
    th = (MODS / "Theme.lua").read_text(encoding="utf-8")
    assert 'S = { "GameFontHighlightSmall", 11 }, N = { "GameFontHighlightSmall", 11 }, M = { "GameFontHighlight", 11 }' in th
    assert 'L = { "GameFontNormalLarge", 14 }, H = { "GameFontNormalLarge", 14 }' in th
    sc = (MODS / "Shortcuts.lua").read_text(encoding="utf-8")
    assert "calm = true," in sc and "function S.Calm()" in sc
    now = (MODS / "Now.lua").read_text(encoding="utf-8")
    assert 'meth(mb.t, "SetText", "TreeAI")' not in now and "rule" not in now
    w = (MODS / "Window.lua").read_text(encoding="utf-8")
    assert "W.LAYOUT_V = 7" in w and "pcall(W.MigrateLayout)" in w
    # UI work stays out of Core (its CPU cap is nearly reached)
    assert "LOOK7" not in (ADDON / "Core.lua").read_text(encoding="utf-8")
