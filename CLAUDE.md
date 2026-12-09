# MUGEN Online: reglas del proyecto

## Novedades (obligatorio)

Cada vez que se publica una actualización visible para los jugadores (personajes, mapas, modos, arreglos, cambios de reglas), se agrega **una entrada nueva arriba de todo** en `web/novedades.json`, en el mismo commit:

```json
{ "fecha": "2026-12-09T16:50:00-03:00", "titulo": "Título corto", "items": ["Qué cambió, en lenguaje de jugador."] }
```

- La fecha va en hora de Argentina (`-03:00`), con día y hora de la publicación.
- Es lo que se ve en el menú → NOVEDADES. Cambios internos (tests, CI, diagnóstico) no se anotan.
- El usuario no sabe programar: yo hago todo (editar, probar, publicar) sin pedirle pasos.
