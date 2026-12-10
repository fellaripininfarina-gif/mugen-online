# Salas, lobby y amigos

Estado: **etapa 1, implementada**. Lobby, salas, amigos e invitaciones sincronizados con
Firebase. El combate online entre navegadores es la **etapa 2** (ver
`ARQUITECTURA-ONLINE-WEB.md`) y la interfaz lo muestra como "en desarrollo".

## 1. Análisis del motor (Ikemen GO en navegador)

| Pregunta | Respuesta |
|---|---|
| Cómo se inicia una partida | `web/main.js` instancia `ikemen.wasm` con `go.argv`. Sin argumentos abre el menú del motor. Con `-p1 <pj> -p2 <pj> [-p3 -p4] [-tmode1 simul -tmode2 simul] [-s <escenario>] [-rounds N]` arranca directo una pelea (`external/script/main.lua`, flags de línea de comandos). |
| Cómo se asignan los controles | `Keys_P1..P4` y `Joystick_P1..P4` de `config.ini`; `-pN.input M` cambia qué control maneja al personaje N. Backend del navegador: `src/input_js.go` (teclado + Gamepad API). |
| Cómo se cargan personajes | `data/select.def` (`[Characters]`) → carpeta `chars/<pj>/<pj>.def`. El contenido vive en `content.zip`, montado en un sistema de archivos virtual (`fs-shim.js`) y descargado a pedido. |
| Cómo se sincronizan los jugadores | Netplay por intercambio de inputs (delay por TCP en `src/netplay.go` y rollback GGPO por UDP en `src/rollback.go`). |
| Netplay en el navegador | **No funciona**: el código compila para wasm, pero `net.Dial`/`net.Listen` y los sockets UDP no existen en un navegador. Hace falta un transporte WebRTC. |
| Jugadores remotos admitidos | **2** (un canal local y uno remoto en ambos modos). |
| Equipos | Simul: P1/P3 lado izquierdo, P2/P4 lado derecho. En local, 4 personas con 4 controles funciona. |
| Cómo termina un combate | El bucle Lua de `start.lua` corre las rondas y devuelve el ganador al terminar el match; en modo línea de comandos el motor sale o vuelve al menú. |

**Conclusión**: el lobby puede preparar 1vs1 y 2vs2 completos, pero el motor web todavía no
recibe controles remotos. Por eso, al iniciar, la sala pasa por selección de personajes
sincronizada y queda en "combate online en desarrollo". El 2vs2 online requiere además
llevar el netplay de 2 a 4 jugadores.

## 2. Servicios de Firebase

- **Authentication**: invitado (anónimo) automático + vincular con Google para conservar la
  cuenta entre dispositivos. El identificador real es el `uid`; el nombre visible no es
  único.
- **Realtime Database**: presencia con `onDisconnect`, cambios en tiempo real y
  reglas de seguridad que validan cada acción del lado del servidor.
- Firestore no se usa. Cloud Functions no se usa (requiere plan pago): toda la validación
  está en `database.rules.json`.

## 3. Modelo de datos

```
users/{uid}            name, avatar, friendCode, createdAt
friendCodes/{CODE}     uid                         (único, solo se crea)
presence/{uid}         online, lastSeen, room
friendRequests/{to}/{from}   name, friendCode, at
friends/{uid}/{friendUid}    true
invites/{to}/{roomId}        fromName, code, at
codes/{MGN-1234}       room, at                    (único, válido mientras exista la sala)
rooms/{roomId}
  host, code, mode (1v1|2v2), status (lobby|select|fighting|results), version
  slots/{0..3}         uid      0-1 equipo azul, 2-3 equipo rojo; 1v1 usa 0 y 2
  players/{uid}        name, avatar, slot, ready, online, lastSeen, version
  match                id, stage, picks/{uid}, result, endedBy
```

## 4. Reglas que valida el servidor

- Solo el anfitrión cambia modo, escenario, mueve jugadores e inicia.
- Un puesto solo se ocupa si está vacío (escritura atómica): dos jugadores nunca comparten
  puesto. Máximo 4 jugadores (no hay espectadores).
- En 1vs1 solo existen los puestos 0 y 2; no se puede pasar a 1vs1 con más de 2 jugadores.
- Cambiar de modo exige que todos queden "no listos".
- Iniciar exige: anfitrión, cantidad exacta de jugadores, todos listos, conectados y con
  la misma versión del juego que la sala.
- Con la partida iniciada, la configuración queda bloqueada.
- Si el anfitrión se desconecta por más de 15 s, otro jugador puede tomar el rol.
- Un jugador desconectado por más de 60 s puede ser quitado de la sala.
- Invitaciones solo entre amigos; amistad solo aceptando una solicitud existente.

## 5. Pruebas

- `tests/rules/`: reglas contra el emulador de Firebase (casos permitidos y prohibidos).
- `tests/e2e/`: 4 navegadores independientes (contextos de Chromium separados, cada uno
  con su propia cuenta) contra el sitio publicado y la base real.
- Pendiente de prueba manual: navegadores en computadoras y redes distintas.

## Estado verificado (2026-12-08)

- Reglas: 14 pruebas en el emulador de Firebase, en verde en cada push; publicadas automáticamente.
- E2E en CI contra https://mugen-online.web.app con 5 sesiones independientes (3 Chromium, 2 Firefox), 3 corridas seguidas en verde:
  código inválido/inexistente, crear sala 2vs2, 4 jugadores unidos por código con puestos únicos,
  5º rechazado por sala llena, cambio de modo validado, listos sincronizados, inicio sólo con todos listos,
  selección de personaje sincronizada, rechazo de unirse a sala en partida, vuelta al lobby conservando la sala,
  solicitud de amistad + aceptación, invitación, desconexión del anfitrión → traspaso automático,
  remoción del inactivo a los 60 s, salida de todos.
- **Combate online 1vs1 (actualizado):** el netcode original de Ikemen (por retardo, con ajuste
  automático del retardo) corre sobre un RTCDataChannel confiable (engine/src/netplay_js.go,
  web/lobby/netplay.js). Señalización por rooms/{id}/rtc. E2E en CI: dos Chromium independientes
  conectan, sincronizan la misma semilla y juegan con teclas; las pantallas difieren < 4 %.
  Pendiente: prueba entre dos redes reales, servidor TURN para NAT estrictos, rollback (GGPO) y 2vs2.

## Torneo con amigos

Datos en `torneos/<id>` y `tcodigos/<TRN-XXXX>` (reglas en `firebase/gen_rules.py`, función `torneos_rules`).

- Entran 2 a 4 jugadores (invitación desde AMIGOS o código/link `?sala=TRN-XXXX`). Cada uno elige su personaje; el anfitrión elige cuadro de 4 u 8 y lo inicia. La computadora completa los lugares.
- El anfitrión es el único que escribe `cuadro` (JSON armado por `web/lobby/torneo_multi.js`). Cada jugador informa solo el resultado de sus combates en `res/<ronda>_<m>`; el anfitrión los aplica y avanza la ronda. Si el anfitrión se desconecta 15 s, otro toma el rol.
- Humano contra computadora: se pelea en el navegador de cada uno (como el torneo individual). Humano contra humano: el de menor lugar en el cuadro crea una sala 1vs1 normal y deja el código en `duelo/<clave>`; el otro se une solo y `tnDuelAuto` (lobby.js) marca listo, elige el personaje del torneo e inicia; el mapa se vota y sortea como siempre.
- Al terminar el motor la página se recarga: `tnRetomar` lee el resultado guardado en `localStorage` (`mugen.tn.fight`) y lo informa.
- El anfitrión tiene "Herramientas" para dar por ganador a alguien si un jugador se desconectó.
