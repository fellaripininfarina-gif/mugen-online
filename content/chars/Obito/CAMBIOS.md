# Cambios

- Agregado al juego: sprites que ninguna animación usa fuera, PNG sin pérdida y sonidos a Ogg (`build/optimize_char.py`). Estados, comandos y animaciones sin cambios.
- Los archivos de la carpeta `=` del paquete original pasaron a la raíz y se ajustaron las rutas del `.def`; se quitaron archivos que el juego no usa (vnix_record.gob, .bat, .ps1, mugen.log).
- Serie: Naruto. Tier 1 asignado en `content/data/tiers.json`.
- Transformación (abajo + X, de fábrica): modo Sharingan. Registrada en `formas` con `numhelper(1850) > 0` (ayudante del modo, dura 2500 ticks); sube 1 tier.
- Daño base emparejado con la mayoría de su tier (`build/dano_tier.py`), solo hacia abajo, cuando se pasaba.
