# MUGEN Online: reglas del proyecto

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
- GitHub rechaza archivos de más de 100 MB: otro motivo para subir los comprimidos.
- Las pruebas de CI corren después de publicar; no demoran que el cambio esté en línea.

## Mismo personaje, varias versiones

Si un personaje nuevo es otra versión de uno que ya está (por ejemplo un segundo Vegeta), se agrega con su propia carpeta y se le pone el mismo nombre de grupo que al otro en `grupos` de `content/data/tiers.json`. El selector los junta en una tarjeta "N personajes". Vegito, por ejemplo, NO es una versión de Vegeta: es otro personaje.
