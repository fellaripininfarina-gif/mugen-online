#!/usr/bin/env python3
"""Genera database.rules.json (reglas de Realtime Database) para MUGEN Online.

Las reglas de RTDB no tienen funciones, así que las expresiones repetidas se arman acá.
Uso: python3 firebase/gen_rules.py > database.rules.json
"""
import json
import pathlib
import re

AUTH = "auth != null"


def allowed_stages():
    """Escenarios votables: la sección [ExtraStages] de content/data/select.def (única fuente).
    Las reglas solo aceptan votos y sorteos de esa lista; al agregar un mapa hay que regenerar."""
    sel = pathlib.Path(__file__).resolve().parent.parent / "content/data/select.def"
    out, sec = [], None
    for raw in sel.read_text(encoding="utf-8", errors="replace").splitlines():
        line = raw.split(";", 1)[0].strip()
        m = re.match(r"^\[(.+)\]$", line)
        if m:
            sec = m.group(1).strip().lower()
        elif sec == "extrastages" and line:
            out.append(line.split(",")[0].strip())
    bad = [x for x in out if not re.fullmatch(r"stages/[A-Za-z0-9_.-]{1,60}\.def", x)]
    if bad or not out:
        raise SystemExit(f"escenarios inválidos o ausentes en select.def: {bad}")
    return out


def stage_regex():
    alts = "|".join(re.sub(r"([./])", r"\\\1", x) for x in allowed_stages())
    return f"/^({alts})$/"
ME = "auth.uid"


# ---------- historia: personajes liberados y progreso (users/<uid>/story) ----------
TIERS_ORDEN = ["5", "4", "3", "2", "1", "S"]


def catalog():
    """(id, tier, serie) de cada personaje de select.def con tier y serie en content/data/tiers.json.
    Es la misma fuente que roster.json y la misma lógica que crearUniversos() de web/lobby/story.js."""
    root = pathlib.Path(__file__).resolve().parent.parent
    sel = (root / "content/data/select.def").read_text(encoding="utf-8", errors="replace")
    tj = json.loads((root / "content/data/tiers.json").read_text(encoding="utf-8"))
    out, sec = [], None
    for raw in sel.splitlines():
        line = raw.split(";", 1)[0].strip()
        m = re.match(r"^\[(.+)\]$", line)
        if m:
            sec = m.group(1).strip().lower()
            continue
        if sec != "characters" or not line:
            continue
        name = line.split(",")[0].strip()
        parts = [x.strip() for x in line.split(",")]
        if name.lower() in ("randomselect", "empty", "") or any(x.replace(" ", "") == "exclude=1" for x in parts[1:]):
            continue
        cid = name.split("/")[0].removesuffix(".zip")
        entry = (tj.get("personajes") or {}).get(cid.lower())
        tier = entry.get("tier") if isinstance(entry, dict) else entry
        serie = (tj.get("series") or {}).get(cid.lower())
        if tier is not None and str(tier) in TIERS_ORDEN:
            out.append({"id": cid, "tier": str(tier), "serie": serie})
    return out


def slug(s):
    import unicodedata
    s = unicodedata.normalize("NFD", s.lower())
    s = "".join(c for c in s if not unicodedata.combining(c)).replace("'", "").replace("\u2019", "")
    return re.sub(r"[^a-z0-9]+", "-", s).strip("-")


def story_fights():
    """{slug: [etapas]} con cada etapa = lista de (clave, personaje_real|None). Un combate de eco no libera a nadie."""
    chars = [c for c in catalog() if c["serie"]]
    unis = {}
    for c in chars:
        unis.setdefault(c["serie"], []).append(c)
    meta = json.loads((pathlib.Path(__file__).resolve().parent.parent / "web" / "story.json").read_text(encoding="utf8")).get("universos", {})
    res = {}
    for nombre, cs in unis.items():
        cron = meta.get(nombre, {}).get("cronologia", [])
        pos = lambda c: cron.index(c["id"]) if c["id"] in cron else len(cron) + cs.index(c)
        res[slug(nombre)] = [[(f"{slug(nombre)}_{c['tier']}_{c['id']}", c["id"])] for c in sorted(cs, key=pos) if c["tier"] in TIERS_ORDEN]
    return res


def tier5_regex():
    ids = sorted(c["id"] for c in catalog() if c["tier"] == "5")
    return "/^(" + "|".join(re.escape(i) for i in ids) + ")$/" if ids else "/^$/"


def char_allowed(expr, uid_expr):
    """Un jugador solo puede elegir personajes tier 5 o que ya liberó en la historia (solo sus propias elecciones)."""
    return (f"({expr}.matches({tier5_regex()}) || "
            f"root.child('users').child({uid_expr}).child('story').child('libres').child({expr}).val() === true)")


def installed_ids():
    """Ids de todos los personajes de select.def (con o sin tier): los que cuentan como instalados para las campañas."""
    root = pathlib.Path(__file__).resolve().parent.parent
    sel = (root / "content/data/select.def").read_text(encoding="utf-8", errors="replace")
    out, sec = set(), None
    for raw in sel.splitlines():
        line = raw.split(";", 1)[0].strip()
        m = re.match(r"^\[(.+)\]$", line)
        if m:
            sec = m.group(1).strip().lower()
            continue
        if sec != "characters" or not line:
            continue
        parts = [x.strip() for x in line.split(",")]
        name = parts[0]
        if name.lower() in ("randomselect", "empty", "") or any(x.replace(" ", "") == "exclude=1" for x in parts[1:]):
            continue
        out.add(name.split("/")[0].removesuffix(".zip"))
    return out


def camp_missions():
    """Misiones de las campañas (web/campanas.json): [{key, previa|None, libera:[ids]}]. Misma lógica que web/lobby/campana.js."""
    root = pathlib.Path(__file__).resolve().parent.parent
    data = json.loads((root / "web" / "campanas.json").read_text(encoding="utf8"))
    inst = installed_ids()
    tiers = {c["id"]: c["tier"] for c in catalog()}
    out = []

    def req(m):
        ids = []
        for c in m.get("combates", []):
            for k in ("yo", "aliado", "rival"):
                if c.get(k) and c[k] not in ids:
                    ids.append(c[k])
        return ids

    for nombre, cfg in data.get("universos", {}).items():
        sl = slug(nombre)
        rutas = []
        sag = [sg for co in (cfg.get("principal") or {}).get("continuidades", []) for sg in co.get("sagas", [])]
        if sag:
            rutas.append(sag)
        for gr in cfg.get("secundarias", []):
            rutas.append(gr.get("sagas") or [{"misiones": gr.get("misiones", [])}])
        for sagas in rutas:
            ms = [m for sg in sagas for m in sg.get("misiones", [])]
            for i, m in enumerate(ms):
                faltan = [x for x in req(m) if x not in inst]
                if faltan:
                    continue
                prev = None
                for j in range(i - 1, -1, -1):
                    if not [x for x in req(ms[j]) if x not in inst]:
                        prev = f"{sl}__{ms[j]['id']}"
                        break
                ids = m["desbloquea"] if isinstance(m.get("desbloquea"), list) else req(m)
                out.append({"key": f"{sl}__{m['id']}", "previa": prev, "libera": [x for x in ids if x in tiers and tiers[x] != "5"]})
    return out


def story_rules():
    hechos, libres = {}, {}
    for etapas in story_fights().values():
        for i, etapa in enumerate(etapas):
            for key, real in etapa:
                prev = [k for k, _ in etapas[i - 1]] if i else []
                cond = "newData.val() === true"
                for k in prev:
                    cond += f" && newData.parent().child('{k}').val() === true"
                hechos[key] = {".validate": cond}
                if real:
                    t = key.split('_')[1]
                    if t != "5":
                        libres[real] = {".validate": f"newData.val() === true && newData.parent().parent().child('hechos').child('{key}').val() === true"}
    camp = {}
    for m in camp_missions():
        cond = "newData.val() === true"
        if m["previa"]:
            cond += f" && newData.parent().child('{m['previa']}').val() === true"
        camp[m["key"]] = {".validate": cond}
        for real in m["libera"]:
            ex = f"newData.parent().parent().child('camp').child('{m['key']}').val() === true"
            prev = libres.get(real, {}).get(".validate")
            libres[real] = {".validate": f"newData.val() === true && ({prev[len('newData.val() === true && '):] + ' || ' if prev else ''}{ex})"}
    camp["$other"] = {".validate": False}
    hechos["$other"] = {".validate": False}
    libres["$other"] = {".validate": False}
    return {
        "hechos": hechos,
        "libres": libres,
        "camp": camp,
        "visitados": {"$u": {".validate": "$u.matches(/^[a-z0-9-]{1,40}$/) && newData.val() === true"}},
        "aviso": {".validate": "newData.isNumber() && newData.val() >= 0 && newData.val() <= 50"},
        "$other": {".validate": False},
    }


def up(expr, n):
    return expr + ".parent()" * n


# ---------- helpers sobre una sala (r = expresión que apunta a rooms/$room) ----------
def host(r):
    return f"{r}.child('host').val()"


def status(r):
    return f"{r}.child('status').val()"


def mode(r):
    return f"{r}.child('mode').val()"


def slot_uid(r, s):
    return f"{r}.child('slots').child('{s}').val()"


def player(r, uid_expr):
    return f"{r}.child('players').child({uid_expr})"


def is_member(r):
    return f"{r}.child('players').child({ME}).exists()"


def all_not_ready(r):
    parts = []
    for s in range(4):
        parts.append(
            f"(!{r}.child('slots').child('{s}').exists() || "
            f"{player(r, slot_uid(r, s))}.child('ready').val() !== true)"
        )
    return " && ".join(parts)


def slot_ok_for_start(r, s):
    p = player(r, slot_uid(r, s))
    return (
        f"({r}.child('slots').child('{s}').exists() && "
        f"{p}.child('ready').val() === true && "
        f"{p}.child('online').val() === true && "
        f"{p}.child('version').val() === {r}.child('version').val())"
    )


def start_valid(r):
    one = (
        f"({mode(r)} === '1v1' && {slot_ok_for_start(r, 0)} && {slot_ok_for_start(r, 2)} && "
        f"!{r}.child('slots').child('1').exists() && !{r}.child('slots').child('3').exists())"
    )
    two = f"({mode(r)} === '2v2' && " + " && ".join(slot_ok_for_start(r, s) for s in range(4)) + ")"
    return f"({one} || {two})"


def all_picked(r):
    parts = []
    for s in range(4):
        parts.append(
            f"(!{r}.child('slots').child('{s}').exists() || "
            f"{r}.child('match').child('picks').child({slot_uid(r, s)}).exists())"
        )
    return " && ".join(parts)


def offline_for(p, ms):
    return f"({p}.child('online').val() === false && {p}.child('lastSeen').val() < now - {ms})"


# Rutas de referencia según profundidad respecto de rooms/$room
OLD = "root.child('rooms').child($room)"


def new_room(depth):
    return up("newData", depth)


def new_root(depth):
    return up("newData", depth)


def rooms_rules():
    # profundidad 1 = rooms/$room/<campo>
    nr1 = new_room(1)
    nr2 = new_room(2)
    nr3 = new_room(3)
    nr4 = new_room(4)

    host_rule = " || ".join([
        # creación de la sala: el creador ocupa el puesto 0
        f"(!data.exists() && newData.val() === {ME} && {nr1}.child('slots').child('0').val() === {ME})",
        # el anfitrión cede el rol a otro miembro
        f"(data.val() === {ME} && {nr1}.child('players').child(newData.val()).exists())",
        # un miembro toma el rol si el anfitrión ya no está o lleva 15 s desconectado
        f"(newData.val() === {ME} && {is_member(OLD)} && (!{player(OLD, 'data.val()')}.exists() || "
        f"{offline_for(player(OLD, 'data.val()'), 15000)}))",
    ])

    lobby_old = f"{status(OLD)} === 'lobby'"

    mode_rule = (
        f"{host(nr1)} === {ME} && {status(nr1)} === 'lobby' && "
        f"(!data.exists() || {lobby_old}) && {all_not_ready(nr1)} && "
        f"(newData.val() === '2v2' || (!{nr1}.child('slots').child('1').exists() && "
        f"!{nr1}.child('slots').child('3').exists()))"
    )

    status_rule = " || ".join([
        f"(!data.exists() && newData.val() === 'lobby' && {host(nr1)} === {ME})",
        f"({host(OLD)} === {ME} && data.val() === 'lobby' && newData.val() === 'select' && {start_valid(OLD)} "
        f"&& {nr1}.child('match').child('id').exists())",
        f"({host(OLD)} === {ME} && data.val() === 'select' && newData.val() === 'fighting' && {all_picked(nr1)} && "
        f"{nr1}.child('match').child('draw').child('winner').exists())",
        f"({host(OLD)} === {ME} && (data.val() === 'select' || data.val() === 'fighting') && newData.val() === 'results')",
        f"({host(OLD)} === {ME} && data.val() !== 'lobby' && newData.val() === 'lobby' && {all_not_ready(nr1)})",
    ])

    # ---- puestos ----
    slot_write = " || ".join([
        # ocupar un puesto vacío para uno mismo (unirse o moverse) en el lobby
        f"(!data.exists() && newData.val() === {ME} && {status(nr2)} === 'lobby' && "
        f"{player(nr2, ME)}.child('slot').val() === $slot)",
        # liberar el propio puesto (salir o moverse)
        f"(data.val() === {ME} && !newData.exists())",
        # el anfitrión ordena los equipos en el lobby
        f"({host(OLD)} === {ME} && {lobby_old} && (!newData.exists() || "
        f"{player(nr2, 'newData.val()')}.child('slot').val() === $slot))",
        # quitar a un jugador inactivo (más de 60 s desconectado)
        f"(!newData.exists() && {is_member(OLD)} && {offline_for(player(OLD, 'data.val()'), 60000)})",
    ])
    slot_validate = (
        f"newData.isString() && $slot.matches(/^[0-3]$/) && "
        f"({mode(nr2)} === '2v2' || $slot === '0' || $slot === '2') && "
        f"{player(nr2, 'newData.val()')}.child('slot').val() === $slot"
    )

    # ---- jugadores ----
    p_new_slot = "newData.child('slot').val()"
    player_write = " || ".join([
        # entrar: crear la propia ficha ocupando un puesto en la misma escritura
        f"($uid === {ME} && !data.exists() && newData.exists() && {status(nr2)} === 'lobby' && "
        f"{nr2}.child('host').exists() && {nr2}.child('slots').child({p_new_slot}).val() === {ME})",
        # salir: borrar la propia ficha liberando el puesto
        f"($uid === {ME} && !newData.exists() && {nr2}.child('slots').child(data.child('slot').val()).val() !== {ME})",
        # el anfitrión expulsa en el lobby / cualquiera quita a un inactivo
        f"(!newData.exists() && ({host(OLD)} === {ME} && {lobby_old} || "
        f"{is_member(OLD)} && {offline_for('data', 60000)}) && "
        f"{nr2}.child('slots').child(data.child('slot').val()).val() !== $uid)",
    ])
    own = f"$uid === {ME}"
    player_children = {
        "name": {".write": own, ".validate": "newData.isString() && newData.val().length >= 1 && newData.val().length <= 20"},
        "avatar": {".write": own, ".validate": "newData.isString() && newData.val().length <= 16"},
        "slot": {
            ".write": f"({own} || {host(OLD)} === {ME}) && {lobby_old}",
            ".validate": f"newData.isString() && newData.val().matches(/^[0-3]$/) && "
                         f"{nr3}.child('slots').child(newData.val()).val() === $uid",
        },
        "ready": {
            ".write": f"({own} && {lobby_old}) || ({host(OLD)} === {ME} && newData.val() === false)",
            ".validate": "newData.isBoolean()",
        },
        "online": {".write": own, ".validate": "newData.isBoolean()"},
        "lastSeen": {".write": own, ".validate": "newData.isNumber() && newData.val() <= now"},
        "version": {".write": own, ".validate": "newData.isString() && newData.val().length <= 64"},
        "joinedAt": {".write": own, ".validate": "newData.isNumber() && newData.val() <= now"},
        "$other": {".validate": False},
    }

    match_rules = {
        ".write": f"{host(OLD)} === {ME} || (!data.exists() && {host(nr2)} === {ME})",
        "id": {".validate": "newData.isString() && newData.val().length <= 40"},
        "stage": {".validate": "newData.isString() && newData.val().length <= 80"},
        "startedAt": {".validate": "newData.isNumber() && newData.val() <= now"},
        # votación de mapa: el anfitrión la abre (votingAt); cada jugador escribe SOLO su voto
        "votingAt": {".validate": f"newData.isNumber() && newData.val() <= now && {status(OLD)} === 'select'"},
        "votes": {
            "$uid": {
                ".write": f"$uid === {ME} && {is_member(OLD)} && {status(OLD)} === 'select' && "
                          f"{OLD}.child('match').child('votingAt').exists() && !{OLD}.child('match').child('draw').exists()",
                ".validate": f"newData.isString() && newData.val().matches({stage_regex()})",
            }
        },
        # sorteo: lo escribe el anfitrión (permiso del nodo match) entre mapas válidos
        "draw": {
            ".validate": f"newData.hasChildren(['cands', 'winner', 'at']) && {status(OLD)} === 'select' && "
                         f"newData.parent().child('votingAt').exists()",
            "cands": {".validate": "newData.isString() && newData.val().length <= 900"},
            "winner": {".validate": f"newData.isString() && newData.val().matches({stage_regex()})"},
            "at": {".validate": "newData.isNumber() && newData.val() <= now"},
            "$other": {".validate": False},
        },
        # carga: cada jugador marca que terminó de descargar; la pelea arranca con todos listos
        "loaded": {
            "$uid": {
                ".write": f"$uid === {ME} && {is_member(OLD)} && {status(OLD)} === 'fighting'",
                ".validate": "newData.val() === true",
            }
        },
        "picks": {
            "$uid": {
                ".write": f"$uid === {ME} && {is_member(OLD)} && {status(OLD)} === 'select'",
                ".validate": "newData.isString() && newData.val().matches(/^[A-Za-z0-9_. -]{1,40}$/) && " + char_allowed("newData.val()", "$uid"),
            }
        },
        "result": {
            ".validate": "newData.hasChildren(['reason'])",
            "reason": {".validate": "newData.isString() && newData.val().length <= 120"},
            "winner": {".validate": "newData.isString() && newData.val().length <= 20"},
            "$other": {".validate": False},
        },
        "$other": {".validate": False},
    }

    public_read = {".read": AUTH}
    room = {
        ".read": f"{AUTH} && data.child('players').child({ME}).exists()",
        # borrar la sala entera: el anfitrión cuando queda solo, o cualquiera si quedó vacía/abandonada
        ".write": f"{AUTH} && !newData.exists() && ("
                  f"(data.child('host').val() === {ME} && "
                  + " && ".join(f"(!data.child('slots').child('{s}').exists() || data.child('slots').child('{s}').val() === {ME})" for s in range(4))
                  + ") || (!data.child('slots').exists()))",
        "host": {**public_read, ".write": f"{AUTH} && ({host_rule})", ".validate": "newData.isString()"},
        "code": {
            **public_read,
            ".write": f"{AUTH} && !data.exists() && {host(nr1)} === {ME}",
            ".validate": f"newData.isString() && newData.val().matches(/^MGN-[0-9A-Z]{{4}}$/) && "
                         f"{up('newData', 3)}.child('codes').child(newData.val()).child('room').val() === $room",
        },
        "mode": {**public_read, ".write": f"{AUTH} && {mode_rule}",
                 ".validate": "newData.val() === '1v1' || newData.val() === '2v2'"},
        "status": {**public_read, ".write": f"{AUTH} && ({status_rule})",
                   ".validate": "newData.val() === 'lobby' || newData.val() === 'select' || "
                                "newData.val() === 'fighting' || newData.val() === 'results'"},
        "version": {**public_read, ".write": f"{AUTH} && !data.exists() && {host(nr1)} === {ME}",
                    ".validate": "newData.isString() && newData.val().length <= 64"},
        "createdAt": {".write": f"{AUTH} && !data.exists() && {host(nr1)} === {ME}",
                      ".validate": "newData.isNumber() && newData.val() <= now"},
        "stage": {".write": f"{AUTH} && {host(nr1)} === {ME} && {status(nr1)} === 'lobby'",
                  ".validate": "newData.isString() && newData.val().length <= 80"},
        "slots": {**public_read, "$slot": {".write": f"{AUTH} && ({slot_write})", ".validate": slot_validate}},
        "players": {
            "$uid": {
                ".write": f"{AUTH} && ({player_write})",
                ".validate": "newData.hasChildren(['name', 'slot', 'ready', 'online'])",
                **player_children,
            }
        },
        "match": match_rules,
        # arcade cooperativo: la sala se marca al crearla y el anfitrión lleva el avance (peldaño, vidas, escalera)
        "arcade": {".write": f"{AUTH} && !data.exists() && !{OLD}.child('code').exists() && {host(nr1)} === {ME}", ".validate": "newData.val() === true"},
        "arc": {
            ".write": f"{AUTH} && {host(OLD)} === {ME} && {OLD}.child('arcade').val() === true",
            ".validate": "newData.hasChildren(['paso', 'vidas', 'estado', 'rivales', 'mapas'])",
            "paso": {".validate": "newData.isNumber() && newData.val() >= 1 && newData.val() <= 10"},
            "vidas": {".validate": "newData.isNumber() && newData.val() >= 0 && newData.val() <= 3"},
            "estado": {".validate": "newData.val() === 'en_curso' || newData.val() === 'victoria' || newData.val() === 'fin'"},
            "rivales": {".validate": "newData.isString() && newData.val().length <= 450"},
            "mapas": {".validate": "newData.isString() && newData.val().length <= 900"},
            "$other": {".validate": False},
        },
        # misión de la historia con un amigo: la sala se marca al crearla; el anfitrión guarda qué misión es y el resultado
        "story": {".write": f"{AUTH} && !data.exists() && !{OLD}.child('code').exists() && {host(nr1)} === {ME}", ".validate": "newData.val() === true"},
        "sto": {
            ".write": f"{AUTH} && {host(OLD)} === {ME} && {OLD}.child('story').val() === true",
            ".validate": "newData.hasChildren(['uni', 'key'])",
            "uni": {".validate": "newData.isString() && newData.val().matches(/^[a-z0-9-]{1,40}$/)"},
            "key": {".validate": "newData.isString() && newData.val().matches(/^[a-z0-9-]{1,40}_[5S1-4]_[A-Za-z0-9]{1,40}$/)"},
            "res": {".validate": "newData.val() === 'v' || newData.val() === 'd' || newData.val() === 'n'"},
            "n": {".validate": "newData.isNumber() && newData.val() >= 0 && newData.val() <= 1000"},
            "$other": {".validate": False},
        },
        # señalización WebRTC del combate online (oferta/respuesta y candidatos ICE)
        "rtc": {
            ".write": f"{AUTH} && !newData.exists() && {host(OLD)} === {ME}",
            "$match": {
                "$uid": {
                    ".write": f"{AUTH} && $uid === {ME} && {is_member(OLD)} && "
                              f"({status(OLD)} === 'select' || {status(OLD)} === 'fighting' || !newData.exists()) && "
                              f"({OLD}.child('match').child('id').val() === $match || !newData.exists())",
                    "sdp": {".validate": "newData.isString() && newData.val().length <= 20000"},
                    "ice": {"$k": {".validate": "newData.isString() && newData.val().length <= 2000"}},
                    # 2vs2: el anfitrión abre un canal por invitado; cada par tiene su ruta
                    "p": {
                        "$peer": {
                            ".validate": f"{OLD}.child('players').child($peer).exists()",
                            "sdp": {".validate": "newData.isString() && newData.val().length <= 20000"},
                            "ice": {"$k": {".validate": "newData.isString() && newData.val().length <= 2000"}},
                            "$other": {".validate": False},
                        }
                    },
                    "$other": {".validate": False},
                }
            },
        },
        "$other": {".validate": False},
    }
    return {"$room": room}


def torneos_rules():
    """Torneo con amigos: torneos/<id> (jugadores, cuadro que escribe solo el anfitrión, resultados que informa cada
    jugador y el punto de encuentro de los duelos humano contra humano)."""
    old = "root.child('torneos').child($tid)"
    nt = "newData.parent().parent()"      # desde torneos/$tid/<campo>/$k hasta torneos/$tid
    nt1 = "newData.parent()"              # desde torneos/$tid/<campo> hasta torneos/$tid
    h_old = f"{old}.child('host').val()"
    en = f"{old}.child('estado').val()"
    miembro = f"{old}.child('jugadores').child({ME}).exists()"
    ausente = (f"(!{old}.child('jugadores').child({h_old}).exists() || "
               f"({old}.child('jugadores').child({h_old}).child('online').val() === false && "
               f"{old}.child('jugadores').child({h_old}).child('lastSeen').val() < now - 15000))")
    return {
        "$tid": {
            ".read": AUTH,
            # borrar el torneo entero: el anfitrión, o cualquiera si ya no queda nadie
            ".write": f"{AUTH} && !newData.exists() && ({h_old} === {ME} || !data.child('jugadores').exists())",
            "host": {
                ".write": f"{AUTH} && ((!data.exists() && newData.val() === {ME} && {nt1}.child('jugadores').child({ME}).exists()) || "
                          f"(data.val() === {ME} && {nt1}.child('jugadores').child(newData.val()).exists()) || "
                          f"(newData.val() === {ME} && {miembro} && {ausente}))",
                ".validate": "newData.isString()",
            },
            "code": {
                ".write": f"{AUTH} && !data.exists() && {nt1}.child('host').val() === {ME}",
                ".validate": f"newData.isString() && newData.val().matches(/^TRN-[0-9A-Z]{{4}}$/) && "
                             f"{up('newData', 3)}.child('tcodigos').child(newData.val()).val() === $tid",
            },
            "version": {".write": f"{AUTH} && !data.exists() && {nt1}.child('host').val() === {ME}",
                        ".validate": "newData.isString() && newData.val().length <= 64"},
            "createdAt": {".write": f"{AUTH} && !data.exists() && {nt1}.child('host').val() === {ME}",
                          ".validate": "newData.isNumber() && newData.val() <= now"},
            "size": {".write": f"{AUTH} && (({nt1}.child('host').val() === {ME} && !data.exists()) || ({h_old} === {ME} && {en} === 'espera'))",
                     ".validate": "newData.val() === 4 || newData.val() === 8"},
            "estado": {
                ".write": f"{AUTH} && ((!data.exists() && newData.val() === 'espera' && {nt1}.child('host').val() === {ME}) || "
                          f"({h_old} === {ME} && ((data.val() === 'espera' && newData.val() === 'en_curso' && {nt1}.child('cuadro').exists()) || "
                          f"(data.val() === 'en_curso' && newData.val() === 'fin'))))",
                ".validate": "newData.val() === 'espera' || newData.val() === 'en_curso' || newData.val() === 'fin'",
            },
            "jugadores": {
                "$uid": {
                    ".write": f"{AUTH} && (($uid === {ME} && ((!data.exists() && ({en} === 'espera' || !{old}.exists())) || data.exists())) || "
                              f"(!newData.exists() && ({h_old} === {ME} && {en} === 'espera' || {miembro} && "
                              f"data.child('online').val() === false && data.child('lastSeen').val() < now - 60000)))",
                    ".validate": f"newData.hasChildren(['name', 'online']) && {nt}.child('host').exists()",
                    "name": {".validate": "newData.isString() && newData.val().length >= 1 && newData.val().length <= 20"},
                    "avatar": {".validate": "newData.isString() && newData.val().length <= 16"},
                    "char": {".validate": "newData.isString() && newData.val().matches(/^[A-Za-z0-9_. -]{1,40}$/) && " + char_allowed("newData.val()", "$uid")},
                    "online": {".validate": "newData.isBoolean()"},
                    "lastSeen": {".validate": "newData.isNumber() && newData.val() <= now"},
                    "joinedAt": {".validate": "newData.isNumber() && newData.val() <= now"},
                    "$other": {".validate": False},
                },
            },
            "cuadro": {".write": f"{AUTH} && {h_old} === {ME}",
                       ".validate": "newData.isString() && newData.val().length <= 40000"},
            # cada jugador informa el resultado de SUS combates; el anfitrión los aplica al cuadro
            "res": {
                "$k": {
                    ".write": f"{AUTH} && {miembro} && {en} === 'en_curso' && newData.child('by').val() === {ME}",
                    ".validate": "$k.matches(/^[0-9]_[0-9]$/) && newData.hasChildren(['w', 'by'])",
                    "w": {".validate": "newData.isNumber() && newData.val() >= 0 && newData.val() < 8"},
                    "by": {".validate": "newData.isString()"},
                    "$other": {".validate": False},
                },
            },
            # punto de encuentro de un duelo humano contra humano: quien crea la sala 1vs1 deja el código
            "duelo": {
                "$k": {
                    ".write": f"{AUTH} && {miembro} && {en} === 'en_curso'",
                    ".validate": "$k.matches(/^[0-9]_[0-9]$/) && newData.hasChildren(['code', 'at'])",
                    "code": {".validate": "newData.isString() && newData.val().matches(/^MGN-[0-9A-Z]{4}$/)"},
                    "at": {".validate": "newData.isNumber() && newData.val() <= now"},
                    "$other": {".validate": False},
                },
            },
            "$other": {".validate": False},
        }
    }


def rules():
    new_root2 = up("newData", 2)
    return {
        "rules": {
            ".read": False,
            ".write": False,
            "users": {
                "$uid": {
                    ".read": AUTH,
                    ".write": f"$uid === {ME}",
                    ".validate": "newData.hasChildren(['name', 'friendCode'])",
                    "name": {".validate": "newData.isString() && newData.val().length >= 1 && newData.val().length <= 20"},
                    "avatar": {".validate": "newData.isString() && newData.val().length <= 16"},
                    "friendCode": {".validate": f"newData.isString() && "
                                                f"{up('newData', 3)}.child('friendCodes').child(newData.val()).val() === $uid"},
                    "createdAt": {".validate": "newData.isNumber() && newData.val() <= now"},
                    "story": story_rules(),
                    "$other": {".validate": False},
                }
            },
            "friendCodes": {
                "$code": {
                    ".read": AUTH,
                    ".write": f"{AUTH} && !data.exists() && newData.val() === {ME}",
                    ".validate": "$code.matches(/^[A-Z0-9]{4}-[A-Z0-9]{4}$/) && newData.isString()",
                }
            },
            "presence": {
                "$uid": {
                    ".read": AUTH,
                    ".write": f"$uid === {ME}",
                    "online": {".validate": "newData.isBoolean()"},
                    "lastSeen": {".validate": "newData.isNumber() && newData.val() <= now"},
                    "room": {".validate": "newData.isString() && newData.val().length <= 40"},
                    "$other": {".validate": False},
                }
            },
            "friendRequests": {
                "$to": {
                    ".read": f"$to === {ME}",
                    "$from": {
                        ".read": f"$from === {ME}",
                        ".write": f"{AUTH} && ("
                                  f"($from === {ME} && $from !== $to && !data.exists() && newData.exists() && "
                                  f"!root.child('friends').child($to).child($from).exists() && "
                                  f"root.child('users').child($to).exists()) || "
                                  f"(!newData.exists() && ($to === {ME} || $from === {ME})))",
                        ".validate": "newData.hasChildren(['name', 'friendCode', 'at'])",
                        "name": {".validate": "newData.isString() && newData.val().length <= 20"},
                        "friendCode": {".validate": f"newData.isString() && root.child('users').child($from).child('friendCode').val() === newData.val()"},
                        "at": {".validate": "newData.isNumber() && newData.val() <= now"},
                        "$other": {".validate": False},
                    },
                }
            },
            "friends": {
                "$uid": {
                    ".read": f"$uid === {ME}",
                    "$f": {
                        ".write": f"{AUTH} && ("
                                  f"(newData.exists() && ("
                                  f"($uid === {ME} && root.child('friendRequests').child($uid).child($f).exists()) || "
                                  f"($f === {ME} && root.child('friendRequests').child($f).child($uid).exists()))) || "
                                  f"(!newData.exists() && ($uid === {ME} || $f === {ME})))",
                        ".validate": "newData.val() === true",
                    },
                }
            },
            "invites": {
                "$to": {
                    ".read": f"$to === {ME}",
                    "$room": {
                        ".write": f"{AUTH} && ("
                                  f"(newData.exists() && root.child('friends').child($to).child({ME}).exists() && "
                                  f"(root.child('rooms').child($room).child('players').child({ME}).exists() || "
                                  f"root.child('torneos').child($room).child('jugadores').child({ME}).exists())) || "
                                  f"(!newData.exists() && ($to === {ME} || data.child('fromUid').val() === {ME})))",
                        ".validate": f"newData.hasChildren(['fromUid', 'fromName', 'code', 'at']) && "
                                     f"newData.child('fromUid').val() === {ME}",
                        "fromUid": {".validate": "newData.isString()"},
                        "fromName": {".validate": "newData.isString() && newData.val().length <= 20"},
                        "code": {".validate": "newData.isString() && newData.val().matches(/^(MGN|TRN)-[0-9A-Z]{4}$/)"},
                        "at": {".validate": "newData.isNumber() && newData.val() <= now"},
                        "$other": {".validate": False},
                    },
                }
            },
            "codes": {
                "$code": {
                    ".read": AUTH,
                    ".write": f"{AUTH} && ("
                              # crear o reemplazar un código vencido (sala inexistente)
                              f"(newData.exists() && (!data.exists() || !root.child('rooms').child(data.child('room').val()).exists()) && "
                              f"{new_root2}.child('rooms').child(newData.child('room').val()).child('host').val() === {ME} && "
                              f"{new_root2}.child('rooms').child(newData.child('room').val()).child('code').val() === $code) || "
                              # borrar: el anfitrión de la sala, o cualquiera si la sala ya no existe
                              f"(!newData.exists() && (!root.child('rooms').child(data.child('room').val()).exists() || "
                              f"root.child('rooms').child(data.child('room').val()).child('host').val() === {ME})))",
                    ".validate": "$code.matches(/^MGN-[0-9A-Z]{4}$/) && newData.hasChildren(['room', 'at'])",
                    "room": {".validate": "newData.isString() && newData.val().length <= 40"},
                    "at": {".validate": "newData.isNumber() && newData.val() <= now"},
                    "$other": {".validate": False},
                }
            },
            "tcodigos": {
                "$code": {
                    ".read": AUTH,
                    ".write": f"{AUTH} && ("
                              f"(newData.exists() && (!data.exists() || !root.child('torneos').child(data.val()).exists()) && "
                              f"{new_root2}.child('torneos').child(newData.val()).child('host').val() === {ME} && "
                              f"{new_root2}.child('torneos').child(newData.val()).child('code').val() === $code) || "
                              f"(!newData.exists() && (!root.child('torneos').child(data.val()).exists() || "
                              f"root.child('torneos').child(data.val()).child('host').val() === {ME})))",
                    ".validate": "$code.matches(/^TRN-[0-9A-Z]{4}$/) && newData.isString() && newData.val().length <= 40",
                }
            },
            "torneos": torneos_rules(),
            "rooms": rooms_rules(),
        }
    }


if __name__ == "__main__":
    print(json.dumps(rules(), indent=2, ensure_ascii=False))
