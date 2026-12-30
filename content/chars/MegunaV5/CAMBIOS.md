# Cambios

- Sin cambios en estados ni sprites usados. Se quitaron archivos auxiliares del autor que no se usan en el juego.
- No se agregan comandos ni botón D (formas, si tiene, en tiers.json).
- Archivos comprimidos con `build/optimize_char.py` (sprites que ninguna animación usa fuera, PNG sin pérdida, sonidos a Ogg Vorbis).
- Daño base bajado con `build/dano_tier.py --aplicar`.
- Curaciones exageradas bajadas o quitadas.
- IA: ya no usa la curación (estado 510).
- La esquiva con contraataque al cubrirse (helper 10120, Era Heian) pasa a salir 15 % de las veces.
