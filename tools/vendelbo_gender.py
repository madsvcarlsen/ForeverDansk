"""Fills empty rows of data/vendelbo_gender.tsv (word, gender, Jysk Ordbog entry) from Jysk Ordbog.

Run from the repo root: python3 -I tools/vendelbo_gender.py. Rows that already have a gender are kept; `retry` also looks up the rows marked -.
The gender is the first value of the entry's "genus:" line, which Jysk Ordbog gives for the three-gender dialects
(Vendsyssel among them): mask., fem. or neutr. A word that is not a noun gets "adj" or "-" when it has no entry.
A compound without its own entry takes the gender of its longest last part that has one, when its first part has an entry too.
"""
import re
import sys
import time
import urllib.parse
import urllib.request
from concurrent.futures import ThreadPoolExecutor

TSV = "data/vendelbo_gender.tsv"
URL = "https://jyskordbog.dk/jyskordbog/servlet?"
GENDERS = {"mask": "m", "fem": "f", "neutr": "n"}
cache = {}


def get(params):
    time.sleep(0.2)
    with urllib.request.urlopen(URL + urllib.parse.urlencode(params), timeout=30) as r:
        return r.read().decode("utf-8", "replace")


def entry(word):
    """(class, gender, id) for the word's own headword, or None."""
    if word in cache:
        return cache[word]
    found = None
    xml = get({"func": "search", "str": word, "first": 0, "max": 10})
    for art, head, cls in re.findall(r"ref\(event,'art-([^']*)'\)\"><p class=\"item\"><nobr><b>([^<]*)</b>(?:<sup>\d+</sup>)? ([a-z]+)\.", xml):
        if head.replace("·", "") != word:
            continue
        if cls != "subst":
            found = found or ("adj", "", art)
            continue
        text = re.sub(r"<[^>]*>", " ", get({"func": "entry", "id": art}))
        # A search hit can be a dialect spelling of another headword (hus finds hose); only the word's own entry counts.
        own = re.match(r"\s*\d*\s*(\S+)", text)
        if not own or own.group(1).replace("·", "") != word:
            continue
        clause = re.search(r"genus:(.{0,160}?)(?:plur\.|bf\.|Betydning|$)", text)
        clause = clause.group(1) if clause else ""
        # "fk. alm.; også mask. sporadisk i Vends": a gender named with Vends comes first, then the first gender named.
        m = re.search(r"(mask|fem|neutr)\.[^;]{0,40}Vends", clause) or re.search(r"(mask|fem|neutr)\.", clause)
        if m:
            found = ("subst", GENDERS[m.group(1)], art)
            break
    cache[word] = found
    return found


def gender(word):
    e = entry(word)
    if e:
        return e[1] or "adj", e[2]
    # The first part must be a word too (alone or with a linking -s or -e), so a word ending is not taken for a noun (modstander is not ander).
    for i in range(3, len(word) - 3):
        e = entry(word[i:])
        first = word[:i]
        if e and e[1] and (entry(first) or (first[-1] in "se" and entry(first[:-1]))):
            return e[1], e[2]
    return "-", ""


def save(rows):
    with open(TSV, "w", encoding="utf-8") as out:
        out.writelines("\t".join(r) + "\n" for r in rows)


rows = [(line.rstrip("\n").split("\t") + ["", ""])[:3] for line in open(TSV, encoding="utf-8")]
if sys.argv[1:] == ["retry"]:
    for row in rows:
        if row[1] == "-":
            row[1] = ""
todo = [row for row in rows if not row[1]]
with ThreadPoolExecutor(4) as pool:
    for n, (row, result) in enumerate(zip(todo, pool.map(lambda r: gender(r[0]), todo)), 1):
        row[1], row[2] = result
        if n % 50 == 0:
            save(rows)
            print(n, file=sys.stderr)
save(rows)
print(f"{len(rows)} words, {len(todo)} looked up")
