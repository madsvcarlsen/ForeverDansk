"""Spell tooltip translations.

  python3 -I tools/spells.py list <db2 dir> <skill line id>...   English names and templates, as TSV rows to translate
  python3 -I tools/spells.py lua data/spells_daDK.tsv            Lua for ForeverDansk_Trolddomme/Spells_daDK.lua
  python3 -I tools/spells.py vendelbo data/vendelbo_daDK.tsv      Lua for ForeverDansk_Dialekt/VendelboWords.lua
  python3 -I tools/spells.py keep > data/vendelbo_keep.txt        Danish words that also occur in English text (names, loanwords), one per line

<db2 dir> holds SkillLineAbility.csv, SpellName.csv and Spell.csv from
https://wago.tools/db2/<table>/csv?build=<build>. A template is a spell description with every value
the client fills in written as {1}, {2}, ...; the Danish template uses the same numbers.
"""
import csv
import glob
import os
import re
import sys

# A value the client fills in: ${...}, $?cond[A][B] with no words in A or B, $/1000;S1, $<name>, $l..;, $g..;, $123s1, $d.
VALUE = re.compile(r"\$\{[^{}]*(?:\{[^{}]*\}[^{}]*)*\}(?:\.\d)?|\$\?[^\[]*\[[^\]]*\]\[[^\]]*\]|\$/\d+;\w+|\$<\w+>|\$[lgLG][^;]*;|\$\d*[a-zA-Z]+\d*")
WORDS = re.compile(r"[A-Za-z]{2,}")


def variants(text):
    """Expands $?cond[A][B] whose branches hold words into one text per branch."""
    m = re.search(r"\$\?[^\[]*\[([^\]]*)\]\[([^\]]*)\]", text)
    if not m or not (WORDS.search(re.sub(VALUE, "", m.group(1))) or WORDS.search(re.sub(VALUE, "", m.group(2)))):
        return [text]
    return [v for branch in (m.group(1), m.group(2)) for v in variants(text[: m.start()] + branch + text[m.end():])]


def template(text):
    n = 0

    def number(_):
        nonlocal n
        n += 1
        return "{%d}" % n

    return VALUE.sub(number, text)


REF = re.compile(r"\$(\d{3,})[a-zA-Z]")


def linked(ids, spells, effects):
    """The spells in `ids` plus every spell they trigger or quote in a description, such as the buff an ability applies."""
    triggers = {}
    for r in effects:
        if r.get("EffectTriggerSpell", "0") != "0":
            triggers.setdefault(r["SpellID"], set()).add(r["EffectTriggerSpell"])
    out, todo = set(ids), list(ids)
    while todo:
        spell = spells.get(todo.pop()) or {}
        text = (spell.get("Description_lang") or "") + (spell.get("AuraDescription_lang") or "")
        for ref in set(REF.findall(text)) | triggers.get(spell.get("ID"), set()):
            if ref in spells and ref not in out:
                out.add(ref)
                todo.append(ref)
    return out


def talents(lines, rows):
    """Spells and override texts of the talent trees that belong to the skill lines `lines`."""
    trees = {r["TraitTreeID"] for r in rows("SkillLineXTraitTree") if r["SkillLineID"] in lines}
    nodes = {r["ID"] for r in rows("TraitNode") if r["TraitTreeID"] in trees}
    entries = {r["TraitNodeEntryID"] for r in rows("TraitNodeXTraitNodeEntry") if r["TraitNodeID"] in nodes}
    definitions = {r["TraitDefinitionID"] for r in rows("TraitNodeEntry") if r["ID"] in entries}
    spells, overrides = set(), []
    for r in rows("TraitDefinition"):
        if r["ID"] in definitions:
            spells.update(i for i in (r["SpellID"], r["VisibleSpellID"]) if i and i != "0")
            overrides += [("name", r["OverrideName_lang"]), ("text", r["OverrideDescription_lang"])]
    return spells, [(kind, text) for kind, text in overrides if text]


def list_rows(db2, lines):
    def rows(name):
        return csv.DictReader(open(os.path.join(db2, name + ".csv"), encoding="utf-8"))

    names = {r["ID"]: r["Name_lang"] for r in rows("SpellName")}
    spells = {r["ID"]: r for r in rows("Spell")}
    seen = {}
    abilities = {r["Spell"] for r in rows("SkillLineAbility") if r["SkillLine"] in lines}
    talent_spells, overrides = talents(lines, rows)
    abilities |= talent_spells
    for kind, text in overrides:
        for v in variants(text) if kind == "text" else [text]:
            if v and "$@" not in v:
                seen.setdefault((kind, template(v) if kind == "text" else v), None)
    for spell_id in sorted(linked(abilities, spells, rows("SpellEffect"))):
        if spell_id in names:
            name = names[spell_id]
            seen.setdefault(("name", name), None)
            spell = spells.get(spell_id) or {}
            for field in ("Description_lang", "AuraDescription_lang"):
                for v in variants(spell.get(field) or ""):
                    if v and "$@" not in v:
                        seen.setdefault(("text", template(v)), None)
    for kind, en in sorted(seen):
        print("\t".join((kind, en.replace("\n", "\\n"), "")))


def lua_string(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n").replace("\r", "\\r") + '"'


def pattern(en):
    parts = re.split(r"(\{\d+\})", en)
    # The game may show the two spaces after a sentence in the data as one.
    return "^" + "".join("(.-)" if re.fullmatch(r"\{\d+\}", p) else re.sub(r" {2,}", " +", re.sub(r"([%^$().\[\]*+\-?])", r"%\1", p)) for p in parts) + "$"


def lua(tsv):
    names, texts = [], []
    for line in open(tsv, encoding="utf-8"):
        kind, en, da = (line.rstrip("\n").split("\t") + ["", ""])[:3]
        en, da = en.replace("\\n", "\n"), da.replace("\\n", "\n")
        # A row without words would match any text.
        if not da or not re.search(r"[A-Za-z]", en):
            continue
        if kind == "name":
            names.append("  [%s] = %s," % (lua_string(en), lua_string(da)))
        else:
            order = re.findall(r"\{(\d+)\}", en)
            assert order == [str(i) for i in range(1, len(order) + 1)], en
            assert set(re.findall(r"\{(\d+)\}", da)) <= set(order), da
            texts.append((len(re.sub(r"\{\d+\}", "", en)), "  { %s, %s }," % (lua_string(pattern(en)), lua_string(da))))
    # Most fixed text first, so "armor by {1}, all attributes by {2} ..." wins over "armor by {1} for {2}".
    texts = [t for _, t in sorted(texts, key=lambda t: -t[0])]
    print("-- Generated by tools/spells.py from data/spells_daDK.tsv. Do not edit.")
    print("local _, ns = ...")
    print("ns.SPELL_NAMES = {\n" + "\n".join(names) + "\n}")
    print("ns.SPELL_TEXTS = {\n" + "\n".join(texts) + "\n}")


def pages(tsv):
    print("local _, ns = ...\n\n-- Generated by tools/spells.py pages from data/pages_daDK.tsv: skill, statistic and currency texts of the character pages.")
    print("-- A text that is also a place name comes from the place names, so it follows the places part.\nns.PAGE_TEXT = {")
    places = {(line.split("\t") + ["", ""])[1] for line in open("data/places_daDK.tsv", encoding="utf-8")}
    for line in open(tsv, encoding="utf-8"):
        kind, en, da = (line.rstrip("\n").split("\t") + ["", ""])[:3]
        if da and da != en and en not in places:
            print("  [%s] = %s," % (lua_string(en.replace("\\n", "\n")), lua_string(da.replace("\\n", "\n"))))
    print("}")


def places(tsv):
    print("local _, ns = ...\n\n-- Generated by tools/spells.py places from data/places_daDK.tsv: zone, area and map names keyed by their English name.\nns.PLACE_NAMES = {")
    for line in open(tsv, encoding="utf-8"):
        _, en, da = (line.rstrip("\n").split("\t") + ["", ""])[:3]
        if da and da != en:
            print("  [%s] = %s," % (lua_string(en), lua_string(da)))
    print("}")


def titles(tsv):
    print("local _, ns = ...\n\n-- Generated by tools/spells.py titles from data/titles_daDK.tsv: NPC titles keyed by their English text. The titles in daDK.lua take precedence.\nfor en, da in pairs({")
    for line in open(tsv, encoding="utf-8"):
        _, en, da = (line.rstrip("\n").split("\t") + ["", ""])[:3]
        if da and da != en:
            print("  [%s] = %s," % (lua_string(en), lua_string(da)))
    print("}) do\n  if not ns.NPC_TITLES[en] then ns.NPC_TITLES[en] = da end\nend")


def itemdesc(tsv):
    print("local _, ns = ...\n\n-- Generated by tools/spells.py itemdesc from data/itemdesc_daDK.tsv: the yellow flavour text of items, keyed by the English text.\nns.ITEM_DESCRIPTIONS = {")
    for line in open(tsv, encoding="utf-8"):
        _, en, da = (line.rstrip("\n").split("\t") + ["", ""])[:3]
        if da and da != en:
            print("  [%s] = %s," % (lua_string(en.replace("\\n", "\n")), lua_string(da.replace("\\n", "\n"))))
    print("}")


def objects(tsv):
    print("local _, ns = ...\n\n-- Generated by tools/spells.py objects from data/objects_daDK.tsv: names of objects in the world, keyed by the English name.\nns.OBJECT_NAMES = {")
    for line in open(tsv, encoding="utf-8"):
        _, en, da = (line.rstrip("\n").split("\t") + ["", ""])[:3]
        if da and da != en:
            print("  [%s] = %s," % (lua_string(en), lua_string(da)))
    print("}")


def speech(tsv):
    print("local _, ns = ...\n\n-- Generated by tools/spells.py speech from data/speech_daDK.tsv: what NPCs say and yell, keyed by the English line with the client's tokens ($n, $c, $r, $b, $g...;) in lower case.\nns.SPEECH = {")
    for line in open(tsv, encoding="utf-8"):
        _, en, da = (line.rstrip("\n").split("\t") + ["", ""])[:3]
        if da and da != en:
            print("  [%s] = %s," % (lua_string(speech_text(en)), lua_string(speech_text(da))))
    print("}")


def emotes(tsv):
    print("local _, ns = ...\n\n-- Generated by tools/spells.py emotes from data/emotes_daDK.tsv: player emote templates (EmotesTextData) keyed by the English text.\nns.EMOTES = {")
    for line in open(tsv, encoding="utf-8"):
        _, en, da = (line.rstrip("\n").split("\t") + ["", ""])[:3]
        if da and da != en:
            print("  [%s] = %s," % (lua_string(en), lua_string(da)))
    print("}")


def speech_text(text):
    """A TSV cell as the Lua key: escaped line breaks restored, tokens in lower case as the quest tables have them."""
    text = text.replace("\\r", "\r").replace("\\n", "\n")
    return re.sub(r"\$([NCRBG])", lambda m: "$" + m.group(1).lower(), text)


def quests(tsv):
    print("local _, ns = ...\n\n-- Generated by tools/spells.py quests from data/quests_daDK.tsv: quest titles and texts keyed by the English text, with the client's tokens ($n, $c, $r, $b, $g...;) in lower case.\nns.QUEST_TEXT = {")
    for line in open(tsv, encoding="utf-8"):
        _, en, da = (line.rstrip("\n").split("\t") + ["", ""])[:3]
        if da and da != en:
            print("  [%s] = %s," % (lua_string(en.replace("\\n", "\n")), lua_string(da.replace("\\n", "\n"))))
    print("}")


def dialects(tsv):
    print("local _, ns = ...\n\n-- Generated by tools/spells.py dialects from data/dialects_daDK.tsv: quest texts in the dialect of the speaker's race (column 1), keyed by the English text, for the mixed dialect setting.\nns.RACE_QUEST_TEXT = {")
    for line in open(tsv, encoding="utf-8"):
        _, en, da = (line.rstrip("\n").split("\t") + ["", ""])[:3]
        if da and da != en:
            print("  [%s] = %s," % (lua_string(en.replace("\\n", "\n")), lua_string(da.replace("\\n", "\n"))))
    print("}")


COVERAGE_ROWS = [
    ("TOTAL", "Alt i alt"), ("Client data", "Spillets egne data"), ("Server text", "Tekst fra serveren"),
    ("GlobalStrings in a hooked window", "Menuer og knapper"), ("Item.name (server only)", "Genstande fra serveren"),
    ("ItemSparse.Display_lang", "Genstandsnavne"), ("Spell.Description_lang", "Evnebeskrivelser"),
    ("Creature.name", "NPC-navne"), ("Object.name", "Objekter"), ("Quest.title", "Questtitler"),
    ("Quest.description", "Questtekster"), ("BroadcastText.text", "NPC-replikker"), ("Vendelbomål", "Vendelbomål"),
]


def coverage(report):
    """The headline rows of make report as ns.COVERAGE, for the options panel."""
    found = {}
    for line in open(report, encoding="utf-8"):
        for key, _ in COVERAGE_ROWS:
            if line.startswith(key + " ") and key not in found:
                parts = line[len(key):].split()
                found[key] = (int(parts[0]), int(parts[1]))
    print("local _, ns = ...\n\n-- Generated by tools/spells.py coverage from COVERAGE.txt (make report).\nns.COVERAGE = {")
    for key, label in COVERAGE_ROWS:
        if key in found:
            print("  { %s, %d, %d }," % (lua_string(label), found[key][0], found[key][1]))
    print("}")


def npcs(tsv):
    print("local _, ns = ...\n\n-- Generated by tools/spells.py npcs from data/npcs_daDK.tsv: NPC names keyed by their English name. The names in daDK.lua take precedence.\nfor en, da in pairs({")
    for line in open(tsv, encoding="utf-8"):
        _, en, da = (line.rstrip("\n").split("\t") + ["", ""])[:3]
        if da and da != en:
            print("  [%s] = %s," % (lua_string(en), lua_string(da)))
    print("}) do\n  if not ns.NPC_NAMES[en] then ns.NPC_NAMES[en] = da end\nend")


def items(tsv):
    print("local _, ns = ...\n\n-- Generated by tools/spells.py items from data/items_daDK.tsv: item names keyed by their English name.\nns.ITEM_NAMES = {")
    for line in open(tsv, encoding="utf-8"):
        _, en, da = (line.rstrip("\n").split("\t") + ["", ""])[:3]
        if da and da != en:
            print("  [%s] = %s," % (lua_string(en), lua_string(da)))
    print("}")


def keep():
    word = re.compile(r"[A-Za-z\u00c0-\u00ff]+")
    english, danish = set(), set()
    for name in sorted(os.listdir("data")):
        if name.endswith("_daDK.tsv"):
            for line in open(os.path.join("data", name), encoding="utf-8"):
                row = line.rstrip("\n").split("\t")
                if len(row) >= 3:
                    english.update(w.lower() for w in word.findall(row[1].replace("\\n", " ").replace("|n", " ")))
                    danish.update(word.findall(row[2].replace("\\n", " ").replace("|n", " ")))
    source = open("ForeverDansk/Locales/daDK.lua", encoding="utf-8").read()
    for key, side in (("en", english), ("da", danish)):
        for text in re.findall(key + r' = "((?:[^"\\]|\\.)*)"', source):
            side.update(w.lower() if key == "en" else w for w in word.findall(text.replace("\\n", " ").replace("|n", " ")))
    # The cached client data and recorded server text (make report) add the names that only occur in quests and dialogue.
    for path in glob.glob(".cache/*/*.csv") + glob.glob(".cache/eg/*/*.enUS.json"):
        if ".deDE." not in path and ".frFR." not in path:
            english.update(w.lower() for w in word.findall(open(path, encoding="utf-8", errors="replace").read()))
    kept = sorted(w for w in danish if w.lower() in english or (w.endswith("s") and w[:-1].lower() in english))
    print("\n".join(kept))


def vendelbo(tsv):
    print("local _, ns = ...\n\n-- Generated by tools/spells.py vendelbo from data/vendelbo_daDK.tsv: every Danish word whose Vendelbo form differs, as written in the text.")
    print("ns.DIALECT_WORDS = {")
    for line in open(tsv, encoding="utf-8"):
        da, dialect = line.rstrip("\n").split("\t")[:2]
        if da != dialect:
            print("  [%s] = %s," % (lua_string(da), lua_string(dialect)))
    print("}")
    print("\n-- en, min, din and sin with the noun after them (data/vendelbo_pairs.tsv), by the noun's gender.\nns.DIALECT_PAIRS = {")
    for line in open(os.path.join(os.path.dirname(tsv), "vendelbo_pairs.tsv"), encoding="utf-8"):
        key, form = line.rstrip("\n").split("\t")
        print("  [%s] = %s," % (lua_string(key), lua_string(form)))
    print("}")


if __name__ == "__main__":
    if sys.argv[1] == "vendelbo":
        vendelbo(sys.argv[2])
        sys.exit()
    if sys.argv[1] == "keep":
        keep()
        sys.exit()
    if sys.argv[1] == "list":
        list_rows(sys.argv[2], set(sys.argv[3:]))
    elif sys.argv[1] == "items":
        items(sys.argv[2])
    elif sys.argv[1] == "pages":
        pages(sys.argv[2])
    elif sys.argv[1] == "itemdesc":
        itemdesc(sys.argv[2])
    elif sys.argv[1] == "objects":
        objects(sys.argv[2])
    elif sys.argv[1] == "emotes":
        emotes(sys.argv[2])
    elif sys.argv[1] == "speech":
        speech(sys.argv[2])
    elif sys.argv[1] == "dialects":
        dialects(sys.argv[2])
    elif sys.argv[1] == "quests":
        quests(sys.argv[2])
    elif sys.argv[1] == "coverage":
        coverage(sys.argv[2])
    elif sys.argv[1] == "npcs":
        npcs(sys.argv[2])
    elif sys.argv[1] == "titles":
        titles(sys.argv[2])
    elif sys.argv[1] == "places":
        places(sys.argv[2])
    else:
        lua(sys.argv[2])
