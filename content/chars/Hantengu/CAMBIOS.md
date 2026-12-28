# Cambios

- Sin cambios en estados ni sprites usados. Se quitaron archivos auxiliares del autor que no se usan en el juego.
- Sin transformaciones: no se agrega ninguna forma ni botón D.
- Archivos comprimidos con `build/optimize_char.py` (sprites que ninguna animación usa fuera, PNG sin pérdida, sonidos a Ogg Vorbis).
- Daño base bajado al de su tier con `build/dano_tier.py --aplicar`.
- Curación pasiva recortada: antes +2 cada 7 ticks (~1000 de vida por minuto), ahora +1 cada 30 (~120).

- 28/12/2026: publicación de prueba del camino corto de personajes (sin cambios en el juego).
