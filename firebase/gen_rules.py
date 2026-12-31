#!/usr/bin/env python3
"""Genera database.rules.json (reglas de Realtime Database) para SHONEN RIVALS.

Las reglas de RTDB no tienen funciones, así que las expresiones repetidas se arman acá.
Uso: python3 firebase/gen_rules.py > database.rules.json

Qué hay en la base:
  users/<uid>             perfil (nombre y avatar); lo escribe solo su dueño.
  torneos/<id>            torneo terminado (se escribe una sola vez): quién lo jugó, campeón, subcampeón, participantes.
  ranking/<clave>         ranking global por PERSONAJE (las versiones de un mismo personaje suman en la misma fila).
  clasicos/<clave>/<rival> historial entre rivales (ganados y perdidos).
  oro/<clave>             campeones que esperan el Shonen de Oro (versión ganadora y torneo); `usado` = ya lo jugó.

Cómo se protege el ranking (no hay servidor propio: cada torneo se juega en el navegador de quien lo crea):
  · cada suma al ranking tiene que ir en la MISMA escritura que crea el registro torneos/<id> y apuntar a él (`ult`);
  · un mismo torneo no puede sumar dos veces a la misma fila (`ult` tiene que cambiar);
  · el personaje tiene que figurar entre los participantes de ese torneo y quien suma tiene que ser quien lo registró;
  · cada contador solo sube y con un tope por torneo (el máximo posible en el torneo de 16).
No impide que alguien arme un torneo falso a mano desde la consola del navegador: eso solo se frena con un servidor.
"""
import json

AUTH = "auth != null"
ME = "auth.uid"

# Tope de lo que un personaje puede sumar en UN torneo (16 participantes: 31 combates, como mucho 162 puntos
# entre todos; un personaje gana como mucho 3 de grupos (9) y 3 de eliminatoria (12) = 21, y el campeón los duplica: 42).
TOPES = {"pts": (48, 48), "pj": (6, 6), "v": (6, 6), "d": (6, 6), "rg": (12, 12), "rp": (12, 12), "fin": (1, 1),
         "cam": (1, 0), "sub": (1, 0), "camo": (0, 1), "subo": (0, 1), "tor": (1, 1),
         "cua": (1, 1), "semi": (1, 1),
         "arv": (6, 0), "arc1": (1, 0), "arc2": (1, 0), "arc3": (1, 0), "spd": (3, 0), "supc": (1, 0), "regv": (7, 0), "regc": (1, 0), "capv": (6, 0),
         **{g: (12, 12) for g in ("ge", "gd", "gc", "gb", "ga", "gs", "gz")}}  # rounds ganados con cada nota  # (normal, oro)
NUEVOS = ("camo", "subo", "cua", "semi", "arv", "arc1", "arc2", "arc3", "spd", "supc", "regv", "regc", "capv",
          "ge", "gd", "gc", "gb", "ga", "gs", "gz")  # no existen en las filas viejas
# En el Regional Dorado (18) se pelea 17 veces (más que en un torneo)
TOPES_REGIONAL = {"pts": 72, "pj": 18, "v": 18, "d": 18, "rg": 36, "rp": 36, "spd": 54, "regv": 18, "capv": 18,
                   **{g: 36 for g in ("ge", "gd", "gc", "gb", "ga", "gs", "gz")}}
CLAVE = "/^[a-z0-9-]{1,40}$/"


def up(expr, n):
    return expr + ".parent()" * n


def ranking_rules():
    root = up("newData", 3)  # desde un campo: campo -> fila -> ranking -> raíz
    # OJO: Firebase solo evalúa .validate en los nodos que se escriben (en un update por ruta, las hojas), no en
    # los ancestros. Por eso las comprobaciones de seguridad van en cada campo y no solo en la fila.
    cambia_ult = "newData.parent().child('ult').val() !== data.parent().child('ult').val()"
    campos = {}
    es_arcade = f"{root}.child('torneos').child(newData.parent().child('ult').val()).child('tipo').val() === 'arcade'"
    es_super = f"{root}.child('torneos').child(newData.parent().child('ult').val()).child('tipo').val() === 'super'"
    es_oro = f"{root}.child('torneos').child(newData.parent().child('ult').val()).child('tipo').val() === 'oro'"
    es_liga = f"{root}.child('torneos').child(newData.parent().child('ult').val()).child('tipo').val().matches(/^(liga|duo)$/)"
    es_mundial = f"{root}.child('torneos').child(newData.parent().child('ult').val()).child('tipo').val() === 'mundial'"
    es_regional = f"{root}.child('torneos').child(newData.parent().child('ult').val()).child('tipo').val() === 'regional'"
    for c, (normal, oro) in TOPES.items():
        prev = "(data.exists() ? data.val() : 0)"
        tope = f"({es_regional} ? {TOPES_REGIONAL[c]} : {normal})" if c in TOPES_REGIONAL else str(normal)
        campos[c] = {
            ".write": f"{AUTH} && newData.exists()",  # los campos no se pueden borrar
            ".validate": f"newData.isNumber() && newData.val() >= {prev} && newData.val() <= {prev} + ({es_oro} ? {oro} : {tope}) && {cambia_ult}",
        }
        if c.startswith("arc") or c == "arv":  # solo los da un Arcade Dorado
            campos[c][".validate"] += f" && (newData.val() === {prev} || {es_arcade})"
        if c == "spd":  # lo dan el Súper Torneo y la Liga Regional
            campos[c][".validate"] += f" && (newData.val() === {prev} || {es_super} || {es_regional} || {es_liga} || {es_mundial})"
        if c == "capv":  # victorias de capitán: Liga Regional y Liga Shonen
            campos[c][".validate"] += f" && (newData.val() === {prev} || {es_regional} || {es_liga})"
        if c.startswith("reg"):  # solo los da el Regional Dorado
            campos[c][".validate"] += f" && (newData.val() === {prev} || {es_regional})"
        if c.startswith("sup"):  # solo los da el Súper Torneo
            campos[c][".validate"] += f" && (newData.val() === {prev} || {es_super})"
    return {
        ".read": AUTH,
        "$k": {
            ".validate": f"$k.matches({CLAVE}) && newData.hasChildren(['nombre', 'ult', {', '.join(repr(c) for c in TOPES if c not in NUEVOS)}])",
            "nombre": {
                ".write": f"{AUTH} && newData.exists()",
                ".validate": "newData.isString() && newData.val().length >= 1 && newData.val().length <= 40",
            },
            "ult": {
                ".write": f"{AUTH} && newData.exists()",
                # el torneo al que apunta se registra en esta misma escritura, lo registró quien suma, este personaje
                # participó, y un mismo torneo no suma dos veces
                ".validate": (
                    f"$k.matches({CLAVE}) && newData.isString() && newData.val().length >= 1 && newData.val().length <= 40 && "
                    f"{root}.child('torneos').child(newData.val()).child('por').val() === {ME} && "
                    f"{root}.child('torneos').child(newData.val()).child('part').child($k).val() === true && "
                    "(!data.exists() || data.val() !== newData.val()) && "
                    # un Shonen de Oro solo suma si en la misma escritura se marca como usado a cada participante
                    f"({root}.child('torneos').child(newData.val()).child('tipo').val() !== 'oro' || "
                    f"{root}.child('oro').child($k).child('usado').val() === newData.val())"
                ),
            },
            **campos,
            "$other": {".validate": False},
        },
    }


def torneos_rules():
    return {
        ".read": AUTH,
        ".indexOn": ["fecha"],
        "$tid": {
            ".write": f"{AUTH} && !data.exists() && newData.exists()",
            ".validate": "$tid.matches(/^[a-z0-9]{4,24}$/) && newData.hasChildren(['fecha', 'por', 'size', 'campeon', 'sub', 'total', 'part'])",
            "fecha": {".validate": "newData.isNumber() && newData.val() <= now"},
            "por": {".validate": f"newData.isString() && newData.val() === {ME}"},
            "porNombre": {".validate": "newData.isString() && newData.val().length <= 20"},
            "pend": {".validate": "newData.isString() && newData.val().length <= 60000"},
            "mitad": {".validate": "newData.val() === 1 || newData.val() === 2"},
            "size": {".validate": "newData.isNumber() && (newData.val() === 16 || (newData.parent().child('tipo').val() === 'regional' && newData.val() >= 2 && newData.val() <= 200) || (newData.parent().child('tipo').val() === 'super' && newData.val() >= 2 && newData.val() <= 100) || (newData.parent().child('tipo').val().matches(/^(liga|duo)$/) && newData.val() >= 2 && newData.val() <= 200) || (newData.parent().child('tipo').val() === 'mundial' && newData.val() >= 2 && newData.val() <= 300) || (newData.parent().child('tipo').val() === 'arcade' && newData.val() >= 2 && newData.val() <= 7) || (newData.parent().child('tipo').val() === 'poder' && newData.val() >= 2 && (newData.val() < 16 || ($tid.matches(/^copa[0-9]+$/) && newData.val() <= 64))))"},
            "total": {".validate": "newData.isNumber() && newData.val() >= 0 && (newData.val() <= 170 || ($tid.matches(/^copa[0-9]+$/) && newData.val() <= 400) || (newData.parent().child('tipo').val() === 'super' && newData.val() <= 400) || (newData.parent().child('tipo').val() === 'regional' && newData.val() <= 2000) || (newData.parent().child('tipo').val().matches(/^(liga|duo)$/) && newData.val() <= 500) || (newData.parent().child('tipo').val() === 'mundial' && newData.val() <= 1500))"},
            "campeon": {
                ".validate": "newData.hasChildren(['clave', 'nombre'])",
                "clave": {".validate": f"newData.isString() && newData.val().matches({CLAVE})"},
                "nombre": {".validate": "newData.isString() && newData.val().length <= 40"},
                "id": {".validate": "newData.isString() && newData.val().length <= 80"},
                "$other": {".validate": False},
            },
            "sub": {
                ".validate": "newData.hasChildren(['clave', 'nombre'])",
                "clave": {".validate": f"newData.isString() && newData.val().matches({CLAVE})"},
                "nombre": {".validate": "newData.isString() && newData.val().length <= 40"},
                "$other": {".validate": False},
            },
            "puesto": {".validate": "newData.isNumber() && newData.val() >= 0 && newData.val() <= 3"},
            # Súper Torneo: los que pasan a la jornada siguiente, en el orden de la llave
            "sig": {"$i": {
                "clave": {".validate": f"newData.isString() && newData.val().matches({CLAVE})"},
                "id": {".validate": "newData.isString() && newData.val().length <= 80"},
                "$other": {".validate": False},
            }},
            # Liga Regional: equipos (fecha 1), resultados de la fecha y campeones de región (fecha 10)
            "eq": {"$i": {"s": {".validate": "newData.isString() && newData.val().length <= 60"},
                          "c": {"$j": {".validate": f"newData.isString() && newData.val().matches({CLAVE})"}},
                          "cap": {".validate": f"newData.isString() && newData.val().matches({CLAVE})"},
                          "$other": {".validate": False}}},
            "pel": {"$i": {
                **{k: {".validate": "newData.isNumber() && newData.val() >= 0 && newData.val() <= 119"} for k in ("r", "a", "b")},
                **{k: {".validate": "newData.isNumber() && newData.val() >= 0 && newData.val() <= 2"} for k in ("wa", "wb")},
                **{k: {".validate": f"newData.isString() && newData.val().matches({CLAVE})"} for k in ("ka", "kb")},
                "cp": {".validate": "newData.isNumber() && newData.val() >= 1 && newData.val() <= 3"},
                "des": {".validate": "newData.isBoolean()"},
                "em": {".validate": "newData.isBoolean()"},
                "$other": {".validate": False},
            }},
            "lid": {"$i": {"s": {".validate": "newData.isString() && newData.val().length <= 60"},
                           "clave": {".validate": f"newData.isString() && newData.val().matches({CLAVE})"},
                           "$other": {".validate": False}}},
            # Liga Shonen: equipos y mercado (fecha 1) y peleas de la fecha, como texto
            "mer": {".validate": "newData.isString() && newData.val().length <= 300000"},
            "lp": {".validate": "newData.isString() && newData.val().length <= 80000"},
            # Mundial: peleas, sorteo y anime campeón
            "mj": {".validate": "newData.isString() && newData.val().length <= 40000"},
            "md": {".validate": "newData.isString() && newData.val().length <= 10000"},
            "camp": {".validate": "newData.isString() && newData.val().length <= 60"},
            # cuánto rindió cada participante (para el Poder Dorado)
            "res": {"$k": {".validate": (
                "newData.isNumber() && newData.val() >= -100000 && newData.val() <= 200000 && "
                "newData.parent().parent().child('part').child($k).val() === true"
            )}},
            "vic": {"$k": {".validate": "newData.isNumber() && newData.val() >= 0 && newData.val() <= 6"}},
            "ver": {"$k": {".validate": "newData.isString() && newData.val().length <= 80"}},
            "tipo": {".validate": "(newData.val() === 'poder' && $tid.matches(/^(poder|vict|part|copa)[0-9]+$/)) || ((newData.val() === 'normal' || newData.val() === 'oro') && !$tid.matches(/^(poder|vict|part|copa|clasico)[0-9]+$/)) || (newData.val() === 'classic' && $tid.matches(/^clasico[0-9]+$/)) || (newData.val() === 'arcade' && $tid.matches(/^arc[a-z0-9]+$/)) || (newData.val() === 'super' && $tid.matches(/^super[0-9]+j[1-7]$/)) || (newData.val() === 'regional' && $tid.matches(/^regional[0-9]+(f([1-9]|10)b?|oro)$/)) || (newData.val() === 'liga' && $tid.matches(/^liga[0-9]+f([1-9]|[12][0-9]|3[0-8])$/)) || (newData.val() === 'mundial' && $tid.matches(/^mundial[0-9]+j[1-9]$/)) || (newData.val() === 'duo' && $tid.matches(/^duo[a-z0-9]{6}e[0-9]+f[0-9]+$/))"},
            "part": {
                # en el Shonen de Oro solo participan campeones pendientes
                "$k": {".validate": (
                    f"$k.matches({CLAVE}) && newData.val() === true && "
                    "(newData.parent().parent().child('tipo').val() !== 'oro' || "
                    "(root.child('oro').child($k).exists() && !root.child('oro').child($k).child('usado').exists()))"
                )},
            },
            "$other": {".validate": False},
        },
    }


def oro_rules():
    root = up("newData", 3)  # desde un campo: campo -> oro/<k> -> oro -> raíz
    nuevo = lambda v: f"!root.child('torneos').child({v}).exists() && {root}.child('torneos').child({v}).child('por').val() === {ME}"
    return {
        ".read": AUTH,
        "$k": {
            # solo cambia cuando ese personaje gana un torneo nuevo (cambia `torneo`) o cuando juega el Oro (`usado`)
            ".write": (
                f"{AUTH} && newData.hasChildren(['id', 'nombre', 'torneo']) && "
                "(newData.child('torneo').val() !== data.child('torneo').val() || "
                "(!data.child('usado').exists() && newData.child('usado').exists()))"
            ),
            ".validate": f"$k.matches({CLAVE})",
            "id": {".validate": "newData.isString() && newData.val().length <= 80"},
            "nombre": {".validate": "newData.isString() && newData.val().length <= 40"},
            "torneo": {".validate": (
                f"newData.isString() && {nuevo('newData.val()')} && "
                f"{root}.child('torneos').child(newData.val()).child('tipo').val() !== 'oro' && "
                f"{root}.child('torneos').child(newData.val()).child('tipo').val() !== 'poder' && "
                f"{root}.child('torneos').child(newData.val()).child('campeon').child('clave').val() === $k"
            )},
            "usado": {".validate": (
                f"newData.isString() && {nuevo('newData.val()')} && "
                f"{root}.child('torneos').child(newData.val()).child('tipo').val() === 'oro' && "
                f"{root}.child('torneos').child(newData.val()).child('part').child($k).val() === true"
            )},
            "$other": {".validate": False},
        },
    }


def etiquetas_rules():
    # etiquetas de las series: se escriben una sola vez por corte (etiquetas/t16, t36…); solo se ven, no suman nada
    return {
        ".read": AUTH,
        "$n": {
            ".write": f"{AUTH} && !data.exists() && newData.exists()",
            ".validate": "$n.matches(/^t[0-9]{2,5}$/) && newData.hasChildren(['fecha'])",
            "fecha": {".validate": "newData.isNumber() && newData.val() <= now"},
            "series": {"$i": {
                ".validate": "newData.hasChildren(['s', 't'])",
                "s": {".validate": "newData.isString() && newData.val().length <= 60"},
                "t": {".validate": "newData.isString() && newData.val().matches(/^(aura|frio|duro|paseo)?$/)"},
                "c": {".validate": "newData.isString() && newData.val().matches(/^(limpio|mejora|empeora|igual)?$/)"},
                **{k: {".validate": "newData.isNumber() && newData.val() >= 0"} for k in ("tor", "tit", "cua")},
                "$other": {".validate": False},
            }},
            "$other": {".validate": False},
        },
    }


def clasicos_rules():
    # historial entre personajes (todos los cruces): clasicos/<personaje>/<rival> = {v, d, ult}; como mucho se cruzan 2 veces por torneo
    root = up("newData", 4)  # campo -> rival -> personaje -> clasicos -> raíz
    cambia_ult = "newData.parent().child('ult').val() !== data.parent().child('ult').val()"
    cuenta = {
        ".write": f"{AUTH} && newData.exists()",
        ".validate": (
            "newData.isNumber() && newData.val() >= (data.exists() ? data.val() : 0) && "
            f"newData.val() <= (data.exists() ? data.val() : 0) + ({root}.child('torneos').child(newData.parent().child('ult').val()).child('tipo').val() === 'regional' ? 4 : 2) && {cambia_ult}"
        ),
    }
    torneo = f"{root}.child('torneos').child(newData.val())"
    return {
        ".read": AUTH,
        "$k": {"$r": {
            ".validate": f"$k.matches({CLAVE}) && $r.matches({CLAVE}) && $k !== $r && newData.hasChildren(['v', 'd', 'ult'])",
            "v": cuenta,
            "d": cuenta,
            "ult": {
                ".write": f"{AUTH} && newData.exists()",
                ".validate": (
                    f"newData.isString() && {torneo}.child('por').val() === {ME} && "
                    f"{torneo}.child('part').child($k).val() === true && {torneo}.child('part').child($r).val() === true && "
                    "(!data.exists() || data.val() !== newData.val())"
                ),
            },
            "$other": {".validate": False},
        }},
    }


def niveles_rules():
    # Cuánto subió o bajó cada personaje por rendimiento: niveles/<personaje> = {d, n, s, ult}; de a un escalón
    torneo = "root.child('torneos').child(newData.child('ult').val())"
    return {
        ".read": AUTH,
        "$k": {
            ".write": f"{AUTH} && newData.exists()",
            ".validate": (
                f"$k.matches({CLAVE}) && newData.hasChildren(['d', 'n', 's', 'ult']) && "
                f"{torneo}.child('por').val() === {ME} && {torneo}.child('part').child($k).val() === true && "
                "newData.child('d').val() <= (data.exists() ? data.child('d').val() + 1 : 2) && "
                "newData.child('d').val() >= (data.exists() ? data.child('d').val() - 1 : -2)"
            ),
            "d": {".validate": "newData.isNumber() && newData.val() >= -5 && newData.val() <= 5"},
            "n": {".validate": "newData.isNumber() && newData.val() >= 0 && newData.val() < 10"},
            "s": {".validate": "newData.isNumber() && newData.val() >= -10 && newData.val() <= 10"},
            "ult": {".validate": "newData.isString()"},
            "$other": {".validate": False},
        },
    }


def gimpc_rules():
    # Peleas del modo gimnasio (la compu del jugador): gimpc/<push>, se escriben una vez y no se cambian
    texto = {".validate": "newData.isString() && newData.val().length <= 60"}
    return {
        ".read": AUTH,
        "$id": {
            ".write": f"{AUTH} && !data.exists()",
            ".validate": "newData.hasChildren(['a', 'b', 'ka', 'kb', 'ta', 'tb', 'g', 'u'])",
            "a": texto, "b": texto, "ta": texto, "tb": texto,
            "ka": {".validate": f"newData.val().matches({CLAVE})"},
            "kb": {".validate": f"newData.val().matches({CLAVE})"},
            "g": {".validate": "newData.val() === 1 || newData.val() === 2"},
            "u": {".validate": f"newData.val() === {ME}"},
            "r": {".validate": "newData.val() === 1"},
            "o": {".validate": "newData.val() === 1"},
            "$other": {".validate": False},
        },
    }


def gimsel_rules():
    # Quién está calificando qué en el gimnasio (nombre y claves): cada uno escribe lo suyo
    return {
        ".read": AUTH,
        "$uid": {
            ".write": f"{AUTH} && $uid === {ME}",
            ".validate": "newData.hasChildren(['n', 'k', 'd', 't'])",
            "n": {".validate": "newData.isString() && newData.val().length <= 30"},
            "k": {".validate": "newData.isString() && newData.val().length <= 20000"},
            "d": {".validate": "newData.isNumber()"},
            "t": {".validate": "newData.isNumber() && newData.val() <= now"},
            "$other": {".validate": False},
        },
    }


def del_invitado(nodo):
    """Las mismas reglas para el mundo de un invitado (mundos/<uid>): solo escribe su dueño y `root` es su mundo."""
    if isinstance(nodo, dict):
        return {k: del_invitado(v) if k != ".write" or not isinstance(v, str) else del_invitado(v).replace(AUTH, f"{AUTH} && $uid === {ME}", 1)
                for k, v in nodo.items()}
    if isinstance(nodo, str):
        return nodo.replace("root.child(", "root.child('mundos').child($uid).child(")
    return nodo


def salas_rules():
    # Liga con amigos (hasta 8): la leen con cuenta los que tienen el código; la cambian solo sus integrantes, y quien
    # entra con el link toma un lugar libre. Los lugares tomados no cambian de dueño.
    lugares = ("h", "g", "p3", "p4", "p5", "p6", "p7", "p8")
    soy = " || ".join(f"data.child('{x}').val() === {ME}" for x in lugares)
    entro = " || ".join(f"(!data.child('{x}').exists() && newData.child('{x}').val() === {ME})" for x in lugares[1:])
    return {
        "$code": {
            ".read": AUTH,
            ".write": f"{AUTH} && (newData.exists() ? (data.exists() ? ({soy} || {entro}) : newData.child('h').val() === {ME}) : data.child('h').val() === {ME})",
            ".validate": "$code.matches(/^[a-z0-9]{6}$/) && newData.hasChildren(['h', 'estado'])",
            **{x: {".validate": "newData.isString() && (!data.exists() || data.val() === newData.val())"} for x in lugares},
            "estado": {".validate": "newData.isString() && newData.val().length <= 10000000"},
            "$other": {".validate": False},
        }
    }


def codigos_rules():
    # Código para que te agreguen: se toma una sola vez y apunta a quien lo tomó.
    return {"$code": {".read": AUTH, ".write": f"{AUTH} && !data.exists() && newData.val() === {ME}", ".validate": "$code.matches(/^[a-z0-9]{6}$/) && newData.isString()"}}


def amigos_rules():
    # Cada lista la lee su dueño; una entrada la escriben o borran los dos que aparecen en ella.
    return {"$uid": {".read": f"{AUTH} && $uid === {ME}", "$otro": {".write": f"{AUTH} && ($uid === {ME} || $otro === {ME})", ".validate": "newData.isString() && newData.val().length <= 40"}}}


def invitaciones_rules():
    return {"$uid": {".read": f"{AUTH} && $uid === {ME}", "$code": {
        ".write": f"{AUTH} && ($uid === {ME} ? !newData.exists() : newData.child('de').val() === {ME})",
        ".validate": "$code.matches(/^[a-z0-9]{6}$/) && newData.hasChildren(['de', 'nombre'])",
        "de": {".validate": f"newData.val() === {ME}"}, "nombre": {".validate": "newData.isString() && newData.val().length <= 40"},
        "$other": {".validate": False}}}}


def respaldo_rules():
    # Copia de lo que antes vivía solo en el navegador (torneo en curso y liga con amigos): solo su dueño.
    dueno = f"{AUTH} && $uid === {ME}"
    return {"$uid": {".read": dueno, ".write": dueno, "t": {".validate": "newData.isNumber()"},
                     "torneo": {".validate": "newData.isString() && newData.val().length <= 4000000"},
                     "sala": {".validate": "newData.isString() && newData.val().length <= 12"},
                     "ligas": {".validate": "newData.isString() && newData.val().length <= 4000"}, "$other": {".validate": False}}}


def rules():
    propio = {"torneos": torneos_rules(), "ranking": ranking_rules(), "oro": oro_rules(), "clasicos": clasicos_rules(), "etiquetas": etiquetas_rules(), "niveles": niveles_rules()}
    return {
        "rules": {
            ".read": False,
            ".write": False,
            "users": {
                "$uid": {
                    ".read": AUTH,
                    ".write": f"$uid === {ME}",
                    ".validate": "newData.hasChildren(['name'])",
                    "name": {".validate": "newData.isString() && newData.val().length >= 1 && newData.val().length <= 20"},
                    "avatar": {".validate": "newData.isString() && newData.val().length <= 16"},
                    "mundo": {".validate": "newData.isBoolean()"},
                    "codigo": {".validate": "newData.isString() && newData.val().matches(/^[a-z0-9]{6}$/)"},
                    "createdAt": {".validate": "newData.isNumber() && newData.val() <= now"},
                    # campos de versiones anteriores del juego (código de amigo, progreso de la historia): se conservan tal cual
                    "friendCode": {".validate": "newData.isString()"},
                    "story": {".validate": True},
                    "$other": {".validate": False},
                }
            },
            "torneos": torneos_rules(),
            "ranking": ranking_rules(),
            "oro": oro_rules(),
            "clasicos": clasicos_rules(),
            "etiquetas": etiquetas_rules(),
            "niveles": niveles_rules(),
            "gimpc": gimpc_rules(),
            "gimsel": gimsel_rules(),
            "mundos": {"$uid": del_invitado(propio)},
            "salas": salas_rules(),
            "codigos": codigos_rules(),
            "respaldo": respaldo_rules(),
            "amigos": amigos_rules(),
            "invitaciones": invitaciones_rules(),
        }
    }


if __name__ == "__main__":
    print(json.dumps(rules(), indent=2, ensure_ascii=False))
