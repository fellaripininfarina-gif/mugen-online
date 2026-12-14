# Shonen Rivals: reglas del proyecto

## Novedades (obligatorio)

Cada vez que se publica una actualización visible para los jugadores (personajes, mapas, modos, arreglos, cambios de reglas), se agrega **una entrada nueva arriba de todo** en `web/novedades.json`, en el mismo commit:

```json
{ "fecha": "2026-12-09T16:50:00-03:00", "titulo": "Título corto", "items": ["Qué cambió, en lenguaje de jugador."] }
```

- La fecha va en hora de Argentina (`-03:00`), con día y hora de la publicación.
- Es lo que se ve en el menú → NOVEDADES. Cambios internos (tests, CI, diagnóstico) no se anotan.
- El usuario no sabe programar: yo hago todo (editar, probar, publicar) sin pedirle pasos.

## Personajes y mapas nuevos: comprimir ANTES de subir

- Cada personaje se pasa por `python3 build/optimize_char.py content/chars/<Personaje>` (sprites no usados fuera, PNG sin pérdida, sonidos a Ogg) y se sube **ya comprimido**; es idempotente. Así el servidor no necesita `ffmpeg` y la publicación es rápida (~8-10 min).
- Los mapas con `build/optimize_stage.py`; la miniatura con `build/stage_thumb.py`.
- `optimize_char.py` deja un archivo `.optimizado` en la carpeta del personaje (se sube con él): con esa marca el build de CI no lo vuelve a procesar (ahorra ~1 min por personaje nuevo). Si se cambia a mano un archivo pesado, volver a correr el script.
- GitHub rechaza archivos de más de 100 MB: otro motivo para subir los comprimidos.
- Las pruebas de CI corren después de publicar; no demoran que el cambio esté en línea.

## Mismo personaje, varias versiones

Si un personaje nuevo es otra versión de uno que ya está (por ejemplo un segundo Vegeta), se agrega con su propia carpeta y se le pone el mismo nombre de grupo que al otro en `grupos` de `content/data/tiers.json`. El selector los junta en una tarjeta "N personajes". Vegito, por ejemplo, NO es una versión de Vegeta: es otro personaje.

## Daño parejo por tier (siempre que entra un personaje con tier)

Revisar que el daño base de sus golpes sea parecido al de la mayoría: `python3 build/dano_tier.py` (informe) y, si se pasa mucho, `python3 build/dano_tier.py --aplicar <Carpeta>` (baja, nunca sube; ver `docs/TIERS.md`). Anotarlo en el `CAMBIOS.md` del personaje y en novedades.

## Transformaciones: siempre suben un tier (obligatorio)

**Regla del usuario: todo lo que le cambie el aspecto al personaje (nueva forma, armadura, modo, máscara, etc.) cuenta como transformación y sube 1 tier.** No alcanza con buscar comentarios: en los personajes con plantilla Stardust Style la transformación existe si `var(3) := N` con N distinto de 0 en su `main.cns` (se activa con abajo + X y la forma queda marcada en `var(2)`); en los demás hay que leer los estados. Revisar siempre al agregar un personaje.

Todo personaje que se transforme (por su propio comando, como viene de fábrica; NO se agrega botón D ni se cambian comandos) debe registrar sus formas en `formas` de `content/data/tiers.json`: cada forma sube 1 tier y así se ve en su recuadro del selector ("Transformaciones: ... T1 → S"). Se busca la variable que marca la forma en su código (ver `docs/TIERS.md`) y se anota en su `CAMBIOS.md`.

## Modo Historia: orden de aparición en el anime (obligatorio)

- Cada universo se recorre en el orden de **primera aparición de cada personaje en su anime**; el tier NO interviene nunca en el orden (un T-S que apareció antes va antes que un T5). Versiones independientes se ordenan por la primera aparición de cada versión. No se inventan episodios: si falta el dato, se dice.
- El orden está en `universos[<serie>].cronologia` de `web/story.json` (lista de ids). **Al agregar un personaje hay que ubicarlo en esa lista** (investigando cuándo apareció); sin eso la prueba unitaria falla. Se inserta en su lugar sin tocar las claves de progreso (`<universo>_<tier>_<id>`), así nadie pierde lo ganado.
- `personajes[<id>].arco` (opcional) es la saga/arco/temporada donde aparece, y se muestra en el Libro. Solo se completa con datos verificados.
- Si se cambia el orden o se agrega un personaje: `python3 firebase/gen_rules.py > database.rules.json` (las reglas de la base de datos imponen el mismo orden) y revisar `tests/rules` y `tests/e2e/historia.e2e.mjs`.

## Menú

El menú principal es JUGAR (historia, arcade, torneo, práctica, sala → crear/unirse), AMIGOS, NOVEDADES y CONFIGURACIÓN. Las pruebas E2E entran con el helper `go(page, "menu-jugar", ...)`.
