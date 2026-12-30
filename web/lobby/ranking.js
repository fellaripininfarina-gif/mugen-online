// SHONEN RIVALS — ranking global de personajes. Módulo puro (sin DOM ni red).
//
// Cada fila del ranking es un PERSONAJE, no una versión: todos los "Goku" suman para el mismo Goku.
// La clave sale del campo `grupo` de roster.json (que viene de "grupos" en content/data/tiers.json)
// o, si no tiene grupo, de su propio id.

export const CAMPOS = ["pts", "pj", "v", "d", "rg", "rp", "fin", "cam", "sub", "camo", "subo", "tor", "cua", "semi", "arv", "arc1", "arc2", "arc3", "spd", "supc", "regv", "regc", "capv", "ge", "gd", "gc", "gb", "ga", "gs", "gz"];
// rounds ganados con cada nota, de la peor (E) a la mejor (Z); no pesan en el índice
export const GRADOS = ["ge", "gd", "gc", "gb", "ga", "gs", "gz"];
// solo se escriben cuando suman algo (los da un torneo especial)
export const OPCIONALES = ["arv", "arc1", "arc2", "arc3", "spd", "supc", "regv", "regc", "capv"];

// Clave de la fila del ranking (minúsculas, solo a-z 0-9 y guiones; es también la clave en Firebase).
import { esClasico } from "./clasicos.js";
export const clave = (c) => String(c.clave || c.grupo || c.id).toLowerCase().replace(/[^a-z0-9]+/g, "-").replace(/^-+|-+$/g, "").slice(0, 40) || "x";

// ---- Cómo se ordena el ranking ----
// El orden lo decide un índice que pesa lo que más cuesta conseguir:
//   · ser campeón        +12   (hay que ganar el torneo entero, incluida la final)
//   · ser subcampeón     +6    (llegar a la final ya es de lo más difícil)
//   · campeón de ORO     +24   (el Shonen de Oro vale el doble)
//   · final de ORO perdida +12
//   · campeón del Torneo Classic +4 extra (16 en total) y subcampeón +2 extra (8 en total)
//   · Arcade Dorado: campeón +14, segundo +8, tercero +6; y cada pelea ganada en el Arcade vale +4 (3 + 1)
//   · Súper Torneo Shonen: campeón +22; ganar +3, perder 2-1 +2, perder 2-0 +1 (ahí perder no resta)
//   · Liga Regional: ganar +3, perder 2-1 +2, perder 2-0 +1; la serie campeona de cada región +11 (solo en series)
//   · capitán: su victoria en la Regional o en la Liga Shonen vale +4 (3 + 1)
//   · Regional Dorado: ganar +4, perder 2-1 +2, perder 2-0 +1; campeón +22
//   · La Corona Shonen   +20   (campeón de la Copa de Leyendas)
//   · Liga Shonen: THE BEAST +18, más rounds +10, más partidos +4, personaje del mes +6 y de la fecha +2
//   · Poder Dorado       +18   (cada 10 torneos; premios en poder.js)
//   · Más victorias      +10
//   · Más participaciones +4
//   · Premio de serie    +4
//   · cada victoria      +3
//   · clásico ganado     +4   (extra, además de la victoria; perderlo no resta más)
//   · cada derrota       −1
// Es decir: llegar a una final vale como dos victorias extra y un título como cuatro, mientras que
// una derrota resta poco (para no castigar a quien juega más torneos). Si dos personajes empatan en el
// índice, se desempata por puntos de ranking, luego por victorias y luego por menos derrotas.
export const PESOS = { camc: 4, subc: 2, clv: 4, corona: 20, poder: 18, maxv: 10, maxp: 4, pser: 4, camo: 24, subo: 12, cam: 12, sub: 6, v: 3, d: -1, arv: 1, arc1: 14, arc2: 8, arc3: 6, spd: 1, capv: 1, supc: 22, regv: 1, regc: 22, lreg: 11, mundial: 22, beast: 18, lrounds: 10, lpart: 4, lmes: 6, lfecha: 2 };

export const PREMIOS = ["corona", "poder", "maxv", "maxp", "pser", "camc", "subc", "beast", "lrounds", "lpart", "lmes", "lfecha"];
export const indice = (s) => PREMIOS.reduce((n, c) => n + (s[c] || 0) * PESOS[c], 0) + (s.camo || 0) * PESOS.camo + (s.subo || 0) * PESOS.subo + (s.cam || 0) * PESOS.cam + (s.sub || 0) * PESOS.sub + (s.v || 0) * PESOS.v + (s.d || 0) * PESOS.d + (s.clv || 0) * PESOS.clv + (s.lreg || 0) * PESOS.lreg + (s.mun || 0) * PESOS.mundial + OPCIONALES.reduce((n, c) => n + (s[c] || 0) * PESOS[c], 0);

export function ordenar(filas) {
	return filas.slice().sort((a, b) =>
		indice(b) - indice(a) || (b.pts || 0) - (a.pts || 0) || (b.v || 0) - (a.v || 0) || (a.d || 0) - (b.d || 0) || String(a.nombre).localeCompare(String(b.nombre)));
}

// Tier según el puesto en el ranking: los 10 primeros en Z, los 20 siguientes en S, 40 en A, 50 en B, 60 en C, 70 en D y el resto en E.
export const TIERS_RANKING = [["Z", 10], ["S", 20], ["A", 40], ["B", 50], ["C", 60], ["D", 70], ["E", Infinity]];
export function tierRanking(pos) {
	let hasta = 0;
	for (const [t, n] of TIERS_RANKING) { hasta += n; if (pos <= hasta) return t; }
	return "E";
}

// % de victorias (0 si no peleó).
export const porcentaje = (s) => (s.pj ? Math.round((100 * (s.v || 0)) / s.pj) : 0);

// Une los datos de Firebase ({clave: {nombre, pts, ...}}) en una lista ordenada con posición.
// `clasicos` = historial de Firebase {clave: {rival: {v, d}}}; de ahí sale `clv` (clásicos ganados).
// el historial guarda todos los cruces: acá cuentan solo los clásicos
const ganadosClasicos = (k, rivales) => Object.entries(rivales || {}).reduce((n, [r, x]) => n + (esClasico(k, r) ? Number(x?.v) || 0 : 0), 0);
// Filas de antes de juntar dos personajes en uno (grupos de tiers.json): lo que sumaron pasa a la fila nueva.
export const UNIDAS = { zohakuten: "hantengu", corruptvessel: "purevessel" };
const NOMBRE_UNIDA = { hantengu: "Hantengu", purevessel: "PureVessel" };
function unir(filas) {
	const out = { ...(filas || {}) };
	for (const [vieja, nueva] of Object.entries(UNIDAS)) {
		if (!out[vieja]) continue;
		const suma = { nombre: NOMBRE_UNIDA[nueva], ...out[nueva] };
		for (const c of new Set([...CAMPOS, ...PREMIOS])) if (out[vieja][c] || suma[c]) suma[c] = (Number(suma[c]) || 0) + (Number(out[vieja][c]) || 0);
		out[nueva] = suma;
		delete out[vieja];
	}
	return out;
}

export function armarRanking(datos, premios = {}, clasicos = {}) {
	datos = unir(datos);
	premios = unir(premios);
	const filas = Object.entries(datos || {}).map(([k, s]) => ({ clave: k, nombre: s.nombre || k, retrato: s.retrato || null, clv: ganadosClasicos(k, clasicos[k]), ...Object.fromEntries(PREMIOS.map((c) => [c, premios[k]?.[c] || 0])), ...Object.fromEntries(CAMPOS.map((c) => [c, Number(s[c]) || 0])) }));
	return ordenar(filas).map((f, i) => ({ ...f, pos: i + 1, indice: indice(f) }));
}

// Ranking por SERIE: suma las filas de los personajes de cada serie y ordena con el mismo índice.
// `lista` = filas de armarRanking; `chars` = catálogo (roster.json), de donde sale la serie de cada personaje.
export function armarRankingSeries(lista, chars, ligas = {}, mundiales = {}) {
	const serieDe = new Map();
	for (const c of chars) if (c.serie && !serieDe.has(clave(c))) serieDe.set(clave(c), c.serie);
	const series = new Map();
	for (const f of ordenar(lista)) { // en orden: el primero de cada serie es su mejor personaje
		const nombre = serieDe.get(f.clave);
		if (!nombre) continue;
		if (!series.has(nombre)) series.set(nombre, { nombre, mejor: f, personajes: 0, clv: 0, ...Object.fromEntries(PREMIOS.map((c) => [c, 0])), ...Object.fromEntries(CAMPOS.map((c) => [c, 0])) });
		const s = series.get(nombre);
		s.personajes++;
		s.clv += f.clv || 0;
		for (const c of PREMIOS) s[c] += f[c] || 0;
		for (const c of CAMPOS) s[c] += f[c] || 0;
	}
	for (const s of series.values()) { s.lreg = ligas[s.nombre] || 0; s.mun = mundiales[s.nombre] || 0; } // ligas regionales ganadas
	return ordenar([...series.values()]).map((s, i) => ({ ...s, pos: i + 1, indice: indice(s) }));
}
