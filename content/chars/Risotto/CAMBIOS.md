# Cambios

- Agregado al juego: sprites que ninguna animación usa fuera, PNG sin pérdida y sonidos a Ogg (`build/optimize_char.py`). Estados, comandos y animaciones sin cambios.
- Serie: JoJo's Bizarre Adventure. Tier 4 asignado en `content/data/tiers.json`.
- Sin transformaciones. El paquete original usa `risotto.cmd` en minúscula y el `.def` pide `Risotto.cmd`: se renombró para que cargue en el servidor (distingue mayúsculas). Se quitó `Command.cmd` y la carpeta `新建文件夹` (texioa1.cns), que nada usa.
- Daño base emparejado con la mayoría de su tier (`build/dano_tier.py`), solo hacia abajo, cuando se pasaba.
