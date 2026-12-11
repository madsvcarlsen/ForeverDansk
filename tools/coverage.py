"""Translation coverage of tooltip text, measured against the game's data for one Forever build.

  python3 -I tools/coverage.py <build> [category]

Prints translated/total per category. With a category, also lists what is missing.
Downloads GlobalStrings and DB2 tables from wago.tools and the UI source from Gethe/wow-ui-source (branch forever)
into .cache/<build>.
"""
import csv
import importlib.util
import io
import os
import re
import subprocess
import sys
import tarfile
import urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
spec = importlib.util.spec_from_file_location("spells", os.path.join(ROOT, "tools", "spells.py"))
spells = importlib.util.module_from_spec(spec)
spec.loader.exec_module(spells)

TABLES = ["SpellName", "Spell", "SkillLineAbility", "SkillLine", "SkillRaceClassInfo", "ItemEffect", "ItemSubClass",
          "CreatureType", "SpellEffect", "SkillLineXTraitTree", "TraitNode", "TraitNodeXTraitNodeEntry", "TraitNodeEntry",
          "TraitDefinition"]
CLASSES = {"1": "Kriger", "2": "Paladin", "4": "Jæger", "8": "Skurk", "16": "Præst", "64": "Shaman", "128": "Magiker",
           "256": "Heksemester", "1024": "Druide"}
CLASS_SKILL_CATEGORY = "7"
EQUIP_TRIGGER = "1"
WEAPON, ARMOR = "2", "4"
# Tooltip lines the compiled client writes use GlobalStrings with these prefixes; the UI source does not show which.
CLIENT_PREFIXES = re.compile(r"^(ITEM_(?!QUALITY)|SPELL_(CAST|RANGE|RECAST|REAGENTS|TOTEMS|PASSIVE|REQUIRED|ON_NEXT)|MANA_COST|"
                             r"INVTYPE_|UNIT_\w*(LEVEL|SKINNABLE)|TOOLTIP_UNIT_LEVEL|UNITNAME_TITLE_|CORPSE|EMPTY_SOCKET_|"
                             r"(PLUS_|SINGLE_)?DAMAGE_TEMPLATE|DPS_TEMPLATE|ARMOR_TEMPLATE|SHIELD_BLOCK_TEMPLATE|"
                             r"DURABILITY_TEMPLATE|TOOLTIP_TALENT_RANK)")


def fetch(url, path):
    if not os.path.exists(path):
        os.makedirs(os.path.dirname(path), exist_ok=True)
        request = urllib.request.Request(url, headers={"User-Agent": "ForeverDansk-coverage"})
        data = urllib.request.urlopen(request).read()
        with open(path, "wb") as f:
            f.write(data)
    return path


def rows(path):
    return list(csv.DictReader(open(path, encoding="utf-8")))


def ui_lua(cache):
    path = os.path.join(cache, "ui.tgz")
    if not os.path.exists(path):
        data = subprocess.run(["gh", "api", "repos/Gethe/wow-ui-source/tarball/forever"], check=True,
                              capture_output=True).stdout
        with open(path, "wb") as f:
            f.write(data)
    with tarfile.open(path) as tar:
        for member in tar:
            if member.name.endswith(".lua"):
                yield tar.extractfile(member).read().decode("utf-8", "replace")


def locale():
    out = subprocess.run(["luajit", "tools/dump_locale.lua"], cwd=ROOT, check=True, capture_output=True, text=True).stdout
    L, words = {}, {}
    for line in out.splitlines():
        kind, key, en, da = line.split("\t")[:4]
        en = en.replace("\\r", "\r").replace("\\n", "\n").replace("\\t", "\t")
        if kind == "L":
            L[key] = en
        else:
            words.setdefault(key, set()).add(en)
    return L, words


def spell_rows():
    done = set()
    for line in open(os.path.join(ROOT, "data", "spells_daDK.tsv"), encoding="utf-8"):
        kind, en, da = (line.rstrip("\n").split("\t") + ["", ""])[:3]
        if da:
            done.add((kind, en.replace("\\n", "\n")))
    return done


def main(build, wanted=None):
    cache = os.path.join(ROOT, ".cache", build)
    gs = {r["BaseTag"]: r["TagText_lang"] for r in rows(fetch(
        "https://wago.tools/db2/GlobalStrings/csv?build=%s&locale=enUS" % build, os.path.join(cache, "GlobalStrings.csv")))}
    db = {t: rows(fetch("https://wago.tools/db2/%s/csv?build=%s" % (t, build), os.path.join(cache, t + ".csv")))
          for t in TABLES}
    L, words = locale()
    translated = {k for k, en in L.items() if gs.get(k) == en}
    done_spells = spell_rows()
    categories = []

    used = set()
    ident = re.compile(r"\b[A-Z][A-Z0-9_]{2,}\b")
    for source in ui_lua(cache):
        for line in source.splitlines():
            if "ooltip" in line:
                used.update(k for k in ident.findall(line) if gs.get(k))
    categories.append(("Blizzard-tekster i tips (UI-kode)", {k: gs[k] for k in used}, lambda k: k in translated))
    client = {k: en for k, en in gs.items() if en and CLIENT_PREFIXES.match(k) and k not in used}
    categories.append(("Blizzard-tekster i tips (spillets egen kode, skøn)", client, lambda k: k in translated))

    names = {r["ID"]: r["Name_lang"] for r in db["SpellName"]}
    spell_rows_by_id = {r["ID"]: r for r in db["Spell"]}
    owner = {r["SkillID"]: CLASSES.get(r["ClassMask"]) for r in db["SkillRaceClassInfo"]}
    lines = {}
    for r in db["SkillLine"]:
        if r["CategoryID"] == CLASS_SKILL_CATEGORY:
            pet = r["DisplayName_lang"].startswith("Pet - ") or r["DisplayName_lang"] == "Beast Training"
            other = {"Mounts": "Ridedyr", "Companions": "Følgesvende", "Engraving": "Runer", "Runes": "Runer"}
            lines[r["ID"]] = "Kæledyr" if pet else owner.get(r["ID"]) or other.get(r["DisplayName_lang"], r["DisplayName_lang"])
    abilities = {}
    for r in db["SkillLineAbility"]:
        if r["SkillLine"] in lines:
            abilities.setdefault(lines[r["SkillLine"]], set()).add(r["Spell"])
    line_ids = {}
    for line_id, line_name in lines.items():
        line_ids.setdefault(line_name, set()).add(line_id)
    per_line = {}
    for line_name, ids in abilities.items():
        entries = per_line.setdefault(line_name, {})
        talent_spells, overrides = spells.talents(line_ids[line_name], lambda t: db[t])
        ids = ids | talent_spells
        for kind, text in overrides:
            for v in spells.variants(text) if kind == "text" else [text]:
                if v and "$@" not in v:
                    t = spells.template(v) if kind == "text" else v
                    entries[(kind, t)] = t
        for spell_id in spells.linked(ids, spell_rows_by_id, db["SpellEffect"]):
            if spell_id not in names:
                continue
            entries[("name", names[spell_id])] = names[spell_id]
            spell = spell_rows_by_id.get(spell_id) or {}
            for field in ("Description_lang", "AuraDescription_lang"):
                for v in spells.variants(spell.get(field) or ""):
                    if v and "$@" not in v:
                        t = spells.template(v)
                        entries[("text", t)] = t
    for line_name in sorted(per_line):
        categories.append(("Trolddomme: " + line_name, per_line[line_name], lambda k: k in done_spells))

    stat_formats = {re.sub(r"%[-\d.]*[sd]", "{1}", en) for k, en in L.items() if k.startswith("ITEM_MOD_")}
    effects = {}
    for r in db["ItemEffect"]:
        if r["TriggerType"] == EQUIP_TRIGGER:
            for v in spells.variants((spell_rows_by_id.get(r["SpellID"]) or {}).get("Description_lang") or ""):
                if v and "$@" not in v:
                    t = spells.template(v)
                    effects[t] = t
    categories.append(("Effekter på genstande (Equip:)", effects,
                       lambda k: ("text", k) in done_spells or k in stat_formats))

    subclasses = {r["DisplayName_lang"]: r["DisplayName_lang"] for r in db["ItemSubClass"]
                  if r["ClassID"] in (WEAPON, ARMOR) and r["DisplayName_lang"]}
    categories.append(("Våben- og rustningstyper", subclasses, lambda k: k in words.get("ITEM_WORDS", ())))
    creatures = {r["Name_lang"]: r["Name_lang"] for r in db["CreatureType"] if r["Name_lang"]}
    categories.append(("Væsentyper", creatures, lambda k: k in words.get("UNIT_WORDS", ())))

    total_done = total_all = 0
    width = max(len(c[0]) for c in categories)
    for name, entries, done in categories:
        n = sum(1 for k in entries if done(k))
        total_done, total_all = total_done + n, total_all + len(entries)
        print("%-*s %5d/%-5d %3d%%" % (width, name, n, len(entries), 100 * n // max(len(entries), 1)))
        if wanted and wanted.lower() in name.lower():
            for k in sorted(entries, key=str):
                if not done(k):
                    print("    " + (k if isinstance(k, str) and k not in gs else "%s: %s" % (k, entries[k]) if isinstance(k, str) else entries[k]).replace("\n", "\\n"))
    print("%-*s %5d/%-5d %3d%%" % (width, "I alt", total_done, total_all, 100 * total_done // max(total_all, 1)))


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2] if len(sys.argv) > 2 else None)
