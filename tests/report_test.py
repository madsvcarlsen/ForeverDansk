import importlib.util
import os

spec = importlib.util.spec_from_file_location("report", os.path.join(os.path.dirname(__file__), "..", "tools", "report.py"))
report = importlib.util.module_from_spec(spec)
spec.loader.exec_module(report)

rows = [{"Text": "Fire"}, {"Text": "Fire"}, {"Text": "Ice"}, {"Text": " "}, {"Text": ""}]
assert report.count(rows, "Text", lambda text, row: text == "Fire") == (1, 2, ["Ice"])
assert report.count(rows, "Text", None) == (0, 2, ["Fire", "Ice"])
tags = [{"Tag": "A", "Text": "Yes"}, {"Tag": "B", "Text": "Yes"}]
assert report.count(tags, "Text", lambda text, row: row["Tag"] == "B") == (1, 1, [])

done = report.spell_text({"Deals {1} damage.", "Heals {1}."})
assert done("Deals $s1 damage.", {})
assert not done("Deals $s1 damage to $@spelldesc123.", {})
assert done("$?s1[Deals $s1 damage.][Heals $s2.]", {})
assert not done("$?s1[Deals $s1 damage.][Grows $s2.]", {})
print("ok report")
