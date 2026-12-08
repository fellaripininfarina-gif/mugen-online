# Análisis técnico — MUGEN online en el navegador

Fecha: 8 dic 2026

## Requisito

El juego se juega entrando a un link, sin instalar nada (Chrome, Firefox, Edge), con
personajes MUGEN originales y online 1vs1 y 2vs2 (4 navegadores).

## Alternativas evaluadas

### A — Ikemen GO compilado a WebAssembly ✅ elegida

- Existe un port funcional: **fiiight** (github.com/mathmati/fiiight, MIT). Compila el
  motor real de Ikemen GO a WebAssembly, dibuja con WebGL2 y suena con WebAudio. Corre
  100 % en el navegador y se aloja en cualquier hosting estático.
- Los mantenedores de Ikemen GO están de acuerdo con incorporarlo oficialmente después de
  la versión 1.0.
- **Ejecuta los archivos MUGEN reales**: `.def .sff .air .cns .st .cmd .snd .act`. No hay
  que reinterpretar estados ni comandos: combos, especiales, supers, proyectiles,
  transformaciones y helpers funcionan como en Ikemen GO de escritorio.
- Falta: **netplay en el navegador** (ver `ARQUITECTURA-ONLINE-WEB.md`).

### B — Motor propio con Phaser + TypeScript + Colyseus ❌ descartada

- Habría que escribir desde cero un intérprete del lenguaje de estados MUGEN (cientos de
  controladores y triggers del `.cns/.st`, expresiones, helpers, explods, proyectiles,
  sistema de comandos del `.cmd`, decodificador SFF v1/v2, paletas). Es lo que Ikemen GO
  tardó años en lograr.
- Los personajes MUGEN complejos (anime, transformaciones) usan justamente las partes más
  difíciles de ese lenguaje: el resultado sería técnicas recortadas o genéricas, lo que el
  proyecto quiere evitar.
- Colyseus (servidor autoritativo) no encaja bien con juegos de pelea: el estándar es
  intercambiar inputs con rollback, no estado desde un servidor.

## Qué funciona directamente

| Requisito | Estado |
|---|---|
| Pelea lateral, movimiento, saltos, agacharse, bloqueos, combos | ✅ Motor |
| Proyectiles, especiales, supers, transformaciones | ✅ Vienen del paquete MUGEN |
| Vida, energía, tiempo, rondas, victoria/derrota | ✅ `fight.def` |
| Selector estilo MUGEN, agregar personajes sin tocar la interfaz | ✅ `select.def` |
| Escenarios MUGEN con capas, animaciones, música (mp3/ogg) | ✅ |
| 1vs1 y 2vs2 en el mismo navegador (teclado/gamepads) | ✅ |
| Teclado, gamepad y controles táctiles en celular | ✅ |
| Carga progresiva del contenido (cada personaje se baja al usarlo) | ✅ con hosting que soporte HTTP Range |

## Qué requiere desarrollo

1. **Online 1vs1 y 2vs2 en navegador** — WebRTC + servidor de salas. Es el trabajo
   principal del proyecto.
2. **Menú propio** (JUGAR / PERSONAJES / OPCIONES / SALIR) y estética basada en tu
   `data.zip`.
3. **Hosting público**: GitHub Pages en repo privado requiere plan pago; alternativas
   gratuitas: Firebase Hosting, Cloudflare Pages, Netlify.

## Limitaciones del port

- Música en formatos módulo (`.xm .mod .it .s3m`) no suena; mp3/ogg sí.
- Sin sombras en escenarios 3D (los escenarios MUGEN 2D no se ven afectados).
- El rendimiento depende de la GPU del jugador; hardware real apunta a 60 fps.
- Basado en Ikemen GO de julio 2026: arreglos posteriores del motor no están incluidos.

## Derechos

En un juego web los archivos de los personajes se descargan en el navegador de quien
juega: publicar el sitio equivale a distribuirlos. Cada personaje se publica solo con tu
decisión explícita y con los créditos del autor.
