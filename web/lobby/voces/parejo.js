// Frase de cada uno cuando los dos tienen el MISMO tier. Una por línea: clave|frase.
// Las claves son las del ranking; al final, las versiones que hablan distinto (id de la versión).
const TEXTO = `
yogiri|Parejos... igual termina cuando quiera.
karasu|Dos sombras del mismo tamaño.
zamasu|¿Igual que yo? Es una ofensa.
beerus|¿A mi nivel? Interesante, muy interesante.
darksonic|Parejos. Entonces gana el más oscuro.
asuka|¡Estamos parejas las fuerzas! ¡Vamos!
goku|¡Estamos al mismo nivel, {r}! ¡Qué emoción!
vegeta|¿A mi altura, tú? Lo veremos.
gohan|Tenemos la misma fuerza, {r}. Peleemos con respeto.
trunksrage|Parejos... no puedo desperdiciar ni un golpe.
gotenksex|¿Igual que Gotenks? ¡Imposible! ¡Hagamos la prueba!
gogetass4|Mismo nivel en números. En estilo, no.
vegito|¿Empatados en poder? Por fin algo divertido.
krillin|Uf, estamos parejos. ¡Esta vez tengo chance!
yamcha|¡De igual a igual! Hoy no termino en el piso.
roshi|Jo, jo. Parejos en fuerza; en años te gano.
androide18|Estamos iguales. Yo no me canso, ¿y tú?
android21|Del mismo tamaño que mi apetito, {r}.
frieza|¿Mi igual? Qué insulto tan gracioso.
frost|Parejos... qué suerte que sé hacer trampa.
cellmax|¡GRRRAH... GRAAAH!
kidbuu|¡Hi hi! ¡Igual, igual!
buugohan|Tu fuerza y la mía son parecidas. La quiero.
janemba|Je... iguales... romper.
broly|Fuerte... como yo... ¡Mejor!
kale|E-estamos iguales... no sé si eso es bueno.
caulifla|¡Mismo nivel! ¡Así da gusto!
kefla|¿Parejos? ¡Entonces subo la apuesta!
hit|Fuerzas iguales. Decide un instante.
gokublack|Un mortal a mi altura... debo corregirlo.
bardocklmt|Parejos. Gana el que aguante más.
raditz|El contador marca lo mismo... ¿estará roto?
cumber|Una presa de mi tamaño. Delicioso.
zeel|Valores idénticos. Experimento interesante.
videl|¿Parejos? Entonces gana la que entrena más.
orangepiccolo|Misma fuerza. Veamos quién piensa mejor.
xicor|Equivalencia detectada. Será temporal.
naruto|¡Estamos parejos! ¡El que se rinda pierde!
sasuke|Mismo nivel. No significa que me interese.
kakashi|Parejos, eh... voy a tener que guardar el libro.
sakura|De igual a igual. ¡Sin excusas!
minato|Estamos a la par. Será cuestión de velocidad.
itachi|Somos iguales en fuerza. No en lo que vemos.
obito|Igual de fuertes... e igual de vacíos.
madara|Un par. Por fin alguien que no aburre.
pain|Compartimos fuerza. Compartirás mi dolor.
gaara|Estamos a la par. Mi arena inclina la balanza.
rocklee|¡Mismo nivel! ¡Mil patadas para desempatar!
guy|¡Una rivalidad pareja! ¡Qué juventud!
boruto|Mismo nivel... buena, así se pone divertido.
momoshiki|No existe igual para mí. Lo demostraré.
kabuto|Tus datos y los míos empatan. Tengo un truco.
zabuza|A mi altura, dices. En la niebla nadie lo está.
haku|Somos parejos... no podré contenerme.
dosu|Misma fuerza. Mi sonido hará la diferencia.
zaku|¿Iguales? ¡Te voy a mostrar que no!
kintsuchi|Parejos, pero yo peino mejor.
sakonukon|Iguales uno a uno. Pero somos dos.
jirobo|Parejos... tu chakra me va a engordar la ventaja.
kidomaru|Partida equilibrada. Las mejores para jugar.
tayuya|¿Iguales? Cerrá la boca y peleá, basura.
hinatakid|S-somos parejos... voy a esforzarme.
inokid|¿Parejos? Yo al menos combino mejor.
sasorinp|Del mismo calibre. No alargues esto.
luffy|¡Estamos iguales! ¡Entonces gano yo!
zoro|Mismo nivel. Buen acero para afilarme.
sanji|Parejos, eh. Dejame apagar el cigarrillo.
nami|¿Iguales? Entonces repartimos el premio, ¿no?
robin|Estamos a la par. Qué combate tan entretenido.
kizaru|Ooh~ parejitos. Qué problema, ¿no?
aokiji|Mismo nivel... qué flojera esforzarse.
mihawk|Un igual. Hace años que no veía uno.
shanks|Parejos. Entonces peleamos en serio.
roger|¡Wahaha! ¡De igual a igual, qué maravilla!
kaido|¿Tan fuerte como yo? Uorororo, demostralo.
doflamingo|Fufufu... parejos, pero yo muevo los hilos.
katakuri|Misma fuerza. Yo veo un segundo antes.
trafalgarlaw|Estamos parejos. Decide la estrategia.
hancock|¿Igual a mí? Nadie iguala mi belleza.
izo|A la par. Entonces decide el pulso.
monet|Parejos... te voy a enfriar de a poco.
arlong|¿Un humano igual que yo? ¡Jamás!
ichigo|Estamos igualados. Voy con todo desde el arranque.
rukia|Fuerzas parejas. Gana quien no dude.
byakuya|Que los números coincidan no nos hace iguales.
renji|¡Mismo nivel! ¡Ahora sí, a romperse!
kenpachi|¡Parejos! ¡Esto es lo que me gusta!
grimmjow|¿Igual que yo? Te voy a sacar esa idea.
ulquiorra|La igualdad es una ilusión tuya.
aizen|¿Crees que estamos parejos? Eso es lo que te muestro.
yhwach|Iguales hoy. En el futuro que veo, no.
ichibei|Hohoho, pesamos lo mismo. Cuidá tu nombre.
halibel|Somos pares. Pelearé sin subestimarte.
rangiku|Parejos... ¿y si lo dejamos en empate y vamos a tomar algo?
lisa|Mismo nivel. Apurate, que quiero seguir leyendo.
ginjokugo|Fuerzas parecidas... la tuya me vendría justa.
maskdemasculine|¡Un rival a mi altura! ¡Más aplausos!
lille|Que seamos pares no te deja tocarme.
gojo|¿Parejos? Qué lindo que lo creas.
sukuna|¿Mi igual? Vas a pagar por pensarlo.
itadori|Estamos parejos. No pienso aflojar.
mahito|¡Del mismo tamaño! ¿Cambiamos de forma?
geto|Un par. Sería una lástima desperdiciarte.
toji|Mismo nivel. Gana el que cobra.
yuta|Parejos... Rika, vamos a necesitar ayuda.
mahoraga|... (la rueda espera para adaptarse)
megumi|Estamos iguales. Todavía tengo una carta.
maki|Iguales, y sin energía maldita. Pensalo.
inumaki|Salmón, salmón.
nanami|Fuerzas equivalentes. Podría implicar horas extra.
nobaramodulo|¿Parejos? ¡Entonces gana la más linda!
jogo|¡¿Igualarme un humano?! ¡Te reduzco a cenizas!
naoyazenin|¿Ponerte a mi altura? Qué falta de modales.
ryuishigori|Parejos. Perfecto para un postre.
agito|(Gruñe: reconoce a un igual)
hakari|¡Cincuenta y cincuenta! ¡Me encanta apostar!
yukitsukumo|Estamos a la par. Contestá bien y lo disfruto.
meimei|Rival parejo, tarifa media.
dabura|Que un mortal me iguale es una ofensa.
shoko|Parejos... después los remiendo a los dos.
maizenin|Iguales. No me des ventaja, no la quiero.
momonishimiya|Parejos, pero yo vuelo.
tanjiro|Estamos igualados. ¡Daré un paso más!
zenitsu|¡¿Parejos?! ¡Entonces me puedo morir igual!
giyu|Somos iguales. No. Terminemos.
rengoku|¡Fuerzas parejas! ¡Gana el corazón más ardiente!
mitsuri|¡Estamos iguales! ¡Qué parejita de rivales!
obanai|Parejos. Igual me caés mal.
kanae|Estamos a la par. Ojalá quede en amistad.
kanao|(Lanza la moneda para desempatar)
sabito|Mismo nivel. Un hombre no retrocede.
makomo|Somos parejos. Quien respire mejor, gana.
urokodaki|Fuerzas iguales. La disciplina decide.
inosukeunmasked|¡¿Igual que yo?! ¡Imposible! ¡Cabezazo!
murata|¿Parejos? ¡Por fin alguien de mi nivel!
muzan|¿Te comparas conmigo? Imperdonable.
kokushibo|Filos parejos... interesante.
akaza|¡Somos iguales! ¡Volvete demonio y sigamos!
daki|¿Igual que yo? Vos no sos ni linda.
gyutaro|Parejos... qué envidia que no seas más débil.
rui|Estamos iguales. Podrías ser mi hermano mayor.
enmu|Parejos despiertos. Dormido, no.
nakime|(Un acorde seco: el terreno se iguala)
gyokko|Parejos en fuerza, nunca en arte, hyo.
hantengu|¡Igual de fuerte que yo! ¡Qué terror!
susamaru|¡Parejos! ¡El juego va a durar!
yahaba|Iguales... qué desagradable coincidencia.
jotaro|Parejos. Yare yare, va a llevar un rato.
dio|¿Igual a DIO? ¡MUDA!
jonathan|Estamos a la par. Que sea un duelo limpio.
josuke|Parejos, ¿eh? Cuidá lo que decís del peinado.
giorno|Fuerzas iguales. La mía tiene un sueño.
diavolo|Iguales solo hasta que borre el tiempo.
jolyne|Mismo nivel. Yo estiro el hilo.
johnny|Parejos. Entonces gana el que no se detiene.
valentine|Somos pares; la providencia está conmigo.
diego-brando|¿Parejos? Siempre llego primero igual.
pucci|Que seamos iguales también es gravedad.
kira|Un rival parejo llama demasiado la atención.
kakyoin|Estamos a la par. Mi esmeralda desempata.
narancia|¡¿Iguales?! ¡Ni en pedo, mirá!
rohan|Parejos... excelente material para mi manga.
risotto|Mismo nivel. No me vas a ver venir.
oldjoseph|Tu siguiente frase es: «¡Estamos parejos!»
ringoroadagain|Iguales en fuerza. Falta ver la resolución.
blackmore|Disculpe, parece que empatamos. Qué molestia.
wonderofyou|Ser mi igual también es una calamidad.
seiya|¡Mismo cosmo! ¡Entonces lo elevo más!
shiryu|Cosmos parejos. Será un combate honorable.
hyoga|Estamos igualados. El frío no duda.
shun|Somos parejos... todavía podemos no pelear.
ikki|Iguales ahora. Yo vuelvo más fuerte.
saga|¿Un par de mi cosmo? Qué osadía.
shaka|Parejos. Aun así mantendré los ojos cerrados.
milo|Misma fuerza. La aguja quince desempata.
aioria|Cosmos iguales. El león no cede.
aiorias|A la par... tu tiempo se acorta igual.
afrodite|Parejos en poder, no en belleza.
shura|Fuerzas iguales. Gana el mejor filo.
aldebaran|¡A la par! ¡Probá moverme!
mu|Estamos iguales. Sería mejor evitar heridas.
isaak|Parejos. El Kraken tira hacia abajo.
shina|De igual a igual. Así se pelea conmigo.
atena|Somos pares. Que la esperanza decida.
orphee|Estamos a la par. Mi melodía inclina todo.
misty|Parejos, y aun así no me vas a tocar.
artoria|Fuerzas parejas. Un duelo digno.
gilgamesh|¿Igual a un rey? Blasfemia.
emiyashirou|Estamos parejos. Puedo forjar la diferencia.
tohsaka|Parejos... guardé mis mejores joyas.
lancer|¡Parejo! ¡Así me gustan las peleas!
neroclaudius|¡Umu! Un igual merece mi mejor función.
mashkyrielight|Niveles parejos. Mi escudo aguantará.
astolfo|¡Estamos iguales! ¡Qué divertido!
medusa|Parejos... no me obligues a mirarte.
hassan|Fuerzas iguales. La sombra desempata.
chloevoneinzbern|Parejitos. Un besito de maná y te paso.
ushiwakamaru|Estamos a la par. ¡Ganaré para mi señor!
abigail|Somos iguales ante la puerta.
tiamat|Aaah... iguales... hijo...
dracoex|Parejos. El dragón todavía no abrió los dos ojos.
midoriya|Estamos parejos según mis notas. ¡Plus Ultra!
bakugo|¡¿Iguales?! ¡No me compares, extra!
todoroki|Mismo nivel. Voy a usar los dos lados.
allmight|¡Parejos! ¡Es hora de superarse!
shigaraki|Mismo nivel... qué juego tan mal balanceado.
kaminari|¡Parejos! Mientras no me quede frito.
mtlady|¿Parejos? Me quedo con el primer plano.
nomu|Grrr... grr.
saitama|¿Estamos iguales? Ojalá sea verdad.
genos|Potencia equivalente. Maximizaré núcleos.
garou|Un héroe de mi nivel. Lo voy a romper.
boros|¿Un igual? ¡Lo busqué toda mi vida!
tatsumaki|¿Igual que yo? Ni en tus sueños, mocoso.
metalbat|¡Parejos! ¡Entonces gana el que tiene más aguante!
metalknight|Prestaciones similares. Actualizo mi robot.
tanktopmaster|¡Parejos! ¡Que decida el poder de la musculosa!
mosquitogirl|Parejos... con un sorbito te paso.
garouhunters|Es tan fuerte como nosotros. ¡Todos a la vez!
vaccineman|Que un humano me iguale confirma la plaga.
homelessemperor|Dios me dio lo mismo que a vos... pero mejor.
deepseaking|¿Igualarme? Con un poco de lluvia se acaba.
marugori|¿Sos grande como yo? ¡Jugamos!
monsterkingorochi|No hay igual para el rey de los monstruos.
kingopm|(Motor King a fondo) ¿P-parejos...?
asta|¡Parejos! ¡No me voy a rendir!
yuno|Estamos a la par. El viento elige.
yami|Parejos. Sobrepasá el límite o perdés.
zenon|Poder equivalente. Irrelevante.
finral|¿Iguales? Bueno... igual puedo escapar.
noelle|¡¿Parejos?! ¡No te creas tanto!
luck|¡Iguales! ¡Va a ser divertidísimo!
julius|¡Magias parejas! ¡Quiero verla de cerca!
vanica|¡Del mismo nivel! ¡Sangramos los dos!
reve|Iguales. Se acabó que me miren de arriba.
mereoleona|¡Parejo! ¡Rugí, que así vale la pena!
meliodas|Parejos, ¿eh? Voy a tener que ponerme serio.
ban|Misma fuerza. Yo no me muero, ojo.
escanor|A la par... por ahora. Falta el mediodía.
king|Parejos... Chastiefol, no me falles.
gilthunder|De igual a igual, como caballeros.
monspeet|Fuerzas equilibradas. Conservemos la calma.
merlin|Valores idénticos. Excelente experimento.
ludociel|Nadie iguala a la luz.
arturocaos|Parejos. El caos inclina la mesa.
edward-elric|¡Mismo nivel! ¡Y no digas «misma altura»!
alphonseelric|Estamos parejos. Cuidémonos los dos.
roymustang|Parejos. Ojalá no llueva.
armstrong|¡Fuerzas parejas! ¡Admiremos los músculos!
barry|Del mismo peso... ¡qué buen corte!
scar|Iguales. Dios no se equivoca de lado.
izumicurtis|Parejos. Entonces te toca la lección larga.
wrathcurtis|Sos tan fuerte como yo... quiero eso.
envy|¿Iguales? Me pongo tu cara y desempatamos.
gluttony|¿Parejos? ¿Igual te puedo comer?
lust|Estamos a la par. Mis uñas son más largas.
greed|¡Mismo nivel! Entonces quiero lo tuyo.
kingbradley|Parejos en números; mi ojo ve más.
gon|¡Somos igual de fuertes! ¡Qué bueno!
killua|Parejos, eh. Recién ahí me interesa.
kurapika|Fuerzas iguales. Mi cadena tiene condiciones.
hisoka|Mmm~ madura justo a mi altura♠
chrollo|Somos pares. Tu habilidad sería útil.
netero|Hohoho, parejos. Cien manos para desempatar.
meruem|Si me igualas, mereces un nombre.
neferpitou|Nyaa~ parejos, el juego dura más.
yusuke|¡Parejos! ¡Así se arma una buena!
kurama|Fuerzas similares. Gana la astucia.
hiei|Hn. Parejos no es lo mismo que iguales.
kirito|Estamos parejos. Un solo error decide.
eugeo|Somos iguales. Mi rosa azul no se quiebra.
kenshin|Oro... parejos. Que nadie muera, por favor.
shishio|Dos fuertes parejos. Solo queda uno.
guts|Parejos. Peleé contra cosas peores.
femto|La causalidad no conoce empates.
light|Parejos... hasta que sepa tu nombre.
ainz|¿Mismo nivel? (Mejor uso todo, por las dudas.)
akame|Fuerzas iguales. Un corte basta.
betax|Paridad detectada. Protocolo completo.
deltax|¡Presa fuerte como Delta! ¡Mejor caza!
alphax|Estamos a la par. La sombra suma.
cidkagenou|Parejos... momento ideal para fingir que sufro.
sungjinwoo|Mismo rango. Mis sombras hacen número.
ueki|¡Parejos! Entonces gana mi justicia.
mob|Somos igual de fuertes... voy a mantener la calma.
senku|Variables iguales: diez mil millones por ciento ciencia.
yato|¿Parejos? El desempate cuesta cinco yenes.
baki|Misma fuerza. ¡Qué banquete!
rias|Estamos a la par. Con orgullo Gremory.
juuzou|¡Parejitos! ¿Quién corta primero?
kaneki|Estamos iguales... por favor, no me obligues.
nishionishiki|Parejos. Igual te voy a bajar.
ayatokirishima|¿Iguales? No me hagas reír.
rabbit|(La máscara inclina la cabeza, alerta)
arimakisho|Nivel equivalente. Procedo sin reservas.
takizawa|¡Jiji! ¡Del mismo tamaño el bocado!
levi|Parejos. No ensucies el piso con excusas.
annie|Estamos iguales. Me da igual.
tanya|Fuerzas parejas. Qué pésimo para mi ascenso.
rudeus|Parejos... nada de confiarme esta vez.
ifritx|Llamas parejas. La mía no se apaga.
shizux|Somos pares. Seré igual de rápida.
shionx|¡Parejos! ¡Entonces cocino después!
rimuru|Estamos a la par. Qué divertido.
veldorax|¡Kuaaaja! ¡Un digno rival!
demonxlordxmilin|¡Parejos! ¡No me aburras!
chunli|De igual a igual. No te resistas.
ryu|Fuerzas parejas. El mejor entrenamiento.
terry|¡Fifty-fifty, {r}! ¡Are you ok?
mai|Parejos. Mi abanico decide.
iori|Que estés a mi altura me enferma.
kula|¿Somos iguales? El que gana invita helado.
kumagawa|Parejos-chan. Igual voy a perder lindo.
medaka|Somos iguales, {r}. Me alegra de verdad.
2b|Especificaciones equivalentes. Sin emociones.
a2|Parejos. No te va a alcanzar.
eve|Somos iguales. Eso quiero analizarlo.
dante|¡Parejos! Entonces la fiesta va para largo.
vergil|Igualarme no es superarme.
nero|¿Parejos? Voy a meter el brazo.
tifa|Mismo nivel. ¡Puños arriba!
cloud|Estamos parejos... lo que sea.
noctis|Parejos, eh. Después de esto, siesta.
golbez|Dos fuerzas iguales en la oscuridad.
sephiroth|¿Parejos? Sigues soñando.
purevessel|... (se queda inmóvil, midiendo)
hornet|Fuerzas parejas. ¡Gui-ha!
hiveknight|Igual de fuerte... la colmena no cede.
soulwarrior|Alma del mismo peso... mía.
grimm|Un compañero de baile a mi altura.
collector|¡Hee! ¡Uno tan raro como yo!
thexknight|(Alza el aguijón al mismo tiempo que {r})
johnnycage|¿Parejos? En la taquilla te gano.
reptile|Sssí... presssa del mismo tamaño.
rain|Nadie iguala a un príncipe.
scorpion|Misma fuerza. El infierno desempata.
noobsaibot|Sombra contra sombra, parejos.
ermac|Tu fuerza iguala a la nuestra. No alcanza.
subzero|Estamos a la par. Mantené la sangre fría.
shaokahn|¿Igual a Shao Kahn? ¡Insolente!
raiden|Fuerzas en equilibrio. Que así quede claro.
heathcliff|Parejos. El sistema no favorece a nadie.
adam|Si somos iguales, lo tuyo ya es mío.
nikolatesla|¡Variables parejas! ¡La ciencia desempata!
thor|Parejos. Voy a disfrutar el martillo.
oppenheimer|Potencias equivalentes. Temo la reacción.
knuckles|¡Parejos! ¡A puño limpio!
metalsonic|Rendimiento igualado. Copiando datos.
aeon|Paridad. Copiaré lo que me falte.
accelerator|¿Iguales? Redirijo eso y listo.
touma|Parejos... con mi suerte, es pésimo.
misaka|¡¿Igual que yo?! ¡Vamos a ver!
kuroko|Parejos. Me teletransporto a la ventaja.
jinkazama|Fuerzas iguales. No voy a soltar al demonio.
hyde|Parejos. Terminemos, que tengo sueño.
ryougi|Estamos a la par. Tus líneas se ven igual.
mikoyotsuya|(Parejos... como si no existiera, Miko)
gaster|Dos valores idénticos. Curioso, {r}.
sora|¡Parejos! ¡Mis amigos me dan el empujón!
miku|¡Empate de ritmo! ¡Subamos el volumen!
kratosgow|Parejos. He matado iguales y peores.
morrigan|A mi altura... qué noche tan prometedora.
takinainoue|Capacidad equivalente. Disparo primero.
noah|Parejos. El arca no espera.
yumi|Estamos iguales. ¡Gana la que más quiera!
beast|Grr... igual... peligro.
shizuo|Parejos... así no tengo que medirme. ¡Qué bronca!
fitoriax|Iguales, pip. Pelea justa.
rambo|Parejos. En el monte mando yo.
omniman|¿Crees estar a mi altura? Pensalo otra vez.
jokersociety|¡Empate de locos! ¡Ja, ja!
reverseflash|Iguales en velocidad... nunca pasó.
leon|¡Parejos! ¡El código decide con honor!
lenalee|Estamos a la par. No voy a dejar de bailar.
tohno|Parejos... voy a tener que sacarme los lentes.
wesker|¿Paridad? Un error que voy a corregir.
springtrap|(Chirrido: dos resortes iguales)
kurumi|Ara~ parejos. Mi reloj rompe el empate.
denji|¿Iguales? Entonces gana el que tiene hambre.
power|¡Nadie iguala a Power! ¡Mentira, eso dicen!
makima|¿Iguales? Qué idea tan tierna.
bombdevil|Parejos. ¿Te enciendo la mecha?
katanaman|¡¿Parejos?! ¡Te corto igual!
natsu|¡Parejos! ¡Eso me prende más!
seilah|Fuerzas iguales. Mi orden desempata.
bayonetta|A mi nivel, cariño. Seguime el paso.
chihiro|Parejos. No voy a vacilar.
homurastardust|¡Parejos! ¡Que arda el desempate!
maishiranui|¡Estamos iguales! ¡Gana la kunoichi!
monika|Parejos... aunque yo conozco el código.
ryukomatoi|¡Mismo nivel! ¡A ver quién afloja!
sans|parejos, eh. me da fiaca igual.
sunwukong|¡Empatados en poder! ¡Gana el más vivo!
tharja|Parejos... un maleficio inclina la balanza.
2017x|Somos igual de fuertes. El juego va a ser largo.
batmanmumoremy|Fuerzas parejas. La preparación decide.
giselle|Del mismo nivel... qué juguete resistente.
hitorixgotoh|¿P-parejos? Igual prefiero esconderme.
necoarc|¡Nyahaha! ¡Iguales, pero yo soy más linda!
sebastianmumoremy|Paridad. Un mayordomo no la tolera.
youngertoguro|Parejos. Voy a tener que subir el porcentaje.
davidmartinez|Mismo nivel. Meto un implante más.
gloxinia|Fuerzas iguales. El bosque está conmigo.
galactaknight|...Igual poder. Digno.
serpico|Parejos... qué fastidio, habrá que esforzarse.
furnacesonic|POTENCIA EQUIVALENTE. SUBIENDO TEMPERATURA.
bluebeetle|El traje dice que estamos parejos. Genial...
endoumamoru|¡Parejos! ¡Gana el que no baje los brazos!
andy|Estamos iguales. Yo igual no muero.
shen|¡Parejos! ¡Así no me aburro!
victor|Que me igualen me da rabia.
frieren|Maná parejo. No voy a ocultar nada.
nadya|Iguales. Yo no cierro los ojos.
purpleheart|Parámetros iguales. Lady Purple no empata.
qinshihuang|Solo hay un rey, aunque midamos igual.
sirenhead|Bzzz... igual... igual... {r}...
lancelot|Parejos. Leo tu próximo movimiento.
zeldrisreydemonio|¿Mi igual? Ominous Nebula lo aclara.
megamanx|Estamos a la par. Ojalá sirva para frenar.
zero|Mismo nivel. Gana el mejor sable.
wolverine|Parejos, bub. Yo me curo.
thoriw|¡Parejos! ¡Que truene el desempate!
drdoom|Nadie iguala a Doom.
pegasus|¡Parejos, {r}-boy! Mi Ojo desempata.
kaiba|¿Iguales? No insultes a mi dragón.
zane|Mismo nivel. Gana la mejor jugada.
joey|¡Parejos! ¡Nyeh, entonces tengo suerte!
jaden|¡Parejos! ¡Qué duelazo, {r}!
yugi|Estamos iguales. Confío en mis cartas.
dotbarrett|¡¿Parejos?! ¡Y encima sos popular!
mashburnedead|Somos iguales. Hago una flexión más.
rayneames|Parejos. No cambia nada.
gyomei|Fuerzas iguales... qué conmovedor. Namu.
tanjurokamado|Estamos parejos. Respiremos sin apuro.
somacruz|Parejos... voy a usar un alma más.
link|(Asiente: un rival a su altura)
kosmos|Capacidades equivalentes. Desplegando armamento.
masterchief|Fuerzas parejas. Que no falte munición.
pieckfinger|Parejos... me canso de solo pensarlo.
scoobydoo|¿Iguales? ¡Ruh-roh, ru-qué miedo!
melascula|Almas del mismo peso. Me quedo la tuya.
skeletor|¿Igual a Skeletor? ¡Ni en Eternia!
griffith|Estamos a la par. Mi sueño pesa más.
maverickzero|Lectura igualada. Sable al máximo.
corruptvessel|(Tiembla: huele una fuerza igual)
gokugod|Este ki divino te iguala. Sorprendeme.
zeronightmare|...igual... romper...
zohakuten|Igualarme sigue siendo maldad.
guy|¡Parejos! ¡Arderé hasta el final!
gokuss|Estamos iguales. No te confíes.
gokuss4|Parejos. La experiencia pesa.
gokuui|...Iguales. El cuerpo sabrá.
gokuuistardust|...Iguales. El cuerpo sabrá.
gokumui|Parejos. Mantengo la mente quieta.
aizentybw|¿Iguales? No sabés lo que estás viendo.
artoriaalter|Parejos. No habrá piedad.
astaunion|¡Estamos parejos! ¡Liebe, vamos!
astatimeskip|¡Estamos parejos! ¡Liebe, vamos!
brolydbz|¡Iguales...! ¡No! ¡Aplastar!
brolybase|Parejos... no quiero lastimarte.
diotheworld|¿Iguales? El tiempo es solo mío.
blackfrieza|Que me iguales arruina mi entrenamiento.
blackfriezav2|Que me iguales arruina mi entrenamiento.
garoucosmico|Misma fuerza. La copio y te paso.
garoucosmicoop|Misma fuerza. La copio y te paso.
cosmicgarou|Misma fuerza. La copio y te paso.
gohanteen|Estamos parejos. No pienso bajar la guardia.
aeoncyberhog|Parejos. ¡Se define en la recta final!
futuregohan|Parejos. Peleé con peores chances.
beastgohan|¿Parejos? Todavía no viste todo.
gohanbeast|¿Parejos? Todavía no viste todo.
gonadult|Igual que yo. No importa.
ichigovasto|...igual... no importa...
michikatsu|Fuerzas parejas. Debo superarte.
meliodasdemonking|¿Parejos? Desaparece igual.
narutokid|¡Parejos! ¡De veras que gano!
sukunaheian|¿A mi altura con cuatro brazos? No.
vegetass|¡¿Igual al príncipe?! ¡Jamás!
vegetamajin|Parejos. Justo lo que vine a buscar.
pepe|Parejos, {r}. El amor va a desempatar.
crono|(Se mide con {r}: son iguales)
kingkong|(Golpea el pecho: un rival de su tamaño)
cyborg|Estadísticas parejas. Esto se define por ganas.
acnologia|¿Un igual? Ese animal no existe.
android17|Parejos. Entonces gana el que tenga más calma.
aoitodo|Iguales en fuerza. ¿Y en gustos?
ace|Estamos parejos. Que hable el fuego.
cell|¿Un igual? Solo hasta que te absorba.
beatrice|Parejos, de hecho. Betty no lo admite.
junpei|Somos parecidos... por eso puedo ganarte.
noritoshikamo|Nivel equivalente. Decidirá la precisión.
kashimo|¡De igual a igual! Justo lo que buscaba.
coby|Somos parejos. Igual voy a dar un paso más.
whitebeard|Gurarara. Hacía rato que no veía uno así.
eustasskid|Al mismo nivel. Peor para vos.
choso|Parejos. Un hermano mayor desempata.
kenjaku|De igual a igual. Qué experimento.
albedo|¿Mi igual? Qué insolencia.
tambourine|¿Tan fuerte como yo? Jeje, mejor.
neptune|¡Mismo nivel! Pero yo soy la protagonista.
alice|Estamos a la par. Lo decidirá el filo.
darkseid|¿Un igual? No existe tal cosa.
roxymigurdia|Nivel parecido. Hay que pensar cada hechizo.
hitsugaya|Iguales en fuerza. No en temple.
kohaku|¡Somos parejos! Qué buena pelea va a ser.
jewelrybonney|Parejos. Yo como más, eso desempata.
champa|¿Mismo nivel? Qué insulto.
dagon|Parejos... el mar decidirá.
reiseninaba|Estamos a la par. No parpadees.
miwa|¿Somos parejos? ¡Qué alivio!
mechasonic|Potencia equivalente. Recalculando.
luanthehedgehog|¿Igual de fuerte? ¡Mejor todavía!
sylphiette|Somos parejos. Voy a esforzarme más.
momonga|Un rival a mi altura. En guardia.
anosvoldigoad|¿Mi igual? Permitime dudarlo.
rubyrose|¿Somos parejos? ¡Qué emocionante!
neo|Estamos iguales. Ni la Matrix lo decide.
emi|Parece que estamos igualados.
tien|Mismo nivel. Gana el que entrenó más.
ging|Igualados. Así da gusto.
kaiseryamato|¡Somos parejos! ¡Vamos con todo!
garpprime|¡Parejos! ¡Ja, ja, a ver esos puños!
thorfinn|Estamos iguales. No hace falta lastimarse de más.
ohmatokita|Mismo nivel. Así me gusta.
afrosamurai|Iguales. El filo decide.
ranma|¿Parejos? ¡Ni en broma, yo gano!
inuyasha|¿Iguales? ¡Eso lo vamos a ver!
seelkadoom|Niveles equivalentes. Por ahora.
haoasakura|Parejos en poder, no en paciencia.
commeson|Iguales. Pronto voy a ser más.
eris|¿Iguales? ¡Ya vas a ver!
alucardjus|Un rival a mi altura. Qué placer.
gabimaru|Mismo nivel. No puedo confiarme.
nejihyuga|Mismo nivel. El destino decidirá.
kamenrideragito|Parejos. Voy con todo.
zangetsuk|Iguales... solo uno puede ser el rey.
sonicblack|¿Igual que yo? Eso habrá que verlo.
snape|A la par. Qué irritante.
raphtalia|Estamos parejos. Mi espada va a decidir.
godzilla|(Ruge: un titán a su altura)
jiren|Fuerza pareja. Solo una prevalecerá.
yingzheng|Igualas al rey en fuerza, no en corona.
`;
export default Object.fromEntries(TEXTO.trim().split("\n").map((l) => { const i = l.indexOf("|"); return [l.slice(0, i), l.slice(i + 1)]; }));
