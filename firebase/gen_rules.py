#!/usr/bin/env python3
"""Genera database.rules.json (reglas de Realtime Database) para SHONEN RIVALS.

Las reglas de RTDB no tienen funciones, así que las expresiones repetidas se arman acá.
Uso: python3 firebase/gen_rules.py > database.rules.json

Qué hay en la base:
  users/<uid>             perfil (nombre y avatar); lo escribe solo su dueño.
  torneos/<id>            torneo terminado (se escribe una sola vez): quién lo jugó, campeón, subcampeón, participantes.
  ranking/<clave>         ranking global por PERSONAJE (las versiones de un mismo personaje suman en la misma fila).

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

# Tope de lo que un personaje puede sumar en UN torneo (16 participantes: 31 combates, como mucho 124 puntos
# entre todos; un personaje juega 6 combates como mucho = 18 puntos, y el campeón los duplica: 36).
TOPES = {"pts": 40, "pj": 6, "v": 6, "d": 6, "rg": 12, "rp": 6, "fin": 1, "cam": 1, "sub": 1, "tor": 1}
CLAVE = "/^[a-z0-9-]{1,40}$/"


def up(expr, n):
    return expr + ".parent()" * n


def ranking_rules():
    root = up("newData", 3)  # desde un campo: campo -> fila -> ranking -> raíz
    # OJO: Firebase solo evalúa .validate en los nodos que se escriben (en un update por ruta, las hojas), no en
    # los ancestros. Por eso las comprobaciones de seguridad van en cada campo y no solo en la fila.
    cambia_ult = "newData.parent().child('ult').val() !== data.parent().child('ult').val()"
    campos = {}
    for c, tope in TOPES.items():
        prev = "(data.exists() ? data.val() : 0)"
        campos[c] = {
            ".write": f"{AUTH} && newData.exists()",  # los campos no se pueden borrar
            ".validate": f"newData.isNumber() && newData.val() >= {prev} && newData.val() <= {prev} + {tope} && {cambia_ult}",
        }
    return {
        ".read": AUTH,
        "$k": {
            ".validate": f"$k.matches({CLAVE}) && newData.hasChildren(['nombre', 'ult', {', '.join(repr(c) for c in TOPES)}])",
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
                    "(!data.exists() || data.val() !== newData.val())"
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
            "size": {".validate": "newData.isNumber() && newData.val() === 16"},
            "total": {".validate": "newData.isNumber() && newData.val() >= 0 && newData.val() <= 124"},
            "campeon": {
                ".validate": "newData.hasChildren(['clave', 'nombre'])",
                "clave": {".validate": f"newData.isString() && newData.val().matches({CLAVE})"},
                "nombre": {".validate": "newData.isString() && newData.val().length <= 40"},
                "$other": {".validate": False},
            },
            "sub": {
                ".validate": "newData.hasChildren(['clave', 'nombre'])",
                "clave": {".validate": f"newData.isString() && newData.val().matches({CLAVE})"},
                "nombre": {".validate": "newData.isString() && newData.val().length <= 40"},
                "$other": {".validate": False},
            },
            "part": {
                "$k": {".validate": f"$k.matches({CLAVE}) && newData.val() === true"},
            },
            "$other": {".validate": False},
        },
    }


def rules():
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
                    "createdAt": {".validate": "newData.isNumber() && newData.val() <= now"},
                    # campos de versiones anteriores del juego (código de amigo, progreso de la historia): se conservan tal cual
                    "friendCode": {".validate": "newData.isString()"},
                    "story": {".validate": True},
                    "$other": {".validate": False},
                }
            },
            "torneos": torneos_rules(),
            "ranking": ranking_rules(),
        }
    }


if __name__ == "__main__":
    print(json.dumps(rules(), indent=2, ensure_ascii=False))
