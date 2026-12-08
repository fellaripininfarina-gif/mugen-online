#!/usr/bin/env python3
"""Genera web/roster.json (personajes y escenarios seleccionables) a partir de content/data/select.def.
El lobby lo usa para la selección de personaje sincronizada."""
import json, re, sys, pathlib

root = pathlib.Path(__file__).resolve().parent.parent
sel = (root / "content/data/select.def").read_text(encoding="utf-8", errors="replace")
chars, stages, section = [], [], None
for raw in sel.splitlines():
    line = raw.split(";", 1)[0].strip()
    if not line:
        continue
    m = re.match(r"^\[(.+)\]$", line)
    if m:
        section = m.group(1).strip().lower()
        continue
    parts = [p.strip() for p in line.split(",")]
    if section == "characters":
        name = parts[0]
        if name.lower() in ("randomselect", "empty", "") or any(p.replace(" ", "") == "exclude=1" for p in parts[1:]):
            continue
        cid = name.split("/")[0].removesuffix(".zip")
        display = cid
        d = root / "content/chars" / cid / (cid + ".def")
        if d.exists():
            mm = re.search(r'^\s*displayname\s*=\s*"?([^"\r\n]+)"?', d.read_text(errors="replace"), re.M | re.I)
            if mm:
                display = mm.group(1).strip()
        chars.append({"id": name, "name": display})
    elif section == "extrastages":
        stages.append(parts[0])
out = {"chars": chars, "stages": stages or ["stages/stage0-720.def"]}
dest = root / "web/roster.json"
dest.write_text(json.dumps(out, ensure_ascii=False, indent=1))
print("==> roster.json:", len(chars), "personajes,", len(stages), "escenarios")
