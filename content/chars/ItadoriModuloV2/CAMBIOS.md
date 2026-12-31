# Cambios

- Sin cambios en estados ni sprites usados. Se quitaron archivos auxiliares del autor que no se usan en el juego.
- Sin transformaciones: no se agrega ninguna forma ni botón D.
- Archivos comprimidos con `build/optimize_char.py` (sprites que ninguna animación usa fuera, PNG sin pérdida, sonidos a Ogg Vorbis).
- Daño base bajado al de su tier con `build/dano_tier.py --aplicar`.
- Trampas quitadas (31/12): se curaba, le sacaba vida y energía al rival sin tocarlo, se volvía invencible y pegaba mucho de más.
- Curaciones que quedaban (31/12): la IA lo curaba hasta 500 con menos de 700 de vida y los Black Flash devolvían vida.
