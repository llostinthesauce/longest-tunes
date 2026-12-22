"""Rewrite the results table in README.md from results/best.json (or start.json)."""
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
src = next(p for p in (HERE / "results/best.json", HERE / "results/start.json") if p.exists())
rows = json.loads(src.read_text())["rows"]
NOTES = "C C# D D# E F F# G G# A A# B".split()
out = ["**%d of %d scale types solved.** `=` means nothing longer exists; `≥` is the longest found so far." % (
    sum(r["exact"] for r in rows), len(rows)), "", "| Scale | Notes | Longest tune | Lean theorem |", "|---|---|---|---|"]
for r in rows:
    name = "S" + "_".join(map(str, r["scale"]))
    proved = (HERE / "Tunes/Results" / (name + ".lean")).exists()
    out.append("| %s | %d | %s %d | %s |" % (" ".join(NOTES[a] for a in r["scale"]), len(r["scale"]),
               "=" if r["exact"] else "≥", r["length"], "[yes](Tunes/Results/%s.lean)" % name if proved else ""))
f = HERE / "README.md"
head, rest = f.read_text().split("<!-- table -->\n", 1)
f.write_text(head + "<!-- table -->\n" + "\n".join(out) + "\n<!-- end -->" + rest.split("<!-- end -->", 1)[1])
