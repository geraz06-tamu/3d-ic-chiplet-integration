"""Offline checks for the archived project tables and verification reports.
Added during portfolio preparation; not a substitute for Cadence verification.
"""
import csv
import math
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]

def rows(path):
    with (ROOT / path).open(newline="") as f:
        return list(csv.DictReader(f))

def check(condition, message):
    if not condition:
        raise SystemExit("FAIL: " + message)
    print("PASS: " + message)

dies = rows("design/die_reference.csv")
nets = rows("design/net_reference.csv")
check(len(dies) == 6, "Six die definitions")
endpoints = [e.strip() for n in nets for e in n["Die endpoints"].split(";")]
check(all(len(n["Die endpoints"].split(";")) == int(n["Die pin count"]) for n in nets),
      "Net endpoint counts agree with reference table")
check(len(set(endpoints)) == len(endpoints) == sum(int(d["Connected_pins"]) for d in dies) == 53,
      "53 unique connected die terminals")
for d in dies:
    name = d["Die"]
    check(sum(e.startswith(name + ".") for e in endpoints) == int(d["Connected_pins"]),
          name + ": terminal count")
    check(sum(int(d[k]) for k in ("Signal_pins", "Power_pins", "Ground_pins", "NC_pins"))
          == int(d["Total_physical_pins"]), name + ": pin classification")
boxes = []
for d in dies:
    x, y, w, h = (float(d[k]) for k in ("Center_X_um", "Center_Y_um", "Width_um", "Height_um"))
    boxes.append((x-w/2, y-h/2, x+w/2, y+h/2))
edge = min(min(a,b,3200-c,2250-d) for a,b,c,d in boxes)
gap = min(math.hypot(max(a-f,e-c,0),max(b-h,g-d,0))
          for i,(a,b,c,d) in enumerate(boxes) for e,g,f,h in boxes[i+1:])
check(edge >= 100 and gap >= 100, f"Nominal rectangular clearances: edge {edge:g} um, die-to-die {gap:g} um")
thermal = rows("results/thermal/120226_153535_3823487.csv")
# Cadence's CSV headers include leading spaces.
thermal = [{k.strip():v.strip() for k,v in r.items()} for r in thermal]
power = sum(float(r["Power(W)"]) for r in thermal)
tmax = max(float(r["Tmax(C)"]) for r in thermal)
check(abs(power-0.36)<1e-9, "Final thermal input power = 0.36 W")
check(tmax < 70, f"Archived thermal result: {tmax:.4f} C < 70 C")
check("Found no problems or warnings." in (ROOT/"results/verification/INTERPOSER.conn.rpt").read_text(),
      "Archived connectivity report states no problems or warnings")
check("No DRC violations were found" in (ROOT/"results/verification/INTERPOSER.geom.rpt").read_text(),
      "Archived DRC report states no violations")
print("Offline archive checks completed; no EDA analysis was rerun.")
