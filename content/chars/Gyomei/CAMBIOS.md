# Cambios

- Sin cambios en estados ni sprites usados. Se quitaron archivos auxiliares del autor que no se usan en el juego.
- No se agregan comandos ni botón D (formas, si tiene, en tiers.json).
- Archivos comprimidos con `build/optimize_char.py` (sprites que ninguna animación usa fuera, PNG sin pérdida, sonidos a Ogg Vorbis).
- Daño base bajado con `build/dano_tier.py --aplicar`.
- Sonido 0,179 con la cabecera rota: reparado.
- 28/12/2026: el archivo de color (.act) venía dañado y se veía en negro; se rehízo con la paleta propia del sprite.
