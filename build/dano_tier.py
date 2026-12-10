#!/usr/bin/env python3
"""Revisa (y opcionalmente empareja) el daño base de los golpes de cada personaje.

Uso: dano_tier.py                 -> informe: cuartiles de daño de cada personaje contra la referencia
     dano_tier.py --aplicar <Carpeta> [<Carpeta> ...]   -> reescribe los 'damage =' numéricos de sus HitDef

Idea: el motor ya multiplica el daño por el ataque del tier (docs/TIERS.md), así que lo que se compara
acá es el daño BASE de los golpes (HitDef damage) de cada personaje contra el de la mayoría. La referencia
es la mediana, entre los personajes, de su mediana / cuartil 75 / percentil 90. Un personaje cuyos golpes
se pasan de la referencia se baja con un mapa monótono (conserva el orden entre sus golpes: lo que pegaba
más sigue pegando más). Nunca se sube el daño de nadie, ni se tocan estados, sprites, comandos ni animaciones.
"""
import re, sys, json, pathlib, statistics as st

ROOT = pathlib.Path(__file__).resolve().parent.parent
CHARS = ROOT / "content/chars"
TOL = 1.25  # se baja solo si algún cuantil pasa la referencia por más de 25 %


def ev(e):
    e = re.sub(r"\b(f?var|sysf?var)\([^)]*\)", "0", e.strip(), flags=re.I)
    e = re.sub(r"[^0-9+\-*/(). ]", "", e)
    if not e.strip():
        return None
    try:
        v = eval(e, {"__builtins__": {}})
    except Exception:
        return None
    return v if isinstance(v, (int, float)) else None


def files(d):
    return sorted(list(d.rglob("*.cns")) + list(d.rglob("*.cmd")) + list(d.rglob("*.st")))


def damages(d):
    vals = []
    for f in files(d):
        cur = False
        for line in f.read_bytes().decode("latin-1").splitlines():
            l = line.split(";", 1)[0].strip()
            if l.startswith("["):
                cur = True
                continue
            m = re.match(r"damage\s*=\s*(.+)", l, re.I)
            if m and cur:
                v = ev(m.group(1).split(",")[0])
                if v is not None and 0 < v < 2000:
                    vals.append(v)
    return sorted(vals)


def q(vals, p):
    return vals[min(len(vals) - 1, int(len(vals) * p))]


def stats(vals):
    return {"n": len(vals), "q50": q(vals, .5), "q75": q(vals, .75), "q90": q(vals, .9)}


def referencia(todo):
    k = ("q50", "q75", "q90")
    return {x: st.median(s[x] for s in todo.values()) for x in k}


def ratios(s, ref):
    return {x: min(1.0, ref[x] / s[x]) for x in ("q50", "q75", "q90")}


def mapear(v, s, r):
    if v <= s["q50"]:
        f = r["q50"]
    elif v <= s["q75"]:
        t = (v - s["q50"]) / max(1, s["q75"] - s["q50"]); f = r["q50"] + (r["q75"] - r["q50"]) * t
    elif v <= s["q90"]:
        t = (v - s["q75"]) / max(1, s["q90"] - s["q75"]); f = r["q75"] + (r["q90"] - r["q75"]) * t
    else:
        f = r["q90"]
    return max(1, int(round(v * f)))


def reescribir(d, s, r):
    total = 0
    for f in files(d):
        raw = f.read_bytes().decode("latin-1")
        out = []
        for line in raw.splitlines(keepends=True):
            body = line.split(";", 1)[0]
            m = re.match(r"(\s*damage\s*=\s*)([^;\r\n]*)(.*)$", line, re.I | re.S)
            if m and not body.lstrip().startswith("["):
                partes = [p.strip() for p in m.group(2).split(",")]
                nuevo = []
                for i, p in enumerate(partes):
                    if re.fullmatch(r"\d+(\.\d+)?", p) and float(p) > 0:
                        nuevo.append(str(mapear(float(p), s, r)))
                    else:
                        nuevo.append(p)
                if nuevo != partes:
                    total += 1
                    line = m.group(1) + ", ".join(nuevo) + m.group(3)
            out.append(line)
        new = "".join(out)
        if new != raw:
            f.write_bytes(new.encode("latin-1"))
    return total


if __name__ == "__main__":
    tiers = json.load(open(ROOT / "content/data/tiers.json", encoding="utf-8"))["personajes"]
    todo = {}
    for d in sorted(CHARS.iterdir()):
        if d.is_dir() and d.name != "Training":
            v = damages(d)
            if len(v) >= 5:
                todo[d.name] = stats(v)
    ref = referencia(todo)
    if "--aplicar" in sys.argv:
        for nombre in sys.argv[sys.argv.index("--aplicar") + 1:]:
            s = todo[nombre]; r = ratios(s, ref)
            n = reescribir(CHARS / nombre, s, r)
            print(nombre, "líneas cambiadas:", n, "factores", {k: round(v, 2) for k, v in r.items()})
    else:
        print("referencia (mediana de los personajes):", ref)
        for nombre, s in todo.items():
            t = tiers.get(nombre.lower()); t = t["tier"] if isinstance(t, dict) else t
            r = ratios(s, ref)
            alto = any(s[x] > ref[x] * TOL for x in ("q50", "q75", "q90"))
            print(f"{nombre:14} tier={str(t):4} q50={s['q50']:5} q75={s['q75']:5} q90={s['q90']:5} {'<-- ALTO, factores ' + str({k: round(v, 2) for k, v in r.items()}) if alto else ''}")
