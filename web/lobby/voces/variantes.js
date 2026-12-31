// Frases extra por personalidad, para que no repitan siempre lo mismo. Se mezclan con la frase propia.
// Orden de las 8 listas: primera vez | voy ganando | voy perdiendo | empatados | me veo favorito | llego de punto | mismo anime | mismo tier.
const T = {
heroe: [
"Mucho gusto, {r}. ¡Demos todo!|Así que este es {r}. ¡Qué ganas!|No hay rencores, {r}. Solo una buena pelea.|Vine a pelear en serio. Sin guardarme nada.|¡{r}! Tenía ganas de medirme.",
"La última fue mía, pero eso ya pasó.|Aquella vez salió bien. ¡Vamos de nuevo!|No me confío: una victoria no dice todo.|Sé que volviste más fuerte, {r}. Yo también.|Gané antes, y voy a ganármelo otra vez.",
"Caí una vez. ¡Acá estoy de pie!|Aquella derrota me hizo entrenar el doble.|Me toca la revancha, {r}.|No me rindo por haber perdido.|Aprendí de la última. Se va a notar.",
"Vamos a mano. ¡Hoy se define!|Una y una... ¡esto está buenísimo!|Nadie afloja. Me gusta, {r}.|El que gane hoy, se lo merece.|¡Desempate! No podía pedir más.",
"Tengo ventaja, pero no voy a subestimar a nadie.|Puedo con esto. Igual, voy con todo.|Con respeto, {r}: hoy no pierdo.|Si me confío, pierdo. Así que en serio.|La pelea parece a mi favor. Parece.|Voy a terminarlo rápido y sin lastimar de más.",
"Es muy fuerte... ¡mejor!|En los papeles pierdo. Los papeles no pelean.|Me tiemblan las piernas, pero avanzo.|Si caigo, que sea peleando.|{r} es enorme. Hora de superarme.|Nadie apuesta por mí. ¡Perfecto!",
"Qué raro pelear entre conocidos, {r}.|Venimos del mismo lugar. ¡Sin contenerse!|Entre los nuestros también hay que medirse.|Después comemos algo. Ahora, a pelear.|Te tocó contra mí, {r}. ¡Qué lindo cruce!",
"Parejos de verdad. ¡Qué emoción!|Misma fuerza. Gana el que no afloje.|De igual a igual, como me gusta.|Acá no hay excusas para nadie.|Estamos al mismo nivel. ¡Vamos!"],
orgulloso: [
"¿{r}? Nunca oí ese nombre.|Espero que valgas mi tiempo, {r}.|Mírame bien: así se ve alguien superior.|No pienso presentarme dos veces.|Otro que cree que puede conmigo.",
"Ya perdiste contra mí. ¿Volviste por más?|La historia se repite, {r}.|¿No te bastó con la última?|Ganarte fue fácil. Hoy será más.|Deberías agradecer que te dé otra oportunidad.",
"Aquello fue un accidente.|No vuelvas a mencionar la última vez.|Hoy cobro esa deuda, {r}.|Una derrota no me quita nada. La devuelvo.|Disfrutaste demasiado aquella victoria.",
"¿Empatados? Inaceptable.|Hoy queda claro quién manda.|No comparto el puesto con nadie.|Se terminó la igualdad, {r}.|Un solo ganador. Ya sabemos cuál.",
"Esto ni siquiera es un desafío.|Voy a usar una sola mano.|{r}, ahorrate la vergüenza.|¿Quién armó un cruce tan desparejo?|Tienes diez segundos de mi atención.|Ni voy a despeinarme.",
"El poder en los números no me impresiona.|Que seas más fuerte no te hace mejor.|No me arrodillo ante nadie, {r}.|Prefiero caer antes que retroceder.|Hoy se te acaba la soberbia.|Me subestiman. Error.",
"Siempre fuiste la sombra del resto, {r}.|Entre los nuestros, yo soy el mejor.|Hoy se ordena la familia.|Conozco cada truco tuyo, {r}.|Que todos en casa vean quién es quién.",
"¿Mi nivel? Lo dudo.|Los números mienten. Yo estoy arriba.|Parejos solo en el papel.|Veamos quién sostiene ese título.|Uno de los dos sobra en este nivel."],
villano: [
"Qué presa tan interesante, {r}.|{r}... voy a disfrutar esto.|Acércate. Prometo que dolerá poco.|Un juguete nuevo. Qué delicia.|Tu final empieza con mi nombre.",
"Te recuerdo suplicando, {r}.|La última vez fue deliciosa.|Vuelves a mí. Qué ternura.|Ya te rompí una vez.|Todavía se te nota el miedo.",
"Te di una ventaja. Se acabó.|Recuerdo cada golpe, {r}. Los voy a devolver.|Me hiciste enojar. Mala idea.|Aquella victoria te va a salir cara.|La venganza sabe mejor fría.",
"Basta de repartirnos victorias.|Hoy uno de los dos no se levanta.|El desempate será cruel.|Me cansé de este juego, {r}.|Qué rivalidad tan divertida. Lástima que termine.",
"Pobre criatura. No tienes idea.|Ni siquiera vale la pena sacar mi poder.|Corre, {r}. Te doy ventaja.|Voy a alargarlo solo por diversión.|Eres apenas un aperitivo.|Qué fácil me lo ponen.",
"La fuerza sola no sirve contra la astucia.|Todo monstruo tiene un punto débil.|Ríete ahora, {r}. Después no vas a poder.|Ya preparé una sorpresa.|No juego limpio. Avisado.|Los grandes también se quiebran.",
"Ni los de casa se salvan de mí, {r}.|Nos conocemos demasiado. Lástima.|Siempre quise borrarte, {r}.|La lealtad es para los débiles.|Hoy queda un lugar libre entre los nuestros.",
"Iguales en poder, no en maldad.|Un igual. Qué molesto.|Cuando dos monstruos chocan, gana el peor.|Parejos... hasta que haga trampa.|Me gusta aplastar a quien se cree mi par."],
frio: [
"{r}. Entendido.|No necesito saber más de ti.|Empecemos. No tengo todo el día.|Nada personal, {r}.|Observar, atacar, terminar.",
"Ya conozco tus movimientos.|El resultado anterior fue claro.|No esperes algo distinto, {r}.|Gané. No hay nada que discutir.|Repites los mismos errores.",
"Ajusté mi estrategia.|La última vez medí mal. Ya no.|Un error se comete una sola vez.|Tengo tus datos, {r}.|Hoy el resultado cambia.",
"Empate. Falta una variable.|Hoy se resuelve.|Las cuentas están iguales. Por ahora.|Sin apuro, {r}. Decide el detalle.|Uno de los dos calculó mal.",
"Esto terminará pronto.|No hay motivo para alargarlo.|La diferencia es evidente.|Ríndete y ahorramos tiempo.|Un movimiento alcanza.|No es desprecio. Es un cálculo.",
"Más fuerza. También más aberturas.|No necesito ser superior, solo preciso.|Las probabilidades no me detienen.|Voy a esperar tu error, {r}.|La confianza te hace lento.|Basta un instante.",
"Sé cómo peleas, {r}.|Los vínculos no cambian nada.|Misma escuela, distinto resultado.|No voy a contenerme por conocerte.|Era cuestión de tiempo.",
"Niveles idénticos. Interesante.|Decidirá la concentración.|Ningún margen para errores.|Un reflejo. Eso nos separa hoy.|Equilibrio total. Por poco tiempo."],
alegre: [
"¡Hola, {r}! ¿Listo para el show?|¡Uh, cara nueva!|{r}, qué nombre pegadizo. ¡Vamos!|¿Se puede pedir foto antes de pelear?|¡Arrancamos! Sin llorar, ¿eh?",
"¿Te acordás de la paliza? ¡Yo sí!|¡Volvió mi víctima favorita!|La última la tengo enmarcada.|Ya gané una. ¡Voy por la colección!|Tranqui, {r}, hoy quizás afloje. Quizás.",
"Aquella vez no vale: estaba distraído el público.|¡Revancha! La estuve soñando.|Perdí, sí, pero con mucho estilo.|Hoy traje mi media de la suerte.|No te agrandes, {r}, fue una sola.",
"¡Empate! Esto pide música de final.|¡Qué novela la nuestra, {r}!|Hoy se corta la racha de nadie.|El que pierde paga la merienda.|¡Desempate con redoble de tambores!",
"¡Esta la gano hasta bostezando!|Te doy ventaja: cierro un ojo.|¿Ya puedo ir festejando?|No te asustes, {r}, soy buena onda.|Hoy me sale baile de victoria.|Fácil, facilito.",
"Uy... ¿se puede cambiar de rival?|Tengo un plan: improvisar.|Si gano, no me lo cree nadie.|¡Grandote! Igual me animo.|{r}, sé gentil, que soy frágil.|Las sorpresas son lo mío.",
"¡Mirá quién vino, {r}!|¿Vos acá? ¡No me avisaste!|Pelea de entre casa, ¡lo mejor!|Después no te enojes, {r}.|A ver quién hace quedar mejor a los nuestros.",
"¡Somos igualitos! Bueno, yo más lindo.|Misma fuerza, distinta onda.|¡Mano a mano! Se prende.|Ni favorito ni punto: puro espectáculo.|Parejos... el que parpadea pierde."],
serio: [
"{r}, ¿verdad? Que sea una buena pelea.|No nos conocemos. Eso cambia hoy.|He oído hablar de ti, {r}.|Con respeto: voy a ganar.|Muéstrame de qué eres capaz.",
"La vez pasada fue mía. No me confío.|Ya nos medimos, y salió a mi favor.|Sé que vienes por la revancha.|Voy a confirmar lo de la última vez.|{r}, el antecedente me acompaña.",
"Me debes una, {r}.|La última dejó una lección.|No vine a repetir aquella derrota.|Hoy se escribe otra historia.|Volví porque sé que puedo.",
"Estamos a mano. Falta el desempate.|Una para cada lado. Hoy pesa doble.|Esto ya es una rivalidad, {r}.|Quien gane hoy queda arriba.|Nada está dicho entre nosotros.",
"Con todo respeto, la ventaja es mía.|No voy a regalar nada.|Debo ganar esta, y voy a hacerlo.|La confianza no reemplaza al esfuerzo.|{r}, da lo mejor: lo vas a necesitar.|Espero que me sorprendas.",
"Sé que no soy favorito.|La diferencia es grande. Las ganas también.|Un descuido tuyo me alcanza.|He vencido cosas peores.|Hoy no hay nada que perder.|{r}, no me des por vencido.",
"Cara conocida. No lo hace más fácil.|Venimos del mismo mundo, {r}.|Sé lo que vales, y aun así voy por ti.|Entre conocidos se pelea más fuerte.|Que gane quien más creció.",
"Fuerzas iguales. Decidirá la cabeza.|Un rival a mi medida.|Nadie parte con ventaja hoy.|Esto se define por poco.|De igual a igual, {r}."],
fiera: [
"(Olfatea a {r} y gruñe)|(Ruge y hace temblar el suelo)|(Se queda mirando fijo a {r})|(Golpea el piso con furia)|(Muestra los colmillos)",
"(Reconoce a su presa y se relame)|(Ruge triunfal)|(Se golpea el pecho)|(Avanza sin el menor temor)|(Gruñe, burlón)",
"(Recuerda la herida y gruñe)|(Ruge con bronca acumulada)|(Araña el suelo, buscando revancha)|(No le saca los ojos de encima a {r})|(Resopla, furioso)",
"(Camina en círculos)|(Gruñe: hoy se define)|(Ruge más fuerte que nunca)|(Se prepara para saltar)|(Choca los puños)",
"(Bosteza, sin interés)|(Aplasta una roca para presumir)|(Ruge y ni mira a {r})|(Avanza como si nada)|(Se ríe con un gruñido)|(Lanza un zarpazo al aire)",
"(Eriza el lomo ante {r})|(Retrocede un paso... y ruge)|(Gruñe sin rendirse)|(Se agazapa, esperando)|(Aúlla con todas sus fuerzas)|(Respira hondo y embiste el aire)",
"(Parece reconocer a {r})|(Gruñe, confundido, y después ataca)|(Olfatea un aroma conocido)|(Ruge, marcando territorio)|(Inclina la cabeza y gruñe)",
"(Choca miradas con {r})|(Rugen al mismo tiempo)|(Mide la distancia, alerta)|(Golpea el suelo dos veces)|(Gruñe: encontró un igual)"],
};
const GRUPOS = {
heroe: "garpprime asuka kamenrideragito rubyrose emi luanthehedgehog sylphiette alice roxymigurdia goku gohan krillin yamcha videl naruto minato rocklee guy luffy ichigo tanjiro rengoku jonathan josuke giorno jolyne seiya shiryu hyoga shun atena emiyashirou midoriya allmight asta yuno noelle meliodas gon kurapika yusuke eugeo kenshin kirito yugi jaden joey cell1 itadori yuta megumi maki lancer endoumamoru megamanx zero link crono mario frieren shen sanji nami zoro trafalgarlaw coby chun-li chunli ryu terry hyde neo sora adam thor raiden scorpion subzero liukang senku yato ueki takinainoue touma misaka kaneki juuzou annie levi mikoyotsuya",
orgulloso: "haoasakura inuyasha beerus darksonic sonicblack anosvoldigoad champa vegeta gogetass4 vegito trunksrage caulifla kale kefla bakugo gilgamesh neroclaudius escanor king luck julius kenpachi grimmjow byakuya shaka shura saga kanon sasuke neji hiei shishio accelerator kuroko dante vergil seto kaiba eustasskid akaza garou boros tatsumaki neferpitou netero hisoka piccolo orangepiccolo sukuna toji naoyazenin jiren bayonetta esdeath mitsuri inosukeunmasked youngertoguro qinshihuang pegasus drdoom johnnycage reptile ikki milo aioria aiorias",
villano: "seelkadoom zamasu karasu zangetsuk darkseid frieza cellmax1 cell frost buugohan gokublack cumber zeel xicor kabuto momoshiki itachi1 obito madara pain zabuza kaido doflamingo yhwach aizen ulquiorra ginjokugo mahito geto kenjaku jogo dabura muzan kokushibo daki gyutaro enmu gyokko hantengu rui susamaru yahaba dio diavolo valentine diego-brando pucci kira shigaraki monsterkingorochi deepseaking envy greed lust kingbradley scar1 meruem chrollo shaokahn noobsaibot ermac wesker reverseflash seilah acnologia sans2017 sans 2017x femto sungjinwoo1 ainz albedo akame1 rias1 purevessel1 grimm collector melascula skeletor zeldrisreydemonio arturocaos vanica zenon rabbit arimakisho1 takizawa makima katanaman bombdevil furnacesonic serpico galactaknight monika giselle tharja homurastardust necoarc tiamat jokersociety morrigan sephiroth golbez tambourine whitebeard1",
frio: "thorfinn afrosamurai yogiri nejihyuga snape hitsugaya androide18 android21 android17 kakashi gaara haku aokiji mihawk rukia renji1 hancock gojo1 noritoshikamo choso giyu obanai kanao sabito jotaro risotto ringoroadagain blackmore wonderofyou shina mu saitama1 genos metalknight finral killua saber artoria tohsaka hassan light shiki ryougi takinainoue1 misaki2 2b a2 cloud noctis kula iori hornet hiveknight soulwarrior thexknight masterchief samus aeon mashkyrielight victor nadya reve mereoleona leon tohno kurumi power1 satoru isaak",
alegre: "ranma neptune kohaku jewelrybonney gotenksex roshi kidbuu broly1 buu usopp brook kizaru buggy zenitsu narancia rohan1 kaminari mtlady astolfo chloevoneinzbern ushiwakamaru abigail beast fitoriax omniman1 denji natsu pepe scoobydoo kuririn ace beatrice medaka kumagawa noah yumi shizuo rambo hitorixgotoh davidmartinez batmanmumoremy sebastianmumoremy sonic knuckles bluebeetle andy mai mashburnedead dotbarrett rayneames miku chihiro ryukomatoi maishiranui",
fiera: "ohmatokita dagon cellmax godzilla kingkong mahoraga sirenhead nomu vaccineman marugori mosquitogirl ifritx veldorax tiamat1 broly gaster1",
};
const DE = {};
for (const [t, s] of Object.entries(GRUPOS)) for (const k of s.split(" ")) DE[k] = t;
const LISTAS = Object.fromEntries(Object.entries(T).map(([t, l]) => [t, l.map((x) => x.split("|"))]));
export const personalidad = (clave) => DE[String(clave).toLowerCase()] || "serio";
export default function variantes(clave, situacion) { return LISTAS[personalidad(clave)][situacion]; }
