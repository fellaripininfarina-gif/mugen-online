# Sistema de tiers

## Dónde se configura

**Único archivo:** `content/data/tiers.json`.

- `tiers`: la tabla oficial (vida máxima, ataque y defensa de cada tier).
- `personajes`: el tier de cada personaje, por el nombre de su carpeta en `content/chars`, en minúsculas.
  - `"gojo": "S"` asigna Tier S.
  - `null`, o un personaje que no figura, queda **pendiente de configuración**: juega con los valores de su archivo MUGEN y el selector lo muestra con "?".

No hay otra copia de la tabla:
- El motor lee ese archivo al cargar cada personaje (`engine/src/tiers.go`).
- El build (`build/roster.py`) copia los valores ya resueltos a `roster.json`, que es lo que muestra el selector.

Para cambiar un valor o el tier de un personaje se edita solo `tiers.json` y se publica. Los archivos MUGEN originales no se tocan.

## Cómo calcula el motor (Ikemen GO, igual que MUGEN)

```
daño recibido = daño_base_de_la_técnica
              × (ataque_base × multiplicador_de_ataque / 100)
              ÷ (defensa_base × multiplicador_de_defensa × defensa_superpausa × defensa_en_el_suelo / 100)
```

- **Vida máxima** = `[Data] life` del personaje × opción "Life" (100 %).
  - En 2vs2 cada personaje conserva su vida: `Team.LifeShare = 0`.
- **Ataque base / defensa base** = `[Data] attack` / `[Data] defence`. 100 = normal.
- **Multiplicadores temporales:**
  - `AttackMulSet` y `DefenceMulSet`: transformaciones, poderes temporales.
  - Defensa extra al estar en el suelo: `fall.defence_up`, 50 % por defecto en MUGEN.
  - Defensa durante superpausas.
- **Reducción mínima:** cada golpe hace al menos 1 de daño. El resultado se redondea al entero.
- **Agarres, curación y daño por estado** (`TargetLifeAdd` / `LifeAdd` no absolutos): se dividen por la defensa del que lo recibe, pero no usan el ataque de quien lo causa. Es el comportamiento estándar de MUGEN y se conserva.

## Qué hace el tier

Al cargar el personaje, una sola vez y antes de la ronda, el tier **reemplaza** `[Data] life`, `attack` y `defence`.

Todo lo demás se multiplica encima, así que:

- **No se aplica dos veces.** El tier fija la base, y los multiplicadores de la técnica o de la transformación se aplican sobre esa base. Ejemplo: una transformación de +20 % de ataque en un Tier S da 150 × 1,2 = 180.
- **Las técnicas no cambian.** Se conservan su daño base (`HitDef damage`), alcance, velocidad, animaciones, comandos, costos de energía, enfriamientos y transformaciones. Solo cambia el daño efectivo, por ataque y defensa.
- **Diferencias reales con la tabla oficial:**
  - S contra 5: los golpes del S hacen **×1,5** (150/100); los del 5 hacen **×0,667** (100/150).
  - Entre tiers iguales el daño es el original (150/150 = 1).
  - Además el S tiene 2500 de vida contra 2000.

### Excepción

Si un personaje usa el controlador propio de Ikemen `ModifyPlayer` con `attack`/`defence`, reemplaza su base a propósito. Eso lo decide el autor del personaje y se respeta.

## Online

- Al conectarse, los dos navegadores comparan una huella (SHA-256) de `tiers.json`. Si no coincide, la conexión se rechaza antes de pelear (config estricta del netcode).
- Los dos simulan la pelea con las mismas entradas y las mismas estadísticas. La prueba automática online compara los atributos aplicados en ambos.
- Si alguien modifica la memoria de su propio navegador durante la pelea, solo cambia **su propia** simulación. El rival sigue viendo la pelea con los valores oficiales, y las dos partidas se desincronizan.
- **Límite actual:** no hay un servidor que simule el combate (la conexión es directa entre navegadores, con Firebase Spark). Por eso no se puede impedir de forma absoluta que alguien altere lo que ve en su pantalla. Sí se impide que cambie lo que ve el rival.

## Pruebas

- `tests/e2e/tiers.e2e.mjs`:
  - 1vs1 S contra 5 (IA contra IA): vida, ataque y defensa aplicados, y daño medido golpe a golpe.
  - 2vs2 local con S, 1, 2 y 3.
- `tests/e2e/netplay.e2e.mjs`: tabla y atributos iguales en los dos navegadores.
- `tests/e2e/lobby.e2e.mjs`: ficha del selector.

En partidas **locales** de prueba se puede forzar el tier de cada jugador con `?partida=kfm,kfm&tiers=S,5`. El motor ignora ese parámetro en el online.
