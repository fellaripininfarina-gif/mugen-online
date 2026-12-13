# Cambios
- Agregado al juego: sprites que ninguna animación usa fuera, PNG sin pérdida y sonidos a Ogg (`build/optimize_char.py`). Estados, comandos y animaciones sin cambios.
- Serie: Bleach. Tier 2 asignado en `content/data/tiers.json`.
- Sin transformaciones: ya es la versión Bankai y el código no define una forma aparte.
- Daño base emparejado con la mayoría de su tier (`build/dano_tier.py`), solo hacia abajo, cuando se pasaba.
- Se agregó `common1.cns` (el mismo que traen otros personajes del juego) porque el `.def` lo pide y el paquete no lo traía.
