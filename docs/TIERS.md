# Sistema de tiers

> **Desde el 26/12/2026 (pedido del usuario):** la vida es 1000 para todos. El Tier 5 es la base (ataque y defensa 100) y cada tier por encima suma +15 de ataque y +15 de defensa: T4 115, T3 130, T2 145, T1 160, S 175. Los números por tier que aparecen más abajo son de la regla anterior.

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
  - Además el S tiene 1200 de vida contra 800.

### Excepción

Si un personaje usa el controlador propio de Ikemen `ModifyPlayer` con `attack`/`defence`, reemplaza su base a propósito. Eso lo decide el autor del personaje y se respeta.

## Curación al transformarse

Cada vez que un personaje **sube** de forma recupera el 15 % de su vida máxima (ya con la vida máxima de la forma nueva), sin pasar del máximo. Volver a la forma base no cura. Se ajusta con `curaForma` en `content/data/tiers.json` (0 la desactiva).

## Localía (mapa de la misma serie)

Un personaje que pelea en un mapa de **su misma serie** sube **1 tier** (tope S). Se configura en `content/data/tiers.json`:

- `series`: la serie de cada personaje (carpeta en minúsculas). Hoy: Gojo = Jujutsu Kaisen, Roger y Shanks = One Piece, Goku, Vegeta, Majin Vegeta y Vegito SSB = Dragon Ball, Midoriya = My Hero Academia, Wesker = Resident Evil, Ichigo y Rangiku = Bleach, Springtrap = Five Nights at Freddy's. Mapas: World Tournament = Dragon Ball, Fazbear's Fright = Five Nights at Freddy's, North Blue = One Piece.
- `mapas`: la serie de cada mapa (nombre del `.def` en minúsculas, sin extensión). Hoy: `world-tournament` = Dragon Ball.
- `localia`: cuántos tiers sube (1).
- `localiaBonus`: estadísticas que suma el local (+100 de vida, +10 de ataque, +10 de defensa), también si ya es tier S. Se suma a lo que ya da el tier subido.

Reglas:

- Sin serie (personaje o mapa que no figura) no hay bonificación. `stage0-720` no tiene serie.
- Se decide al empezar cada ronda con el mapa ya elegido. Vida, ataque y defensa son los del tier subido más `localiaBonus`.
- Con el tier subido, las **transformaciones** suman encima: forma = tier de localía + lo que sube cada forma, siempre con tope en S. Ejemplo: Goku (tier 2) en World Tournament empieza en Tier 1 y llega a S con su primera forma.
- Un Tier S de local sigue en S.
- Es parte de `tiers.json`, así que entra en la huella que se compara al conectar en el online. Los dos navegadores calculan lo mismo porque tienen el mismo mapa y la misma configuración.
- En pantalla: la ficha de tier muestra "LOCAL" y la tarjeta del mapa en la votación avisa qué serie juega de local.
- Prueba: `tests/e2e/tiers.e2e.mjs` (Goku, Vegeta, Wesker y Gojo en World Tournament y en el mapa de entrenamiento).

Para agregar un mapa de una serie: se pone en `mapas` con el nombre de su `.def`. Para un personaje nuevo: se pone en `series`.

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

En partidas **locales** de prueba se puede forzar el tier de cada jugador con `?partida=GojoShinjuku,GojoShinjuku&tiers=S,5`. El motor ignora ese parámetro en el online.

## Transformaciones

### Cómo se registran

Las formas superiores de cada personaje se registran en el mismo `tiers.json`:

```json
"goku": {
  "tier": "4",
  "formas": [
    { "nombre": "Super Saiyan",   "activa": "var(20) >= 1" },
    { "nombre": "Super Saiyan 2", "activa": "var(20) >= 2" },
    { "nombre": "Super Saiyan 3", "activa": "var(20) >= 3" }
  ]
}
```

- **`activa`** es una condición en el mismo lenguaje que los triggers de MUGEN. El motor la compila al cargar el personaje y la evalúa una vez por tick, después de que corren sus estados.
  - Cada personaje marca su transformación a su manera: una variable, un número de estado, un grupo de sprites, una paleta.
  - Por eso, antes de registrar un personaje se analiza su código y se elige la señal que indica la **forma** de verdad. No se usa una animación, un ataque especial ni un efecto visual temporal.
- **`sube`**: tiers que sube esa forma respecto de la anterior. Por defecto es 1; solo se cambia si vos lo indicás.
- **`sinBonusPropio`**: ver "Bonificaciones propias del MUGEN original", más abajo.

### Reglas

- **Forma actual:** la más alta cuya condición se cumple. El tier actual es el tier base subido 1 por cada forma, con tope en S.
- **Tope en S:** un Tier S que se transforma sigue en S, con 1200 / 150 / 150. Conserva sus sprites, animaciones y habilidades.
- **No se acumula:** el tier se **deriva** de la forma actual, no se suma por evento. Activar varias veces la misma forma no da bonificaciones extra, y volver a la forma base devuelve el tier base.
- **Vida al cambiar de tier:** la vida máxima cambia la diferencia de la tabla (±80 por tier) y la vida actual cambia exactamente lo mismo, así que el daño acumulado se conserva.
  - Al bajar no supera la nueva vida máxima.
  - Si al bajar la vida llega a 0, se aplica la derrota normal del motor.
  - Un personaje derrotado no cambia de forma.
- **Formas temporales:** cuando la condición deja de cumplirse, el personaje vuelve al tier de la forma en que quedó.
- **Rondas:** cada ronda empieza en la forma base. Si la condición sigue cumpliéndose, por ejemplo con una forma permanente guardada en una variable que persiste, se vuelve a aplicar en el primer tick.

### Bonificaciones propias del MUGEN original

Si la transformación original ya multiplica el ataque o la defensa (`AttackMulSet` / `DefenceMulSet`), ese efecto se conserva **sobre** los valores del tier y se documenta para cada personaje al registrarlo.

Para que solo cuente el tier, se pone `"sinBonusPropio": true` en esa forma. Mientras la forma está activa, esos multiplicadores quedan en 1.

### En pantalla

- Bajo los nombres de cada jugador hay una ficha pequeña con tier, vida máxima, ataque, defensa y número de forma (F1, F2, …). Destella un instante al subir o bajar de tier, sin interrumpir la pelea.
  - El motor la actualiza solo al empezar la ronda y al cambiar de forma, nunca por fotograma.
- La barra de vida usa la nueva vida máxima. La apariencia y las animaciones son las del propio personaje.
- En el selector, la ficha del personaje muestra sus formas y el tier de cada una.

### Online

- Las formas se evalúan dentro de la simulación, que corre igual en los dos navegadores con las mismas entradas.
- La configuración, incluidas las formas, forma parte de la huella que se compara al conectar.
- La prueba online compara la secuencia completa de cambios de forma (tier, vida y vida máxima) entre los dos navegadores.

### Pruebas

En partidas locales:

```
?partida=GojoShinjuku,GojoShinjuku&tiers=4,5&formas1=<condición1>|<condición2>
```

Fuerza tiers y formas; `vida1=40` empieza con poca vida.

`tests/e2e/tiers.e2e.mjs` usa formas que siguen un ciclo fijo de tiempo (base → 1 → 2 → 3 → base) en una 2vs2 con bases 5, 3, 1 y S. Verifica:

- 5→4, 3→2, transformaciones consecutivas, 1→S y un Tier S que se transforma.
- Regreso a la forma base, transformaciones repetidas sin acumulación y transformación con poca vida.
- Los valores de cada cambio.

## Grupos (mismo personaje, varias versiones)

En `content/data/tiers.json`, `grupos` asigna a cada carpeta de personaje (en minúsculas) el nombre de su grupo, por ejemplo `"vegeta2": "Vegeta"` junto con `"vegeta": "Vegeta"`. El selector muestra una sola tarjeta con el contador "N personajes"; al tocarla se abre el panel con las versiones. Un grupo de un solo miembro se ve como personaje suelto. Cada versión sigue siendo un personaje completo, con su propio tier y su propia serie.

## Daño parejo dentro de cada tier

El motor multiplica el daño base de cada técnica por el ataque del tier, así que un personaje cuyos golpes base son
mucho más fuertes que los de los demás rompe el balance aunque tenga el tier correcto. `build/dano_tier.py` compara los
`damage` de los HitDef de cada personaje (mediana, cuartil 75 y percentil 90) contra la mediana de todos los personajes.
Sin argumentos imprime el informe; con `--aplicar <Carpeta> ...` baja el daño de los que se pasan (nunca sube el de nadie,
y conserva el orden entre los golpes de cada personaje). Se corre al agregar un personaje nuevo con tier.
