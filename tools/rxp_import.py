#!/usr/bin/env python3
"""rxp_import.py : the free RestedXP Forever guides -> TreeAI route data (structured, no prose).

Usage (the source is untrusted data: it is only read and parsed, never executed):

    python3 -I tools/rxp_import.py /path/to/RXPGuides [--out wow_addon/TreeAI/Data] [--check]

Reads, from the free RestedXP Guides package (CC BY-NC-SA 4.0, see wow_addon/TreeAI/Data/RXP_LICENCE.txt):
  * Guides/GuideList-forever.xml -> the guide files of WoW: Forever (Guides/forever/*.lua, Guides/forever/dungeon/*.lua);
    only the groups « RestedXP Forever Guide (H|A) » and « RestedXP Forever Dungeon Guide (H|A) » are kept;
  * DB/forever/db.lua (zone name -> uiMapID), DB/forever/flightData.lua (flight point name -> taxi node id);
  * locale/NPCnames.lua (frFR block: English NPC name -> French name) and lang/Guides-frFR/forever (French quest
    titles, only the « Acceptez la quête X » / « Rendez la quête X » titles, no prose);
  * Guides/Talents/classic-*.lua (talent order by level, as tab/tier/column).

Writes (deterministic: same source, same bytes):
  * Data/RouteH.lua, Data/RouteA.lua : one table per faction, one compact string per section, parsed in game on demand
    (Modules/Steps.lua, a few hundred lines per frame);
  * Data/RouteTalents.lua : talent order per class.

The filters RestedXP applies on WoW: Forever (game « FOREVER », WOW_PROJECT_CAMELOT) are applied here once: guide game
tags (#forever / #classic), #som (season of mastery), #hardcore / #hardcoreserver, #ssf, #season (0 only), #phase (6),
#xprate (1); faction conditions are resolved per file. Class, race, level and sex conditions are kept as data so the
right steps show for each character.

Encoding (one step per line, elements separated by « ; », an element condition after « < »):
  ?cond step condition | #o optional | #s sticky | #l loop | #h hidden | #L<label> | #W<label or +> (complete with) |
  #Q<label> (requires) | #v<level> (#level)
  a<q> accept | t<q> turn in | c<q>,<obj> complete | g<map>,<x>,<y>,<r> goto (zone %) | w<map>,<wy>,<wx>,<r> goto
  (world, HereBeDragons order: west then north) | W.. waypoint (same as g / w, never a completion) |
  n<i> talk to (NPC index) | m<i> kill (NPC index) | U<item> usable item | f<node>|F<i> fly (taxi node, else name index) |
  p<node>|P<i> discover a flight path | h hearthstone | b<area>|B<i> bind the hearthstone | r<spell> learn spell |
  R trainer | V vendor | x<op><level>,<frac>,<skip> level / experience | o<item>,<n>,<q> collect |
  i<item>,<op><n> item count condition | z<map> go to zone | Z<map>,<rev> zone skip | s<area> go to subzone |
  S<area>,<flags> subzone skip | q<k><q,q,...> quest condition (o on quest, n not on, d turned in, a available,
  c complete, C not complete) | l<level> max level | D<tag> / D!<tag> dungeon | k die and respawn | X<q> abandon |
  G<n> group quest | O solo | M<op><gold> money | H<op><s> hearthstone cooldown | e<item> equip-check (optional) |
  $<text> fallback label (only when nothing else describes the step)
"""
from __future__ import annotations

import argparse
import hashlib
import re
import sys
from pathlib import Path

LICENCE_LINE = ("Adapté de RestedXP Guides (RestedXP) — CC BY-NC-SA 4.0 — https://creativecommons.org/licenses/by-nc-sa/4.0/"
                " — modifié : converti en données, étapes réécrites")
FACTIONS = {"H": "Horde", "A": "Alliance"}
GROUPS = {"F": "RestedXP Forever Guide (%s)", "D": "RestedXP Forever Dungeon Guide (%s)"}
CLASSES = {"WARRIOR", "PALADIN", "HUNTER", "ROGUE", "PRIEST", "SHAMAN", "MAGE", "WARLOCK", "DRUID", "DEATHKNIGHT", "DK"}
RACES = {"Human", "Dwarf", "NightElf", "Gnome", "Orc", "Undead", "Scourge", "Tauren", "Troll", "BloodElf", "Draenei"}
GAME = "FOREVER"
QCOND = {"isOnQuest": "o", "isNotOnQuest": "n", "isQuestTurnedIn": "d", "isQuestAvailable": "a", "isQuestComplete": "c",
         "isQuestNotComplete": "C"}
IGNORED = {"target", "mob", "unitscan"} - {"target", "mob", "unitscan"} | {
    "itemStat", "link", "timer", "cooldown", "usespell", "cast", "skipgossipid", "skipgossip", "gossipoption", "destroy",
    "pin", "line", "bankwithdraw", "bankdeposit", "stable", "macro", "aura", "addquestitem", "enabledungeon", "bronzetube",
    "equip", "reputation", "blastedLands", "disablecheckbox", "showwhiledead", "clicknext", "daily", "skill"}


# ----------------------------------------------------------------------------------------------- conditions
def _affix(name: str) -> str:
    """RestedXP's guide-name normalisation (« 1-9 X » -> « 01-09 X »)."""
    m = re.match(r"^(\d)-(\d\d?)(.*)$", name)
    if m:
        return "0%s-%s%s" % (m.group(1), m.group(2).rjust(2, "0"), m.group(3))
    return name


class Cond:
    """Partial evaluation of a RestedXP condition (« A B/!C ») for one faction on WoW: Forever.

    Faction, game and season tokens are known here; class, race, level, sex and locale stay in the residual string,
    evaluated in game with the same rules (« / » = or, spaces = and, « ! » = not)."""

    def __init__(self, faction: str):
        self.faction = faction

    def literal(self, tok: str):
        neg = tok.startswith("!")
        t = tok[1:] if neg else tok
        up = t.upper()
        known = None
        if t in ("Horde", "Alliance"):
            known = t == self.faction
        elif up in ("FOREVER",):
            known = True
        elif up in ("CLASSIC", "TBC", "WOTLK", "CATA", "RETAIL", "DF", "MOP", "SOD", "SOM", "ERA"):
            known = False
        if known is None:
            if up == "DK":
                t = "DEATHKNIGHT"
            elif t == "Undead":
                t = "Scourge"
            elif up in CLASSES:
                t = up
            return ("!" if neg else "") + t
        return known != neg

    def residual(self, text: str):
        """True / False / residual string."""
        text = text.strip()
        if not text:
            return True

        def group(m):
            r = self.residual(m.group(2))
            if isinstance(r, bool):
                return "_T" if r != (m.group(1) == "!") else "_F"
            return m.group(0)
        text = re.sub(r"(!?)\(\s*(.*?)\s*\)", group, text)
        alts = []
        for alt in text.split("/"):
            keep, dead = [], False
            for tok in re.findall(r"!?[\w]+", alt):
                if tok in ("_T",):
                    continue
                if tok in ("_F",):
                    dead = True
                    break
                v = self.literal(tok)
                if v is True:
                    continue
                if v is False:
                    dead = True
                    break
                keep.append(v)
            if dead:
                continue
            if not keep:
                return True
            alts.append(" ".join(keep))
        if not alts:
            return False
        return "/".join(alts)


# ----------------------------------------------------------------------------------------------- source reading
def read_text(p: Path) -> str:
    return p.read_text(encoding="utf-8", errors="replace").replace("\r\n", "\n").replace("\r", "\n")


def guide_bodies(path: Path):
    t = read_text(path)
    for body in re.findall(r"RegisterGuide\(\[\[(.*?)\]\]\)", t, re.S):
        # RestedXP strips « --... » comments before parsing
        yield re.sub(r"--[^\n]*", "", body)


def load_map_ids(src: Path) -> dict:
    t = read_text(src / "DB/forever/db.lua")
    blk = re.search(r"addon\.mapId\s*=\s*\{(.*?)\n\}", t, re.S)
    out = {}
    for name, mid in re.findall(r'\["([^"]+)"\]\s*=\s*(\d+)', blk.group(1) if blk else ""):
        out[name] = int(mid)
    return out


def load_fp_nodes(src: Path) -> dict:
    """English flight point name (lower case, before the comma, and the full name) -> taxi node id, per faction."""
    t = read_text(src / "DB/forever/flightData.lua")
    out = {"Horde": {}, "Alliance": {}}
    for fac in out:
        m = re.search(r'\["%s"\]\s*=\s*\{' % fac, t)
        if not m:
            continue
        depth, i = 1, m.end()
        while depth and i < len(t):
            depth += {"{": 1, "}": -1}.get(t[i], 0)
            i += 1
        blk = t[m.end():i]
        for node, name in re.findall(r'\[(\d+)\]\s*=\s*\{[^{}]*?\["name"\]\s*=\s*"([^"]+)"', blk, re.S):
            full = name.lower()
            out[fac].setdefault(full, int(node))
            out[fac].setdefault(full.split(",")[0].strip(), int(node))
    return out


def load_npc_fr(src: Path) -> dict:
    t = read_text(src / "locale/NPCnames.lua")
    m = re.search(r'elseif locale == "frFR" then\s*addon\.npcNames\s*=\s*\{(.*?)\n\}', t, re.S)
    out = {}
    if m:
        for en, fr in re.findall(r'\["((?:[^"\\]|\\.)*)"\]\s*=\s*"((?:[^"\\]|\\.)*)"', m.group(1)):
            out[en.replace('\\"', '"')] = fr.replace('\\"', '"')
    return out


def load_quest_fr(src: Path) -> dict:
    """French quest titles read from the frFR guides (« .accept 123 >>Acceptez la quête Titre »)."""
    out = {}
    root = src / "lang/Guides-frFR/forever"
    if not root.is_dir():
        return out
    for p in sorted(root.rglob("*.lua")):
        for q, title in re.findall(r"\.(?:accept|turnin)\s+(\d+)\s*>>\s*(?:Acceptez|Rendez)\s+la\s+quête\s+([^\n|<]+)", read_text(p)):
            title = title.strip().rstrip(".")
            if title and int(q) not in out:
                out[int(q)] = title
    return out


# ----------------------------------------------------------------------------------------------- guide parsing
class Guide:
    def __init__(self):
        self.name = None
        self.group = None
        self.cond = True        # guide-level condition (residual)
        self.nexts = []         # [(cond, name)]
        self.tags = set()
        self.steps = []         # [Step]
        self.level = None


class Step:
    def __init__(self, cond):
        self.cond = cond
        self.tags = {}
        self.els = []           # [(code, cond)]
        self.text = None
        self.include = None


def strip_markup(s: str) -> str:
    s = re.sub(r"\|T.*?\|t", "", s)
    s = re.sub(r"\|A.*?\|a", "", s)
    s = re.sub(r"\|c(?:RXP_[A-Z]+_|[0-9a-fA-F]{8})", "", s)
    s = s.replace("|r", "").replace("|n", " ")
    s = re.sub(r"::\d+", "", s)
    s = re.sub(r"\[([^\]]*)\]", r"\1", s)
    return re.sub(r"\s+", " ", s).strip()


def phase_ok(v: str) -> bool:
    m = re.match(r"(\d+)-(\d+)", v)
    lo, hi = (int(m.group(1)), int(m.group(2))) if m else ((int(v) if v.strip().isdigit() else 0), 0xFFFF)
    return lo <= 6 <= hi


def xprate_ok(v: str) -> bool:
    rate = 1.0
    m = re.match(r"^([<>]?)\s*(\d+\.?\d*)-?(\d*\.?\d*)", v.strip())
    if not m:
        return True
    op, a, b = m.groups()
    if op == "<":
        lo, hi = 0, float(a) - 1e-4
    elif op == ">":
        lo, hi = float(a) + 1e-4, 0xFFF
    else:
        lo, hi = float(a), float(b) if b else 0xFFF
    return lo <= rate <= hi


class Ctx:
    def __init__(self, faction, maps, fps, npc_fr):
        self.cond = Cond(faction)
        self.faction = faction
        self.maps = maps
        self.fps = fps[faction]
        self.npc_fr = npc_fr
        self.names: list[str] = []
        self.name_ix: dict[str, int] = {}
        self.unknown: dict[str, int] = {}

    def name(self, raw: str) -> int:
        raw = raw.strip().lstrip("+").strip()
        m = re.match(r"^(.*?)::(\d+)$", raw)
        en = m.group(1).strip() if m else raw
        fr = self.npc_fr.get(en) or en
        if re.search(r"[^\x00-\u024f\u2019]", fr):
            fr = ""          # (a few names of the source are in another script: the game gives the name by id)
        if not fr and not m:
            fr = en if not re.search(r"[^\x00-\u024f\u2019]", en) else "?"
        key = fr + ("#" + m.group(2) if m else "")
        if key not in self.name_ix:
            self.names.append(key)
            self.name_ix[key] = len(self.names)
        return self.name_ix[key]

    def map_id(self, z: str):
        z = z.strip()
        if z.isdigit():
            return int(z)
        return self.maps.get(z)

    def fp(self, name: str):
        return self.fps.get(name.strip().lower())


def num(v: str, nd: int = 1) -> str:
    """Shortest stable text for a coordinate: zone % with 1 decimal (~5 yards), world yards as integers."""
    f = round(float(v), nd)
    s = ("%.*f" % (nd, f)).rstrip("0").rstrip(".") if nd else "%d" % f
    return "0" if s in ("-0", "") else s


def op(o: str) -> str:
    """Comparison operators of the data (« < » and « > » are separators there): { = less, } = more, then « = »."""
    return o.replace("<", "{").replace(">", "}")


def element(ctx: Ctx, tag: str, args: list[str], text: str | None, st: Step):
    """One RestedXP element -> TreeAI code (or None: nothing the route needs)."""
    a = args
    if tag in ("accept", "turnin", "dailyturnin", "complete"):
        out = []
        if tag == "complete":
            if a and a[0].lstrip("-").isdigit():
                return "c%d,%s" % (abs(int(a[0])), a[1] if len(a) > 1 and a[1].isdigit() else "")
            return None
        for q in a:
            if q.lstrip("-").isdigit():
                out.append(("a" if tag == "accept" else "t") + str(abs(int(q))))
        return out or None
    if tag in ("goto", "waypoint"):
        if len(a) < 3:
            return None
        zone, x, y = a[0], a[1], a[2]
        r = a[3] if len(a) > 3 else ""
        try:
            float(x), float(y)
        except ValueError:
            return None
        if r and not re.match(r"^-?\d+(\.\d+)?$", r):
            r = ""
        if len(a) > 4 and r in ("0",):
            r = "0"
        w = "W" if tag == "waypoint" else ""
        m = re.match(r"^(.*?)/(\d+)$", zone)
        if m:
            mid = ctx.map_id(m.group(1))
            if not mid:
                return None
            return "%sw%d,%s,%s,%s" % (w, mid, num(x, 0), num(y, 0), r and num(r, 0))
        mid = ctx.map_id(zone)
        if not mid:
            return None
        return "%sg%d,%s,%s,%s" % (w, mid, num(x), num(y), r and num(r, 0))
    if tag == "target":
        return "n%d" % ctx.name(a[0]) if a else None
    if tag in ("mob", "unitscan"):
        out = []
        for v in a:
            v = v.strip()
            if v and not v.startswith("-"):
                out.append("m%d" % ctx.name(v))
        return out or None
    if tag == "use":
        return "U%d" % int(a[0]) if a and a[0].isdigit() else None
    if tag == "fly":
        if not a:
            return None
        node = ctx.fp(a[0])
        return "f%d" % node if node else "F%d" % ctx.name(a[0])
    if tag == "fp":
        if not a:
            return None
        node = ctx.fp(a[0])
        return "p%d" % node if node else "P%d" % ctx.name(a[0])
    if tag == "hs":
        return "h"
    if tag == "home":
        m = re.search(r"(?:Set your Hearthstone to|Hearthstone to)\s+(.+)$", strip_markup(text or ""))
        return "B%d" % ctx.name(m.group(1).rstrip(".")) if m else "B0"
    if tag == "bindlocation":
        return "b%d" % int(a[0]) if a and a[0].isdigit() else None
    if tag == "train":
        return "r%d" % int(a[0]) if a and a[0].isdigit() else "R"
    if tag == "trainer":
        return "R"
    if tag == "vendor":
        return "V"
    if tag in ("xp", "xpto60"):
        if tag == "xpto60":
            return "x60,0,"
        s = (a[0] if a else "").replace(" ", "")
        m = re.match(r"^(<?)(\d+)([+.\-]?\d*)$", s)
        if not m:
            return None
        frac = m.group(3)
        if frac.startswith("+"):
            frac = frac[1:]
        skip = a[1] if len(a) > 1 and re.match(r"^-?\d+$", a[1]) else ""
        return "x%s%s,%s,%s" % (op(m.group(1)), m.group(2), frac or "0", skip)
    if tag == "collect":
        if not a or not re.match(r"^\d+", a[0]):
            return None
        item = re.match(r"^\d+", a[0]).group(0)
        n = a[1] if len(a) > 1 and a[1].isdigit() else "1"
        q = a[2] if len(a) > 2 and a[2].isdigit() else ""
        return "o%s,%s,%s" % (item, n, q)
    if tag == "itemcount":
        if len(a) < 2 or not re.match(r"^\d+", a[0]):
            return None
        m = re.match(r"^([<>]?=?)\s*(\d+)$", a[1].replace(" ", ""))
        return "i%s,%s%s" % (re.match(r"^\d+", a[0]).group(0), op(m.group(1)), m.group(2)) if m else None
    if tag == "zone":
        mid = ctx.map_id(a[0]) if a else None
        return "z%d" % mid if mid else None
    if tag == "zoneskip":
        if not a:
            return None
        ids = [ctx.map_id(z) for z in re.split(r"[+/]", a[0])]
        ids = [i for i in ids if i]
        if not ids:
            return None
        rev = "1" if len(a) > 1 and a[1].isdigit() and int(a[1]) & 1 else ""
        return "Z%s,%s" % ("+".join(str(i) for i in ids), rev)
    if tag == "subzone":
        return "s%d" % int(a[0]) if a and a[0].isdigit() else None
    if tag == "subzoneskip":
        if not a or not a[0].isdigit():
            return None
        return "S%d,%s" % (int(a[0]), a[1] if len(a) > 1 and a[1].isdigit() else "0")
    if tag in QCOND:
        ids = [str(abs(int(v))) for v in a if v.lstrip("-").isdigit()]
        return "q%s%s" % (QCOND[tag], ",".join(ids)) if ids else None
    if tag == "maxlevel":
        m = re.match(r"^(\d+)", a[0].replace(" ", "")) if a else None
        return "l%s" % m.group(1) if m else None
    if tag == "dungeon":
        return "D%s" % a[0].strip() if a else None
    if tag == "deathskip":
        return "k"
    if tag == "abandon":
        return "X%d" % int(a[0]) if a and a[0].isdigit() else None
    if tag == "group":
        return "G%s" % (a[0] if a and a[0].isdigit() else "")
    if tag == "solo":
        return "O"
    if tag == "money":
        m = re.match(r"^([<>])\s*(\d+\.?\d*)", a[0]) if a else None
        return "M%s%s" % (op(m.group(1)), m.group(2)) if m else None
    if tag == "cooldown":
        if len(a) >= 3 and a[0] == "item" and a[1] == "6948":
            m = re.match(r"^([<>]?)\s*(\d+)", a[2])
            return "H%s%s" % (op(m.group(1)), m.group(2)) if m else None
        return None
    if tag == "itemStat":
        return "e"
    if tag in IGNORED:
        return None
    ctx.unknown[tag] = ctx.unknown.get(tag, 0) + 1
    return None


def parse_guide(body: str, ctx: Ctx) -> Guide | None:
    g = Guide()
    lines = [ln.strip() for ln in body.split("\n")]
    i = 0
    first = {}
    while i < len(lines) and not lines[i].startswith("step"):
        line = lines[i]
        i += 1
        if not line:
            continue
        m = re.match(r"^(.*?)\s*<<\s*(.+)$", line)
        cond = True
        if m:
            code, c = m.group(1), m.group(2)
            r = ctx.cond.residual(c)
            if code == "":
                g.cond = r
                if r is False:
                    return None
                continue
            if r is False:
                continue
            cond, line = r, code
        m = re.match(r"^#(\S+)\s*(.*)$", line)
        if not m:
            continue
        tag, val = m.group(1).lower(), m.group(2).strip()
        if tag in ("forever", "classic", "tbc", "wotlk", "cata", "df", "retail", "mop", "som", "era"):
            g.tags.add(tag)
            continue
        if tag == "next":
            if cond is True and any(c is True for c, _ in g.nexts):
                continue
            for part in val.split(";"):
                part = part.strip()
                if part:
                    g.nexts.append((cond, part))
            continue
        if tag not in first:
            if cond is not True and tag in ("name", "group"):
                # (never seen: a name / group that depends on the class)
                ctx.unknown["#" + tag + "<cond>"] = ctx.unknown.get("#" + tag + "<cond>", 0) + 1
            first[tag] = val
    g.name, g.group = first.get("name"), first.get("group")
    g.level = first.get("level")
    game = g.tags & {"classic", "tbc", "wotlk", "cata", "df", "retail", "mop", "forever"}
    if game and not (game & {"forever", "classic"}):
        return None
    if not (g.name and g.group):
        return None
    st = None
    skip = False
    while i < len(lines):
        line = lines[i]
        i += 1
        if line.startswith("step"):
            m = re.match(r"^step\s*<<\s*(.+)$", line)
            r = ctx.cond.residual(m.group(1)) if m else True
            if r is False:
                skip, st = True, None
                continue
            skip = False
            st = Step(r)
            g.steps.append(st)
            continue
        if skip or st is None or not line:
            continue
        cond = True
        m = re.match(r"^(.*?)\s*<<\s*(.+)$", line)
        if m:
            cond = ctx.cond.residual(m.group(2))
            if cond is False:
                continue
            line = m.group(1)
        m = re.match(r"^#(\S+)\s*(=?)\s*(.*)$", line)
        if m:
            tag, val = m.group(1), m.group(3).strip()
            if cond is not True:
                # a step tag that depends on the class: kept only for the classes it names (as the step condition)
                st.cond = cond if st.cond is True else "%s %s" % (st.cond, cond) if "/" not in str(st.cond) + cond else st.cond
            if tag == "include":
                st.include = val
            elif tag not in st.tags:
                st.tags[tag] = val
            continue
        text = None
        m = re.match(r"^(.*?)\s*>>\s*(.*)$", line)
        if m:
            line, text = m.group(1), m.group(2) or None
        m = re.match(r"^\.(\S+)\s*(.*)$", line)
        if m:
            tag, args = m.group(1), m.group(2)
            args = [p for p in re.sub(r"\s*,\s*", ",", args).split(",") if p != ""]
            code = element(ctx, tag, args, text, st)
            if code:
                for c in (code if isinstance(code, list) else [code]):
                    st.els.append((c, cond))
            continue
        if text and cond is True and st.text is None:
            st.text = strip_markup(text)
        elif line.startswith("+") and cond is True and st.text is None:
            st.text = strip_markup(line[1:])
    return g


def step_kept(st: Step) -> bool:
    t = st.tags
    if "som" in t or "hardcore" in t or "hardcoreserver" in t or "ssf" in t:
        return False
    if "season" in t and "0" not in re.split(r"[,;\s]+", t["season"]):
        return False
    if "phase" in t and not phase_ok(t["phase"]):
        return False
    if "xprate" in t and not xprate_ok(t["xprate"]):
        return False
    return True


def clean(s: str) -> str:
    return re.sub(r"[;<\n\r\]\[]", " ", s).strip()


DROPPED: dict = {}
STRUCT = re.compile(r"^(a|t|c|g|w|f|F|p|P|h|b|B|r|R|V|x|o|z|s|k|X|U|m|n|D|e)")


def encode_step(st: Step, labels: dict | None = None) -> str | None:
    """One step -> one data line. Labels (identifiers of the source, sometimes whole sentences) become short ids, the
    same within a section: « L1 », « L2 »…"""
    labels = {} if labels is None else labels

    def lab(v: str) -> str:
        v = clean(v)
        if v not in labels:
            labels[v] = "L%d" % (len(labels) + 1)
        return labels[v]
    parts = []
    if st.cond is not True:
        parts.append("?" + clean(str(st.cond)))
    t = st.tags
    for key, code in (("optional", "#o"), ("sticky", "#s"), ("loop", "#l"), ("hidewindow", "#h")):
        if key in t:
            parts.append(code)
    if "label" in t or "lable" in t:
        parts.append("#L" + lab(t.get("label") or t.get("lable")))
    if "completewith" in t:
        parts.append("#W" + ("+" if t["completewith"] == "next" else lab(t["completewith"])))
    if "requires" in t:
        parts.append("#Q" + lab(t["requires"]))
    if "level" in t and t["level"].isdigit():
        parts.append("#v" + t["level"])
    els = []
    for code, cond in st.els:
        code = clean(code)
        els.append(code + ("" if cond is True else "<" + clean(str(cond))))
    useful = [e for e in els if STRUCT.match(e)]
    if not useful and st.text:
        # a step with only a sentence (tips, warnings) : nothing to do there. « Hearth … » is the one action said only
        # in words; everything else is dropped (counted) — no English prose in the data
        if re.match(r"^Hearth\b", st.text):
            els.append("h")
        else:
            DROPPED["text"] = DROPPED.get("text", 0) + 1
    if not els and not any(p.startswith("#L") for p in parts):
        return None
    if "e" in [c for c, _ in st.els] and "#o" not in parts:
        parts.append("#o")
    return ";".join(parts + els)


def share_lines(secs: list) -> list:
    """The dungeon variant repeats most of the normal route: its runs of identical steps become « =k,a,n » (copy n
    lines of section k from line a, 1-based), resolved in game when the section is read. Deterministic."""
    import difflib
    normal = [(i, s) for i, s in enumerate(secs) if s[0] == "F"]
    out = []
    for var, name, lo, hi, nexts, cond, enc in secs:
        if var != "D" or not normal:
            out.append((var, name, lo, hi, nexts, cond, "\n".join(enc)))
            continue
        best, bestn = None, 0
        for i, s in normal:
            sm = difflib.SequenceMatcher(None, s[6], enc, autojunk=False)
            n = sum(b.size for b in sm.get_matching_blocks())
            if s[1] == name:
                n += 1
            if n > bestn:
                best, bestn = (i, s), n
        if not best or bestn < 3:
            out.append((var, name, lo, hi, nexts, cond, "\n".join(enc)))
            continue
        i, s = best
        sm = difflib.SequenceMatcher(None, s[6], enc, autojunk=False)
        lines, pos = [], 0
        for b in sm.get_matching_blocks():
            if b.size < 2:
                continue
            lines.extend(enc[pos:b.b])
            lines.append("=%d,%d,%d" % (i + 1, b.a + 1, b.size))
            pos = b.b + b.size
        lines.extend(enc[pos:])
        out.append((var, name, lo, hi, nexts, cond, "\n".join(lines)))
    return out


def lua_str(s: str) -> str:
    level = 0
    while ("]" + "=" * level + "]") in s:
        level += 1
    eq = "=" * level
    return "[%s[\n%s]%s]" % (eq, s, eq)


def lua_q(s: str) -> str:
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n") + '"'


def build(src: Path, out: Path, check: bool = False) -> dict:
    xml = read_text(src / "Guides/GuideList-forever.xml")
    files = re.findall(r'file="Guides/(forever/[^"]+\.lua)"', xml)
    maps, fps, npc_fr, qfr = load_map_ids(src), load_fp_nodes(src), load_npc_fr(src), load_quest_fr(src)
    version = ""
    toc = src / "RXPGuides.toc"
    if toc.exists():
        m = re.search(r"^## Version:\s*(\S+)", read_text(toc), re.M)
        version = m.group(1) if m else ""
    results = {}
    produced = {}
    for fl, faction in FACTIONS.items():
        ctx = Ctx(faction, maps, fps, npc_fr)
        guides = {}
        order = []
        for f in files:
            for body in guide_bodies(src / "Guides" / f):
                g = parse_guide(body, ctx)
                if not g:
                    continue
                for var, pat in GROUPS.items():
                    if g.group == pat % fl:
                        key = (var, _affix(g.name))
                        if key not in guides:
                            guides[key] = g
                            order.append(key)
        by_group = {}
        for (var, name), g in guides.items():
            by_group[(g.group, name)] = g

        def expand(g: Guide, seen) -> list:
            out_steps = []
            for st in g.steps:
                if not step_kept(st):
                    continue
                if st.include:
                    if st.els or "label" in st.tags or "requires" in st.tags:
                        out_steps.append(st)
                    inc = st.include
                    grp, _, name = inc.rpartition("\\")
                    grp = grp or g.group
                    m = re.match(r"^(.*?)@([^@\-]+)-?([^@\-]*)$", name)
                    start = stop = None
                    if m:
                        name, start, stop = m.group(1), m.group(2), m.group(3) or None
                    sub = by_group.get((grp, _affix(name)))
                    if sub is None or sub in seen:
                        ctx.unknown["#include?"] = ctx.unknown.get("#include?", 0) + 1
                        continue
                    sub_steps = expand(sub, seen | {g})
                    on = start is None
                    for s2 in sub_steps:
                        if not on and s2.tags.get("label") == start:
                            on = True
                        if on:
                            out_steps.append(s2)
                        if on and stop and s2.tags.get("label") == stop:
                            break
                    continue
                out_steps.append(st)
            return out_steps

        secs = []
        quests = set()
        steps_n = 0
        for key in order:
            var, name = key
            g = guides[key]
            enc = []
            labmap: dict = {}
            for st in expand(g, set()):
                e = encode_step(st, labmap)
                if e:
                    enc.append(e)
                    for c, _ in st.els:
                        if c[0] in "atc" and re.match(r"^[atc](\d+)", c):
                            quests.add(int(re.match(r"^[atc](\d+)", c).group(1)))
            if not enc:
                continue
            steps_n += len(enc)
            lo, hi = 0, 0
            for a_, b_ in re.findall(r"(\d+)-(\d+)", name):
                if int(a_) <= int(b_) <= 60:
                    lo, hi = int(a_), int(b_)
                    break
            nexts = ";".join(clean(_affix(n.split("\\")[-1])) + ("" if c is True else "<" + clean(str(c))) for c, n in g.nexts)
            cond = "" if g.cond is True else clean(str(g.cond))
            secs.append((var, name, lo, hi, nexts, cond, enc))
        secs = share_lines(secs)
        titles = {q: qfr[q] for q in sorted(quests) if q in qfr}
        body = render(fl, faction, version, secs, ctx.names, titles, files)
        path = out / ("Route%s.lua" % fl)
        produced[path] = body
        results[fl] = {"sections": len(secs), "steps": steps_n, "names": len(ctx.names), "quests": len(quests),
                       "titles": len(titles), "unknown": dict(sorted(ctx.unknown.items())), "bytes": len(body.encode("utf-8"))}
    results["dropped"] = dict(DROPPED)
    tal = render_talents(src)
    produced[out / "RouteTalents.lua"] = tal
    results["talents"] = {"bytes": len(tal.encode("utf-8"))}
    if not check:
        out.mkdir(parents=True, exist_ok=True)
    for path, body in produced.items():
        data = body.encode("utf-8")
        if check:
            old = path.read_bytes() if path.exists() else b""
            results.setdefault("diff", []).append(path.name) if old != data else None
        else:
            path.write_bytes(data)
        results.setdefault("sha", {})[path.name] = hashlib.sha256(data).hexdigest()[:16]
    return results


def render(fl, faction, version, secs, names, titles, files) -> str:
    out = []
    out.append("-- " + LICENCE_LINE)
    out.append("-- (licence : Data/RXP_LICENCE.txt) GÉNÉRÉ par tools/rxp_import.py depuis le paquet gratuit de RestedXP Guides%s ;"
               % ((" " + version) if version else ""))
    out.append("-- ne pas éditer à la main. Données seulement (aucun texte des guides) : sections, étapes, quêtes, PNJ, cartes,")
    out.append("-- conditions de classe / race / niveau. Lu à la demande par Modules/Steps.lua, une section à la fois.")
    out.append("local T = _G.TreeAI")
    out.append("if type(T) ~= \"table\" then return end")
    out.append("local uf = _G.UnitFactionGroup")
    out.append("local f = type(uf) == \"function\" and uf(\"player\") or nil")
    out.append("if f ~= nil and f ~= %s then return end   -- (l'autre faction : rien gardé en mémoire)" % lua_q(faction))
    out.append("T.RouteData = T.RouteData or {}")
    out.append("T.RouteData[%s] = {" % lua_q(fl))
    out.append("  faction = %s," % lua_q(faction))
    out.append("  names = %s," % lua_str("\n".join(names)))
    tl = "\n".join("%d=%s" % (q, clean(t)) for q, t in titles.items())
    out.append("  titles = %s," % lua_str(tl))
    out.append("  sections = {")
    for var, name, lo, hi, nexts, cond, steps in secs:
        out.append("    { %s, %s, %d, %d, %s, %s, %s }," % (lua_q(var), lua_q(clean(name)), lo, hi, lua_q(nexts), lua_q(cond), lua_str(steps)))
    out.append("  },")
    out.append("}")
    return "\n".join(out) + "\n"


def render_talents(src: Path) -> str:
    out = ["-- " + LICENCE_LINE,
           "-- (licence : Data/RXP_LICENCE.txt) GÉNÉRÉ par tools/rxp_import.py (Guides/Talents/classic-*.lua) ; ne pas éditer.",
           "-- Ordre des points de talent par niveau : { nom, niveau min, niveau max, survie?, ordre, suivant, \"onglet.rang.colonne ...\" }",
           "local T = _G.TreeAI", "if type(T) ~= \"table\" then return end",
           "local uc = _G.UnitClass",
           "local c = type(uc) == \"function\" and select(2, uc(\"player\")) or nil",
           "T.RouteData = T.RouteData or {}", "local D = {}"]
    root = src / "Guides/Talents"
    for p in sorted(root.glob("classic-*.lua")):
        cls = p.stem.split("-", 1)[1].upper()
        rows = []
        for body in re.findall(r"RegisterGuide\(\[\[(.*?)\]\]\)", read_text(p), re.S):
            body = re.sub(r"--[^\n]*", "", body)
            h = dict(re.findall(r"^#(\w+)[ \t]*([^\n]*)$", body, re.M))
            seq = []
            for blk in re.split(r"^\s*level\s*$", body, flags=re.M)[1:]:
                m = re.search(r"\.talent\s+(\d+)\s*,\s*(\d+)\s*,\s*(\d+)", blk)
                seq.append("%s.%s.%s" % m.groups() if m else "-")
            if not seq:
                continue
            name = re.sub(r"\s*\d+-\d+$", "", h.get("name", "").strip())
            lo = int(h.get("minLevel", h.get("minlevel", "10")) or 10)
            hi = int(h.get("maxLevel", h.get("maxlevel", "60")) or 60)
            rows.append("    { %s, %d, %d, %s, %d, %s, %s }," % (lua_q(clean(name)), lo, hi, "true" if "hardcore" in h else "false",
                        int(h.get("order", "0") or 0), lua_q(clean(re.sub(r"\s*\d+-\d+$", "", h.get("next", "")))),
                        lua_q(" ".join(seq))))
        out.append("D[%s] = {" % lua_q(cls))
        out.extend(rows)
        out.append("}")
    out.append("T.RouteData.talents = D[c] and { [c] = D[c] } or D")
    return "\n".join(out) + "\n"


def main(argv=None) -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("src", type=Path)
    ap.add_argument("--out", type=Path, default=Path(__file__).resolve().parents[1] / "wow_addon/TreeAI/Data")
    ap.add_argument("--check", action="store_true", help="compare with the files on disk, write nothing")
    a = ap.parse_args(argv)
    if not (a.src / "Guides/GuideList-forever.xml").exists():
        print("source introuvable : %s" % a.src, file=sys.stderr)
        return 2
    res = build(a.src, a.out, a.check)
    for k, v in res.items():
        print(k, v)
    return 1 if a.check and res.get("diff") else 0


if __name__ == "__main__":
    raise SystemExit(main())
