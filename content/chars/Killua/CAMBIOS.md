# Cambios

- Agregado al juego: sprites que ninguna animación usa fuera, PNG sin pérdida y sonidos a Ogg (`build/optimize_char.py`). Estados, comandos y animaciones sin cambios.
- Tier asignado en `content/data/tiers.json` (provisorio hasta que se defina). Sin transformaciones registradas.
- Daño emparejado con la mayoría de su tier (`build/dano_tier.py --aplicar`) cuando se pasaba (solo baja).
- Transformación registrada en `formas` de `tiers.json` (abajo + X; `var(2) >= 1`): sube 1 tier.
