# Cambios

- Agregado al juego: sprites que ninguna animación usa fuera, PNG sin pérdida y sonidos a Ogg (`build/optimize_char.py`). Estados, comandos y animaciones sin cambios.
- Serie: Jujutsu Kaisen (otra versión de Gojo: mismo grupo "Gojo"). Tier S asignado en `content/data/tiers.json`.
- Sin transformaciones. Se usó el `cns.cns` de la carpeta "Hollow nuke dmg nerf" del paquete (Hollow nuke con daño bajado). Se quitó `Zz-MOVELIST-zZ.txt`. Se corrigió `ia.cns` → `IA.cns` en el `.def`. Además se bajó a mano el golpe más fuerte.
- Daño base emparejado con la mayoría de su tier (`build/dano_tier.py`), solo hacia abajo, cuando se pasaba.
