# Cambios

- Se quitaron archivos auxiliares que no se usan en el juego.
- Sin transformaciones: no se agrega ninguna forma ni botón D.
- Retrato propio (`retrato.png`) sin el cartel ACADEMY.
- Archivos comprimidos con `build/optimize_char.py` (sprites que ninguna animación usa fuera, PNG sin pérdida, sonidos a Ogg Vorbis).
- IA ayudada (perdía casi siempre): corre a buscar al rival, encadena golpes en combo y lo cierra con un especial o súper. Solo afecta a la computadora (bloque `[state IA]` en `[statedef -1]`).
- Refuerzo pedido por el usuario: su daño ×1,35 y recibe ×0,75 (bloque `[state refuerzo]` al final de `[statedef -2]` en `cmd.cmd`).
