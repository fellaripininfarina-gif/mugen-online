# Cambios

- Pure Vessel (Hollow Knight), tier 3. Sin transformaciones. Se quitó el archivo de sprites no usado. Daño base bajado al promedio.

- Arreglo: el aturdimiento (estado 4997) solo terminaba con `pos Y = 0 && time = 160` exactos y la pelea quedaba trabada (además queda invulnerable). Ahora se apoya en el piso y sale a los 160 (seguro a los 300).
