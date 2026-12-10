# Cambios

- Sin cambios en estados ni sprites usados. Se quitaron archivos auxiliares del autor (.bat/.ps1) que no se usan en el juego.
- Sin transformaciones: no se agrega ninguna forma.
- Archivos comprimidos con `build/optimize_char.py` (sprites que ninguna animación usa fuera, PNG sin pérdida, sonidos a Ogg Vorbis).
- Daño emparejado con la mayoría de su tier (`build/dano_tier.py`): los `damage` de los HitDef se bajaron con un mapa monótono (factores en el cuantil 50 / 75 / 90: 0.67 / 0.53 / 0.6). Estados, comandos, animaciones y sprites sin cambios.
