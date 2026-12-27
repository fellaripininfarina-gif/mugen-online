# Cambios

- Sin cambios en estados ni sprites usados. Se quitaron archivos auxiliares del autor que no se usan en el juego.
- Transformaciones registradas: Libra (var(56) >= 10000) y Armadura Divina (var(56) >= 20000). No se cambian comandos.
- Archivos comprimidos con `build/optimize_char.py` (sprites que ninguna animación usa fuera, PNG sin pérdida, sonidos a Ogg Vorbis).
- Daño base bajado al de su tier con `build/dano_tier.py --aplicar`.
