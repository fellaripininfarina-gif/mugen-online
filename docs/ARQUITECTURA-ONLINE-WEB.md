# Arquitectura del online en navegador

Estado: **diseño, sin implementar**. Nada de esto se da por funcionando hasta probarlo con
navegadores reales en computadoras y redes distintas.

## Por qué no alcanza con el netplay de Ikemen GO

El netplay del motor usa sockets TCP (modo con delay) y UDP (rollback con GGPO). Un
navegador no puede abrir sockets: solo puede usar HTTP, WebSocket y **WebRTC**. Además,
tanto el modo TCP como el rollback están fijados a **2 jugadores**.

## Piezas

```
 Navegador J1 ─┐                         ┌─ Navegador J3
 Navegador J2 ─┼── WebRTC DataChannels ──┼─ Navegador J4
               │   (inputs por frame)    │
               └──── Servidor de salas ──┘
                     (solo para conectarse: código de invitación,
                      intercambio de ofertas WebRTC, selección)
```

1. **Servidor de salas (señalización)**: crea la sala, genera el código de invitación,
   reparte los asientos (J1–J4 y equipos), intercambia las ofertas WebRTC y sincroniza la
   selección de personajes y escenario. No simula la pelea. Opción preferida: Firebase
   (ya lo usaste en otros proyectos, tiene plan gratuito); alternativa: Cloudflare
   Workers.
2. **Conexión directa entre navegadores (WebRTC DataChannel)** configurada en modo no
   ordenado y sin reintentos (equivalente a UDP), que es lo que necesita el rollback.
3. **STUN** para atravesar routers y **TURN** como respaldo para redes estrictas (sin TURN
   algunas conexiones nunca se establecen).

## Netcode: rollback

- Cada navegador ejecuta la misma simulación del motor (el mismo archivo `.wasm`; en
  WebAssembly las operaciones de punto flotante dan el mismo resultado en todos los
  navegadores, así que la pelea es determinista).
- Solo se envían los **inputs** de cada frame. El daño, estados, proyectiles,
  transformaciones y resultados salen iguales en todos porque todos simulan lo mismo.
- **Rollback (GGPO, ya incluido en Ikemen GO)**: si el input remoto no llegó, se predice
  (se repite el último), se sigue jugando y, cuando llega el real, se vuelve atrás y se
  re-simulan los frames afectados. Con 1–3 frames de delay fijo se reducen los saltos
  visibles.
- Control de desincronización: cada N frames se compara un checksum del estado; si
  difiere, se informa y se corta la partida en lugar de seguir con resultados distintos.

### Cambios al motor

- Abstraer el transporte de la librería `ikemen-engine/ggpo` (hoy abre un socket UDP
  propio) para que pueda enviar y recibir por un DataChannel expuesto desde JavaScript.
- `rollback.go`: quitar el límite fijo de 2 jugadores y mapear los inputs remotos a los
  slots de Simul (P1/P3 equipo izquierdo, P2/P4 equipo derecho).
- Modo de juego nuevo para online que arranque directamente desde la sala con los
  personajes ya elegidos.

## 1vs1

Dos navegadores, un DataChannel directo, rollback de 2 jugadores. Es la primera meta.

## 2vs2 (4 navegadores)

- Topología en **malla**: cada navegador se conecta con los otros 3 (6 conexiones), que
  es como GGPO maneja más de 2 jugadores y evita depender de un "host".
- Rollback con 4 inputs por frame. Riesgos: el jugador con peor conexión afecta a todos y
  re-simular 4 personajes cuesta más CPU. Se miden ambos en pruebas reales.
- Plan B si la malla falla en algunas redes: un navegador hace de relé (estrella) o se
  pasa por TURN.

## Desconexiones

- Etapa 1: si un jugador se desconecta, la pelea termina para todos con un mensaje.
- Reconexión a mitad de pelea: no prevista en la primera versión.

## Plan de pruebas

1. Pruebas automáticas de determinismo (modo SyncTest de GGPO) y 4 pestañas en una PC.
2. **Pruebas reales**: 2 navegadores en redes distintas (1vs1) y luego 4 navegadores
   (2vs2), con Chrome, Firefox y Edge mezclados.
3. Registrar ping, frames de rollback, desincronizaciones y fps con 4 personajes.
