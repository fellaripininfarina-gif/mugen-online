# Cambios

- Agregado al juego: sprites que ninguna animación usa fuera, PNG sin pérdida y sonidos a Ogg (`build/optimize_char.py`). Estados, comandos y animaciones sin cambios.
- Los archivos de la carpeta `=` del paquete original pasaron a la raíz y se ajustaron las rutas del `.def`; se quitaron archivos que el juego no usa.
- Serie: Black Clover (otra versión de Asta: mismo grupo "Asta"). Tier 3 asignado en `content/data/tiers.json`.
- Transformación (abajo + X, de fábrica; estado 700): registrada en `formas` de `tiers.json` como "Transformación de Asta" con `var(2) >= 1`; sube 1 tier. El nombre que se ve en el selector es "Asta" (queda agrupado con el otro Asta).
- Daño base emparejado con la mayoría de su tier (`build/dano_tier.py`), solo hacia abajo, cuando se pasaba.
