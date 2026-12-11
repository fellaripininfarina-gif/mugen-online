# Cambios

- Agregado al juego: sprites que ninguna animación usa fuera, PNG sin pérdida y sonidos a Ogg (`build/optimize_char.py`). Estados, comandos y animaciones sin cambios.
- Los archivos de la carpeta `=` del paquete original pasaron a la raíz y se ajustaron las rutas del `.def`; se quitaron archivos que el juego no usa (vnix_record.gob, .bat, .ps1, mugen.log).
- Serie: Dragon Ball. Tier 4 asignado en `content/data/tiers.json`.
- Sin transformaciones (es la versión base). Misma serie que los otros Broly: se agrupa con ellos en `grupos` (la tarjeta "3 personajes"). Nombre en el selector: Base Broly (DBZ).
- Daño base emparejado con la mayoría de su tier (`build/dano_tier.py`), solo hacia abajo, cuando se pasaba.
