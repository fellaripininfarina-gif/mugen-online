# Cambios

- Agregado al juego: sprites que ninguna animación usa fuera, PNG sin pérdida y sonidos a Ogg (`build/optimize_char.py`). Estados, comandos y animaciones sin cambios.
- Los archivos de la carpeta `=` del paquete original pasaron a la raíz y se ajustaron las rutas del `.def`; se quitaron archivos que el juego no usa.
- Serie: One Piece. Tier 1 asignado en `content/data/tiers.json`.
- Es otra versión de un personaje ya instalado: comparte grupo en `grupos` (el selector las junta en una tarjeta) y su nombre en pantalla lleva "(V2)".
- Transformación: no tiene (la plantilla no define ningún estado de transformación).
- Daño base emparejado con la mayoría de su tier (`build/dano_tier.py`), solo hacia abajo, cuando se pasaba.
- Queda un golpe fuerte (fórmula propia) por encima del resto del tier.
