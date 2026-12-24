# Shonen Rivals

**Jugar: https://mugen-online.web.app**

Simulador de torneos de peleas MUGEN que corre **en el navegador**, sin instalar nada: se sortean 16
personajes (4 grupos de 4, cuartos, semifinales y final), pelean solos y suman a un **ranking global**.
(El online 1vs1/2vs2 y el resto de los modos se retiraron; la documentación online queda como historial.)

Motor: [Ikemen GO](https://github.com/ikemen-engine/Ikemen-GO) compilado a WebAssembly,
a partir del port web [fiiight](https://github.com/mathmati/fiiight) (ambos MIT).

> Proyecto nuevo. El juego anterior (Shonen Battle, estilo Poke2D Arena) queda intacto
> en su propio repositorio como respaldo.

## Estructura

```
engine/   Motor Ikemen GO + backend de navegador (ver engine/UPSTREAM.md)
web/      Página del juego (HTML/JS que carga el .wasm)
content/  Contenido del juego: chars/, stages/, data/ (menús, select.def), sound/
build/    wasm.sh: compila el motor y empaqueta web/content.zip
docs/     Análisis técnico, arquitectura online y guías
port/     Notas técnicas del port web original
```

## Compilar y publicar

Cada push a `main` compila el motor a WebAssembly en GitHub Actions, arma el sitio y lo
publica en **Firebase Hosting** (ver `firebase.json`). El sitio también queda como artifact descargable.

Local: `bash build/wasm.sh` y luego `node web/dev-server.mjs 8080`.

## Estado

| Etapa | Estado |
|---|---|
| Motor en navegador, menú y pelea local | ✅ Verificado en Chrome (build 203a5bb) |
| Hosting con link público | ✅ https://mugen-online.web.app (Firebase Hosting) |
| Menú, perfil, salas con código (MGN-XXXX), lobby 1vs1/2vs2, listos, anfitrión, amigos e invitaciones | 🧪 Implementado; reglas probadas en emulador; E2E con 4 navegadores en CI (docs/LOBBY-Y-SALAS.md) |
| Rondas sin límite de tiempo (sin reloj ni time-over, regla común local y online) | 🧪 Forzado en el motor; verificado en la prueba online de CI |
| Pantalla sin franjas negras: área de pelea 16:9 igual para todos, márgenes rellenos con la escena difuminada, pantalla completa | 🧪 Verificado en CI (cambio a 16:10 en plena pelea) |
| Tiers S–5 (vida/ataque/defensa desde `content/data/tiers.json`, ficha en el selector, verificación online) | 🧪 Ver docs/TIERS.md; tiers de personajes pendientes de asignar |
| Primer personaje MUGEN | ⏳ Esperando paquete |
| Combate online 1vs1 (WebRTC, netcode por retardo del motor) | 🧪 Funciona en prueba automática con 2 navegadores independientes; falta prueba real entre dos redes distintas; rollback pendiente (docs/ARQUITECTURA-ONLINE-WEB.md) |
| Online 2vs2 con 4 navegadores | ⏳ Diseñado |
| Menú propio y estética de `data.zip` | ⏳ |

Personajes incluidos ahora: solo **Kung Fu Man** y el muñeco de **Training**, que son
contenido de prueba del motor.

## Derechos

Los personajes y escenarios de terceros se publican solo con decisión explícita y con
los créditos de sus autores.
