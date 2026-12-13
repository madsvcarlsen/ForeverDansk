"""Writes Blizzard's English, German and French texts side by side to data/reference/<Table>.<Column>.tsv, so translators
and agents can read the meaning Blizzard gave each string. Usage: python3 -I tools/reference.py <build> [Table.Column ...]"""
import csv
import io
import os
import sys
import urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
LOCALES = ("enUS", "deDE", "frFR")
# The text columns the addon translates; the key column joins the locales.
COLUMNS = {
    "GlobalStrings.TagText_lang": "BaseTag",
    "AreaTable.AreaName_lang": "ID",
    "WMOAreaTable.AreaName_lang": "ID",
    "Map.MapName_lang": "ID",
    "UiMap.Name_lang": "ID",
    "Creature.Name_lang": "ID",
    "Creature.Title_lang": "ID",
    "SkillLine.DisplayName_lang": "ID",
    "CurrencyTypes.Name_lang": "ID",
    "CurrencyTypes.Description_lang": "ID",
    "Faction.Name_lang": "ID",
    "ItemSparse.Description_lang": "ID",
    "ItemSparse.Display_lang": "ID",
    "Spell.Description_lang": "ID",
    "EmotesTextData.Text_lang": "ID",
}


def rows(table, build, locale):
    url = "https://wago.tools/db2/%s/csv?build=%s&locale=%s" % (table, build, locale)
    request = urllib.request.Request(url, headers={"User-Agent": "ForeverDansk-reference"})
    text = urllib.request.urlopen(request, timeout=300).read().decode("utf-8")
    return list(csv.DictReader(io.StringIO(text, newline="")))


def clean(text):
    return text.replace("\\", "\\\\").replace("\t", "\\t").replace("\r", "\\r").replace("\n", "\\n")


def main(build, wanted):
    out_dir = os.path.join(ROOT, "data", "reference")
    os.makedirs(out_dir, exist_ok=True)
    os.chmod(out_dir, 0o755)
    try:
        write(build, wanted, out_dir)
    finally:
        os.chmod(out_dir, 0o555)


def write(build, wanted, out_dir):
    tables = {}
    for name in wanted:
        tables.setdefault(name.split(".")[0], []).append(name)
    for table, names in tables.items():
        by_locale = {locale: rows(table, build, locale) for locale in LOCALES}
        for name in names:
            column, key = name.split(".")[1], COLUMNS[name]
            texts = {locale: {r[key]: r.get(column, "") for r in by_locale[locale]} for locale in LOCALES}
            lines = ["%s\t%s" % (key, "\t".join(LOCALES))]
            for k, en in texts["enUS"].items():
                if en.strip():
                    lines.append("\t".join([k] + [clean(texts[locale].get(k, "")) for locale in LOCALES]))
            # The files are read-only, so a search-and-replace over data/ cannot change Blizzard's text; this tool replaces them whole.
            path = os.path.join(out_dir, name + ".tsv")
            if os.path.exists(path):
                os.remove(path)
            with open(path, "w", encoding="utf-8") as f:
                f.write("\n".join(lines) + "\n")
            os.chmod(path, 0o444)
            print("%s: %d rows" % (name, len(lines) - 1))


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2:] or list(COLUMNS))
