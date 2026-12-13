# Cambios

- Agregado al juego: sprites que ninguna animación usa fuera, PNG sin pérdida y sonidos a Ogg (`build/optimize_char.py`). Estados, comandos y animaciones sin cambios.
- Los archivos de la carpeta `=` del paquete original pasaron a la raíz y se ajustaron las rutas del `.def`; se quitaron archivos que el juego no usa.
- Serie: Hunter x Hunter. Tier 4 asignado en `content/data/tiers.json`.
- Sin transformaciones: `var(3) := 0` en main.cns (la plantilla Stardust no define comando de transformación). Además se bajó a mano un golpe fuerte.
- Daño base emparejado con la mayoría de su tier (`build/dano_tier.py`), solo hacia abajo, cuando se pasaba.
