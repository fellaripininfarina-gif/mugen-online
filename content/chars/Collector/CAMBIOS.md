# Cambios

- Agregado al juego: sprites sin uso fuera, PNG sin pérdida y sonidos a Ogg (`build/optimize_char.py`). Se quitaron archivos que el juego no usa (imágenes, notas).
- Serie: Hollow Knight. Tier 4 asignado en `content/data/tiers.json`.
- Transformación: no tiene.
- Daño base revisado con `build/dano_tier.py`.

- Arreglo: el aturdimiento (estado 4997) podía no terminar nunca y la pelea quedaba trabada. Ahora se apoya en el piso y sale a los 160 (seguro a los 300).
