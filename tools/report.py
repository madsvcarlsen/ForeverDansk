"""Translation coverage of every English string in the client data of one Forever build.

  python3 -I tools/report.py fetch <build>             download every DB2 table with text and write data/coverage/<build>.tsv
  python3 -I tools/report.py fetch-server <commit>     download EG Link's recorded server text and write data/coverage/server.tsv
  python3 -I tools/report.py fetch-classic <commit>    download the cmangos Classic world database and write data/coverage/classic.tsv
  python3 -I tools/report.py fetch-ui <commit>         download Blizzard's UI source (Gethe/wow-ui-source) and write data/coverage/ui.tsv
  python3 -I tools/report.py <build> [<column>]        print the report; with a column, also list its untranslated strings

Client data comes from wago.tools. Text the server sends (quests, gossip, books, NPC and object names) comes from
EG Link output (github.com/JIVESCORP/eg-link-output-wowf, CC BY 4.0, data from Efficient Games): what Forever players'
clients recorded, one folder per game build. The cmangos Classic world database (github.com/cmangos/classic-db,
GPL-3.0) adds the Classic server text no Forever player has recorded yet; most Classic content is also in Forever. The manifests fix the files and the sha256 of each, so the report is the
same on every run. The report fails when a cached file no longer matches its manifest.
"""
import csv
import hashlib
import html
import importlib.util
import json
import os
import re
import subprocess
import sys
import urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
spec = importlib.util.spec_from_file_location("spells", os.path.join(ROOT, "tools", "spells.py"))
spells = importlib.util.module_from_spec(spec)
spec.loader.exec_module(spells)
csv.field_size_limit(1 << 30)

EG_REPO = "JIVESCORP/eg-link-output-wowf"
# Datasets with a ".enUS" suffix hold one client language; "npcs" holds gossip option names as the server sent them.
EG_DATASETS = ["quests.enUS", "texts.enUS", "creature_details.enUS", "object_details.enUS", "broadcast_text.enUS",
               "item_hotfixes.enUS", "npcs", "hotfixes.enUS"]
CLASSIC_REPO = "cmangos/classic-db"
CLASSIC_DUMP = "Full_DB/ClassicDB_1_12_1_z2815.sql.gz"
# (table, columns) of the cmangos world database the server sends to players, and the report column each counts in.
CLASSIC_TEXT = {
    ("quest_template", "Title"): "Quest.title",
    ("quest_template", "Details"): "Quest.description",
    ("quest_template", "Objectives"): "Quest.objectivesText",
    ("quest_template", "RequestItemsText"): "QuestWindow.progress",
    ("quest_template", "OfferRewardText"): "QuestWindow.complete",
    ("quest_template", "EndText"): "Quest.endText",
    ("quest_template", "ObjectiveText1"): "Quest.objectiveLine",
    ("quest_template", "ObjectiveText2"): "Quest.objectiveLine",
    ("quest_template", "ObjectiveText3"): "Quest.objectiveLine",
    ("quest_template", "ObjectiveText4"): "Quest.objectiveLine",
    ("questgiver_greeting", "Text"): "Gossip.greeting",
    ("gossip_menu_option", "option_text"): "Gossip.option",
    ("gossip_menu_option", "box_text"): "Gossip.option",
    ("gossip_texts", "content_default"): "Gossip.gossip",
    ("broadcast_text", "Text"): "BroadcastText.text",
    ("broadcast_text", "Text1"): "BroadcastText.text",
    ("page_text", "text"): "Book.text",
    ("creature_template", "Name"): "Creature.name",
    ("creature_template", "SubName"): "Creature.title",
    ("gameobject_template", "name"): "Object.name",
    ("creature_ai_texts", "content_default"): "NpcSpeech.text",
    ("dbscript_string", "content_default"): "NpcSpeech.text",
    ("custom_texts", "content_default"): "NpcSpeech.text",
    ("mangos_string", "content_default"): "ServerMessage.text",
    ("areatrigger_teleport", "status_failed_text"): "ServerMessage.text",
    ("points_of_interest", "icon_name"): "MapPin.name",
    ("pet_name_generation", "word"): "PetName.part",
}
CLASSIC_TEXT.update({("npc_text", "text%d_%d" % (i, g)): "Gossip.gossip" for i in range(8) for g in range(2)})
NOT_MEASURABLE = [
    "Server text that is only in Forever and no Forever player running EG Link has recorded yet",
    "Server error and system messages that are not GlobalStrings",
    "Text from other addons and from players",
]


def url(table, build):
    return "https://wago.tools/db2/%s/csv?build=%s" % (table, build)


def download(table, build, path):
    request = urllib.request.Request(url(table, build), headers={"User-Agent": "ForeverDansk-coverage"})
    data = urllib.request.urlopen(request, timeout=300).read()
    with open(path, "wb") as f:
        f.write(data)


def sha256(path):
    return hashlib.sha256(open(path, "rb").read()).hexdigest()


def fetch(build):
    cache = os.path.join(ROOT, ".cache", build)
    os.makedirs(cache, exist_ok=True)
    request = urllib.request.Request("https://wago.tools/db2?build=" + build, headers={"User-Agent": "ForeverDansk-coverage"})
    page = urllib.request.urlopen(request).read().decode("utf-8")
    tables = sorted(json.loads(html.unescape(re.search(r'data-page="([^"]+)"', page).group(1)))["props"]["tables"].values())
    lines = []
    for table in tables:
        path = os.path.join(cache, table + ".csv")
        try:
            if not os.path.exists(path):
                request = urllib.request.Request(url(table, build), headers={"User-Agent": "ForeverDansk-coverage"})
                with urllib.request.urlopen(request, timeout=300) as response:
                    first = response.readline()
                    if not any(c.endswith("_lang") for c in first.decode("utf-8", "replace").strip().split(",")):
                        continue
                    with open(path, "wb") as f:
                        f.write(first + response.read())
        except Exception as error:
            lines.append("%s\t\t\t\tnot fetched: %s" % (table, error))
            continue
        with open(path, encoding="utf-8", newline="") as f:
            reader = csv.reader(f)
            columns = [c for c in next(reader, []) if c.endswith("_lang")]
            count = sum(1 for _ in reader)
        if columns:
            lines.append("%s\t%s\t%d\t%s\t" % (table, ",".join(columns), count, sha256(path)))
    os.makedirs(os.path.join(ROOT, "data", "coverage"), exist_ok=True)
    with open(os.path.join(ROOT, "data", "coverage", build + ".tsv"), "w", encoding="utf-8") as f:
        f.write("table\tcolumns\trows\tsha256\tnote\n" + "".join(l + "\n" for l in lines))


def fetch_server(commit):
    raw = "https://raw.githubusercontent.com/%s/%s/data/" % (EG_REPO, commit)
    request = urllib.request.Request(raw + "index.json", headers={"User-Agent": "ForeverDansk-coverage"})
    builds = json.loads(urllib.request.urlopen(request).read())["products"]["wowf"]
    cache = os.path.join(ROOT, ".cache", "eg", commit)
    os.makedirs(cache, exist_ok=True)
    lines = []
    for build in sorted(builds, key=version):
        for dataset in EG_DATASETS:
            if dataset not in builds[build]:
                continue
            name = "%s/%s.json" % (build, dataset)
            path = os.path.join(cache, name.replace("/", "_"))
            if not os.path.exists(path):
                request = urllib.request.Request(raw + "wowf/" + name, headers={"User-Agent": "ForeverDansk-coverage"})
                with open(path, "wb") as f:
                    f.write(urllib.request.urlopen(request, timeout=300).read())
            lines.append("%s\t%s\t%s\n" % (build, dataset, sha256(path)))
    with open(os.path.join(ROOT, "data", "coverage", "server.tsv"), "w", encoding="utf-8") as f:
        f.write("# %s commit %s\nbuild\tdataset\tsha256\n" % (EG_REPO, commit) + "".join(lines))


def fetch_ui(commit):
    path = os.path.join(ROOT, ".cache", "sources", "ui-%s.tgz" % commit)
    if not os.path.exists(path):
        os.makedirs(os.path.dirname(path), exist_ok=True)
        data = subprocess.run(["gh", "api", "repos/Gethe/wow-ui-source/tarball/" + commit], check=True, capture_output=True).stdout
        with open(path, "wb") as f:
            f.write(data)
    with open(os.path.join(ROOT, "data", "coverage", "ui.tsv"), "w", encoding="utf-8") as f:
        f.write("# Gethe/wow-ui-source commit %s\nfile\tsha256\nui.tgz\t%s\n" % (commit, sha256(path)))


UI_LUA_TEXT = re.compile(r':(?:SetText|SetFormattedText|AddLine|AddDoubleLine|SetTitle)\(\s*"([^"]*[a-z]{2}[^"]*)"')


def ui_columns(global_tags):
    """Text written into Blizzard's UI files instead of a GlobalString: literal XML text, literal strings the Lua writes
    into a frame or tooltip, and the Title and Notes of Blizzard's own addons."""
    import tarfile
    lines = open(os.path.join(ROOT, "data", "coverage", "ui.tsv"), encoding="utf-8").read().splitlines()
    commit, digest = lines[0].split()[-1], lines[2].split("\t")[1]
    path = os.path.join(ROOT, ".cache", "sources", "ui-%s.tgz" % commit)
    if not os.path.exists(path) or sha256(path) != digest:
        sys.exit("%s is missing or does not match data/coverage/ui.tsv; run fetch-ui %s" % (path, commit))
    columns = {}
    with tarfile.open(path) as tar:
        for member in tar:
            if not member.isfile() or not member.name.endswith((".xml", ".lua", ".toc")):
                continue
            text = tar.extractfile(member).read().decode("utf-8", "replace")
            if member.name.endswith(".xml"):
                found = [("UI.xmlText", v) for v in re.findall(r'\btext="([^"]+)"', text)
                         if v not in global_tags and re.search(r"[a-z]{2}", v)]
            elif member.name.endswith(".lua"):
                found = [("UI.luaText", v) for v in UI_LUA_TEXT.findall(text)]
            else:
                found = [("UI.addonTitle" if k == "Title" else "UI.addonNotes", v.strip())
                         for k, v in re.findall(r"^## (Title|Notes):\s*(.+)$", text, re.M)]
            for column, value in found:
                columns.setdefault(column, set()).add(value)
    return columns, commit


def fetch_classic(commit):
    path = os.path.join(ROOT, ".cache", "sources", "cmangos-%s.sql.gz" % commit)
    if not os.path.exists(path):
        os.makedirs(os.path.dirname(path), exist_ok=True)
        url_ = "https://raw.githubusercontent.com/%s/%s/%s" % (CLASSIC_REPO, commit, CLASSIC_DUMP)
        request = urllib.request.Request(url_, headers={"User-Agent": "ForeverDansk-coverage"})
        with open(path, "wb") as f:
            f.write(urllib.request.urlopen(request, timeout=300).read())
    with open(os.path.join(ROOT, "data", "coverage", "classic.tsv"), "w", encoding="utf-8") as f:
        f.write("# %s commit %s\nfile\tsha256\n%s\t%s\n" % (CLASSIC_REPO, commit, CLASSIC_DUMP, sha256(path)))


SQL_VALUE = re.compile(r"'((?:[^'\\]|\\.)*)'|(NULL)|([-\d.eE]+)")
SQL_ESCAPES = {"n": "\n", "r": "\r", "t": "\t", "0": "\0", "Z": "\x1a"}


def sql_rows(values):
    """The rows of one INSERT's VALUES list, each a list of strings and None."""
    rows, row, depth = [], None, 0
    i = 0
    while i < len(values):
        c = values[i]
        if c == "(" and row is None:
            row = []
            i += 1
        elif c == ")" and row is not None:
            rows.append(row)
            row = None
            i += 1
        elif row is not None and c not in ", \n":
            m = SQL_VALUE.match(values, i)
            text = m.group(1)
            row.append(re.sub(r"\\(.)", lambda e: SQL_ESCAPES.get(e.group(1), e.group(1)), text) if text is not None else m.group(3))
            i = m.end()
        else:
            i += 1
    return rows


def classic_columns():
    """Unique English strings per report column from the cmangos dump, cached per dump hash."""
    lines = open(os.path.join(ROOT, "data", "coverage", "classic.tsv"), encoding="utf-8").read().splitlines()
    commit, digest = lines[0].split()[-1], lines[2].split("\t")[1]
    path = os.path.join(ROOT, ".cache", "sources", "cmangos-%s.sql.gz" % commit)
    if not os.path.exists(path) or sha256(path) != digest:
        sys.exit("%s is missing or does not match data/coverage/classic.tsv; run fetch-classic %s" % (path, commit))
    cached = os.path.join(ROOT, ".cache", "sources", "cmangos-%s.json" % digest)
    if os.path.exists(cached):
        return {k: set(v) for k, v in json.load(open(cached, encoding="utf-8")).items()}, commit
    import gzip
    columns, table, names = {}, None, {}
    for line in gzip.open(path, "rt", encoding="utf-8", errors="replace"):
        m = re.match(r"CREATE TABLE `(\w+)`", line)
        if m:
            table, names[m.group(1)] = m.group(1), []
            continue
        if table and line.startswith("  `"):
            names[table].append(line.split("`")[1])
        elif table and line.startswith(")"):
            table = None
        m = re.match(r"INSERT INTO `(\w+)` (?:\(([^)]*)\) )?VALUES", line)
        if m and any(t == m.group(1) for t, _ in CLASSIC_TEXT):
            header = [c.strip(" `") for c in m.group(2).split(",")] if m.group(2) else names[m.group(1)]
            for row in sql_rows(line[m.end():]):
                for i, value in enumerate(row):
                    name = CLASSIC_TEXT.get((m.group(1), header[i])) if i < len(header) else None
                    if name and value and value.strip():
                        columns.setdefault(name, set()).add(value)
    json.dump({k: sorted(v) for k, v in columns.items()}, open(cached, "w", encoding="utf-8"))
    return columns, commit


def normal(text):
    """One spelling for both sources: Windows line breaks as \\n, the client's tokens ($B, $N ...) in lower case."""
    return re.sub(r"\$([A-Za-z])", lambda m: "$" + m.group(1).lower(), text.replace("\r\n", "\n")).strip()


def version(build):
    return tuple(int(n) for n in build.split("."))


def server_records():
    """The newest record of every quest, text, creature, object, broadcast text and item across all recorded builds."""
    path = os.path.join(ROOT, "data", "coverage", "server.tsv")
    lines = open(path, encoding="utf-8").read().splitlines()
    commit = lines[0].split()[-1]
    newest = {}
    for line in lines[2:]:
        build, dataset, digest = line.split("\t")
        file = os.path.join(ROOT, ".cache", "eg", commit, "%s_%s.json" % (build, dataset))
        if not os.path.exists(file) or sha256(file) != digest:
            sys.exit("%s is missing or does not match data/coverage/server.tsv; run fetch-server %s" % (file, commit))
        for section, records in json.load(open(file, encoding="utf-8")).items():
            if section != "meta":
                for key, record in records.items():
                    newest[(dataset.split(".")[0], section, key)] = record
    return newest, commit, sha256(path)


def server_columns(newest, client_items):
    """Unique English strings per server text column."""
    columns = {}
    add = lambda name, text: text and text.strip() and columns.setdefault(name, set()).add(text)
    for (dataset, section, key), r in sorted(newest.items()):
        if dataset == "quests":
            add("Quest.title", r.get("title"))
            add("Quest.description", r.get("description"))
            add("Quest.objectivesText", r.get("objectivesText"))
        elif dataset == "texts" and section == "quests":
            for window in ("progress", "complete"):
                for t in r.get(window, []):
                    add("QuestWindow." + window, t.get("text"))
        elif dataset == "texts" and section in ("gossip", "greeting"):
            for t in r:
                add("Gossip." + section, t.get("text"))
        elif dataset == "texts" and section == "books":
            for page in r.values():
                add("Book.title", page.get("title"))
                for t in page.get("texts", []):
                    add("Book.text", t.get("text"))
        elif dataset == "broadcast_text":
            add("BroadcastText.text", r.get("text"))
            add("BroadcastText.text", r.get("text1"))
        elif dataset == "creature_details":
            add("Creature.name", r.get("name"))
            add("Creature.title", r.get("title"))
        elif dataset == "object_details":
            add("Object.name", r.get("name"))
        elif dataset == "npcs" and section in ("npcs", "objects"):
            for option in (r.get("options") or {}).values():
                add("Gossip.option", option.get("name"))
        elif dataset == "item_hotfixes" and r.get("name") not in client_items:
            add("Item.name (server only)", r.get("name"))
    return columns


def manifest(build):
    path = os.path.join(ROOT, "data", "coverage", build + ".tsv")
    rows = list(csv.DictReader(open(path, encoding="utf-8"), delimiter="\t"))
    return rows, sha256(path)


def hotfixes(build, entries):
    """The server's text overrides for client tables on this build: {table: {ID: [text per column]}}.
    A row's strings come first in its binary data when the CSV lists the text columns right after ID; other layouts
    are returned under None so the report can name them."""
    lines = open(os.path.join(ROOT, "data", "coverage", "server.tsv"), encoding="utf-8").read().splitlines()
    commit = lines[0].split()[-1]
    file = os.path.join(ROOT, ".cache", "eg", commit, "%s_hotfixes.enUS.json" % build)
    if not os.path.exists(file):
        return {}, []
    by_table = {e["table"]: e for e in entries if not e["note"]}
    out, undecoded = {}, []
    for t in json.load(open(file, encoding="utf-8"))["tables"].values():
        entry = by_table.get(t["name"])
        if not entry:
            continue
        columns = entry["columns"].split(",")
        header = next(csv.reader(open(os.path.join(ROOT, ".cache", build, t["name"] + ".csv"), encoding="utf-8")))
        if header[1:1 + len(columns)] != columns:
            undecoded.append(t["name"])
            continue
        for key, versions in t["rows"].items():
            last = versions[-1]
            if last.get("status") == "valid" and last.get("data"):
                parts = bytes.fromhex(last["data"]).split(b"\0")[:len(columns)]
                out.setdefault(t["name"], {})[key] = [b.decode("utf-8", "replace") for b in parts]
    return out, undecoded


def load(build, entry):
    path = os.path.join(ROOT, ".cache", build, entry["table"] + ".csv")
    if not os.path.exists(path):
        download(entry["table"], build, path)
    if sha256(path) != entry["sha256"]:
        sys.exit("%s.csv does not match data/coverage/%s.tsv; run the fetch step again" % (entry["table"], build))
    return list(csv.DictReader(open(path, encoding="utf-8", newline="")))


def translations():
    out = subprocess.run(["luajit", "tools/dump_locale.lua"], cwd=ROOT, check=True, capture_output=True, text=True).stdout
    L, words = {}, {}
    # NPC titles from data/titles_daDK.tsv are counted from the TSV below, which holds the "by" column.
    tsv_titles = {line.split("\t")[1] for line in open(os.path.join(ROOT, "data", "titles_daDK.tsv"), encoding="utf-8") if "\t" in line}
    for line in out.splitlines():
        kind, key, en, da, by = line.split("\t")
        en = en.replace("\\r", "\r").replace("\\n", "\n").replace("\\t", "\t")
        if kind == "L":
            L[key] = en
            AUTHORS[by] = AUTHORS.get(by, 0) + 1
        else:
            words.setdefault(key, set()).add(en)
            if key not in TSV_TABLES and not (key == "NPC_TITLES" and en in tsv_titles):
                AUTHORS[by] = AUTHORS.get(by, 0) + 1
    texts = set()
    for name in ("spells", "pages", "items", "places", "titles", "npcs", "itemdesc", "objects", "quests", "speech"):
        for line in open(os.path.join(ROOT, "data", name + "_daDK.tsv"), encoding="utf-8"):
            kind, en, da, by = (line.rstrip("\n").split("\t") + ["", "", "unknown"])[:4]
            if da and da != en:
                AUTHORS[by or "unknown"] = AUTHORS.get(by or "unknown", 0) + 1
            if name == "spells" and kind == "text" and da:
                texts.add(en.replace("\\n", "\n"))
    return L, words, texts


# Translations per author, from the "by" field: a model ID, "user", or "unknown". Counted once per translation row.
AUTHORS = {}
# Word tables generated from data/*_daDK.tsv; their rows are counted from the TSV, which holds the "by" column.
TSV_TABLES = {"SPELL_NAMES", "PAGE_TEXT", "ITEM_NAMES", "PLACE_NAMES", "NPC_NAMES", "ITEM_DESCRIPTIONS", "OBJECT_NAMES", "QUEST_TEXT", "SPEECH"}


def spell_text(texts):
    def done(text, row):
        parts = spells.variants(text)
        return all(v and "$@" not in v and spells.template(v) in texts for v in parts)
    return done


def lookups(L, words, texts):
    """How the addon finds a Danish text for a string in (table, column). A column not listed here counts as untranslated."""
    w = lambda name: (lambda text, row: text in words.get(name, ()))
    page = lambda text, row: text.replace("\r\n", "\n") in words.get("PAGE_TEXT", ())
    classes = lambda text, row: row.get("Filename", "").upper() in words.get("CLASSES", ())
    rank = re.compile(r"^(Rank|Tier) \d+$")
    subtext = lambda text, row: text in words.get("SPELL_SUBTEXTS", ()) or bool(rank.match(text) and "RANK" in L)
    return {
        ("GlobalStrings", "TagText_lang"): lambda text, row: L.get(row["BaseTag"]) == text,
        ("SpellName", "Name_lang"): w("SPELL_NAMES"),
        ("Spell", "Description_lang"): spell_text(texts),
        ("Spell", "AuraDescription_lang"): spell_text(texts),
        ("Spell", "NameSubtext_lang"): subtext,
        ("SpellDispelType", "Name_lang"): w("SPELL_SUBTEXTS"),
        ("TraitDefinition", "OverrideName_lang"): w("SPELL_NAMES"),
        ("TraitDefinition", "OverrideDescription_lang"): spell_text(texts),
        ("TalentTab", "Name_lang"): w("TREE_NAMES"),
        ("ItemSparse", "Display_lang"): w("ITEM_NAMES"),
        ("ItemSparse", "Description_lang"): w("ITEM_DESCRIPTIONS"),
        ("ItemSubClass", "DisplayName_lang"): w("ITEM_WORDS"),
        ("ItemSubClass", "VerboseName_lang"): w("ITEM_WORDS"),
        ("CreatureType", "Name_lang"): w("UNIT_WORDS"),
        ("Creature", "Title_lang"): w("NPC_TITLES"),
        ("ChrClasses", "Name_lang"): classes,
        ("ChrClasses", "Name_male_lang"): classes,
        ("ChrClasses", "Name_female_lang"): classes,
        ("Faction", "Name_lang"): page,
        ("Faction", "Description_lang"): page,
        ("SkillLine", "DisplayName_lang"): page,
        ("SkillLine", "Description_lang"): page,
        ("SkillLineCategory", "Name_lang"): page,
        ("CurrencyCategory", "Name_lang"): page,
        ("AreaTable", "AreaName_lang"): w("PLACE_NAMES"),
        ("Map", "MapName_lang"): w("PLACE_NAMES"),
        ("UiMap", "Name_lang"): w("PLACE_NAMES"),
        ("WMOAreaTable", "AreaName_lang"): w("PLACE_NAMES"),
        ("Achievement", "Title_lang"): page,
        ("Achievement_Category", "Name_lang"): page,
    }


def hooked_tags():
    """GlobalStrings tags a window module can show: the tags of every window in Windows/WindowKeys.lua and every tag
    written as a quoted string in the other Windows/*.lua files."""
    tags = set()
    folder = os.path.join(ROOT, "ForeverDansk", "Windows")
    for name in os.listdir(folder):
        text = open(os.path.join(folder, name), encoding="utf-8").read()
        if name == "WindowKeys.lua":
            for keys in re.findall(r'keys = "([^"]*)"', text):
                tags.update(keys.split())
        else:
            tags.update(re.findall(r'"([A-Z][A-Z0-9_]{2,})"', text))
    return tags


def count(rows, column, done):
    """Unique non-empty strings of one column: (translated, total, untranslated strings sorted)."""
    seen = {}
    for row in rows:
        text = row.get(column) or ""
        if text.strip() and not seen.get(text):
            seen[text] = bool(done and done(text, row))
    missing = sorted(t for t, ok in seen.items() if not ok)
    return len(seen) - len(missing), len(seen), missing


def report(build, wanted=None):
    entries, digest = manifest(build)
    translated = translations()
    L_of = translated[0]
    table_of = lookups(*translated)
    print("ForeverDansk coverage, build %s, manifest sha256 %s" % (build, digest[:12]))
    print("Unit: unique non-empty English strings per table column. A string counts as translated when the addon's")
    print("tables hold a Danish text for it. The line \"GlobalStrings in a hooked window\" counts those a window module can show.")
    print("Spell texts with $@ references count as untranslated. Columns the addon has no lookup for count as 0.")
    print()
    lines, missing_out, skipped, client_items = [], None, [], set()
    fixes, undecoded = hotfixes(build, entries)
    for entry in entries:
        if entry["note"]:
            skipped.append((entry["table"], entry["note"]))
            continue
        rows = load(build, entry)
        fix = fixes.get(entry["table"], {})
        if fix:
            columns = entry["columns"].split(",")
            known = set()
            for row in rows:
                if row["ID"] in fix:
                    row.update(zip(columns, fix[row["ID"]]))
                    known.add(row["ID"])
            rows += [dict(zip(["ID"] + columns, [key] + texts)) for key, texts in sorted(fix.items()) if key not in known]
        if entry["table"] == "ItemSparse":
            client_items = {r["Display_lang"] for r in rows}
        for column in entry["columns"].split(","):
            done = table_of.get((entry["table"], column))
            n, total, missing = count(rows, column, done)
            if total:
                lines.append(("client", entry["table"] + "." + column, n, total, "" if done else "no lookup"))
            if wanted == entry["table"] + "." + column:
                missing_out = missing
    global_rows = load(build, next(e for e in entries if e["table"] == "GlobalStrings"))
    global_tags = {r["BaseTag"] for r in global_rows}
    hooked = hooked_tags()
    shown = count(global_rows, "TagText_lang", lambda text, row: row["BaseTag"] in hooked and L_of.get(row["BaseTag"]) == text)
    ui, ui_commit = ui_columns(global_tags)
    for column, texts in sorted(ui.items()):
        n, total, missing = count([{"t": t} for t in sorted(texts)], "t", None)
        lines.append(("client", column, n, total, "no lookup"))
        if wanted == column:
            missing_out = missing
    # NPC names that stay English are rows of data/npcs_daDK.tsv whose Danish equals the English.
    npc_rows = {line.split("\t")[1] for line in open(os.path.join(ROOT, "data", "npcs_daDK.tsv"), encoding="utf-8") if "\t" in line}
    quest_rows = {line.split("\t")[1].replace("\\n", "\n") for line in open(os.path.join(ROOT, "data", "quests_daDK.tsv"), encoding="utf-8") if "\t" in line}
    item_rows = {line.split("\t")[1] for line in open(os.path.join(ROOT, "data", "items_daDK.tsv"), encoding="utf-8") if "\t" in line}
    object_rows = {line.split("\t")[1] for line in open(os.path.join(ROOT, "data", "objects_daDK.tsv"), encoding="utf-8") if "\t" in line}
    speech_rows = {line.split("\t")[1] for line in open(os.path.join(ROOT, "data", "speech_daDK.tsv"), encoding="utf-8") if "\t" in line}
    words = translated[1]
    server_lookups = {
        "BroadcastText.text": lambda text, row: text in words.get("SPEECH", ()) or text in speech_rows,
        "Creature.name": lambda text, row: text in words.get("NPC_NAMES", ()) or text in npc_rows,
        "Creature.title": lambda text, row: text in words.get("NPC_TITLES", ()),
        "Object.name": lambda text, row: text in words.get("OBJECT_NAMES", ()) or text in object_rows,
        "Item.name (server only)": lambda text, row: text in words.get("ITEM_NAMES", ()) or text in item_rows,
    }
    for column in ("Quest.title", "Quest.description", "Quest.objectivesText", "Quest.endText", "QuestWindow.complete", "QuestWindow.progress"):
        server_lookups[column] = lambda text, row: text in words.get("QUEST_TEXT", ()) or text in quest_rows
    newest, commit, server_digest = server_records()
    forever = {k: {normal(t) for t in v} for k, v in server_columns(newest, client_items).items()}
    classic, classic_commit = classic_columns()
    classic = {k: {normal(t) for t in v} - {""} for k, v in classic.items()}
    seen = {}
    for column in sorted(set(forever) | set(classic)):
        texts = forever.get(column, set()) | classic.get(column, set())
        done = server_lookups.get(column)
        n, total, missing = count([{"t": t} for t in sorted(texts)], "t", done)
        seen[column] = len(forever.get(column, ()))
        lines.append(("server", column, n, total, "" if done else "no lookup"))
        if wanted == column:
            missing_out = missing
    print("UI source: Gethe/wow-ui-source commit %s (literal text outside GlobalStrings, and Blizzard addon titles)." % ui_commit[:12])
    print("Server text: EG Link output commit %s (all recorded Forever builds) and cmangos classic-db commit %s." % (commit[:12], classic_commit[:12]))
    print("A string counts once; \"on Forever\" is how many of them Forever players have recorded. The rest are Classic text")
    print("that Forever most likely sends too, unconfirmed.")
    print()
    width = max(len(l[1]) for l in lines)
    total_of = lambda part: [sum(l[2] for l in lines if part in (l[0], "all")), sum(l[3] for l in lines if part in (l[0], "all"))]
    print("%-*s %8s %8s %6s %10s  %s" % (width, "", "done", "total", "pct", "on Forever", "note"))
    for label, part in (("TOTAL", "all"), ("Client data", "client"), ("Server text", "server")):
        n, total = total_of(part)
        print("%-*s %8d %8d %5.1f%%" % (width, label, n, total, 100.0 * n / max(total, 1)))
    print("%-*s %8d %8d %5.1f%%" % (width, "GlobalStrings in a hooked window", shown[0], shown[1], 100.0 * shown[0] / max(shown[1], 1)))
    print("(A GlobalString counts as shown when a window module or a window in Windows/WindowKeys.lua uses its tag.)")
    keep = set(open(os.path.join(ROOT, "data", "vendelbo_keep.txt"), encoding="utf-8").read().split())
    words = [l.rstrip("\n").split("\t") for l in open(os.path.join(ROOT, "data", "vendelbo_daDK.tsv"), encoding="utf-8")]
    words = [w for w in words if w[0] not in keep]
    dialect = sum(1 for w in words if w[0] != w[1])
    print("%-*s %8d %8d %5.1f%%" % (width, "Vendelbomål", dialect, len(words), 100.0 * dialect / max(len(words), 1)))
    print("(Danish words with a Vendelbomål form that differs from rigsdansk; names and English words are not counted.)")
    print()
    print("Translations by author (rows in the translation files):")
    for by, n in sorted(AUTHORS.items(), key=lambda a: (-a[1], a[0])):
        print("  %-24s %8d" % (by, n))
    for part, title in (("client", "Client data (wago.tools, build %s)" % build), ("server", "Server text (EG Link and cmangos Classic)")):
        print()
        print(title)
        for _, name, n, total, note in sorted(l for l in lines if l[0] == part):
            on = "%10d" % seen[name] if part == "server" else " " * 10
            print("%-*s %8d %8d %5.1f%% %s  %s" % (width, name, n, total, 100.0 * n / total, on, note))
    print()
    for table, note in skipped:
        print("Not counted: %s (%s)" % (table, note))
    for table in undecoded:
        print("Not counted: server hotfix rows of %s (text is not at the start of the row)" % table)
    print("Not measurable here:")
    for text in NOT_MEASURABLE:
        print("  " + text)
    if missing_out is not None:
        print()
        print("Untranslated in %s (%d):" % (wanted, len(missing_out)))
        for text in missing_out:
            print("  " + text.replace("\r", "").replace("\n", "\\n"))


if __name__ == "__main__":
    if sys.argv[1] == "fetch":
        fetch(sys.argv[2])
    elif sys.argv[1] == "fetch-server":
        fetch_server(sys.argv[2])
    elif sys.argv[1] == "fetch-ui":
        fetch_ui(sys.argv[2])
    elif sys.argv[1] == "fetch-classic":
        fetch_classic(sys.argv[2])
    else:
        report(sys.argv[1], sys.argv[2] if len(sys.argv) > 2 else None)
