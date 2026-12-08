# Análisis de compatibilidad — Ikemen GO

Fecha: 8 dic 2026 · Versión analizada: `develop` commit `21e236f` (2026-12-07)

## Decisión: usar Ikemen GO, no un motor propio

Ikemen GO es un motor de peleas de código abierto (MIT), escrito en Go, que ejecuta
recursos de M.U.G.E.N y apunta a compatibilidad con MUGEN 1.1 Beta. Corre en Windows,
Linux y macOS. Ya resuelve todo el combate MUGEN clásico y el netplay 1vs1, así que
escribir un motor nuevo no tiene justificación: solo hace falta **extender** su netplay
para 4 PCs.

### Versión elegida

Se usa la rama `develop` (la que generan los *nightly*) fijada a un commit concreto,
copiada en `engine/`. Motivos:

- El rollback netcode y los arreglos de sincronización recientes están en `develop`.
- Fijar el commit garantiza que todos los jugadores tengan el mismo build (requisito del
  netplay determinista).
- Hay que modificar el motor para el 2vs2 online, así que necesitamos el código fuente.

## Qué funciona directamente con el motor

| Requisito | Estado | Detalle |
|---|---|---|
| Peleas 2D vista lateral, movimiento, saltos, agacharse, bloqueo | ✅ Nativo | Sistema de estados MUGEN (`common1.cns`) |
| Combos, golpes, especiales, proyectiles, supers, transformaciones | ✅ Nativo | Vienen programados en `.cns/.st/.cmd` de cada personaje |
| Animaciones de daño/derrota, barras de vida y energía, tiempo, rondas | ✅ Nativo | `fight.def` del screenpack |
| Personajes MUGEN originales (`.def .sff .air .cns .st .cmd .snd .act`) | ✅ Nativo | Se cargan sin convertir. Compatibilidad alta con MUGEN 1.0/1.1; algunos personajes WinMUGEN o con trucos raros pueden necesitar ajustes puntuales |
| Escenarios MUGEN (capas, fondos animados, música, límites, resoluciones) | ✅ Nativo | |
| 1vs1 local | ✅ Nativo | Modo VS |
| 2vs2 local con 4 personas en la misma PC | ✅ Nativo | Simul + `versuscoop` (4 mandos/teclados) |
| Aliados que no se golpean entre sí | ✅ Nativo | Comportamiento por defecto de Simul |
| 1vs1 online entre 2 PCs | ✅ Nativo | Host / Join por IP |
| Modificar personajes (ej. Rasengan más fuerte) | ✅ Nativo | Se edita solo el estado correspondiente del `.cns/.st` |
| Agregar personajes sin recompilar | ✅ Nativo | Carpeta `chars/` + línea en `select.def` |
| Menú con estética MUGEN | ⚙️ Configuración | Se arma con un screenpack/motif propio (`system.def`) — Fase 6 |
| **2vs2 online con 4 PCs** | ❌ **Requiere desarrollo** | Ver abajo |

## Netplay nativo: qué hace realmente

Verificado leyendo `src/netplay.go` y `src/rollback.go`:

- **Modo delay-based (TCP)**: `NetConnection` tiene **una sola** conexión (`conn`), un
  canal de input local (`locIn = 0`) y uno remoto (`remIn = 1`). Es decir,
  **exactamente 2 PCs**. El host escucha (`Netplay.ListenPort`, 7500 por defecto) y el
  otro se conecta por IP.
- **Modo rollback (GGPO, UDP)**: `RollbackSession` crea siempre 2 jugadores
  (`make([]ggpo.Player, 2)` e `InitP1(2, …)` / `InitP2(2, …)`).
- Sincroniza al inicio una semilla aleatoria y la configuración relevante, y después solo
  intercambia **inputs** por frame. Movimientos, golpes, daño, proyectiles y
  transformaciones salen idénticos porque la simulación es determinista.
- Modos online incluidos: `netplayversus`, `netplayteamcoop`, `netplaysurvivalcoop`.
- En `netplayversus` se puede elegir Simul, pero cada PC controla **un lado**: el
  compañero de equipo lo maneja la CPU. Eso **no** es lo que pedís.
- No hay servidor de matchmaking: el host necesita abrir el puerto en el router o usar
  una red virtual (Tailscale, ZeroTier, Radmin VPN).

## Qué requiere desarrollo adicional

1. **2vs2 online con 4 PCs** (Fase 5) — modificar el motor. Ver
   `docs/ARQUITECTURA-2VS2-ONLINE.md`.
2. **Menú propio** con JUGAR (1vs1 local, 2vs2 local, 1vs1 online, 2vs2 online),
   PERSONAJES, OPCIONES y SALIR (Fase 6) — screenpack propio + algo de Lua.
3. **Facilitar la conexión** (código de sala en vez de IP, NAT) — opcional, más
   adelante.

## Limitaciones conocidas

- No hay versión web: es un programa de escritorio (Windows principalmente).
- Todos los jugadores deben tener la misma versión del juego **y los mismos archivos**
  de personajes y escenarios.
- Reconexión a mitad de pelea: no está soportada por el motor; una desconexión termina
  la partida.
- No puedo abrir ventanas ni conectar 4 PCs desde mi entorno: compilo y preparo, pero
  las pruebas reales las tenés que hacer vos en tus computadoras.
