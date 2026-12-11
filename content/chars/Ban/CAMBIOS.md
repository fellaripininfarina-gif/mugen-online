# Cambios

- Agregado al juego: sprites que ninguna animación usa fuera, PNG sin pérdida y sonidos a Ogg (`build/optimize_char.py`). Estados, comandos y animaciones sin cambios.
- Los archivos de la carpeta `=` del paquete original pasaron a la raíz y se ajustaron las rutas del `.def`; se quitaron archivos que el juego no usa (vnix_record.gob, .bat, .ps1, mugen.log).
- Serie: The Seven Deadly Sins. Tier 3 asignado en `content/data/tiers.json`.
- Transformación (abajo + X, de fábrica; el despertar con X también la activa): registrada en `formas` como "Despertar de Ban" con `var(2) >= 1`; sube 1 tier.
- Daño base emparejado con la mayoría de su tier (`build/dano_tier.py`), solo hacia abajo, cuando se pasaba.
