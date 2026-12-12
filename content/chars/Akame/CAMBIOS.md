# Cambios

- Agregado al juego: sprites que ninguna animación usa fuera, PNG sin pérdida y sonidos a Ogg (`build/optimize_char.py`). Estados, comandos y animaciones sin cambios.
- Los archivos de la carpeta `=` del paquete original pasaron a la raíz y se ajustaron las rutas del `.def`; se quitaron archivos que el juego no usa (Thumbs.db, vnix_record.gob, etc.).
- Serie: Akame ga Kill (serie nueva). Tier 4 asignado en `content/data/tiers.json`.
- Transformación (abajo + X, de fábrica; estado 700, se revierte en el 701): registrada en `formas` de `tiers.json` como "Transformación de Akame" con `var(2) >= 1`; sube 1 tier. Universo nuevo en `web/story.json`. Daño: además se bajaron a mano los golpes con `random` y el golpe final con muerte instantánea (`ceil(enemynear, lifemax)*9999`), que `dano_tier.py` no alcanza.
- Daño base emparejado con la mayoría de su tier (`build/dano_tier.py`), solo hacia abajo, cuando se pasaba.
