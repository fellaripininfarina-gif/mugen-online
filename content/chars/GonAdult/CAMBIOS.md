# Cambios

- Sin cambios en estados ni sprites usados. Se quitaron archivos auxiliares que no se usan en el juego.
- Sin transformaciones: no se agrega ninguna forma ni botón D.
- Daño base bajado para quedar parejo con su tier (`build/dano_tier.py --aplicar`). Queda algún golpe fuerte con fórmula propia que el script no puede bajar.
- Retrato propio (`retrato.png`) sin el cartel ACADEMY.
- Archivos comprimidos con `build/optimize_char.py` (sprites que ninguna animación usa fuera, PNG sin pérdida, sonidos a Ogg Vorbis).
