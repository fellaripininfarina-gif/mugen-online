# Cambios

- Agregado al juego: sprites que ninguna animación usa fuera, PNG sin pérdida y sonidos a Ogg (`build/optimize_char.py`). Estados, comandos y animaciones sin cambios.
- Serie: Jujutsu Kaisen. Tier 2 asignado en `content/data/tiers.json`.
- Daño base emparejado con la mayoría de su tier (`build/dano_tier.py`), solo hacia abajo, cuando se pasaba.
- Transformación Awakening (`var(2) = 1`, estado 4545; agarra el cuchillo): sube 1 tier (pedido del usuario, corrige la nota anterior de que no tenía).
