# Cambios

- Agregado al juego: sprites que ninguna animación usa fuera, PNG sin pérdida y sonidos a Ogg (`build/optimize_char.py`). Estados, comandos y animaciones sin cambios.
- Serie: Caballeros del Zodiaco. Tier 4 asignado en `content/data/tiers.json`.
- Sin transformaciones registradas: el "Super Saiyan" de IA.cns es un resto de la plantilla Dragon Ball EX (aura al cargar poder), no cambia el aspecto. `Misty.sff` pesa más de 100 MB (formato SFF v1, no se puede recomprimir): se guarda partido en `Misty.sff.part-00/01` con su `.sha256` y el build lo reensambla.
- Daño base emparejado con la mayoría de su tier (`build/dano_tier.py`), solo hacia abajo, cuando se pasaba.
