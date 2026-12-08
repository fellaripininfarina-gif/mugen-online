# Arquitectura propuesta — 2vs2 online con 4 PCs

Estado: **propuesta, sin implementar**. No se considera terminado hasta probarlo con
cuatro clientes reales en cuatro computadoras.

## Problema

El netplay de Ikemen GO conecta 2 PCs y transmite 2 canales de input. En Simul ya existen
4 personajes en pantalla con 4 "slots" de control (el buffer `NetConnection.buf` ya
tiene tamaño `MaxSimul * 2`), pero solo 2 se llenan desde la red.

## Diseño (etapa 1: delay-based, topología estrella)

```
           PC1 (host, Equipo 1 - J1)
          /        |          \
   PC2 (J2)    PC3 (J3)    PC4 (J4)
  Equipo 1     Equipo 2    Equipo 2
```

1. **Sala**: el host abre el puerto TCP y acepta hasta 3 clientes. Cada cliente recibe un
   número de jugador (1–4) y equipo.
2. **Sincronización inicial**: el host envía a todos la semilla aleatoria, la
   configuración sincronizada y un hash de los archivos de personajes/escenario. Si algún
   hash no coincide, no se arranca.
3. **Selección**: el host coordina la selección de personaje de cada jugador y el
   escenario, y difunde el resultado.
4. **Por frame**: cada cliente envía su input al host; el host junta los 4 inputs del
   frame y los reenvía a todos. Todos simulan el mismo frame con los mismos 4 inputs
   (lockstep). El delay de input se ajusta según el peor ping.
5. **Mapeo**: canal 0 → P1, 1 → P3 (compañero del equipo 1), 2 → P2, 3 → P4, respetando el
   orden de Simul de Ikemen (P1/P3 lado izquierdo, P2/P4 lado derecho).
6. **Desconexión**: si cae un jugador, la partida termina para todos con un mensaje
   claro (etapa 1). Reemplazo por CPU queda como mejora posible.

Archivos a modificar: `engine/src/netplay.go` (N conexiones, mezcla de inputs),
`engine/external/script/main.lua` (nuevo modo `netplay2v2`), selección sincronizada en
`start.lua`.

## Etapa 2: rollback para 4

La librería GGPO soporta más de 2 jugadores por diseño, pero `rollback.go` está fijado a
2. Se evalúa después de que la etapa 1 funcione, porque con 4 PCs el costo de re-simular
4 personajes por rollback y la conexión del peor jugador pesan más.

## Plan de pruebas

1. Prueba automatizada: 4 instancias en una misma PC (127.0.0.1, puertos distintos) —
   solo valida que no haya desincronización.
2. **Prueba real**: 4 computadoras distintas, 2 en redes distintas como mínimo.
3. Registrar ping, delay usado, desincronizaciones y rendimiento con 4 personajes.
