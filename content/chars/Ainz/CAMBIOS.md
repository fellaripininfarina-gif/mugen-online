# Cambios

- Agregado al juego: sprites que ninguna animación usa fuera, PNG sin pérdida y sonidos a Ogg (`build/optimize_char.py`). Estados, comandos y animaciones sin cambios.
- Los archivos de la carpeta `=` del paquete original pasaron a la raíz y se ajustaron las rutas del `.def`; se quitaron archivos que el juego no usa (vnix_record.gob, .bat, .ps1, mugen.log).
- Serie: Overlord. Tier S asignado en `content/data/tiers.json`.
- Sin transformaciones: `var(3) := 0` en main.cns. Serie nueva (Overlord) en `series` de `tiers.json` y universo nuevo en `web/story.json`. Daño: se bajaron a mano los golpes con `random` y el supergolpe con 10 % de muerte instantánea (34615), que `dano_tier.py` no alcanza.
- Daño base emparejado con la mayoría de su tier (`build/dano_tier.py`), solo hacia abajo, cuando se pasaba.
