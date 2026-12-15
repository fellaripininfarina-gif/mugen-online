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

## Modo Historia: una campaña por anime (obligatorio)

- Cada universo tiene su propia campaña que sigue **la historia original** (sagas y capítulos en orden narrativo). **El tier no decide nada** de la historia (quién aparece, quién protagoniza, cuándo se abre una saga): solo sirve para el balance y la IA.
- Datos en `web/campanas.json` (motor puro en `web/lobby/campana.js`): `universos[<serie>].principal.continuidades[].sagas[].misiones[]` y `secundarias[]` (fanmangas, versiones alternativas, continuidades oficiales alternativas como GT/Heroes, combates hipotéticos). Nada de la principal puede mezclar versiones alternativas ni fanmanga.
- Cada misión: `id` (a-z0-9-), `titulo`, `capitulo`, `contexto`, `protagonistas`, `antagonistas`, `dialogoPrevio`, `combates[{yo, rival, aliado?}]` (el protagonista `yo` lo manda la historia, no se elige), `dialogoPost`, `resultado`, `consecuencias`, `tipo` ("narrativa" si no hay combate), `desbloquea` (opcional; por defecto los que combaten y no son tier 5). Los diálogos son adaptaciones propias, no transcripciones; no se inventan combates como oficiales. Fuentes en `fuentes`.
- Si la misión necesita un personaje que no está instalado, se registra en `personajes` con su nombre: la misión queda "requiere instalar", NO se reemplaza por otro y no traba las siguientes (la campaña no cuenta como completa hasta jugarla). Al instalar un personaje, la misión se habilita sola (no hay que tocar el código).
- Al agregar un personaje: ubicar sus misiones en la saga correcta (no por tier), versiones alternativas en secundarias. Un universo sin datos aparece "en preparación". Después: `python3 firebase/gen_rules.py > database.rules.json` (las reglas validan el orden de `story/camp`) y revisar `tests/unit/campana.test.mjs` y `tests/rules`.
- La campaña crossover Anti-Spiral (`story.json` + `story.js`) sigue como campaña opcional separada (Libro → "Campaña crossover") y no interviene en las historias originales; su progreso se conserva.

## Menú

El menú principal es JUGAR (historia, arcade, torneo, práctica, sala → crear/unirse), AMIGOS, NOVEDADES y CONFIGURACIÓN. Las pruebas E2E entran con el helper `go(page, "menu-jugar", ...)`.
