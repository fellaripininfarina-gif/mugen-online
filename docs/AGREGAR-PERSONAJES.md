# Agregar personajes y escenarios MUGEN

El juego carga los paquetes MUGEN **tal cual**: no se redibujan sprites ni se reescriben
poderes. Agregar un personaje no requiere recompilar el motor.

## Procedimiento por personaje

1. Analizar el paquete: `.def` principal, `.sff`, `.air`, `.cns`/`.st`, `.cmd`, `.snd`,
   paletas `.act`.
2. Revisar dependencias (archivos referenciados en el `.def` que falten, `common1.cns`
   propio, helpers, fuentes).
3. Probar compatibilidad con Ikemen GO (errores al cargar, estados que fallen).
4. Copiar a `game/chars/<nombre>/`.
5. Registrar en `game/data/select.def`.
6. Verificar animaciones, ataques, especiales, supers y transformaciones.
7. Probar contra otro personaje y, cuando corresponda, online.
8. Si algo no es compatible, corregir **solo** lo que falla y dejarlo anotado en
   `game/chars/<nombre>/CAMBIOS.md`.

## Modificaciones pedidas

Cuando pidas un cambio ("Rasengan más fuerte"), se toca solo el estado o comando de esa
técnica, se anota en `CAMBIOS.md` con el valor original y el nuevo, y se conserva todo lo
demás.

## Derechos

El repositorio es **privado**. Los paquetes de terceros no se publican ni se
redistribuyen sin permiso del autor. Los créditos del autor se conservan en la carpeta
del personaje.
