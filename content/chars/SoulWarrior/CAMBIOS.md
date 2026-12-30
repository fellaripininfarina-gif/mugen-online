# Cambios

- Agregado al juego: sprites sin uso fuera, PNG sin pérdida y sonidos a Ogg (`build/optimize_char.py`). Se quitaron archivos que el juego no usa (imágenes, notas).
- Serie: Hollow Knight. Tier 5 asignado en `content/data/tiers.json`.
- Transformación: no tiene.
- Daño base revisado con `build/dano_tier.py`.

- Arreglo: el aturdimiento (estado 4997) podía no terminar nunca y la pelea quedaba trabada. Ahora se apoya en el piso y sale a los 160 (seguro a los 300).
- Zona de golpe del orbe de alma (animación 2150) agrandada para que coincida con el tamaño que se ve.

- Arreglo: aparecía un recuadro grande que lo seguía y las patas y líneas salían transparentes. El fondo de sus sprites pasó al índice 0 (transparente) y el negro al 254.
