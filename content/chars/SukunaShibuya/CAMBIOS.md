# Cambios

- Sin cambios en estados ni sprites usados. Se quitaron archivos auxiliares del autor que no se usan en el juego.
- Sin transformaciones: no se agrega ninguna forma ni botón D.
- Archivos comprimidos con `build/optimize_char.py` (sprites que ninguna animación usa fuera, PNG sin pérdida, sonidos a Ogg Vorbis).
- Además, los sprites grandes (cinemáticas y efectos) se guardan con la mitad de detalle y menos colores para bajar de 100 MB.
- Daño base bajado al de su tier con `build/dano_tier.py --aplicar`.
