# Shonen Rivals: reglas del proyecto

## Novedades (obligatorio)

Cada vez que se publica una actualización visible para los jugadores (personajes, mapas, modos, arreglos, cambios de reglas), se agrega **una entrada nueva arriba de todo** en `web/novedades.json`, en el mismo commit:

```json
{ "fecha": "2026-12-09T16:50:00-03:00", "titulo": "Título corto", "items": ["Qué cambió, en lenguaje de jugador."] }
```

- La fecha va en hora de Argentina (`-03:00`), con día y hora de la publicación.
- Es lo que se ve en el menú → NOVEDADES. Cambios internos (tests, CI, diagnóstico) no se anotan.
- El usuario no sabe programar: yo hago todo (editar, probar, publicar) sin pedirle pasos.

## Personajes y mapas nuevos: comprimir ANTES de subir

- Cada personaje se pasa por `python3 build/optimize_char.py content/chars/<Personaje>` (sprites no usados fuera, PNG sin pérdida, sonidos a Ogg) y se sube **ya comprimido**; es idempotente. Así el servidor no necesita `ffmpeg` y la publicación tarda menos (hoy ~22 min: 7 de bajar el repo y 9 de compilar).
- Los mapas con `build/optimize_stage.py`; la miniatura con `build/stage_thumb.py`.
- `optimize_char.py` deja un archivo `.optimizado` en la carpeta del personaje (se sube con él): con esa marca el build de CI no lo vuelve a procesar (ahorra ~1 min por personaje nuevo). Si se cambia a mano un archivo pesado, volver a correr el script.
- GitHub rechaza archivos de más de 100 MB: otro motivo para subir los comprimidos.
- Las pruebas de CI corren después de publicar; no demoran que el cambio esté en línea.

## Publicación (desde 28/12/2026)

Si desde lo publicado solo cambió `web/`, `tests/`, `docs/`, `firebase/`, `database.rules.json` o `.md`, va por el **camino corto** (no rearma el juego). Si además cambió `content/` (personajes, mapas, tiers), `build/armado.py` baja y arma **solo lo que cambió** y reutiliza las piezas publicadas (mismo resultado byte por byte: `python3 tests/armado_test.py`). `engine/`, `build/wasm.sh`, `make_zip.py`, `armado.py`, `portraits.py` o el workflow disparan el armado completo. La subida la hace `build/pages_deploy.py` (wrangler queda de reserva). Juntar varios cambios chicos aparte de los personajes hace que se vean antes.

## Mismo personaje, varias versiones

Si un personaje nuevo es otra versión de uno que ya está (por ejemplo un segundo Vegeta), se agrega con su propia carpeta y se le pone el mismo nombre de grupo que al otro en `grupos` de `content/data/tiers.json`. El selector los junta en una tarjeta "N personajes". Vegito, por ejemplo, NO es una versión de Vegeta: es otro personaje.

## Tiers (regla vigente desde 27/12/2026)

Vida 1000 para todos. Ataque y defensa: tier 5 = 100, y +5 por cada tier hacia arriba (S = 125).

**Tier Z (multicolor):** es solo una etiqueta: NO cambia el tier ni las estadísticas del personaje (cada uno conserva las de su tier; pedido del usuario). Lo cataloga solo el usuario, personaje por personaje: se agrega la carpeta (minúsculas) a la lista `"z"` de tiers.json, sin tocar `"personajes"`. En el ranking, además, los 10 primeros puestos muestran Z. Localía: sube un tier y suma +10 de ataque y defensa. El daño base de los golpes se sigue emparejando (abajo): la diferencia la marca el tier.

## Tiers por rendimiento (desde 31/12, pedido del usuario)

Permanente y para todo el juego (`web/lobby/niveles.js`): cada 10 peleas un personaje se compara con lo esperado por el tier de sus rivales; si rinde 25 puntos arriba sube un tier y 25 abajo baja uno (de S a 5). Se guarda en `niveles/<clave>`; sin entrada vale la revisión del historial `clasicos/`. Se aplica sobre `tiers.json` al cargar (ataque/defensa y formas incluidas) y el motor lo recibe con `-tier{n}`. Las peleas de invitados con mundo aparte no cuentan, ni las calculadas sin motor (partidos entre clubes del juego en la liga con amigos, `sim` en el partido; pedido: rendimiento real). Todas las versiones de un personaje se mueven juntas.

## Gimnasio (pedido del usuario, 31/12)

Peleas reales 1 contra 1 al mejor de 3 rounds (`-rounds 2`) que corren solas en GitHub Actions (`.github/workflows/entrenamiento.yml`, de madrugada o a mano; `tests/e2e/entreno.mjs`, lógica en `web/lobby/entreno.js`). No tocan torneos, ligas ni Firebase: guardan en la rama `datos` (`entreno.json`) y el juego la lee y la suma a `niveles/` para subir o bajar tiers. No correrlo sin parar (es para medir el balance, con un tope diario). El plan nocturno va de a uno (pedido del usuario): todas las peleas que le faltan a un personaje van seguidas (`cruces`), con rivales de su tier. **Es una prueba con final** (pedido del usuario): cuando una tanda de 10 (`TANDA`) confirma el tier de un personaje (`listo`), no pelea más; si cambia, se prueba de nuevo en el tier nuevo (máx. 5 tandas solo si va y viene: el que sigue bajando o subiendo se prueba hasta el final). Solo vuelve a haber peleas cuando entran personajes nuevos.

**Modo gimnasio en la compu** (pedido del usuario): `web/gimnasio.html` + `web/lobby/gimnasio.js` (menú GIMNASIO): elige personajes y pelean en una ventana aparte (`gimnasio-motor.html` con `noopener`, para que la carga del motor no trabe la página; se hablan por `BroadcastChannel`; `/?motor=1`, el lobby no arranca). De a uno hasta terminarlo (pedido del usuario, `entreno.js` `enfocar`: primero los marcados; entre ellos el que ya va por otra tanda y el más avanzado). Con «Probar también los que no elegí» (marcado de entrada) el rival es uno de su mismo tier (si hay menos de cinco, también los de al lado), variando: el que menos veces le tocó, al azar, con preferencia por los no marcados en prueba. Una pelea que pasa los 6 minutos se da por trabada y sigue la próxima. Cada resultado va a `gimpc/<push>` (Firebase, se escribe una vez); `entreno.js` `conPC` lo suma al estado y el trabajo nocturno lo junta (`pc` = última sumada).

**Versión por versión** (pedido del usuario): cada versión de una tarjeta se prueba y califica por separado (`niveles.js` `clavesGim`; en `gimpc/` `ka`/`kb` siguen siendo la tarjeta, la versión se sabe por `a`/`b`).

**Entre varios** (pedido del usuario): mientras entrena, cada uno publica en `gimsel/<uid>` su nombre y lo que está calificando (latido cada 30 s, se borra al parar o desconectarse); los demás lo ven en la tarjeta (🔒 nombre) y no lo pelean (gana el que empezó antes). Los resultados ajenos de `gimpc/` entran al momento. Los rivales se rotan (`riv`), y la ventana de la pelea va bajando los personajes del cruce siguiente.

**Todo cuenta** (pedido del usuario, 31/12): las peleas de torneos y ligas jugadas en el motor van a `gimpc/` con `r: 1` (`peleasJuego`) y suman en la misma tanda de 10 que el gimnasio; `niveles/` queda fijo con lo anterior (lo pendiente entra una vez con `semilla`, con sus ganadas reales). El tier en el que cada uno peleó en el gimnasio (`ta`/`tb`) manda sobre el recálculo (`referencias`): cambiar las reglas no le borra lo que ya subió o bajó. La tanda se decide solo por las ganadas, sin mirar el tier de los rivales: 7 o más (`SUBE`) sube un tier, 4 o menos (`MINIMO`) baja, 5 o 6 queda confirmado. La escalera de la prueba es Z, S, 1–5, 6 (pedido del usuario): a Z y T6 solo se llega peleando en la prueba (el historial viejo se queda entre S y T5). El Z ganado (`zg`) juega con los números de S y lleva la etiqueta Z con sus reglas de la Liga; `niveles.js` `tierDe` da "Z" y al motor se le pasa "S". En la página del gimnasio los calificados se ven en verde; tocando uno (con confirmación) se vuelve a probar: queda una entrada `o: 1` en `gimpc/` y arranca otra tanda en el mismo tier. **El tier confirmado (`listo`) queda fijo para siempre** (pedido del usuario): ni torneos ni gimnasio lo cambian; el ranking sigue sumando normal.

## Daño parejo por tier (siempre que entra un personaje con tier)

Revisar que el daño base de sus golpes sea parecido al de la mayoría: `python3 build/dano_tier.py` (informe) y, si se pasa mucho, `python3 build/dano_tier.py --aplicar <Carpeta>` (baja, nunca sube; ver `docs/TIERS.md`). Anotarlo en el `CAMBIOS.md` del personaje y en novedades.

## Transformaciones: siempre suben un tier (obligatorio)

**Regla del usuario: todo lo que le cambie el aspecto al personaje (nueva forma, armadura, modo, máscara, etc.) cuenta como transformación y sube 1 tier.** No alcanza con buscar comentarios: en los personajes con plantilla Stardust Style la transformación existe si `var(3) := N` con N distinto de 0 en su `main.cns` (se activa con abajo + X y la forma queda marcada en `var(2)`); en los demás hay que leer los estados. Revisar siempre al agregar un personaje.

Todo personaje que se transforme (por su propio comando, como viene de fábrica; NO se agrega botón D ni se cambian comandos) debe registrar sus formas en `formas` de `content/data/tiers.json`: cada forma sube 1 tier y así se ve en su recuadro del selector ("Transformaciones: ... T1 → S"). Se busca la variable que marca la forma en su código (ver `docs/TIERS.md`) y se anota en su `CAMBIOS.md`.

## Torneos simulados y ranking global (lo único que se juega)

- El juego **solo simula batallas**: el motor pelea solo (IA vs IA) o se simula rápido por estadísticas. No hay historia, arcade, práctica, salas, amigos ni online (se eliminaron, salvo la Liga de a dos; todos los personajes están desbloqueados).
- Cada torneo sortea **16 personajes distintos** (un personaje con varias versiones cuenta como uno solo, por su `grupo` en `roster.json`): 4 grupos de 4 todos contra todos, pasan los 2 mejores de cada grupo, cuartos, semifinales y final. Si hay empate en puntos que toque el 1.º o 2.º puesto, los empatados juegan un todos contra todos (`des: true` en `partidos`); solo define el orden, no suma a estadísticas, ranking ni historial. Lógica pura en `web/lobby/campeonato.js`; ranking en `web/lobby/ranking.js`; pantallas en `web/lobby/lobby.js`; `combate.js` anima el combate simulado. La IA del motor pelea en nivel 8 (el máximo). Cada round tiene un tope de 180 segundos de juego (`-time`): al agotarse gana el de más vida.
- Puntos por combate (mejor de 3 rounds): victoria 3 en grupos y 4 en eliminatoria; derrota 1, o 2 si ganó un round. Un empate 1-1 se desempata (vida restante) y se anota como 2-1.
- Premios: campeón suma el doble de sus propios puntos (ganó 4 combates = 12 → 24); subcampeón suma de premio la mitad de los suyos (12 → 18). Estrella ★ por título, ☆ por subcampeonato.
- **Shonen de Oro**: cada campeón de un torneo normal queda en `oro/<clave>` (con su versión ganadora). Con 16 distintos se habilita; juegan esos 16 (los más antiguos). Premio: campeón el doble de sus propios puntos (hasta 36), subcampeón la mitad de los suyos. Al terminar quedan marcados `usado` y la cuenta arranca de nuevo. En el ranking vale el doble (+24 / +12), con columnas aparte (`camo`, `subo`).
- Hay dos pestañas: personajes y series (la serie suma lo de todos sus personajes, mismo índice).
- Orden del ranking: índice `título*12 + final perdida*6 + victorias*3 − derrotas + clásicos ganados*4`; empate: puntos, victorias, menos derrotas.
- Se guarda en Firebase (`ranking/<clave>`, `torneos/<id>`) con reglas en `firebase/gen_rules.py` (generar `database.rules.json` con `python3 firebase/gen_rules.py > database.rules.json`). Sin Cloud Functions no se puede impedir del todo que alguien arme un torneo falso desde la consola: las reglas solo limitan topes y duplicados.
- Pruebas: `node --test tests/unit/*.test.mjs`, `tests/rules` (emulador, solo en CI) `tests/e2e/torneo.e2e.mjs` (con `?sinmotor=1&nosubir=1`, no toca el ranking real) y `tests/e2e/ia.e2e.mjs` (IA de combate con el motor real; es lo único del motor que se prueba: no hay pruebas de 1v1/2v2, pausa ni mapas).

## Clásicos

Las rivalidades están en `web/lobby/clasicos.js` (claves del ranking). Al entrar personajes de una serie, ver si les corresponde alguno. El historial se guarda en `clasicos/<personaje>/<rival>` de Firebase. El sorteo es completamente al azar: nunca forzar cruces (pedido del usuario). En un clásico los dos son locales y el que lleva más puntos en el torneo suma +5 de ataque y defensa (motor: `-clasico 0|1|2`, `clasicoBonus` en tiers.json).

## Cara a cara antes de pelear

`web/lobby/dialogos.js` arma el diálogo del próximo combate y muestra el historial entre los dos (nodo `clasicos/`, que guarda **todos** los cruces; para el ranking solo cuentan los clásicos). **Al agregar un personaje nuevo, sumarle sus frases en `web/lobby/voces/`** (7, separadas por `|`, en su forma de hablar) y su frase para rival del mismo tier en `voces/parejo.js` si la versión es una forma con otra personalidad, sus frases por id en `web/lobby/voces/formas.js`, y, si entra un clásico, su saludo en `web/lobby/duelos.js`.

Para que no repitan, la frase propia se mezcla con las de su personalidad (`voces/variantes.js`, `GRUPOS`): al agregar un personaje, sumar su clave al grupo que le toque (si no, es "serio").

## Premios cada 10 torneos

Poder Dorado (+18), premio de cada serie participante a su mejor (+4), Más victorias (+10) y Más participaciones (+4). Se calculan en `web/lobby/poder.js` desde `torneos/<id>/res` y `vic`; no se guardan aparte. Empate en Poder Dorado, victorias o participaciones: mata-mata (`crearPoder`), guardado como `torneos/poder<tanda>`, `vict<tanda>` o `part<tanda>`; suma combates pero no títulos. La ceremonia animada está en `web/lobby/ceremonia.js`.

Después, los premiados de serie juegan la **Copa de Leyendas** (mata-mata, hasta 64, `torneos/copa<tanda>`, tipo poder); el campeón gana **La Corona Shonen** (+20).

## Torneo Classic

Cada 10 torneos se habilita uno (`torneos/clasico<tanda>`, tipo classic): eliminación directa (sin grupos) de 16: los octavos son 8 clásicos al azar, con versión al azar de cada personaje; después sigue la llave normal. Suma al ranking como un torneo normal y además su campeón lleva +4 (16 en total) y el subcampeón +2 (8 en total) (`camc`/`subc`, se calculan en `poder.js` desde `torneos/`), pero no anota para el Oro ni cuenta para los 10 siguientes (no guarda `res`).

## Arcade Dorado

El campeón de cada torneo normal (desde el 28/12) pelea contra los 6 campeones normales anteriores (distintos, sin él), en el orden en que fueron campeones (el más viejo primero); si pierde, se termina. 2 ganadas = tercero (+6), 4 = subcampeón (+8), 6 = campeón (+14). Cada pelea ganada vale +4 en el ranking para quien la gana (4 puntos; la derrota resta 1 como siempre). `torneos/arc<id del torneo>` (tipo arcade), lógica en `web/lobby/arcade.js`; no cuenta como participación ni para los 10.

## Súper Torneo Shonen

100 personajes al azar, eliminación directa en 7 jornadas (36 combates y 28 libres en la primera). Las jornadas se habilitan tras el torneo normal 1, 3, 4, 6, 7, 9 y 10 de cada edición (contando desde el 28/12). Campeón +22; en este torneo ganar +3, perder 2-1 +2 y 2-0 +1 (no resta). `torneos/super<edición>j<jornada>` (tipo super, con `sig` = los que pasan), lógica en `web/lobby/super.js`; no cuenta como participación ni para los 10.

## Liga Regional y Regional Dorado

18 regiones de 6 series; cada serie queda SIEMPRE en su región (pedido del usuario; una edición empezada con 8 sigue con 8) y en cada edición se sortean solo los personajes, 5 por serie (o los que tenga); quedan fijos toda la edición, si tienen varias tarjetas se sortea una para toda la edición (`ver` en la fecha 1), se ven en la pestaña PLANTELES y pelean por turno (`turno`: cada uno una vez por vuelta, 2 veces en total salvo que la serie tenga menos). Cada combate de liga tiene un solo local, el lado `a` (la vuelta invierte el cruce); `-local 1` en el motor, sin localía por mapa para el otro. El Dorado no tiene local. Ida y vuelta: 10 fechas (desde el 29/12), cada una de 54 combates partida en dos (pedido del usuario): 9 regiones tras un torneo normal y las otras 9 tras el siguiente (`f<n>` y `f<n>b`, con `mitad`). Liga y ranking: ganar 3, perder 2-1 2, 2-0 1. Empate en el 1.º puesto al final: desempate (no suma). La serie campeona de cada región suma +11 en el ranking de series (se calcula desde `torneos/`, no se guarda) y su mejor personaje va al Regional Dorado: el reducido: 18 a eliminación directa, +4 / +2 / +1 y campeón +22 (`regv`, `regc`). `torneos/regional<edición>f<1..10>` y `regional<edición>oro` (tipo regional, con `eq`, `pel`, `lid`), lógica en `web/lobby/regional.js`; no cuenta como participación ni para los 10. Los puntos de ranking (personajes, series e historial) se suman **recién cuando termina el Regional** (pedido del usuario): cada mitad guarda lo suyo en `pend` y la última lo suma todo (`cuentaRanking`).

## Liga Shonen (mercado de pases)

Aparte de la Liga Regional (pedido del usuario). 20 clubes argentinos elegidos por el usuario, con sus presidentes reales a fines de 2026 (`web/lobby/liga.js`; diálogos inventados, mantenerlos inofensivos), al clásico casi no se le vende (pedido del usuario: `RECARGO_CLASICO` 2,5 veces, los clubes del juego ni escuchan 9 de cada 10 y no le prestan), una sola tabla sin zonas (pedido del usuario), entre 5 y 15 jugadores (las temporadas nuevas arrancan con 15). Los planteles **se conservan** entre temporadas; se puede fichar cualquier personaje del juego. Hay mercado (7 días) en la fecha 1, en la 11 (tras 10 fechas; también 7 días con amigos, pedido del usuario) y en la 20, al terminar la primera vuelta (`FECHAS_MERCADO`; el del final es el de la temporada siguiente): **el usuario es el dueño de la liga y autoriza cada operación** (o deja "que resuelvan solos"); lo que no cumple `normas()` solo se rechaza. Pedido del usuario: ver todos los negocios y cómo se resuelven, que cueste negociar (charla con ofertas y contraofertas), ídolos intransferibles (`idolos`), que no vendan todo y solo busquen lo que les sirve. Operaciones: fichaje libre, compra, préstamo, préstamo con opción, venta de una parte del pase (`pct`). Contratos (`sueldo`): se cobran cada 4 fechas jugadas (pedido del usuario; `CADA_SUELDO`, al llegar a la 5, 9, 13…). Caja de cada temporada = lo que quedó + presupuesto por tier S (más S, menos) + premio (`PREMIOS_LIGA`). El último cuarto del ranking vale menos (`factorPuesto`) y no se negocia por más de 1,1 veces su precio (pedido del usuario). Precio por tier + índice + puesto + nota de sus rounds ganados (E a Z, `notaDe`, hasta ±21; también pesa un poco en el interés de los clubes; es un dato más, no el principal, pedido del usuario). 38 fechas todos contra todos ida y vuelta, sin eliminatoria (pedido del usuario): campeón el primero; premios por puesto (16 primeros); partido = una sola pelea de 5 contra 5 en cadena (pedido del usuario): el que gana sigue con la vida que le quedó y entran en el orden elegido; cada duelo cuenta como una pelea (1-0). Motor en modo por turnos (`-tmode1 2 -tmode2 2`, `-tier{n}` por integrante, `-clasicos`, resultado `duels`); `registrarEquipos` en campeonato.js. Cansa como un solo partido. Se juega cuando el usuario quiere, sin esperar torneos normales, y no bloquea al NORMAL (pedido del usuario). Las peleas suman al ranking como en la Regional, sin títulos. `torneos/liga<edición>f<1..38>` (`lp` = peleas; en la 1.ª y la 20.ª `mer` = planteles y movimientos, JSON).

**Segunda división y pago por partido** (pedido del usuario): 40 clubes; posiciones 0–19 del plantel de la liga = Primera, 20–39 = B (`liga.js` `divisionDe`, `tabla(peleas, div)`). La B: planteles de 8 sin tier S/1/Z de arranque, mitad de presupuesto y de premios. Bajan 2, suben 2 (`ascensos`). Cada partido paga 15/5 en Primera y 8/3 en la B (`cobrarPartidos`, solo peleas con `pm`). Premios individuales (THE BEAST) solo de Primera. Ligas viejas estrenan la B en la temporada siguiente. Con amigos, el club de cada persona se sortea entre los de Primera. Presidentes de Primera y B en `PRESIDENTES`; clásicos en `rivalesClub`. Escudos que pase el usuario (ya están los 40): `web/escudos/<número>.png` + `ESCUDOS` en `lobby.js`.

**Sueldos con tope** (pedido del usuario): tier Z cobra 11–20, los demás hasta 15; cada club hasta 60 en total (`TOPE_SALARIOS`, `salarioDe`, `excedido`). No se puede fichar pasándose; al cerrar el mercado los clubes del juego venden solos (`venderExcedentes`) y los de personas tienen que bajar del tope para cerrar (`duo.js` `traba`).

**Cada versión es un jugador aparte** (pedido del usuario: en el mercado pueden salir todos los personajes del juego, también los agregados después): `fichasVersiones`/`libresLiga`; la primera versión usa la clave del personaje y las demás `clave--id`. El ranking sigue siendo por personaje (`baseClave`). Tier Z por versión. **Tienda del mercado** (`tiendaDe`): cada día aparecen 20 libres al azar (pedido del usuario, también con amigos), sin repetir mientras alcancen; los clubes solo fichan libres de la tienda del día. Al investigar se ve el rendimiento (temporada y ranking). Ningún club queda con menos de 5 (`completarPlanteles`). Cada presidente contesta por cada uno si le conviene o no y hasta cuánto pagaría según lo que le sirve (`opiniones`, `vale`, mismo criterio con el que compra, `mirada`); el usuario no ficha por nadie. Jugando a mano (`porDias`) los días pasan con el botón y el mercado se cierra el día 7.

**Premios de la liga** (pedido suyo, `galardones`, pestaña PREMIOS): personaje de la fecha, del mes (4 fechas) y, al terminar la segunda vuelta, **THE BEAST** (mejor de la temporada), más rounds ganados, más participaciones y equipo con menos rounds perdidos. Pesan en el ranking de personajes y series (pedido del usuario; pesos elegidos por mí en `PESOS`: Beast 18, rounds 10, partidos 4, mes 6, fecha 2; se calculan con `premiosRanking`, no se guardan). No dan plata; los premiados de la temporada son bombas del mercado. Se calculan desde `lp`.

**Noticias** (pedido del usuario, `web/lobby/noticias.js`): entre fecha y fecha, titulares de la última fecha (ganar con un solo personaje, pecheadas, fuertes sin ganar, lesiones, puntero). Se calculan desde `lp`; textos inofensivos.

**El usuario no tiene club** (pedido suyo, reemplaza a la idea de ser socio de Central): es solo el presidente de la liga. Rosario Central lo maneja Belloso como cualquier otro; el usuario autoriza o rechaza operaciones.

**Liga con amigos, de 2 a 8** (pedido del usuario, `web/lobby/duo.js`, menú LIGA CON UN AMIGO, único modo online; la Liga solo se sigue jugando como siempre, ahí es presidente): invitación por link (`?liga=código`), estado en `salas/<código>` (JSON, transacción). **El invitado no elige club** (pedido del usuario): le sale sorteado uno de Primera, también con la liga empezada (`unirse`, `tomarClub`). El cooperativo en un mismo club quedó solo en ligas viejas. En las tablas y equipos se marca de quién es cada club (`quienEs`). **En solitario** (pedido del usuario): TORNEO → LIGA CON MI CLUB, se elige un club de Primera (`sala.solo`, mismo motor que con amigos); la otra opción es la Liga como presidente. En este modo no son presidentes: los demás clubes resuelven solos. Mercado de 15 días (`DIAS_DUO`), "siguiente día" lo aprietan todos. Fichar: investigar → al día siguiente cómo está → al segundo el precio → negociar → contrato (sueldo, lugar, 1–3 temporadas; `liga.js` sección pases; el valor que pone cada presidente es secreto; por un ídolo también se puede ofertar, a ciegas, y lo sueltan por 2 a 3 veces su valor, `precioIdolo`, pedido del usuario). Los clubes del juego ofrecen de vez en cuando por los jugadores de las personas (pedido del usuario; `ofertaSorpresa`, `CHANCE_OFERTA` 25 % por día y club). Al pedir más por uno propio suben 20–40 % y la oferta sigue (pedido del usuario: ni siempre no ni abuso, `pedirMas`). Lista de «en venta» (pedido del usuario, `liga.js` `enVenta`): cada persona marca los suyos en Mi plantel y los clubes del juego arman la suya (suplentes y algún titular); por uno que un club del juego no puso en venta no se negocia (ídolos: solo oferta a ciegas). Cada persona le pone precio a los suyos en Mi plantel (`mk.precios`, los clubes del juego no ofrecen menos; pedido del usuario). Por un libre se puede ofrecer menos (pedido del usuario, `minimoLibre`: secreto, 75–95 %). A un ídolo también se le pide préstamo a ciegas (pedido del usuario, `prestamoIdolo`). La opción de compra la propone la persona, con un mínimo secreto (pedido del usuario, `minimaOpcion`). Hay préstamos por una temporada (15 % del precio, `pedirPrestamo`; los libres no se prestan). Las ofertas entre amigos admiten contraofertas sin límite (`contraofertar`, pedido del usuario). Pestaña MOVIMIENTOS DEL MERCADO con consultas, compras y bombazos de todos. La pelea se ve siempre en el motor (pedido del usuario), como en los otros modos: "Ver combate" o "Simular" (máxima velocidad, sin sonido). Con la mitad o más (desde 2 integrantes) se puede **seguir sin los que faltan** (pedido del usuario; `seguirSin`, `atender`: se rechaza lo que espera respuesta del ausente, sus partidos se simulan). Fase `pelea`: se juegan los partidos con personas (`-seed`, igual en todos los celulares; vale el primer resultado); los demás se simulan al cerrar la fecha. Cada uno sube la fecha a su ranking (`tipo: duo`). El invitado nuevo pasa a `users/<uid>/mundo` y lo suyo va en `mundos/<uid>/` (ranking de cero); quien ya armó torneos propios NO se cambia (si no, parece que se le borraron los datos).

**Inyección de plata** (pedido del usuario, `duo.js` `INYECCION`): cada persona puede pedir 200 monedas en un mercado, una vez por temporada (`s.iny`). Se devuelve sin interés en cuotas junto con cada cobro de sueldos, repartida entre los que queden (`liga.js` `devuelto`, `e.iny`). Los clubes del juego no la usan.

**Ofertas disputadas** (pedido del usuario, `liga.js` `mk.pujas`/`resolverPujas`): con 2 o más personas el contrato no se firma en el acto, queda ofrecido hasta que pase el día; los demás lo ven, pueden negociar en el momento y lo ganan si pase + sueldo suman más.

**Botón CAMBIO** (pedido del usuario; `web/lobby/cambios.js`, motor `engine/src/cambios.go`): en el 5 contra 5 de la liga con amigos, mirando tu partido la primera vez, se cambia el orden de los que faltan y entra gente del banco. Desde el 31/12 (fechas con `t.banco3`; las ya armadas siguen con 1 suplente automático y 1 cambio) cada persona elige antes de cada partido **3 suplentes** (`elegirBanco`; si no elige, van los mejores) y puede hacer **hasta 2 cambios**. Se aplica al terminar el duelo en curso. No está en «Simular» ni en repeticiones; los clubes del juego no lo usan. La repetición se reproduce con `-cambios`. El motor admite 12 números de jugador: del `-p13` en adelante `main.lua` no les asigna `setCom` (si se toca, probar con el motor real y 3 suplentes).

**Los 5** se guardan solos al completar la selección (pedido del usuario: que no juegue uno que no eligió).

**Acuerdos de palabra** (pedido del usuario, `duo.js` `contactar`, `liga.js` `abrirPalabra`): fuera del mercado se apalabra hasta 3 jugadores (`s.acuerdos`); al abrir el mercado quedan reservados (`mk.reservados`) y como negocio adelantado.

**Renovar** (pedido del usuario, `porVencer`/`renovar`): al que está en su última temporada se le firma contrato nuevo desde Mi plantel, por lo que pide.

El que llega en un mercado no se vende ni se presta hasta el siguiente (`recienLlegado`, pedido del usuario; rescindirlo sí se puede).

**Sueldos atrasados** (pedido del usuario, solo clubes con persona; `liga.js` `deudas`/`impagos`): si la caja no alcanza, se les debe primero a los de sueldo más alto; a cada uno hasta 3 sueldos, con más no entrena ni juega hasta que entre plata. Sin 5 disponibles juegan infiltrados.

**Rescindir** un contrato cuesta cuatro sueldos del jugador (`SUELDOS_RESCISION`) (pedido del usuario, `liga.js` `rescision`); vale para todos, también cuando se libera a uno para hacer lugar.

**Varias ligas** (pedido del usuario; se borran desde «Tus ligas», y si es el que la creó se borra para todos): se guardan todas en `localStorage` (`mugen-ligas-duo`, hasta 10) y en el respaldo; «Mis ligas · crear otra» no abandona la actual.

**Cuenta** (pedido del usuario: no perder datos): la sesión es anónima; "Guardar con Google" la vincula (`linkWithPopup`, mismo uid). Nunca cambiar de cuenta sin avisar. El torneo en curso y el código de la liga se copian en `respaldo/<uid>`; cualquier dato nuevo del jugador que viva en `localStorage` tiene que sumarse ahí. Google ya está habilitado en Firebase y `mugen-online.pages.dev` autorizado.

**Amigos** (pedido del usuario): menú AMIGOS; cada uno tiene un código (`codigos/`), al agregarlo quedan los dos en `amigos/<uid>`; desde la sala se invita (`invitaciones/`) y al invitado le aparece en su menú.

**Cansancio, lesiones y rendimiento** (pedido del usuario, solo Liga Shonen): cada partido encima = 1 tier menos (acumula) y cada fecha sin jugar le saca uno (con 2 encima necesita 2 fechas). Con 3 encima (`MAX_SEGUIDOS`), si juega se lesiona seguro. Tier Z vale 350 como mínimo (`BASE_Z`). Riesgo de lesión `riesgoLesion` (3 % + 5 % por partido encima, tope 40 %), gravedad 1–5 (`PROB_GRAVEDAD`) = 2·g fechas afuera. "Mal momento" y "en alza" ya no cambian el tier (solo pesan en el mercado): subir o bajar es permanente (ver "Tiers por rendimiento"). Con 5+ peleas y 4/5 derrotas el club puede rescindirlo en el próximo mercado. Cada club elige sus 5 según la importancia del partido (`alineaciones`; pedido del usuario: que no los revienten): en los importantes van titulares e ídolos (salvo que se lesionen seguro), en los demás descansan los que vienen jugando, y si el rival es flojo además guardan 2 figuras. La pestaña PARTIDO muestra la previa de los dos equipos (`vFicha`) y el partido jugado duelo por duelo. Si no llega a 5 sanos, el lesionado juega infiltrado (-3 tiers). Los tiers 6–10 de tiers.json existen para esto; el motor los recibe con `-tier1/-tier2`. El capitán ya no es titular obligado en la Liga Shonen.

**Descanso obligatorio** (pedido del usuario, 31/12, solo Liga Shonen; `liga.js` `sinDescanso`, `estadoJugadores`): como mucho 3 fechas seguidas; tier Z, hasta 2 seguidas y nunca 3. El que igual pelea queda suspendido 3 fechas por cada rival que volteó (`sa`/`sb` en la pelea, `campeonato.js` `castigo`; si no voltea a nadie no hay castigo). Los clubes del juego no lo rompen salvo que no les queden 5; a las personas se les avisa y pueden arriesgar. Rige para las fechas armadas desde el cambio.

## Capitanes (Liga Regional y Liga Shonen)

Pedido del usuario. Regional: protagonista o co-protagonista, el de más tier (`web/lobby/capitanes.js`, `PROTAGONISTAS`: **al agregar una serie, anotarla**); siempre entra en el plantel. Liga Shonen: el más longevo del club (`desde`), después ídolo, después el que más gana. Capitán: gana = 4 puntos; pierde = 0; empate (1-1 desempatado) y pierde = 1. Con 1 o 2 personajes la regla vale una vez por vuelta (`cuentaCapitan`). En la pelea queda `cp` (1 = `a`, 2 = `b`) y `em`; las jugadas antes no cambian. En el ranking: `capv` (+1) y `spd`. En el Mundial no hay capitanes.

**Bombas del mercado** (pedido del usuario): `liga.js` `bombas()` = Poder Dorado, Corona, más victorias y participaciones de la última entrega + el último campeón de cada torneo. Valen +30 %, todos las quieren, se anuncian con 💣.

## Mundial de Animes

El Regional es la clasificación (pedido del usuario; reemplaza al Dorado, lo que se diga del Dorado arriba ya no se juega). Selección = plantel de 5 del anime en la Liga. 2 primeros por región directo (36) + repechaje de los 18 terceros (6 zonas de 3, pasan 2) = 48; 12 grupos, pasan 2 + 8 mejores terceros; 16avos a final y tercer puesto. 9 jornadas `torneos/mundial<e>j<1..9>` (`web/lobby/mundial.js`), una por torneo normal; recién después arranca la edición siguiente del Regional. Peleas: +3/+2/+1 como el Regional. Campeón: +22 en el ranking de series.

## Etiquetas de series

A los 16 torneos y cada 20 (36, 56…) `web/lobby/etiquetas.js` le pone a cada serie con 4+ participaciones: con aura, pecho frío, hueso duro, de paseo o ninguna. Desde el segundo corte se juzga solo el tramo desde el anterior y se muestra si limpió la imagen, mejoró, empeoró o sigue igual. Se guardan una vez en `etiquetas/t<corte>` y no suman nada. Aparte, `etiquetas.js` (`insignias`) muestra al momento Gigante, Diminuto, Eterno segundo y "El mejor de la N.ª región" (solo la serie campeona de esa región en la última Liga terminada; nunca el que va puntero).

## Menú

TORNEO (continuar, y la pantalla "Nuevo torneo" con todos: cada uno habilitado solo cuando toca y nunca con otro en curso; el NORMAL va último: bloqueado mientras haya otro listo para jugar, pedido del usuario, `otrosPendientes`), ENTREGA DE PREMIOS (siempre visible; apagada hasta que toque), PERSONAJES (galería), RANKING, NOVEDADES y CONFIGURACIÓN.

## Personajes sin trampas (pedido del usuario, 02/01/2027)

Lo único que pide de los personajes es que no tengan trampas; si ganan o pierden da igual (no debilitar a uno solo porque gana mucho). Al agregar o revisar un personaje, buscar y apagar: no poder morir (`noko`), muerte instantánea, invencibilidad o teletransporte permanentes de la IA, curación o daño extra escondidos, golpes imposibles de bloquear y trampas del autor que se activan al cambiar sus estadísticas (`const(data.*) != ...`).
