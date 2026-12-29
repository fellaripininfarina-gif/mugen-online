// SHONEN RIVALS — lo que se dicen antes de pelear. Módulo puro.
// Cada personaje tiene sus frases en voces/*.js, en este orden:
// primera vez | voy ganando | voy perdiendo | empatados | me veo favorito | llego de punto | mismo anime
import dbz from "./voces/dbz.js";
import narutoOp from "./voces/naruto_op.js";
import bleach from "./voces/bleach_jjk_ds.js";
import jojo from "./voces/jojo_saint_fate.js";
import mha from "./voces/mha_opm_bc_7ds.js";
import resto from "./voces/resto.js";
import resto2 from "./voces/resto2.js";
import resto3 from "./voces/resto3.js";
import FORMAS from "./voces/formas.js";
import PAREJO from "./voces/parejo.js";
import DUELOS from "./duelos.js";
import variantes from "./voces/variantes.js";

export const VOCES = { ...dbz, ...narutoOp, ...bleach, ...jojo, ...mha, ...resto, ...resto2, ...resto3 };
const COMUN = "Así que tú eres {r}.|Ya te gané una vez.|La última me la ganaste tú.|Vamos iguales.|Esto lo tengo.|No va a ser fácil.|Otra vez nos vemos, {r}.";
// El id del juego lleva mayúsculas ("Guy", "GokuUI"); las claves de voces/formas.js van en minúsculas.
const carpeta = (id) => String(id || "").split("/")[0].replace(/\.zip$/i, "").toLowerCase();
const ORDEN = ["Z", "S", "1", "2", "3", "4", "5"];

export function mezcla(s) {
	let h = 2166136261;
	for (let i = 0; i < s.length; i++) h = Math.imul(h ^ s.charCodeAt(i), 16777619);
	h ^= h >>> 13; h = Math.imul(h, 1274126177);
	return (h ^ (h >>> 16)) >>> 0;
}
const COMUN_PAREJO = "Estamos al mismo nivel, {r}.";
// a y b: { clave, ent, serie, tier }. h: historial visto por `a` ({ v: ganadas por a, d: perdidas }).
// `semilla` distinta en cada pelea hace que las frases cambien; 0 = siempre la frase propia.
// Devuelve [{ q: 0 (a) | 1 (b), texto }].
export function dialogo(a, b, h = { v: 0, d: 0 }, semilla = 0) {
	const par = [a, b];
	const out = [];
	// Elige entre la frase propia (pesa doble) y las de su personalidad, sin repetir una ya dicha en este cruce.
	const elegir = (q, i, propia) => {
		const rival = par[1 - q].ent, poner = (s) => s.replaceAll("{r}", rival);
		if (!semilla) return poner(propia);
		const pozo = [propia, propia, ...variantes(par[q].clave, i)];
		let n = mezcla(`${semilla}|${par[q].clave}|${par[1 - q].clave}|${i}`) % pozo.length;
		for (let k = 0; k < pozo.length && out.some((o) => o.texto === poner(pozo[n])); k++) n = (n + 1) % pozo.length;
		return poner(pozo[n]);
	};
	const di = (q, i) => out.push({ q, texto: elegir(q, i, (FORMAS[carpeta(par[q].id)] || VOCES[par[q].clave] || COMUN).split("|")[i]) });
	const parejo = (q) => out.push({ q, texto: elegir(q, 7, PAREJO[carpeta(par[q].id)] || PAREJO[par[q].clave] || COMUN_PAREJO) });
	const x = semilla ? mezcla(`orden|${semilla}`) & 1 : 0, y = 1 - x;
	const jugados = h.v + h.d;
	const mismo = !!a.serie && a.serie === b.serie;
	const propio = DUELOS[`${a.clave}|${b.clave}`] ? [DUELOS[`${a.clave}|${b.clave}`], 0] : DUELOS[`${b.clave}|${a.clave}`] ? [DUELOS[`${b.clave}|${a.clave}`], 1] : null;
	// el saludo del clásico sale siempre la primera vez; después va alternando con otras frases
	if (propio && (!jugados || semilla % 2 === 0)) { const [[primero, segundo], q] = propio; out.push({ q, texto: primero }, { q: 1 - q, texto: segundo }); }
	else if (mismo) { di(x, 6); di(y, 6); }
	else if (!jugados) { di(x, 0); di(y, 0); }
	if (jugados) {
		// según cómo le fue a cada uno contra el otro
		const situacion = (q) => { const dif = (h.v - h.d) * (q === 0 ? 1 : -1); return dif > 0 ? 1 : dif < 0 ? 2 : 3; };
		di(x, situacion(x)); di(y, situacion(y));
	}
	const pareja = (t) => ORDEN.indexOf(t === "Z" ? "S" : t); // Z es solo un distintivo: vale como S
	const na = pareja(a.tier), nb = pareja(b.tier);
	// según el tier: el más alto habla como favorito, el más bajo como el que llega de punto; con el mismo tier, los dos parejos
	if (na >= 0 && nb >= 0 && na !== nb) { const fav = na < nb ? 0 : 1; di(fav, 4); di(1 - fav, 5); }
	else if (na >= 0 && nb >= 0) { parejo(x); parejo(y); }
	return out;
}
