# MUGEN Online

Juego de peleas MUGEN clásico (2D, vista lateral) con personajes MUGEN originales y
multijugador por internet: **1vs1** y **2vs2 con cuatro personas reales**.

Motor: [Ikemen GO](https://github.com/ikemen-engine/Ikemen-GO) (MIT), incluido en
`engine/` para poder extender su netplay a 4 jugadores.

> Proyecto nuevo. No reutiliza nada del juego anterior (Shonen Battle / estilo Poke2D
> Arena), que queda intacto en su propio repositorio como respaldo.

## Estructura

```
engine/   Código del motor Ikemen GO (ver engine/UPSTREAM.md)
game/     Contenido propio: chars/, stages/, data/ (menús, select.def), sound/
docs/     Análisis, arquitectura online y guías
.github/  Compilación automática para Windows
```

## Compilar

Cada push a `main` compila el juego para Windows en GitHub Actions. El paquete listo
para jugar se descarga desde **Actions → última ejecución → Artifacts**.

## Estado por fase

| Fase | Objetivo | Estado |
|---|---|---|
| 1 | Base del motor: abre, muestra menú, pelea local | 🟡 Preparado, falta probar en tu PC |
| 2 | Primer personaje MUGEN | ⏳ Esperando paquete |
| 3 | 1vs1 online entre dos PCs | ⏳ Nativo del motor, falta prueba real |
| 4 | 2vs2 local (Simul) | ⏳ |
| 5 | 2vs2 online con 4 PCs | ⏳ Requiere modificar el motor (`docs/ARQUITECTURA-2VS2-ONLINE.md`) |
| 6 | Menús y presentación | ⏳ |
| 7 | Flujo para sumar personajes | ⏳ (`docs/AGREGAR-PERSONAJES.md`) |

Ver `docs/ANALISIS-IKEMEN-GO.md` para el detalle de qué funciona directo con el motor.

## Derechos

Repositorio privado. Los personajes y escenarios MUGEN de terceros no se redistribuyen
sin permiso de sus autores.
