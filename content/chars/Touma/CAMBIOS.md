# Cambios

- Sin cambios en estados ni sprites usados. Se aplanó la carpeta del autor y se quitaron archivos auxiliares que no se usan en el juego.
- Transformación registrada en `tiers.json` (`var(2) >= 1`, "Transformación"): sube 1 tier (T2 → T1). Se activa con su comando de fábrica; no se agrega botón D. (Corregido: la primera versión la había dejado sin registrar.)
- Daño base de los golpes bajado para quedar parejo con su tier (`build/dano_tier.py --aplicar`).
- Retrato propio (`retrato.png`) sin el cartel ACADEMY.
- Archivos comprimidos con `build/optimize_char.py` (sprites que ninguna animación usa fuera, PNG sin pérdida, sonidos a Ogg Vorbis).
