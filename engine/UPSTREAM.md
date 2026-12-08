# Motor: Ikemen GO (copia incluida)

- Origen: https://github.com/ikemen-engine/Ikemen-GO
- Rama: `develop` (nightly)
- Commit: `21e236f` (2026-12-07) — "Merge pull request #4245 from beterhans/fix/oversized-model-texture"
- Licencia del código: MIT (ver `LICENCE.txt`).

El código del motor se copió dentro de este repositorio (en lugar de usar un submódulo)
porque el modo **2vs2 online con 4 PCs** requiere modificar `src/netplay.go` y
`src/rollback.go`, y un fork público de Ikemen GO no puede volverse privado.

## Reglas

- Toda modificación propia al motor se marca con un comentario `// MUGEN-ONLINE:`.
- Para actualizar el motor: copiar la nueva versión de upstream encima, revisar el diff
  de los archivos con marcas `MUGEN-ONLINE:` y registrar aquí el nuevo commit.
- Los cuatro jugadores de una partida online deben usar **exactamente el mismo build**
  (el netplay es determinista y verifica la configuración sincronizada).
