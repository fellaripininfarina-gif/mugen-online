# Cambios

- Agregado al juego: sprites que ninguna animación usa fuera, PNG sin pérdida y sonidos a Ogg (`build/optimize_char.py`). Estados, comandos y animaciones sin cambios.
- Los archivos de la carpeta `=` del paquete original pasaron a la raíz y se ajustaron las rutas del `.def`; se quitaron archivos que el juego no usa.
- Serie: Bleach. Tier 2 asignado en `content/data/tiers.json`.
- Sin transformaciones registradas: el código trae la "Resurrección Segunda Etapa" (estado 1900) pero la plantilla tiene desactivado su comando (`var(3) := 0 || 1;1900`) y nada entra a ese estado, así que en pelea no se puede activar.
- Daño base emparejado con la mayoría de su tier (`build/dano_tier.py`), solo hacia abajo, cuando se pasaba.
