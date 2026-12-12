# Cambios

- Agregado al juego: sprites que ninguna animación usa fuera, PNG sin pérdida y sonidos a Ogg (`build/optimize_char.py`). Estados, comandos y animaciones sin cambios.
- Serie: Bleach (otra versión de Kenpachi: mismo grupo "Kenpachi"). Tier S asignado en `content/data/tiers.json`.
- Sin transformaciones: ya es la versión Bankai y el código no define una forma aparte.
- Se quitaron `Mahoraga.*` (air, cmd, cns, snd), que el `.def` no usa.
- Daño base emparejado con la mayoría de su tier (`build/dano_tier.py`), solo hacia abajo, cuando se pasaba.
