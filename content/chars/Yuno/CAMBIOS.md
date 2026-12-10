# Cambios

- Agregado al juego: sprites que ninguna animación usa fuera, PNG sin pérdida y sonidos a Ogg (`build/optimize_char.py`). Estados, comandos y animaciones sin cambios.
- Tier asignado en `content/data/tiers.json`. Transformación registrada en `formas` de `tiers.json` (se activa con abajo + X; la forma se marca con `var(2) >= 1`): cada forma sube 1 tier.
- Daño emparejado con la mayoría de su tier (`build/dano_tier.py --aplicar`) cuando se pasaba (solo baja).
