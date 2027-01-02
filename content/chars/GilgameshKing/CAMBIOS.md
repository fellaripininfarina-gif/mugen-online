# Cambios

- Sin cambios en estados ni sprites usados. Se quitaron archivos auxiliares del autor que no se usan en el juego.
- Sin transformaciones: no se agrega ninguna forma ni botón D.
- Archivos comprimidos con `build/optimize_char.py` (sprites que ninguna animación usa fuera, PNG sin pérdida, sonidos a Ogg Vorbis).
- Se apagó la animación de victoria "Last Arc Finish" (helper 98520): en el juego tapaba toda la pantalla durante la pelea.
- También se vaciaron sus animaciones (30812-30816) y el estado 98520 se destruye apenas aparece.
