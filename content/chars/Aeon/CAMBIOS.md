# Cambios

- Agregado al juego: sprites que ninguna animación usa fuera, PNG sin pérdida y sonidos a Ogg (`build/optimize_char.py`). Estados, comandos y animaciones sin cambios.
- Los archivos de la carpeta `=` del paquete original pasaron a la raíz y se ajustaron las rutas del `.def`; se quitaron archivos que el juego no usa.
- Sin serie (personaje sin universo conocido). Tier 1 asignado en `content/data/tiers.json`.
- Transformación: no tiene.
- Daño base revisado con `build/dano_tier.py`.
