// SHONEN RIVALS — clásicos (rivalidades). Módulo puro.
// Cada par usa las claves del ranking (todas las versiones de un personaje comparten la misma).
// Para agregar o sacar un clásico, editar solo esta lista.
export const CLASICOS = [
	// Dragon Ball
	["goku", "vegeta"], ["goku", "frieza"], ["gohan", "cellmax"], ["vegeta", "frieza"], ["gotenksex", "kidbuu"], ["goku", "hit"], ["goku", "broly"], ["goku", "gokublack"], ["goku", "beerus"], ["beerus", "champa"], ["goku", "zamasu"],
	// Naruto
	["naruto", "sasuke"], ["sasuke", "itachi"], ["kakashi", "obito"], ["guy", "madara"], ["naruto", "pain"], ["naruto", "gaara"], ["rocklee", "gaara"],
	// One Piece
	["luffy", "kaido"], ["zoro", "sanji"], ["zoro", "mihawk"], ["luffy", "doflamingo"], ["luffy", "katakuri"], ["shanks", "mihawk"], ["kizaru", "aokiji"],
	// Bleach
	["ichigo", "ulquiorra"], ["ichigo", "grimmjow"], ["ichigo", "aizen"], ["ichigo", "byakuya"], ["yhwach", "ichibei"],
	// MonsterVerse
	["natsu", "acnologia"], ["gohan", "cell"], ["sukuna", "kashimo"], ["itadori", "junpei"], ["choso", "itadori"], ["whitebeard", "roger"], ["garpprime", "roger"], ["eustasskid", "trafalgarlaw"], ["kingkong", "godzilla"], ["goku", "jiren"],
	// Jujutsu Kaisen
	["gojo", "sukuna"], ["toji", "dagon"], ["itadori", "mahito"], ["gojo", "toji"], ["gojo", "geto"], ["yuta", "geto"], ["sukuna", "mahoraga"],
	// Demon Slayer
	["tanjiro", "muzan"], ["rengoku", "akaza"], ["giyu", "akaza"], ["tanjiro", "rui"], ["gyomei", "kokushibo"],
	// JoJo
	["jotaro", "dio"], ["jonathan", "dio"], ["josuke", "kira"], ["giorno", "diavolo"], ["johnny", "valentine"], ["johnny", "diego-brando"], ["jolyne", "pucci"],
	// Caballeros del Zodíaco
	["seiya", "saga"], ["shiryu", "hyoga"], ["ikki", "shaka"], ["milo", "hyoga"],
	// One Punch Man
	["saitama", "garou"], ["saitama", "boros"], ["genos", "mosquitogirl"], ["metalbat", "garou"], ["tatsumaki", "monsterkingorochi"],
	// My Hero Academia
	["midoriya", "bakugo"], ["allmight", "shigaraki"], ["midoriya", "todoroki"],
	// Otros anime
	["asta", "yuno"], ["yami", "zenon"], ["meliodas", "escanor"], ["meliodas", "ban"], ["meliodas", "zeldrisreydemonio"], ["andy", "victor"], ["guts", "serpico"], ["yusuke", "youngertoguro"], ["gon", "hisoka"], ["killua", "gon"], ["netero", "meruem"], ["kurapika", "chrollo"],
	["yusuke", "hiei"], ["guts", "femto"], ["kenshin", "shishio"], ["levi", "annie"], ["kaneki", "arimakisho"], ["kaneki", "ayatokirishima"], ["edward-elric", "envy"], ["edward-elric", "kingbradley"], ["roymustang", "envy"],
	["yugi", "kaiba"], ["yugi", "pegasus"], ["jaden", "zane"], ["kaiba", "joey"], ["accelerator", "touma"], ["misaka", "kuroko"],
	// Juegos y otros
	["dante", "vergil"], ["dante", "nero"], ["cloud", "sephiroth"], ["scorpion", "subzero"], ["raiden", "shaokahn"], ["ryu", "chunli"], ["mai", "iori"],
	["megamanx", "zero"], ["2b", "a2"], ["purevessel", "hornet"], ["thoriw", "drdoom"],
];

export const rivalesDe = (k) => CLASICOS.filter((p) => p.includes(k)).map((p) => (p[0] === k ? p[1] : p[0]));
export const esClasico = (a, b) => rivalesDe(a).includes(b);

// Lo que un torneo suma al historial entre personajes (todos los cruces, sean clásico o no):
// { clave: { rival: { v, d } } }.
export function deltasClasicos(t) {
	const d = {};
	const sumar = (k, rival, campo) => { ((d[k] ||= {})[rival] ||= { v: 0, d: 0 })[campo]++; };
	for (const m of [...t.partidos.filter((p) => !p.des), ...t.llave.flat()]) {
		if (m.gan === null || m.gan === undefined) continue;
		const g = t.part[m.gan].clave, p = t.part[m.gan === m.a ? m.b : m.a].clave;
		if (g === p) continue; // dos versiones del mismo personaje
		sumar(g, p, "v");
		sumar(p, g, "d");
	}
	return d;
}
