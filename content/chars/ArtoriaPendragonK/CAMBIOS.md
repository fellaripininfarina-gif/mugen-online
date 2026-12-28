# Cambios

- Sin cambios en estados ni sprites usados. Se quitaron archivos auxiliares del autor que no se usan en el juego.
- Forma Saber Alter (var(23)) registrada en tiers.json: sube un tier. No se agregan comandos.
- Archivos comprimidos con `build/optimize_char.py` (sprites que ninguna animación usa fuera, PNG sin pérdida, sonidos a Ogg Vorbis).
- Daño base bajado con `build/dano_tier.py --aplicar` (pegaba bastante más que la mayoría).
- Curaciones emparejadas: Saber Alter ya no suma su +28 % propio (queda el 15 % de transformación de todos), sin regeneración pasiva y Avalon recupera unos 100 puntos en vez de 250.
