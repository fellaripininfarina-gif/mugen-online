# Cambios

- Sin cambios en estados ni sprites usados. Se renombró el .def a Milo.def.
- Sin transformaciones (el "Gold Cosmo" es solo un efecto visual): no se agrega ninguna forma ni botón D.
- Archivos comprimidos con `build/optimize_char.py` (sprites que ninguna animación usa fuera, PNG sin pérdida, sonidos a Ogg Vorbis). El sprite (108 MB) se parte en `Milo.sff.part-00/01` + `Milo.sff.sha256` por el límite de 100 MB de GitHub; la publicación lo rearma y verifica.
- Daño emparejado con la mayoría de su tier (`build/dano_tier.py`): los `damage` de los HitDef se bajaron con un mapa monótono (factores 0.41 / 0.52 / 0.71). Estados, comandos, animaciones y sprites sin cambios.
