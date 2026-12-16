# Cambios

- Sin cambios en estados ni sprites usados. Se aplanó la carpeta `=` del autor y se quitaron archivos auxiliares que no se usan en el juego (incluida la versión Golden, que es otro personaje).
- Transformación registrada en `tiers.json` (`var(2) >= 1`, "Golden Freezer"): sube 1 tier (T3 → T2). Se activa con su comando de fábrica; no se agrega botón D. (Corregido: la primera versión la había dejado sin registrar.)
- Daño base de los golpes bajado para quedar parejo con su tier (`build/dano_tier.py --aplicar`).
- Archivos comprimidos con `build/optimize_char.py` (sprites que ninguna animación usa fuera, PNG sin pérdida, sonidos a Ogg Vorbis).
