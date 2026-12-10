# Cambios

- Agregado al juego: sprites que ninguna animación usa fuera, PNG sin pérdida y sonidos a Ogg (`build/optimize_char.py`). Estados, comandos y animaciones sin cambios.
- Tier asignado en `content/data/tiers.json`. Sin transformaciones registradas: no tiene una variable que marque una forma permanente.
- Daño emparejado con la mayoría de su tier (`build/dano_tier.py --aplicar`) cuando se pasaba (solo baja).
