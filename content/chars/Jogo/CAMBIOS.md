# Cambios

- Agregado al juego: sprites que ninguna animación usa fuera, PNG sin pérdida y sonidos a Ogg (`build/optimize_char.py`). Estados, comandos y animaciones sin cambios.
- Los archivos de la carpeta `=` del paquete original pasaron a la raíz y se ajustaron las rutas del `.def`; se quitaron archivos que el juego no usa (vnix_record.gob, .bat, .ps1, mugen.log).
- Serie: Jujutsu Kaisen. Tier 3 asignado en `content/data/tiers.json`.
- Transformación (abajo + X, de fábrica): Domain Expansion. Se registra en `formas` de `tiers.json` con `numhelper(2005) > 0` (el ayudante de la expansión, que es lo que marca el estado en su código); sube 1 tier.
- Daño base emparejado con la mayoría de su tier (`build/dano_tier.py`), solo hacia abajo, cuando se pasaba.
