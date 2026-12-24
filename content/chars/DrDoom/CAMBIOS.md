# Cambios

- Agregado al juego: sprites que ninguna animación usa fuera, PNG sin pérdida y sonidos a Ogg (`build/optimize_char.py`). Estados, comandos y animaciones sin cambios.
- Los archivos de la carpeta `-` pasaron a la raíz y se ajustaron las rutas del `.def`.
- Los archivos de texto traían una línea basura repetida ~80.000 veces; se quitó (no cambia nada del personaje).
- Serie: Marvel. Tier S asignado en `content/data/tiers.json`.
- Transformación: no tiene.
- Daño base revisado con `build/dano_tier.py`.
