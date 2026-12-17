# Cambios

- Agregado al juego: sprites que ninguna animación usa fuera, PNG sin pérdida y sonidos a Ogg (`build/optimize_char.py`). Estados, comandos y animaciones sin cambios.
- Los archivos de la carpeta `=` del paquete original pasaron a la raíz y se ajustaron las rutas del `.def`; se quitaron archivos que el juego no usa.
- Serie: Sword Art Online. Tier 3 asignado en `content/data/tiers.json`.
- Transformación: no tiene (la plantilla no define ningún estado de transformación).
- Daño base emparejado con la mayoría de su tier (`build/dano_tier.py`), solo hacia abajo, cuando se pasaba.
- Quedan golpes por encima del resto del tier (fórmula propia del personaje).
