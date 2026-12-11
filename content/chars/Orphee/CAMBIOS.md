# Cambios

- Agregado al juego: sprites que ninguna animación usa fuera, PNG sin pérdida y sonidos a Ogg (`build/optimize_char.py`). Estados, comandos y animaciones sin cambios.
- Los archivos de la carpeta `=` del paquete original pasaron a la raíz y se ajustaron las rutas del `.def`; se quitaron archivos que el juego no usa (vnix_record.gob, .bat, .ps1, mugen.log).
- Serie: Caballeros del Zodiaco. Tier 2 asignado en `content/data/tiers.json`.
- Sin transformaciones registradas: el "Super Saiyan" que aparece en IA.cns es un resto de la plantilla Dragon Ball EX (aura al cargar poder), no cambia el aspecto del personaje. `Orphee.sff` pesa más de 100 MB (formato SFF v1, sin recompresión posible): se guarda partido en `Orphee.sff.part-00/01` con su `.sha256` y el build lo reensambla.
- Daño base emparejado con la mayoría de su tier (`build/dano_tier.py`), solo hacia abajo, cuando se pasaba.
