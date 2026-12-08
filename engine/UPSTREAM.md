Vendored from https://github.com/ikemen-engine/Ikemen-GO
commit 05b7d98af690c73c7bffe5cb4f4eeb6933fa2703 (develop, 2026-07-08)

# MUGEN Online

- Este motor viene del port web **fiiight** de mathmati — https://github.com/mathmati/fiiight
  (commit `9e4b23c`, 2026-07-15, MIT, ver `LICENSE-fiiight.txt` en la raíz).
- Backend de navegador: `src/*_js.go` y `src/*webgl2*.go` (WebGL2, WebAudio,
  teclado/gamepad, sistema de archivos virtual).
- Toda modificación propia se marca con `// MUGEN-ONLINE:`.
- El online por navegador (WebRTC) es desarrollo propio: el port base no tiene netplay
  en el navegador.
- Cuando Ikemen GO publique su versión web oficial, evaluamos migrar llevando nuestros
  cambios marcados.
