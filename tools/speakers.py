"""Write ForeverDansk_Dialekt/Speakers.lua: the race of each NPC that speaks a dialect in the mixed dialect setting, and the
race of the speaker of each quest text, so the mixed setting can give those texts their dialect once at load.

usage: python3 -I tools/speakers.py <build>          writes the Lua file to stdout
       python3 -I tools/speakers.py fetch <build>    downloads the display tables and writes data/speakers.tsv

An NPC's race comes from its display models in the EG Link creature data (CC BY 4.0, data from Efficient Games), pinned by
data/coverage/server.tsv: CreatureDisplayInfo.ExtendedDisplayInfoID -> CreatureDisplayInfoExtra.DisplayRaceID -> ChrRaces.
Only humanoids whose every model has the same race are listed. data/speakers.tsv fixes the display tables by sha256.
A quest text's speaker is the NPC the EG Link quest texts record (accept, progress, complete); a quest text no one recorded takes the quest's giver
(description) or the NPC it is handed in to (completion) from cmangos classic-db (creature_questrelation,
creature_involvedrelation), pinned by data/coverage/classic.tsv. A text whose speakers are of different races is left out.
"""
import gzip
import re
from collections import defaultdict
import csv
import glob
import hashlib
import json
import os
import sys
import urllib.request

# Race codes the addon knows; Dialect.lua decides which dialect each code speaks. Only the codes in USED are written.
RACES = {"Dwarf": "d", "DarkIronDwarf": "d", "Gnome": "g", "Mechagnome": "g", "Orc": "o", "MagharOrc": "o", "FelOrc": "o",
         "Goblin": "b", "NightElf": "e", "BloodElf": "e", "VoidElf": "e", "Nightborne": "e",
         "Troll": "t", "ForestTroll": "t", "IceTroll": "t", "ZandalariTroll": "t", "Tauren": "u", "HighmountainTauren": "u"}
USED = {"d"}
TABLES = ["CreatureDisplayInfo", "CreatureDisplayInfoExtra"]
MANIFEST = "data/speakers.tsv"
HUMANOID = 7


def sha256(path):
    return hashlib.sha256(open(path, "rb").read()).hexdigest()


def fetch(build):
    lines = []
    for table in TABLES:
        path = ".cache/%s/%s.csv" % (build, table)
        request = urllib.request.Request("https://wago.tools/db2/%s/csv?build=%s" % (table, build),
                                         headers={"User-Agent": "ForeverDansk-coverage"})
        data = urllib.request.urlopen(request, timeout=300).read()
        os.makedirs(os.path.dirname(path), exist_ok=True)
        with open(path, "wb") as f:
            f.write(data)
        lines.append("%s\t%s\n" % (table, sha256(path)))
    with open(MANIFEST, "w") as f:
        f.write("# wago.tools build %s\ntable\tsha256\n" % build + "".join(lines))


def pinned(path, digest):
    if not os.path.exists(path) or sha256(path) != digest:
        sys.exit("%s does not match its manifest; run the fetch step" % path)
    return path


def creatures():
    commit = open("data/coverage/server.tsv").readline().split()[-1]
    found = {}
    for line in open("data/coverage/server.tsv"):
        build, dataset, digest = (line.rstrip("\n").split("\t") + ["", ""])[:3]
        if dataset != "creature_details.enUS":
            continue
        path = pinned(".cache/eg/%s/%s_creature_details.enUS.json" % (commit, build), digest)
        data = json.load(open(path))
        for cid, c in next(v for k, v in data.items() if k != "meta").items():
            found[int(cid)] = c
    return found


def key(text):
    """An EG or TSV text as the Lua key of QUEST_TEXT and SPEECH: line breaks as \\n in the TSV, tokens in lower case."""
    text = text.replace("\r\n", "\n").replace("\r", "\n")
    return re.sub(r"\$([NCRBG])", lambda m: "$" + m.group(1).lower(), text)


def server_files(dataset):
    """The pinned EG Link files of one dataset, oldest build first."""
    commit = open("data/coverage/server.tsv").readline().split()[-1]
    for line in open("data/coverage/server.tsv"):
        build, name, digest = (line.rstrip("\n").split("\t") + ["", ""])[:3]
        if name == dataset:
            yield pinned(".cache/eg/%s/%s_%s.json" % (commit, build, dataset), digest)


def recorded():
    """English quest text -> creature ids that said it, from the EG quest texts of every build. Objectives are not speech."""
    said = defaultdict(set)
    for path in server_files("texts.enUS"):
        for entry in json.load(open(path)).get("quests", {}).values():
            for kind in ("accept", "progress", "complete"):
                for text in entry.get(kind, []):
                    for speaker in text.get("speakers", {}):
                        if speaker.startswith("npc:"):
                            said[key(text["text"])].add(int(speaker[4:]))
    return said


def relations():
    commit = open("data/coverage/classic.tsv").readline().split()[-1]
    digest = [l.split("\t")[1].strip() for l in open("data/coverage/classic.tsv") if l.startswith("Full_DB")][0]
    sql = gzip.open(pinned(".cache/sources/cmangos-%s.sql.gz" % commit, digest), "rt", errors="replace").read()
    found = []
    for table in ("creature_questrelation", "creature_involvedrelation"):
        rel = defaultdict(set)
        for values in re.findall(r"INSERT INTO `%s` VALUES (.*?);\n" % table, sql, re.S):
            for npc, quest in re.findall(r"\((\d+),(\d+)\)", values):
                rel[int(quest)].add(int(npc))
        found.append(rel)
    return found


def quest_texts(build):
    """English quest text -> NPCs who say it: the recorded speakers, else the giver or the NPC it is handed in to."""
    said = recorded()
    heard = set(said)
    starters, enders = relations()
    data = json.load(open(list(server_files("quests.enUS"))[-1]))["quests"]
    for qid, quest in data.items():
        for field, npcs in (("description", starters), ("completionText", enders)):
            text = quest.get(field)
            # A text several quests share collects all their givers, so mixed races leave it out.
            if text and key(text) not in heard and npcs.get(int(qid)):
                said[key(text)].update(npcs[int(qid)])
    return said


def main(build):
    digests = dict(line.rstrip("\n").split("\t") for line in open(MANIFEST) if not line.startswith(("#", "table")))
    paths = {t: pinned(".cache/%s/%s.csv" % (build, t), digests[t]) for t in TABLES}
    extended = {r["ID"]: r["ExtendedDisplayInfoID"] for r in csv.DictReader(open(paths["CreatureDisplayInfo"]))}
    race = {r["ID"]: r["DisplayRaceID"] for r in csv.DictReader(open(paths["CreatureDisplayInfoExtra"]))}
    chr_digest = [l.split("\t")[3] for l in open("data/coverage/%s.tsv" % build) if l.startswith("ChrRaces\t")][0]
    names = {r["ID"]: r["ClientFileString"] for r in csv.DictReader(open(pinned(".cache/%s/ChrRaces.csv" % build, chr_digest)))}
    out = {}
    for cid, c in creatures().items():
        if c.get("type") != HUMANOID:
            continue
        codes = {RACES.get(names.get(race.get(extended.get(str(d["displayId"])), ""), "")) for d in c.get("displays", [])}
        if len(codes) == 1 and None not in codes and next(iter(codes)) in USED:
            out[cid] = codes.pop()
    print("local _, ns = ...\n\n-- Generated by tools/speakers.py: creature id -> race code (d dwarf, g gnome, o orc, b goblin, e elf, t troll, u tauren).")
    print("-- Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0; quest givers from cmangos classic-db;")
    print("-- display tables from wago.tools.\nns.SPEAKERS = {")
    for cid in sorted(out):
        print("  [%d] = \"%s\"," % (cid, out[cid]))
    print("}")
    # EG writes some line breaks as \n where the TSV has $b, and some texts end in a line break.
    def same(text): return text.replace("\n", "$b").strip()
    wanted = {}
    for tsv in ("data/quests_daDK.tsv",):
        for line in open(tsv, encoding="utf-8"):
            cells = line.rstrip("\n").split("\t")
            if len(cells) > 2 and cells[2]:
                text = key(cells[1].replace("\\r", "\r").replace("\\n", "\n"))
                wanted[same(text)] = text
    found = {}
    for text, npcs in quest_texts(build).items():
        tsv = wanted.get(same(text))
        if tsv:
            found.setdefault(tsv, set()).update(npcs)
    texts = {}
    for text, npcs in found.items():
        codes = {out.get(n) for n in npcs}
        if len(codes) == 1 and None not in codes:
            texts[text] = codes.pop()
    print("\n-- English quest text -> race code of the NPC who says it.\nns.TEXT_SPEAKERS = {")
    for text in sorted(texts):
        print("  [%s] = \"%s\"," % (lua(text), texts[text]))
    print("}")


def lua(text):
    return '"' + text.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n").replace("\r", "\\r") + '"'


if __name__ == "__main__":
    if sys.argv[1] == "fetch":
        fetch(sys.argv[2])
    else:
        main(sys.argv[1])
