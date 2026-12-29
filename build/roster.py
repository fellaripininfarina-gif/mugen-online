#!/usr/bin/env python3
"""Genera web/roster.json (personajes y escenarios seleccionables) a partir de content/data/select.def.
El lobby lo usa para la selección de personaje sincronizada."""
import json, os, re, sys, pathlib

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
# MUGEN-ONLINE: tiers. La tabla y las asignaciones están SOLO en content/data/tiers.json;
# acá se copian a roster.json para que el selector muestre lo mismo que aplica el motor.
tiers = json.loads((root / "content/data/tiers.json").read_text(encoding="utf-8"))
sys.path.insert(0, str(root / "build"))
import portraits  # noqa: E402


def data_value(cid, key, default):
    """Valor original [Data] del personaje (para los que tienen el tier pendiente)."""
    d = root / "content/chars" / cid / (cid + ".def")
    if not d.exists():
        return default
    m = re.search(r"^\s*cns\s*=\s*([^;\r\n]+)", d.read_text(errors="replace"), re.M | re.I)
    if not m:
        return default
    cns = d.parent / m.group(1).strip().strip('"')
    if not cns.exists():
        return default
    txt = cns.read_text(errors="replace")
    sec = re.search(r"^\s*\[\s*data\s*\](.*?)(?=^\s*\[)", txt, re.M | re.I | re.S)
    mm = re.search(r"^\s*" + key + r"\s*=\s*(-?\d+)", sec.group(1) if sec else "", re.M | re.I)
    return int(mm.group(1)) if mm else default


# armado incremental (build/armado.py): solo se leen los personajes nuevos; el resto ya está publicado
PUBLICADOS, NUEVOS = set(), None
if os.environ.get("PUBLICADO"):
    PUBLICADOS = set(json.loads(pathlib.Path(os.environ["PUBLICADO"]).read_text())["files"])
    NUEVOS = set((root / "personajes-nuevos.txt").read_text().split("\n"))

for c in chars:
    folder = c["id"].split("/")[0].removesuffix(".zip")  # carpeta real (Linux distingue mayúsculas)
    cid = folder.lower()  # clave en tiers.json (el motor también la pasa a minúsculas)
    entry = (tiers.get("personajes") or {}).get(cid)
    t = entry.get("tier") if isinstance(entry, dict) else entry
    if t is not None and str(t).upper() in tiers["tiers"]:
        t = str(t).upper()
        st = tiers["tiers"][t]
        c.update(tier=t, vida=st["vida"], ataque=st["ataque"], defensa=st["defensa"])
        # Formas superiores: cada una sube 1 tier (o "sube") respecto de la anterior, tope S.
        orden, idx, formas = tiers["orden"], tiers["orden"].index(t), []
        for f in (entry.get("formas") or []) if isinstance(entry, dict) else []:
            tope = orden.index("S")  # el Z no se alcanza subiendo
            idx = max(min(idx, tope), idx - max(1, int(f.get("sube") or 1)))
            formas.append({"nombre": f.get("nombre") or f"Forma {len(formas) + 1}", "tier": orden[idx]})
        if formas:
            c["formas"] = formas
    else:
        c.update(tier=None, vida=data_value(folder, "life", 1000), ataque=data_value(folder, "attack", 100), defensa=data_value(folder, "defence", 100))
    if cid in (tiers.get("z") or []):
        c["z"] = True  # etiqueta Z: solo se ve, no cambia estadísticas
    if (tiers.get("grupos") or {}).get(cid):
        c["grupo"] = tiers["grupos"][cid]  # mismo personaje, varias versiones: una tarjeta en el selector
        if (tiers.get("claves") or {}).get(c["grupo"]):
            c["clave"] = tiers["claves"][c["grupo"]]  # fila del ranking que ya tenía los puntos
    if (tiers.get("series") or {}).get(cid):
        c["serie"] = tiers["series"][cid]  # localía: ver content/data/tiers.json
    d = root / "content/chars" / folder / (folder + ".def")
    if d.exists() and (NUEVOS is None or folder in NUEVOS):
        portraits.main([cid, str(d)])
    for clave, ruta in (("retrato", f"portraits/{cid}.png"), ("sprite", f"sprites/{cid}.png")):
        if (root / "web" / ruta).exists() or (ruta in PUBLICADOS and folder not in (NUEVOS or ())):
            c[clave] = ruta

# Escenarios: nombre visible (del .def) y miniatura (build/stage-thumbs/<slug>.jpg, la genera
# build/stage_thumb.py a mano al agregar un escenario). El lobby las usa en la votación de mapa.
import shutil  # noqa: E402
stages = stages or ["stages/stage0-720.def"]
thumbs = root / "build/stage-thumbs"
(root / "web/stage-thumbs").mkdir(parents=True, exist_ok=True)
stage_info = {}
for sp in stages:
    d = root / "content" / sp
    nm = re.search(r'^\s*name\s*=\s*"?([^"\r\n;]+)', d.read_text(errors="replace"), re.M | re.I) if d.exists() else None
    info = {"name": (nm.group(1).strip() if nm else pathlib.Path(sp).stem)}
    th = thumbs / (pathlib.Path(sp).stem + ".jpg")
    if th.exists():
        shutil.copyfile(th, root / "web/stage-thumbs" / th.name)
        info["thumb"] = "stage-thumbs/" + th.name
    serie = (tiers.get("mapas") or {}).get(pathlib.Path(sp).stem.lower())
    if serie:
        info["serie"] = serie
    stage_info[sp] = info
# Los personajes de una misma serie van juntos en el selector: cada serie queda donde aparece
# su primer personaje en select.def y el resto de la serie se suma a continuación (orden estable).
primero = {}
for i, c in enumerate(chars):
    primero.setdefault(c.get("serie") or ("\0" + c["id"]), i)
orden = {c["id"]: i for i, c in enumerate(chars)}
# Dentro de cada serie, del más débil al más fuerte (tier 5 → S); los que no tienen tier van al final.
fuerza = {str(t): i for i, t in enumerate(reversed(tiers["orden"]))}
chars.sort(key=lambda c: (primero[c.get("serie") or ("\0" + c["id"])], len(tiers["orden"]) if c.get("z") else fuerza.get(str(c.get("tier")), 99), orden[c["id"]]))
out = {"chars": chars, "stages": stages, "stageInfo": stage_info, "tierOrden": tiers["orden"]}
dest = root / "web/roster.json"
dest.write_text(json.dumps(out, ensure_ascii=False, indent=1))
print("==> roster.json:", len(chars), "personajes,", len(stages), "escenarios")
