import { CAMPOS } from "./ranking.js";
import { deltasClasicos } from "./clasicos.js";
// SHONEN RIVALS — lógica del TORNEO SIMULADO (fase de grupos + eliminación hasta la final).
// Módulo puro (sin DOM ni red): lo usa lobby.js y lo prueban los tests de Node.
//
// - Los participantes salen al azar del catálogo, UNO por personaje (todas las versiones de un mismo
//   personaje cuentan como el mismo: ver `clave` en ranking.js) y con la versión elegida al azar.
// - Fase de grupos: 4 grupos de 4, todos contra todos (3 jornadas). Pasan los 2 primeros de cada grupo (8).
// - Desempate: si al terminar el grupo hay empatados en puntos peleando por pasar (o por el 1.º puesto), juegan todos
//   contra todos entre ellos. Esos combates solo definen el orden: no suman puntos, victorias ni historial.
// - Eliminatoria: cuartos, semifinales y final (cruces entre grupos distintos). Siempre hay ganador.
// - Cada combate es al mejor de 3 rounds: gana quien llega a 2. Puntos de ranking por combate:
//   grupos: victoria 3; eliminatoria: victoria 4. Derrota: 1, o 2 si el perdedor se llevó un round.
// - Premios: el campeón duplica sus propios puntos; el subcampeón suma de premio la mitad de los suyos (redondeo arriba).
// - SHONEN DE ORO (se habilita con 16 campeones distintos, cada uno con la versión con la que ganó): el campeón
//   duplica sus propios puntos y el subcampeón suma la mitad de los suyos.
import { GRADOS, clave } from "./ranking.js";
import { NOMBRE_ARCADE, RIVALES, puesto } from "./arcade.js";
import { NOMBRE_SUPER, PARTICIPANTES, LLAVE, RONDAS } from "./super.js";
import { esClasico, CLASICOS } from "./clasicos.js";
import * as RG from "./regional.js";
import * as LG from "./liga.js";
import * as MU from "./mundial.js";
import { capitanDe, cuentaCapitan } from "./capitanes.js";

export const NOMBRE = "TORNEO SIMULADO";
export const NOMBRE_ORO = "SHONEN DE ORO";
export const NOMBRE_CLASSIC = "TORNEO CLASSIC";
export const TAMANO = 16; // siempre 16 participantes: 4 grupos de 4, cuartos, semifinales y final
export const TAMANOS = [TAMANO];
export const RONDAS_PARA_GANAR = 2;
// [victoria, derrota sin rounds, derrota ganando un round] según la fase
export const PUNTOS = { grupos: [3, 1, 2], llave: [4, 1, 2], arcade: [4, 0, 0], super: [3, 1, 2] };

function mezclar(arr, rng) {
	const a = arr.slice();
	for (let i = a.length - 1; i > 0; i--) { const j = Math.floor(rng() * (i + 1)); [a[i], a[j]] = [a[j], a[i]]; }
	return a;
}

export function nombreRonda(nPartidos) {
	return nPartidos === 1 ? "FINAL" : nPartidos === 2 ? "SEMIFINALES" : nPartidos === 4 ? "CUARTOS DE FINAL" : nPartidos === 8 ? "OCTAVOS DE FINAL" : "RONDA DE " + nPartidos * 2;
}

const datos = (c) => ({
	id: c.id, nombre: c.name, ent: c.grupo || c.name, clave: clave(c), serie: c.serie || null, tier: c.tier ?? null, z: !!c.z, ...(c.ajuste ? { aj: c.ajuste } : {}),
	vida: c.vida, ataque: c.ataque, defensa: c.defensa, retrato: c.retrato || null,
});

// Liga Shonen: baja `pena` tiers (cansancio, mal rendimiento, infiltrado); cada tier son 5 de ataque y defensa.
export function cansar(d, pena) {
	// `pena` negativa = sube de tier (en alza en la Liga Shonen)
	const n = LG.TIER_ORDEN.indexOf(d.tier), baja = n < 0 ? 0 : Math.max(-n, Math.min(pena, LG.TIER_ORDEN.length - 1 - n));
	if (!baja) return d;
	return Object.assign(d, { pena: baja, tier: LG.TIER_ORDEN[n + baja], z: baja < 0 && d.z, ataque: d.ataque - 5 * baja, defensa: d.defensa - 5 * baja });
}

// Puntos de ranking de un combate: [puntosA, puntosB] según los rounds ganados por cada lado.
export function puntosCombate(wa, wb, fase = "grupos") {
	const [gana, barrido, conRound] = PUNTOS[fase];
	const pierde = (r) => (r > 0 ? conRound : barrido);
	return wa > wb ? [gana, pierde(wb)] : [pierde(wa), gana];
}

// Campeones que esperan el Shonen de Oro, del más antiguo al más nuevo (`datos` = nodo `oro` de la base).
export function campeonesPendientes(datos) {
	return Object.entries(datos || {}).filter(([, x]) => x && !x.usado)
		.map(([k, x]) => ({ clave: k, id: x.id, nombre: x.nombre, torneo: x.torneo }))
		.sort((a, b) => String(a.torneo).localeCompare(String(b.torneo)));
}

// Los 16 participantes del Shonen de Oro: cada campeón con la versión con la que ganó.
function participantesOro(chars, campeones) {
	const out = [];
	for (const x of campeones) {
		const c = chars.find((y) => y.id === x.id && clave(y) === x.clave) || chars.find((y) => clave(y) === x.clave);
		if (c) out.push(c);
		if (out.length === TAMANO) break;
	}
	return out;
}

// Torneo Classic: 8 clásicos al azar (sin repetir personaje). Devuelve las 16 claves de a pares.
function sortearClasicos(porClave, rng) {
	const usados = new Set(), out = [];
	for (const [a, b] of mezclar(CLASICOS, rng)) {
		if (out.length === TAMANO) break;
		if (!porClave.has(a) || !porClave.has(b) || usados.has(a) || usados.has(b)) continue;
		usados.add(a); usados.add(b);
		out.push(...mezclar([a, b], rng));
	}
	if (out.length < TAMANO) throw new Error("No hay suficientes clásicos para el Torneo Classic");
	return out;
}

// `classic` = número de Torneo Classic que se juega.
// opciones: { chars, rng, oro } (`oro` = lista de campeonesPendientes para armar un Shonen de Oro)
export function crearTorneo({ chars, rng = Math.random, oro = null, classic = null }) {
	const size = TAMANO;
	const porClave = new Map();
	for (const c of chars) { const k = clave(c); if (!porClave.has(k)) porClave.set(k, []); porClave.get(k).push(c); }
	if (porClave.size < size) throw new Error("No hay suficientes personajes distintos para un torneo de " + size);
	let elegidos;
	if (oro) {
		elegidos = mezclar(participantesOro(chars, oro), rng);
		if (elegidos.length < size) throw new Error("Todavía no hay 16 campeones para el Shonen de Oro");
	} else {
		// en el Classic cada par seguido es un clásico: se cruzan en la primera ronda
		elegidos = (classic ? sortearClasicos(porClave, rng) : mezclar([...porClave.keys()], rng).slice(0, size)).map((k) => {
			const vs = porClave.get(k);
			return vs[Math.floor(rng() * vs.length)];
		});
	}
	const part = elegidos.map((c) => ({ ...datos(c), sorteo: rng() })); // `sorteo` solo desempata tablas empatadas
	const nG = size / 4;
	const grupos = Array.from({ length: nG }, (_, g) => [0, 1, 2, 3].map((j) => g * 4 + j));
	// Jornada j (0..2): en cada grupo, 2 combates. Emparejamientos de round-robin de 4.
	const PAR = [[[0, 1], [2, 3]], [[0, 2], [1, 3]], [[0, 3], [1, 2]]];
	const partidos = [];
	for (let j = 0; j < 3; j++) for (let g = 0; g < nG; g++) for (const [x, y] of PAR[j]) partidos.push({ g, j, a: grupos[g][x], b: grupos[g][y], wa: null, wb: null, gan: null });
	const id = classic ? "clasico" + classic : Date.now().toString(36) + Math.floor(rng() * 1e6).toString(36);
	const t = { v: 2, id, tipo: oro ? "oro" : classic ? "classic" : "normal", nombre: oro ? NOMBRE_ORO : classic ? NOMBRE_CLASSIC : NOMBRE, size, creado: Date.now(), part, grupos, partidos, llave: [], fase: "grupos", campeon: null, sub: null, auto: false, enviado: false };
	if (classic) {
		// Classic: eliminación directa desde los octavos, sin fase de grupos
		const vacio = () => ({ a: null, b: null, wa: null, wb: null, gan: null });
		t.grupos = []; t.partidos = []; t.fase = "llave";
		t.llave = [Array.from({ length: size / 2 }, (_, i) => ({ ...vacio(), a: 2 * i, b: 2 * i + 1 }))];
		for (let n = size / 4; n >= 1; n /= 2) t.llave.push(Array.from({ length: n }, vacio));
	}
	return t;
}

// Mata-mata de desempate del Poder Dorado (de 2 a 16): si no son potencia de 2, algunos pasan directo.
export function crearPoder({ chars, bloque, empatados, premio = "poder", nombre = "PODER DORADO", rng = Math.random }) {
	const elegidos = mezclar(empatados.map((x) => chars.find((c) => c.id === x.id && clave(c) === x.clave) || chars.find((c) => clave(c) === x.clave)).filter(Boolean), rng);
	const size = elegidos.length;
	if (size < 2) throw new Error("No hay rivales para definir el Poder Dorado");
	let cupo = 2;
	while (cupo < size) cupo *= 2;
	const vacio = () => ({ a: null, b: null, wa: null, wb: null, gan: null });
	const llave = [Array.from({ length: cupo / 2 }, vacio)];
	for (let n = cupo / 4; n >= 1; n /= 2) llave.push(Array.from({ length: n }, vacio));
	let i = 0;
	llave[0].forEach((m, j) => {
		m.a = i++;
		if (j < cupo - size) { m.pasa = true; llave[1][j >> 1][j % 2 === 0 ? "a" : "b"] = m.a; }
		else m.b = i++;
	});
	return { v: 2, id: premio + bloque, tipo: "poder", nombre, bloque, size, creado: Date.now(), part: elegidos.map((c) => ({ ...datos(c), sorteo: rng() })), grupos: [], partidos: [], llave, fase: "llave", campeon: null, sub: null, auto: false, enviado: false };
}

// Un torneo a medio jugar con un personaje que se quitó del juego: entra otro del mismo tier que no esté anotado.
// Siempre sale el mismo para el mismo torneo, y hereda el lugar y los resultados.
export function reemplazarQuitados(t, chars) {
	if (!t?.part) return t;
	const usados = new Set([...t.part.map((p) => p.clave), ...(t.orden || []).map((o) => o.libre?.clave)].filter(Boolean));
	t.part.forEach((p, i) => {
		if (chars.some((c) => c.id === p.id || clave(c) === p.clave)) return;
		const libres = chars.filter((c) => !usados.has(clave(c)));
		const mismos = libres.filter((c) => c.tier === p.tier);
		const pool = mismos.length ? mismos : libres;
		if (!pool.length) return;
		const semilla = [...`${t.id}|${p.clave}`].reduce((h, x) => Math.imul(h ^ x.charCodeAt(0), 16777619) >>> 0, 2166136261 + i);
		const c = pool[semilla % pool.length];
		usados.add(clave(c));
		Object.assign(p, datos(c));
	});
	return t;
}

// El personaje de un campeón viejo. Si su fila cambió (p. ej. pasó a un grupo de versiones) se busca por su id.
export function buscarCampeon(chars, x) {
	const id = String(x?.id || "").toLowerCase();
	return chars.find((c) => c.id === x.id && clave(c) === x.clave) || chars.find((c) => clave(c) === x.clave)
		|| chars.find((c) => String(c.id).toLowerCase() === (id || String(x.clave).toLowerCase())) || null;
}

// Arcade Dorado: el campeón (participante 0) contra los rivales, de a uno y en orden al azar.
export function crearArcade({ chars, base, protagonista, rivales, rng = Math.random }) {
	const buscar = (x) => buscarCampeon(chars, x);
	const elegidos = [buscar(protagonista), ...rivales.map(buscar)];
	if (elegidos.some((c) => !c) || elegidos.length !== RIVALES + 1) throw new Error("No están todos los campeones para el Arcade Dorado");
	const llave = Array.from({ length: RIVALES }, (_, i) => [{ a: 0, b: i + 1, wa: null, wb: null, gan: null }]);
	return { v: 2, id: "arc" + base, tipo: "arcade", nombre: NOMBRE_ARCADE, size: elegidos.length, creado: Date.now(), part: elegidos.map((c) => ({ ...datos(c), sorteo: rng() })), grupos: [], partidos: [], llave, fase: "llave", campeon: null, sub: null, auto: false, enviado: false };
}
export const nombreEtapa = (t, r) => (t.tipo === "regional" && t.llave[r].some((m) => m.pasa) ? "PREVIA" : t.tipo === "arcade" ? `PELEA ${r + 1} DE ${RIVALES}` : t.tipo === "super" ? RONDAS[t.jornada - 1] : nombreRonda(t.llave[r].length));

// Una jornada del Súper Torneo. La primera sortea 100: 36 combates y 28 pasan libres, para quedar en 64.
// `orden` dice quién ocupa cada lugar de la ronda siguiente: un libre o el ganador del combate `m`.
export function crearJornada({ chars, edicion, jornada, sig, rng = Math.random }) {
	const buscar = (x) => chars.find((c) => c.id === x.id && clave(c) === x.clave) || chars.find((c) => clave(c) === x.clave);
	let cruces;
	if (jornada === 1) {
		const porClave = new Map();
		for (const c of chars) porClave.set(clave(c), [...(porClave.get(clave(c)) || []), c]);
		if (porClave.size < PARTICIPANTES) throw new Error("Faltan personajes para el Súper Torneo");
		const sorteados = mezclar([...porClave.values()], rng).slice(0, PARTICIPANTES).map((vs) => vs[Math.floor(rng() * vs.length)]);
		const peleas = PARTICIPANTES - LLAVE;
		cruces = mezclar([...Array.from({ length: peleas }, (_, i) => [sorteados[2 * i], sorteados[2 * i + 1]]), ...sorteados.slice(2 * peleas).map((c) => [c])], rng);
	} else {
		const siguen = (sig || []).map(buscar);
		cruces = Array.from({ length: Math.floor(siguen.length / 2) }, (_, i) => [siguen[2 * i], siguen[2 * i + 1]].filter(Boolean));
	}
	const part = [], ronda = [], orden = [];
	const anotar = (c) => part.push({ ...datos(c), sorteo: rng() }) - 1;
	for (const x of cruces) {
		if (x.length === 2) { orden.push({ m: ronda.length }); ronda.push({ a: anotar(x[0]), b: anotar(x[1]), wa: null, wb: null, gan: null }); }
		else if (x.length === 1) orden.push({ libre: { clave: clave(x[0]), id: x[0].id } });
	}
	if (!ronda.length) throw new Error("No hay combates para esta jornada");
	return { v: 2, id: `super${edicion}j${jornada}`, tipo: "super", nombre: NOMBRE_SUPER, edicion, jornada, size: part.length, creado: Date.now(), part, grupos: [], partidos: [], llave: [ronda], orden, fase: "llave", campeon: null, sub: null, auto: false, enviado: false };
}

// Liga Regional: una fecha (un combate cada dos animes de cada región) o el Regional Dorado (los campeones, a eliminación directa). `estado` = RG.estadoRegional().
// La tarjeta (versión) con la que un personaje juega toda la edición: la sorteada en la fecha 1. En las ediciones
// que no la guardaron sale siempre la misma para la misma edición.
export function versionRegional(chars, k, ver, edicion) {
	const vs = chars.filter((c) => clave(c) === k);
	return vs.find((c) => c.id === ver?.[k]) || vs[[...`${edicion}${k}`].reduce((h, x) => (h * 31 + x.charCodeAt(0)) >>> 0, 7) % (vs.length || 1)];
}
export function crearRegional({ chars, estado, alza = [], rng = Math.random }) {
	const suben = new Set(alza);
	const { edicion, fecha } = estado, oro = fecha === "oro", mitad = oro ? 0 : estado.mitad || 1;
	const part = [], lugar = new Map();
	// un personaje entra una sola vez, con su tarjeta de la edición
	const anotar = (k, serie) => {
		if (lugar.has(k)) return lugar.get(k);
		let c = versionRegional(chars, k, ver, edicion);
		if (!c) { const otros = chars.filter((x) => x.serie === serie); c = otros[Math.floor(rng() * otros.length)]; } // se sacó ese personaje: entra otro de su anime
		const i = part.push({ ...cansar(datos(c), suben.has(k) ? -1 : 0), sorteo: rng() }) - 1;
		lugar.set(k, i);
		return i;
	};
	const pelea = (x) => ({ j: 0, wa: null, wb: null, gan: null, ...x });
	const eq = oro ? null : estado.eq || RG.sortearEquipos(chars, clave, rng, estado.base);
	// una edición empezada antes de los capitanes los recibe de su propio plantel
	eq?.forEach((e) => { e.cap ||= capitanDe(e.s, e.c, chars, clave); });
	let ver = estado.ver || {};
	// edición nueva: a cada peleador del plantel se le sortea su tarjeta
	if (eq && !estado.eq) ver = Object.fromEntries(eq.flatMap((e) => e.c).map((k) => { const vs = chars.filter((c) => clave(c) === k); return [k, vs[Math.floor(rng() * vs.length)].id]; }));
	const partidos = [];
	let llave = [];
	if (oro) {
		// el reducido: eliminación directa; si no son potencia de 2, algunos pasan directo
		const ids = mezclar(estado.lid.map((x) => anotar(x.clave, x.s)), rng);
		let cupo = 2;
		while (cupo < ids.length) cupo *= 2;
		const vacio = () => ({ a: null, b: null, wa: null, wb: null, gan: null });
		llave = [Array.from({ length: cupo / 2 }, vacio)];
		for (let n = cupo / 4; n >= 1; n /= 2) llave.push(Array.from({ length: n }, vacio));
		let i = 0;
		llave[0].forEach((m, j) => {
			m.a = ids[i++];
			if (j < cupo - ids.length) { m.pasa = true; llave[1][j >> 1][j % 2 === 0 ? "a" : "b"] = m.a; }
			else m.b = ids[i++];
		});
	} else {
		const regiones = RG.regionesDe(eq).length, corte = Math.ceil(regiones / 2);
		RG.regionesDe(eq).forEach((_, r) => {
			if ((r < corte) !== (mitad === 1)) return; // media fecha por torneo
			for (const [x, y] of RG.cruzarFecha(fecha)) {
				const [ta, tb] = [r * RG.POR_REGION + x, r * RG.POR_REGION + y];
				const [a, b] = [ta, tb].map((t) => anotar(RG.turno(eq[t].c, fecha), eq[t].s));
				partidos.push(pelea({ g: r, a, b, ta, tb }));
			}
		});
	}
	return { v: 2, id: `regional${edicion}${oro ? "oro" : "f" + fecha + (mitad === 2 ? "b" : "")}`, ...(mitad ? { mitad } : {}), tipo: "regional", nombre: oro ? RG.NOMBRE_DORADO : RG.NOMBRE_REGIONAL, edicion, jornada: fecha, size: part.length, creado: Date.now(), part, grupos: [], partidos, llave, fase: oro ? "llave" : "grupos", campeon: null, sub: null, auto: false, enviado: false, eq, ver, previas: oro ? [] : estado.pel, pendientes: oro ? [] : estado.pend || [] };
}

// Los resultados de esta fecha con equipos y claves (lo que se guarda en `pel`).
// Qué se suma al ranking (`d`) y al historial (`cl`) al guardar `t`. En el Regional por mitades no se suma nada hasta
// que termina: cada mitad deja lo suyo en `pend` y la última suma todo junto.
// Los cruces de las peleas jugadas de verdad (las calculadas sin motor quedan afuera).
export const peleasReales = (t) => deltasClasicos({ ...t, partidos: t.partidos.filter((p) => !p.sim) });
export function cuentaRanking(t) {
	const d = deltasRanking(t), cl = deltasClasicos(t), nombres = Object.fromEntries(t.part.map((p) => [p.clave, p.ent]));
	if (t.tipo !== "regional" || t.jornada === "oro" || !t.mitad) return { d, cl, nombres, pend: null };
	const sinCeros = Object.fromEntries(Object.entries(d).map(([k, x]) => [k, Object.fromEntries(Object.entries(x).filter(([, v]) => v))]));
	if (t.jornada !== RG.FECHAS || t.mitad === 1) return { d: {}, cl: {}, nombres, pend: JSON.stringify({ d: sinCeros, n: nombres, cl }) };
	const total = {}, historial = {};
	for (const x of [...(t.pendientes || []).map((p) => JSON.parse(p)), { d: sinCeros, n: nombres, cl }]) {
		Object.assign(nombres, x.n);
		for (const [k, v] of Object.entries(x.d)) {
			const s = (total[k] ||= Object.fromEntries(CAMPOS.map((c) => [c, 0])));
			for (const [c, n] of Object.entries(v)) s[c] += n;
		}
		for (const [k, rivales] of Object.entries(x.cl))
			for (const [r, m] of Object.entries(rivales)) { const h = ((historial[k] ||= {})[r] ||= { v: 0, d: 0 }); h.v += m.v; h.d += m.d; }
	}
	return { d: total, cl: historial, nombres, pend: null };
}
export const peleasRegional = (t) => t.partidos.filter((p) => p.gan !== null).map((p) => ({ r: p.g, a: p.ta, b: p.tb, ka: t.part[p.a].clave, kb: t.part[p.b].clave, wa: p.wa, wb: p.wb, pm: 1, ...marcaCapitan(t, p), ...(p.des ? { des: true } : {}) }));
// ¿El participante `i` pelea este combate como capitán? (solo Liga Regional y Liga Shonen, y no en desempates)
function capitanEn(t, p, i) {
	if (p.des || (t.tipo !== "regional" && t.tipo !== "liga") || t.jornada === "oro") return false;
	const e = t.eq?.[t.tipo === "liga" ? (p.a === i ? p.ea : p.eb) : (p.a === i ? p.ta : p.tb)], k = t.part[i].lk || t.part[i].clave;
	return e?.cap === k && (t.tipo === "liga" || cuentaCapitan(e.c, k, t.jornada));
}
const marcaCapitan = (t, p) => {
	const cp = (capitanEn(t, p, p.a) ? 1 : 0) + (capitanEn(t, p, p.b) ? 2 : 0);
	return cp ? { cp, ...(p.emp ? { em: true } : {}) } : {};
};
export const tablasRegionales = (t) => { const pel = [...t.previas, ...peleasRegional(t)]; return RG.regionesDe(t.eq).map((_, r) => RG.tablaRegion(t.eq, pel, r)); };

// Empate en el 1.º puesto: los empatados en puntos juegan todos contra todos (una sola vez). Devuelve cuántos combates agregó.
function desempatarRegional(t) {
	if (t.partidos.some((p) => p.des)) return 0;
	let n = 0;
	const cruzar = (g, ids, extra = () => ({})) => {
		for (let a = 0; a < ids.length; a++) for (let b = a + 1; b < ids.length; b++, n++)
			t.partidos.push({ g, j: 1, a: ids[a].i, b: ids[b].i, wa: null, wb: null, gan: null, des: true, ...extra(ids[a], ids[b]) });
	};
	if (t.jornada === RG.FECHAS) {
		const pel = [...t.previas, ...peleasRegional(t)];
		tablasRegionales(t).forEach((tabla, r) => {
			const arriba = tabla.filter((x) => x.pts === tabla[0].pts);
			if (arriba.length < 2 || !t.partidos.some((p) => p.g === r)) return; // la otra mitad desempata en la suya
			// desempata el que peleó esta fecha por cada anime
			const ids = arriba.map((x) => {
				const m = t.partidos.find((p) => !p.des && (p.ta === x.t || p.tb === x.t));
				return { i: m.ta === x.t ? m.a : m.b, t: x.t };
			});
			cruzar(r, ids, (a, b) => ({ ta: a.t, tb: b.t }));
		});
	}
	return n;
}

function cerrarRegional(t, ultimo) {
	t.campeon = ultimo.gan; t.sub = ultimo.gan === ultimo.a ? ultimo.b : ultimo.a; // en la Liga el campeón real sale de las tablas
	if (t.jornada === RG.FECHAS && t.mitad !== 1) {
		const pel = [...t.previas, ...peleasRegional(t)];
		t.lid = tablasRegionales(t).map((tabla) => ({ s: tabla[0].serie, clave: RG.mejorDe(pel, tabla[0].t) }));
	}
	t.fase = "fin";
}

// Estadísticas de cada participante a partir de todos los combates jugados.
export function estadisticas(t) {
	const st = t.part.map(() => ({ pj: 0, v: 0, d: 0, rg: 0, rp: 0, pts: 0 }));
	const aplicar = (m, fase) => {
		if (m.gan === null || m.gan === undefined) return;
		const [pa, pb] = puntosCombate(m.wa, m.wb, fase);
		for (const [i, w, l, p] of [[m.a, m.wa, m.wb, pa], [m.b, m.wb, m.wa, pb]]) {
			const s = st[i];
			s.pj++; s.rg += w; s.rp += l; s.pts += p;
			if (m.gan === i) s.v++; else s.d++;
		}
	};
	t.partidos.forEach((m) => { if (!m.des) aplicar(m, "grupos"); });
	t.llave.forEach((r) => r.forEach((m) => aplicar(m, t.tipo === "arcade" || t.tipo === "super" ? t.tipo : "llave")));
	return st;
}

// Tabla de un grupo: puntos; entre empatados en puntos, lo que hicieron en el desempate (puntos, diferencia y
// rounds a favor); después diferencia de rounds del grupo, rounds a favor y sorteo.
export function tablaGrupo(t, g) {
	const st = estadisticas(t);
	const des = t.grupos[g].reduce((o, i) => (o[i] = { p: 0, dif: 0, rg: 0 }, o), {});
	for (const m of t.partidos) {
		if (!m.des || m.g !== g || m.gan === null) continue;
		const [pa, pb] = puntosCombate(m.wa, m.wb);
		for (const [i, w, l, p] of [[m.a, m.wa, m.wb, pa], [m.b, m.wb, m.wa, pb]]) { des[i].p += p; des[i].dif += w - l; des[i].rg += w; }
	}
	return t.grupos[g].map((i) => ({ i, ...st[i] })).sort((x, y) =>
		y.pts - x.pts || des[y.i].p - des[x.i].p || des[y.i].dif - des[x.i].dif || des[y.i].rg - des[x.i].rg ||
		(y.rg - y.rp) - (x.rg - x.rp) || y.rg - x.rg || t.part[y.i].sorteo - t.part[x.i].sorteo);
}

// Agrega los combates de desempate: empatados en puntos que incluyan el 1.º o 2.º puesto, todos contra todos.
function agregarDesempates(t) {
	let n = 0;
	t.grupos.forEach((_, g) => {
		const tabla = tablaGrupo(t, g);
		for (let desde = 0; desde < 2;) {
			const iguales = tabla.filter((x) => x.pts === tabla[desde].pts);
			let j = 3;
			for (let a = 0; a < iguales.length; a++) for (let b = a + 1; b < iguales.length; b++, n++)
				t.partidos.push({ g, j: j++, a: iguales[a].i, b: iguales[b].i, wa: null, wb: null, gan: null, des: true });
			desde += iguales.length;
		}
	});
	return n;
}

// Torneo guardado de antes de esta regla: si la eliminatoria todavía no empezó y había empates, se juegan primero.
export function revisarDesempates(t) {
	if (!t || t.fase !== "llave" || !t.grupos.length || t.partidos.some((p) => p.des) || t.llave.some((r) => r.some((m) => m.gan !== null))) return t;
	if (agregarDesempates(t)) { t.llave = []; t.fase = "grupos"; }
	return t;
}

// Cruces de la primera ronda de la eliminatoria: 1.º de un grupo contra 2.º de otro, y los dos
// compañeros de grupos emparejados quedan en mitades distintas del cuadro (se juntan recién en la final).
function cruces(t) {
	const nG = t.grupos.length;
	const top = t.grupos.map((_, g) => tablaGrupo(t, g).slice(0, 2).map((x) => x.i));
	const mitad1 = [], mitad2 = [];
	for (let p = 0; p < nG; p += 2) {
		mitad1.push([top[p][0], top[p + 1][1]]);
		mitad2.push([top[p + 1][0], top[p][1]]);
	}
	return [...mitad1, ...mitad2];
}

function armarLlave(t) {
	const primera = cruces(t).map(([a, b]) => ({ a, b, wa: null, wb: null, gan: null }));
	t.llave = [primera];
	let n = primera.length;
	while (n > 1) { n >>= 1; t.llave.push(Array.from({ length: n }, () => ({ a: null, b: null, wa: null, wb: null, gan: null }))); }
	t.fase = "llave";
}

// Próximo combate pendiente: { tipo: 'grupos'|'llave', i | (r, m), a, b, etiqueta } o null si terminó.
export function proximoCombate(t) {
	if (t.fase === "fin") return null;
	if (t.fase === "grupos") {
		const i = t.partidos.findIndex((p) => p.gan === null);
		if (i < 0) return null;
		const p = t.partidos[i];
		if (t.tipo === "mundial") return { tipo: "grupos", i, a: p.a, b: p.b, etiqueta: `${MU.nombreJornada(t.jornada)} · ${p.sa} vs ${p.sb} · PELEA ${p.j + 1}/${MU.PELEAS}` };
		const equipos = equiposDe(t, i);
		if (t.tipo === "liga" && equipos) return { tipo: "grupos", i, a: p.a, b: p.b, equipos, etiqueta: `${LG.nombreFecha(t.jornada)} · ${LG.CLUBES[t.eq[p.ea].n][0]} vs ${LG.CLUBES[t.eq[p.eb].n][0]} · 5 CONTRA 5${LG.esClasicoClub(t.eq[p.ea].n, t.eq[p.eb].n) ? " · 🔥 CLÁSICO" : ""}` };
		if (t.tipo === "liga") return { tipo: "grupos", i, a: p.a, b: p.b, etiqueta: `${LG.nombreFecha(t.jornada)} · ${LG.CLUBES[t.eq[p.ea].n][0]} vs ${LG.CLUBES[t.eq[p.eb].n][0]} · PELEA ${p.j + 1}/${LG.TITULARES}${LG.esClasicoClub(t.eq[p.ea].n, t.eq[p.eb].n) ? " · 🔥 CLÁSICO" : ""}${[[p.a, p.ea], [p.b, p.eb]].filter(([x, e]) => t.eq[e].cap === t.part[x].clave).map(([x]) => ` · Ⓒ ${t.part[x].ent}`).join("")}` };
		if (t.tipo === "regional") return { tipo: "grupos", i, a: p.a, b: p.b, etiqueta: `${t.jornada === "oro" ? RG.NOMBRE_DORADO : `${RG.REGIONES[p.g].toUpperCase()} · FECHA ${t.jornada}`}${[p.a, p.b].filter((x) => capitanEn(t, p, x)).map((x) => ` · Ⓒ ${t.part[x].ent}`).join("")}${p.des ? " · DESEMPATE" : ""}` };
		return { tipo: "grupos", i, a: p.a, b: p.b, etiqueta: `GRUPO ${String.fromCharCode(65 + p.g)} · ${p.des ? "DESEMPATE" : "JORNADA " + (p.j + 1)}` };
	}
	for (let r = 0; r < t.llave.length; r++) {
		for (let m = 0; m < t.llave[r].length; m++) {
			const x = t.llave[r][m];
			if (x.gan === null && x.a !== null && x.b !== null) return { tipo: "llave", r, m, a: x.a, b: x.b, etiqueta: nombreEtapa(t, r) };
		}
	}
	return null;
}

// Cuántos combates quedan por jugar (los de la llave futura cuentan aunque aún no tengan rivales).
export function combatesRestantes(t) {
	const g = t.partidos.filter((p) => p.gan === null).length;
	if (t.fase === "grupos") return t.tipo === "regional" || t.tipo === "liga" || t.tipo === "mundial" ? g : g + (t.size / 2 - 1);
	return t.llave.reduce((s, r) => s + r.filter((m) => m.gan === null && !m.pasa).length, 0);
}

// Registra el resultado: wa/wb = rounds ganados por A y B. Si los rounds empatan hay que indicar `ganador`
// (0 = A, 1 = B): el desempate se refleja como victoria 2-1 para que el marcador sea coherente.
export function registrarCombate(t, pc, { wa, wb, ganador = null, grados = null }) {
	let a = Math.max(0, Math.min(RONDAS_PARA_GANAR, wa | 0)), b = Math.max(0, Math.min(RONDAS_PARA_GANAR, wb | 0));
	const empate = a === b;
	if (a === b || (ganador !== null && (ganador === 0) !== (a > b))) {
		if (ganador !== 0 && ganador !== 1) throw new Error("El combate empató y falta definir un ganador");
		if (ganador === 0) { a = RONDAS_PARA_GANAR; b = Math.min(b, RONDAS_PARA_GANAR - 1); } else { b = RONDAS_PARA_GANAR; a = Math.min(a, RONDAS_PARA_GANAR - 1); }
	}
	const m = pc.tipo === "grupos" ? t.partidos[pc.i] : t.llave[pc.r][pc.m];
	if (m.gan !== null) throw new Error("Ese combate ya está jugado");
	m.wa = a; m.wb = b; m.gan = a > b ? m.a : m.b;
	if (empate) m.emp = true;
	if (grados) m.gr = grados;
	if (t.tipo === "liga" || t.tipo === "mundial") {
		if (t.partidos.every((p) => p.gan !== null)) { t.campeon = m.gan; t.sub = m.gan === m.a ? m.b : m.a; t.fase = "fin"; }
	} else if (esLigaRegional(t)) {
		if (t.partidos.every((p) => p.gan !== null) && !desempatarRegional(t)) cerrarRegional(t, m);
	} else if (t.tipo === "super") {
		if (t.llave[0].every((x) => x.gan !== null)) {
			t.sig = t.orden.map((o) => o.libre || { clave: t.part[t.llave[0][o.m].gan].clave, id: t.part[t.llave[0][o.m].gan].id });
			// `campeon` es el ganador del último combate: solo es el campeón en la gran final
			t.campeon = m.gan; t.sub = m.gan === m.a ? m.b : m.a; t.fase = "fin";
		}
	} else if (t.tipo === "arcade") {
		// pierde o gana la última: se termina; quedan solo los que llegaron a pelear
		if (m.gan !== 0 || pc.r === t.llave.length - 1) {
			t.llave = t.llave.slice(0, pc.r + 1);
			t.part = t.part.slice(0, pc.r + 2);
			t.size = t.part.length;
			t.puesto = puesto(t.llave.filter((r) => r[0].gan === 0).length);
			t.campeon = 0; t.sub = m.b; t.fase = "fin";
		}
	} else if (t.fase === "grupos") {
		if (t.partidos.every((p) => p.gan !== null) && (t.partidos.some((p) => p.des) || !agregarDesempates(t))) armarLlave(t);
	} else {
		const ult = t.llave.length - 1;
		if (pc.r < ult) {
			const sig = t.llave[pc.r + 1][pc.m >> 1];
			sig[pc.m % 2 === 0 ? "a" : "b"] = m.gan;
		} else {
			t.campeon = m.gan; t.sub = m.gan === m.a ? m.b : m.a; t.fase = "fin";
		}
	}
	return t;
}

// Liga Shonen: una fecha. `estado` = LG.estadoLiga(); en la fecha 1 primero hay mercado y los partidos se arman al cerrarlo.
export function crearLiga({ chars, estado, stats = {}, porDias = false, mios = null, dias, palabras = null, rng = Math.random }) {
	const { edicion, fecha } = estado;
	const nueva = !estado.eq || LG.FECHAS_MERCADO.includes(fecha), mitad = fecha > 1 ? fecha : 0;
	const t = { v: 2, id: `liga${edicion}f${fecha}`, tipo: "liga", nombre: LG.NOMBRE_LIGA, edicion, jornada: fecha, size: 0, creado: Date.now(), part: [], grupos: [], partidos: [], llave: [], fase: "grupos", campeon: null, sub: null, auto: false, pg: 1, enviado: false, eq: estado.eq, mov: estado.mov, previas: estado.peleas, banco3: true };
	if (porDias && mios) t.humanos = mios;
	if (nueva) {
		t.mk = LG.abrirMercado({ chars, clave, stats, previo: estado.previo, premios: estado.premios, triunfos: estado.triunfos, flojos: estado.flojos, bajos: estado.bajos, sube: estado.sube, edicion, estrellas: estado.estrellas, mitad, mios, dias, rng });
		if (porDias) t.mk.porDias = true;
		const caja = t.mk.eq.map((e) => e.din), movs = t.mk.mov.length;
		const fundada = !estado.eq && !estado.previo; // una temporada nueva no es fundar: a las personas no se les vende nada
		LG.venderExcedentes(t.mk, fundada ? [] : t.humanos || mios || [], LG.TOPE_SALARIOS - LG.MARGEN_SALARIOS);
		// al fundar la liga los planteles nacen ya dentro del tope: no es una venta
		if (fundada) { t.mk.eq.forEach((e, i) => { e.din = caja[i]; }); t.mk.mov.length = movs; }
		t.stats = stats; t.estrellas = estado.estrellas || {};
		const dados = Object.entries(palabras || {});
		if (dados.length) {
			// los apalabrados no se los puede llevar otro
			t.mk.reservados = Object.fromEntries(dados.map(([k, p]) => [k, p.n]));
			const libres = libresLiga(t, chars);
			for (const [k, p] of dados) { const yo = t.mk.eq.findIndex((e) => e.n === p.n); if (yo < 0 || !LG.abrirPalabra(t.mk, libres, yo, k, p)) delete t.mk.reservados[k]; }
		}
		proponerLiga(t, chars, rng);
		if (!t.mk.pend && !porDias) cerrarMercado(t, chars, rng);
	} else armarLiga(t, chars, rng);
	return t;
}
// Ligas guardadas cuando el usuario tenía club propio (Rosario Central): ahora es solo presidente de la liga.
export function sinClubPropio(t) {
	if (t?.tipo !== "liga" || (t.mio == null && t.mk?.mio == null)) return t;
	delete t.mio; delete t.mia;
	if (t.mk) { delete t.mk.mio; t.mk.porDias = true; if (t.mk.pend?.tuyo) t.mk.pend = null; }
	return t;
}
export function proponerLiga(t, chars, rng = Math.random) {
	const nombres = new Map(chars.map((c) => [clave(c), c.grupo || c.name])), porId = new Map(chars.map((c) => [c.id, c.name]));
	const ids = new Map(t.mk.eq.flatMap((e) => e.c.map((j) => [j.k, j.id])));
	t.mk.nombres = (k) => porId.get(ids.get(k)) || nombres.get(k) || porId.get(chars.find((c) => String(c.id).toLowerCase() === k.split("--")[1])?.id) || k;
	return LG.proponer(t.mk, libresLiga(t, chars), rng);
}
// El dueño autoriza o rechaza la operación pendiente; si no queda ninguna, se cierra el mercado.
export function resolverLiga(t, aprobar, chars, rng = Math.random) {
	LG.resolver(t.mk, aprobar);
	// jugando a mano, los días pasan y el mercado se cierra con el botón
	if (!proponerLiga(t, chars, rng) && !t.mk.porDias) cerrarMercado(t, chars, rng);
}
export function pasarDiaLiga(t, chars, rng = Math.random) { LG.pasarDia(t.mk); proponerLiga(t, chars, rng); }
// Los jugadores que se pueden fichar (mientras el mercado está abierto): todas las versiones, cada una con su clave.
export function libresLiga(t, chars) {
	const fijas = new Map();
	for (const e of t.mk?.eq || t.eq || []) for (const j of e.c) fijas.set(j.id, j.k);
	for (const n of Object.values(t.mk?.neg || {})) if (!fijas.has(n.id)) fijas.set(n.id, n.k);
	return LG.fichasVersiones(chars, clave, t.stats, t.estrellas, fijas);
}
export function cerrarLiga(t, chars, rng = Math.random) { if (t.mk && !t.mk.pend) cerrarMercado(t, chars, rng); }
// Los 5 de un club manejado por una persona (número de club), en el orden en que los eligió. Antes de la primera pelea.
// Cómo llega cada uno a la fecha. En los clubes con persona, el que no cobró cuenta como que no está.
export function estadoFecha(t) {
	const st = LG.estadoJugadores(t.previas, t.jornada - 1);
	for (const e of t.eq || []) if (t.humanos?.includes(e.n))
		for (const j of LG.impagos(e, t.jornada)) st.set(j.k, { c: 0, pj: 0, pg: 0, ...st.get(j.k), fuera: 1, impago: true });
	return st;
}
export function elegirCinco(t, n, claves, chars, rng = Math.random) {
	if (t.mk || t.partidos.some((p) => p.gan !== null)) throw new Error("La fecha ya empezó");
	const e = t.eq.find((x) => x.n === n), st = estadoFecha(t);
	const sanos = e.c.filter((j) => !st.get(j.k)?.fuera).length;
	const elegidos = claves.map((k) => e.c.find((j) => j.k === k)).filter(Boolean);
	if (elegidos.length !== LG.TITULARES || new Set(claves).size !== LG.TITULARES) throw new Error("Tienen que ser 5 distintos");
	if (elegidos.filter((j) => st.get(j.k)?.fuera).length > Math.max(0, LG.TITULARES - sanos)) throw new Error("Pusiste un lesionado, suspendido o que no entrena y tenés otros disponibles");
	(t.mias ||= {})[n] = claves; t.part = []; t.partidos = [];
	armarLiga(t, chars, rng);
}
function cerrarMercado(t, chars, rng) {
	LG.venderExcedentes(t.mk, t.humanos || []);
	LG.completarPlanteles(t.mk, libresLiga(t, chars), rng);
	LG.ordenarPlanteles(t.mk.eq);
	// a mitad de temporada: lo que queda en caja es después de los sueldos ya pagados
	if (t.mk.mitad) for (const e of t.mk.eq) e.din += LG.pagosHechos(t.mk.mitad) * LG.masaSalarial(e) + LG.devuelto(e, t.mk.mitad);
	LG.ponerCapitanes(t.mk.eq, t.mk.triunfos);
	t.eq = t.mk.eq; t.mov = t.mk.mov;
	delete t.mk; delete t.stats; delete t.estrellas;
	armarLiga(t, chars, rng);
}
// Un jugador de un club como participante de la fecha, con su cansancio ya aplicado.
function participante(chars, j, pena, ocupados, rng) {
	let c = chars.find((x) => x.id === j.id && clave(x) === LG.baseClave(j.k)) || chars.find((x) => clave(x) === LG.baseClave(j.k));
	if (!c) { const otros = chars.filter((x) => !ocupados.has(clave(x)) && x.serie === j.s); c = otros[Math.floor(rng() * otros.length)] || chars[Math.floor(rng() * chars.length)]; }
	const p = { ...cansar(datos(c), pena), sorteo: rng() };
	// `lk` = la clave en la Liga cuando es otra versión; `clave` sigue siendo la del ranking
	if (j.k !== p.clave && LG.baseClave(j.k) === p.clave) p.lk = j.k;
	return p;
}
// Los suplentes que pueden entrar con el botón CAMBIO (lado "a" o "b" del partido): los 4 mejores que no
// están entre los 5, ni lesionados, ni al límite de partidos seguidos. Siempre da lo mismo para el mismo partido.
// Desde que cada uno elige su banco (`t.banco3`, fechas nuevas): 3 suplentes y hasta 2 cambios; antes, 1 y 1.
export const suplentesDe = (t) => (t.banco3 ? 3 : 1);
export const cambiosDe = (t) => (t.banco3 ? 2 : 1);
// Los que pueden ir al banco del club `n`: los que no están entre sus 5, sanos y descansados.
function disponibles(t, e, juegan) {
	const st = estadoFecha(t);
	return e.c.filter((j) => { const x = st.get(j.k); return !juegan.has(j.k) && !x?.fuera && !LG.sinDescanso(j, x) && (x?.c || 0) < LG.MAX_SEGUIDOS; });
}
// El banco que eligió la persona para la fecha (hasta 3). Antes de la primera pelea.
export function elegirBanco(t, n, claves) {
	if (!t.banco3) throw new Error("El banco se elige a partir de la próxima fecha");
	if (t.mk || t.partidos.some((p) => p.gan !== null)) throw new Error("La fecha ya empezó");
	const i = t.eq.findIndex((x) => x.n === n), filas = t.partidos.filter((p) => p.ea === i || p.eb === i);
	const juegan = new Set(filas.map((p) => t.part[p[p.ea === i ? "a" : "b"]]).map((p) => p.lk || p.clave));
	const sirven = new Set(disponibles(t, t.eq[i], juegan).map((j) => j.k));
	if (claves.length > suplentesDe(t) || new Set(claves).size !== claves.length || claves.some((k) => !sirven.has(k))) throw new Error("Ese no puede ir al banco");
	(t.bancos ||= {})[n] = claves;
}
export function bancoDe(t, i, lado, chars) {
	const g = t.partidos[i].g, filas = t.partidos.filter((p) => p.g === g);
	const e = t.eq[filas[0][lado === "a" ? "ea" : "eb"]], st = estadoFecha(t);
	const juegan = new Set(filas.map((p) => t.part[p[lado]]).map((p) => p.lk || p.clave));
	// si la persona no eligió, van los mejores
	const elegidos = t.bancos?.[e.n];
	return disponibles(t, e, juegan).filter((j) => !elegidos?.length || elegidos.includes(j.k))
		.map((j) => ({ j, pena: LG.penaDe(st.get(j.k)) }))
		.sort((a, b) => LG.TIER_ORDEN.indexOf(LG.tierCon(a.j.t, a.pena)) - LG.TIER_ORDEN.indexOf(LG.tierCon(b.j.t, b.pena)) || a.j.k.localeCompare(b.j.k))
		.slice(0, suplentesDe(t))
		.map(({ j, pena }) => {
			// la lesión, decidida de antemano como la de los titulares
			let h = 0;
			for (const ch of `${t.id}|${g}|${j.k}`) h = (Math.imul(h, 31) + ch.charCodeAt(0)) >>> 0;
			const azar = () => ((h = (Math.imul(h, 1664525) + 1013904223) >>> 0) / 4294967296);
			const p = participante(chars, j, pena, juegan, azar), c = st.get(j.k)?.c || 0;
			return { ...p, ...(azar() < LG.riesgoLesion(c) ? { la: LG.gravedad(azar) } : {}) };
		});
}
function armarLiga(t, chars, rng) {
	for (const e of t.eq) e.cap ||= LG.capitan(e);
	// el tier de cada uno puede haber cambiado por su rendimiento desde que se lo fichó
	for (const e of t.eq) for (const j of e.c) { const c = chars.find((x) => x.id === j.id); if (c?.tier != null) j.t = String(c.tier); }
	const lugar = new Map(), st = estadoFecha(t);
	const anotar = ({ j, infiltrado }) => {
		if (lugar.has(j.k)) return lugar.get(j.k);
		const i = t.part.push(participante(chars, j, LG.penaDe(st.get(j.k)) + (infiltrado ? LG.PENA_INFILTRADO : 0), lugar, rng)) - 1;
		if (LG.sinDescanso(j, st.get(j.k))) t.part[i].lim = 1; // juega sin haber descansado: si pelea, lo suspenden
		lugar.set(j.k, i);
		return i;
	};
	LG.cruces(t.jornada, t.eq.length).forEach(([ea, eb], g) => {
		const [ta, tb] = LG.alineaciones(t.jornada, ea, eb, t.eq, t.previas, st).map((lista, lado) => {
			const e = t.eq[[ea, eb][lado]], mia = t.mias?.[e.n];
			return mia ? mia.map((k) => ({ j: e.c.find((x) => x.k === k), infiltrado: !!st.get(k)?.fuera })) : lista;
		});
		// la lesión ya queda decidida al armar la fecha (se conoce recién después de la pelea)
		const lesion = (x) => { const c = st.get(x.j.k)?.c || 0; return c >= LG.MAX_SEGUIDOS || rng() < LG.riesgoLesion(c) ? LG.gravedad(rng) : 0; };
		for (let n = 0; n < LG.TITULARES; n++) {
			const la = lesion(ta[n]), lb = lesion(tb[n]);
			t.partidos.push({ g, j: n, ea, eb, a: anotar(ta[n]), b: anotar(tb[n]), wa: null, wb: null, gan: null, ...(la ? { la } : {}), ...(lb ? { lb } : {}) });
		}
	});
	t.size = t.part.length;
}
// Las peleas de esta fecha (lo que se guarda en `lp`), y con las anteriores para las tablas.
// Suspensión del que peleó sin descansar: 3 fechas por cada rival que volteó; va anotada en su primera pelea.
const castigo = (t, p, i, campo) => {
	// `lim` se marcó al armar la fecha; se vuelve a mirar con la regla vigente (los tier Z pasaron de 1 a 2 seguidas)
	const p0 = t.part[i];
	if (!p0.lim || (t.previas && !LG.sinDescanso(p0, estadoFecha(t).get(p0.lk || p0.clave))) || t.partidos.find((q) => q.gan !== null && (q.a === i || q.b === i)) !== p) return {};
	const n = t.partidos.filter((q) => q.gan === i).length * LG.FECHAS_POR_BAJA;
	return n ? { [campo]: n } : {};
};
export const peleasLiga = (t) => t.partidos.filter((p) => p.gan !== null).map((p) => ({ ...castigo(t, p, p.a, "sa"), ...castigo(t, p, p.b, "sb"), f: t.jornada, g: p.g, ea: p.ea, eb: p.eb, ka: t.part[p.a].lk || t.part[p.a].clave, kb: t.part[p.b].lk || t.part[p.b].clave, wa: p.wa, wb: p.wb, ...marcaCapitan(t, p), ...(p.la ? { la: p.la } : {}), ...(p.lb ? { lb: p.lb } : {}) }));

// Mundial de Animes: una jornada. `estado` = MU.estadoMundial().
export function crearMundial({ chars, estado, rng = Math.random }) {
	const { edicion, jornada, eq, ver } = estado, md = { ...estado.md };
	let nuevo = null;
	const cl = MU.clasificados(eq, estado.pelRegional);
	if (jornada === 1) {
		const t = mezclar(cl.terceros, rng);
		md.rep = nuevo = Array.from({ length: t.length / 3 }, (_, i) => t.slice(3 * i, 3 * i + 3));
		nuevo = { rep: md.rep };
	}
	if (jornada === 2) { md.gr = MU.sortearGrupos(cl, MU.delRepechaje(md.rep, estado.peleas), rng); nuevo = { gr: md.gr }; }
	const plantel = new Map(eq.map((e) => [e.s, e.c]));
	const part = [], lugar = new Map();
	const anotar = (k, serie) => {
		if (lugar.has(k)) return lugar.get(k);
		let c = versionRegional(chars, k, ver, edicion);
		if (!c) { const otros = chars.filter((x) => x.serie === serie && !lugar.has(clave(x))); c = otros[Math.floor(rng() * otros.length)] || chars[Math.floor(rng() * chars.length)]; }
		const i = part.push({ ...datos(c), sorteo: rng() }) - 1;
		lugar.set(k, i);
		return i;
	};
	const partidos = [];
	MU.cruces(jornada, md, estado.peleas).forEach(([sa, sb], g) => {
		const a = plantel.get(sa), b = plantel.get(sb);
		for (let n = 0; n < MU.PELEAS; n++) partidos.push({ g, j: n, sa, sb, a: anotar(a[n % a.length], sa), b: anotar(b[(n + jornada) % b.length], sb), wa: null, wb: null, gan: null });
	});
	return { v: 2, id: `mundial${edicion}j${jornada}`, tipo: "mundial", nombre: MU.NOMBRE_MUNDIAL, edicion, jornada, size: part.length, creado: Date.now(), part, grupos: [], partidos, llave: [], fase: "grupos", campeon: null, sub: null, auto: false, enviado: false, md, nuevo, previas: estado.peleas };
}
export const peleasMundial = (t) => t.partidos.filter((p) => p.gan !== null).map((p) => ({ f: t.jornada, g: p.g, a: p.sa, b: p.sb, ka: t.part[p.a].clave, kb: t.part[p.b].clave, wa: p.wa, wb: p.wb }));
// El anime campeón, cuando terminó la final.
export function campeonMundial(t) {
	if (t.jornada !== MU.JORNADAS || t.fase !== "fin") return null;
	const f = MU.partidosJugados(peleasMundial(t)).find((m) => m.g === 1);
	return f.wa > f.wb ? f.a : f.b;
}

// En un clásico los dos juegan de local (suben un tier y suman +10) y el que lleva más puntos en el
// torneo suma además +5 (empatados: ninguno). Devuelve los dos como van a pelear y quién tiene el +5.
export const ORDEN_TIERS = ["S", "1", "2", "3", "4", "5", "6", "7", "8", "9", "10"];
export const BONUS_LOCAL = 10, BONUS_CLASICO = 5, PASO_TIER = 5;
// Liga Regional (ida y vuelta): en cada combate hay un solo local, el primero; la vuelta invierte el cruce,
// así que en la revancha le toca al otro. El Regional Dorado no tiene local.
export const esLigaRegional = (t) => t.tipo === "regional" && t.jornada !== "oro";
function comoLocal(p) {
	const n = ORDEN_TIERS.indexOf(p.tier);
	if (n < 0) return p;
	const extra = BONUS_LOCAL + (n > 0 ? PASO_TIER : 0);
	return { ...p, tier: ORDEN_TIERS[Math.max(0, n - 1)], ataque: p.ataque + extra, defensa: p.defensa + extra };
}

export function peleadores(t, pc) {
	const a = t.part[pc.a], b = t.part[pc.b];
	if (esLigaRegional(t)) return { a: comoLocal(a), b, clasico: false, lider: null, local: 0 };
	if (!esClasico(a.clave, b.clave)) return { a, b, clasico: false, lider: null };
	const st = estadisticas(t), dif = st[pc.a].pts - st[pc.b].pts;
	const lider = dif > 0 ? 0 : dif < 0 ? 1 : null;
	const mejorar = (p, i) => {
		const n = ORDEN_TIERS.indexOf(p.tier);
		if (n < 0) return p;
		const extra = BONUS_LOCAL + (n > 0 ? PASO_TIER : 0) + (lider === i ? BONUS_CLASICO : 0);
		return { ...p, tier: ORDEN_TIERS[Math.max(0, n - 1)], ataque: p.ataque + extra, defensa: p.defensa + extra };
	};
	return { a: mejorar(a, 0), b: mejorar(b, 1), clasico: true, lider };
}

// Simulación rápida de un combate (sin motor): al mejor de 3 rounds con vida, ataque y defensa de cada uno.
// `pasos` (opcional) recibe la vida de los dos (de 0 a 1) después de cada intercambio, para animar el combate.
export function simularRound(a, b, rng = Math.random, pasos = null, inicio = [1, 1]) {
	// "Día" de cada luchador: ±30 % de rendimiento, para que haya sorpresas.
	const dia = [0.7 + 0.6 * rng(), 0.7 + 0.6 * rng()];
	const habil = (x) => 0.6 * (x === a ? dia[0] : dia[1]);
	let va = a.vida || 1000, vb = b.vida || 1000;
	let turnos = 0;
	const maxA = va, maxB = vb;
	va *= inicio[0]; vb *= inicio[1];
	while (va > 0 && vb > 0 && turnos < 2000) {
		turnos++;
		const golpe = (x, y) => {
			const p = Math.min(0.85, Math.max(0.12, 0.30 + 0.3 * (habil(x) - 0.6 * habil(y))));
			if (rng() >= p) return 0;
			const combo = 1 + 0.5 * habil(x) * rng();
			return 110 * ((x.ataque || 100) / 100) / ((y.defensa || 100) / 100) * (0.75 + 0.5 * rng()) * combo;
		};
		const ia = (a.ataque || 100) * habil(a), ib = (b.ataque || 100) * habil(b);
		if (rng() < ia / (ia + ib)) { vb -= golpe(a, b); if (vb > 0) va -= golpe(b, a); }
		else { va -= golpe(b, a); if (va > 0) vb -= golpe(a, b); }
		pasos?.push([Math.max(0, va / maxA), Math.max(0, vb / maxB)]);
	}
	return va > 0 ? 0 : vb > 0 ? 1 : rng() < 0.5 ? 0 : 1;
}
// Nota de un round según la vida (0 a 1) con la que terminó el ganador; la misma escala que dibuja el motor
// (fightscreen.go, winGrade): 0 = E … 6 = Z (sin recibir daño).
export function notaRound(vida) {
	if (vida >= 1) return 6;
	const pct = Math.floor(vida * 100), i = [80, 65, 50, 35, 20].findIndex((min) => pct >= min);
	return i < 0 ? 0 : 5 - i;
}
export function simularCombate(a, b, rng = Math.random) {
	let wa = 0, wb = 0;
	const rounds = [], grados = [[], []];
	while (wa < RONDAS_PARA_GANAR && wb < RONDAS_PARA_GANAR) {
		const pasos = [], gana = simularRound(a, b, rng, pasos);
		if (gana === 0) wa++; else wb++;
		rounds.push({ gana, pasos });
		grados[gana].push(notaRound(pasos.at(-1)[gana]));
	}
	return { wa, wb, rounds, grados };
}
// ---- Liga Shonen: 5 contra 5 en cadena (pedido del usuario) ----
// Es una sola pelea por partido: el que gana sigue con la vida que le quedó y el que pierde da paso al siguiente
// de su equipo, en el orden elegido. Los partidos que ya tenían peleas sueltas jugadas terminan como estaban.
export function equiposDe(t, i) {
	if (t.tipo !== "liga") return null;
	const g = t.partidos[i].g, filas = t.partidos.filter((p) => p.g === g);
	if (filas.length !== LG.TITULARES || filas.some((p) => p.gan !== null)) return null;
	return { a: filas.map((p) => p.a), b: filas.map((p) => p.b) };
}
export function simularEquipos(t, pc, rng = Math.random) {
	const { a, b } = pc.equipos, duelos = [];
	let m1 = 0, m2 = 0, v = [1, 1];
	while (m1 < a.length && m2 < b.length) {
		const p = peleadores(t, { a: a[m1], b: b[m2] }), pasos = [];
		const gana = simularRound(p.a, p.b, rng, pasos, v), fin = pasos.at(-1) || v;
		duelos.push({ m1, m2, g1: gana === 0, g2: gana === 1, v1: fin[0], v2: fin[1], pasos });
		if (gana === 0) { m2++; v = [Math.max(0.01, fin[0]), 1]; } else { m1++; v = [1, Math.max(0.01, fin[1])]; }
	}
	return duelos;
}
// `duelos` = [{ m1, m2 (posición en cada equipo), g1, g2 (quién ganó), v1, v2 (vida final, 0 a 1) }], del motor o
// simulados. Reemplaza las 5 filas del partido por las peleas que de verdad hubo.
export function registrarEquipos(t, pc, duelos, chars = null) {
	const i0 = t.partidos.findIndex((p) => p.g === t.partidos[pc.i].g), filas = t.partidos.slice(i0, i0 + LG.TITULARES);
	const eq = equiposDe(t, pc.i);
	if (!eq) throw new Error("Ese partido ya está jugado");
	const lesion = new Map();
	for (const f of filas) { if (f.la) lesion.set(f.a, f.la); if (f.lb) lesion.set(f.b, f.lb); }
	let m1 = 0, m2 = 0;
	const nuevas = [];
	// con el botón CAMBIO, `o1`/`o2` dicen quién era: del 0 al 4 los titulares y del 5 en más el banco
	const usados = { a: new Map(), b: new Map() }, bancos = {};
	const quien = (lado, puesto, o) => {
		const u = usados[lado];
		if (u.has(puesto)) return u.get(puesto).i;
		if ([...u.values()].some((x) => x.o === o) || (o >= LG.TITULARES && [...u.values()].filter((x) => x.o >= LG.TITULARES).length >= cambiosDe(t))) throw new Error("Cambio no permitido");
		let i = eq[lado][o];
		if (o >= LG.TITULARES) {
			const p = chars && (bancos[lado] ||= bancoDe(t, pc.i, lado, chars))[o - LG.TITULARES];
			if (!p) throw new Error("Ese suplente no está en el banco");
			const { la, ...datosP } = p;
			i = t.part.push(datosP) - 1;
			if (la) lesion.set(i, la);
			t.size = t.part.length;
		}
		if (i === undefined) throw new Error("La pelea de equipos no coincide");
		u.set(puesto, { o, i });
		return i;
	};
	for (const d of duelos) {
		if (m1 >= eq.a.length || m2 >= eq.b.length || d.m1 !== m1 || d.m2 !== m2) throw new Error("La pelea de equipos no coincide");
		const doble = d.g1 === d.g2; // los dos afuera a la vez
		const gana = doble ? (eq.a.length - m1 >= eq.b.length - m2 ? 0 : 1) : d.g1 ? 0 : 1;
		const a = quien("a", m1, d.o1 ?? m1), b = quien("b", m2, d.o2 ?? m2), grados = [[], []];
		grados[gana].push(notaRound(Math.max(0, Math.min(1, gana === 0 ? d.v1 : d.v2))));
		const f = { g: filas[0].g, j: nuevas.length, ea: filas[0].ea, eb: filas[0].eb, a, b, wa: gana === 0 ? 1 : 0, wb: gana === 1 ? 1 : 0, gan: gana === 0 ? a : b, gr: grados };
		if (lesion.has(a)) { f.la = lesion.get(a); lesion.delete(a); }
		if (lesion.has(b)) { f.lb = lesion.get(b); lesion.delete(b); }
		nuevas.push(f);
		if (doble || gana === 0) m2++;
		if (doble || gana === 1) m1++;
	}
	if (m1 < eq.a.length && m2 < eq.b.length) throw new Error("La pelea de equipos no terminó");
	t.partidos.splice(i0, LG.TITULARES, ...nuevas);
	const ult = nuevas.at(-1);
	if (t.partidos.every((p) => p.gan !== null)) { t.campeon = ult.gan; t.sub = ult.gan === ult.a ? ult.b : ult.a; t.fase = "fin"; }
	return nuevas;
}
export function simularProximo(t, rng = Math.random) {
	const pc = proximoCombate(t);
	if (!pc) return null;
	if (pc.equipos) { registrarEquipos(t, pc, simularEquipos(t, pc, rng)); return pc; }
	const { a, b } = peleadores(t, pc);
	registrarCombate(t, pc, simularCombate(a, b, rng));
	return pc;
}
export function simularTodo(t, rng = Math.random) { while (simularProximo(t, rng)); return t; }

// Resultado final (solo con t.fase === 'fin'): estadísticas, premios y lo que se suma al ranking global.
export function resumenFinal(t) {
	if (t.fase !== "fin") throw new Error("El torneo no terminó");
	const st = estadisticas(t);
	const total = st.reduce((s, x) => s + x.pts, 0);
	const oro = t.tipo === "oro", arcade = t.tipo === "arcade", poder = t.tipo === "poder" || t.tipo === "super" || t.tipo === "regional" || t.tipo === "liga" || t.tipo === "mundial" || arcade; // suman sus combates, no títulos
	// el campeón siempre duplica lo que hizo él (6 victorias = 21 → 42)
	// el subcampeón suma la mitad de lo que hizo él en ese torneo
	const premioCampeon = poder ? 0 : st[t.campeon].pts;
	const premioSub = poder ? 0 : Math.ceil(st[t.sub].pts / 2);
	// quiénes llegaron a cuartos y a semifinales
	const enRonda = (desdeElFinal) => new Set((t.llave[t.llave.length - desdeElFinal] || []).flatMap((m) => [m.a, m.b]));
	const cuartos = enRonda(3), semis = enRonda(2);
	const filas = t.part.map((p, i) => ({
		cua: !poder && cuartos.has(i) ? 1 : 0, semi: !poder && semis.has(i) ? 1 : 0,
		i, clave: p.clave, id: p.id, nombre: p.nombre, ...st[i],
		premio: i === t.campeon ? premioCampeon : i === t.sub ? premioSub : 0,
		fin: !poder && (i === t.campeon || i === t.sub) ? 1 : 0,
		cam: !oro && !poder && i === t.campeon ? 1 : 0, sub: !oro && !poder && i === t.sub ? 1 : 0,
		camo: oro && i === t.campeon ? 1 : 0, subo: oro && i === t.sub ? 1 : 0,
	}));
	return { oro, total, premioCampeon, premioSub, campeon: t.campeon, sub: t.sub, filas };
}

// Lo que cambia por ser capitán: gana = +1 (4 en total); pierde = 0 puntos (la derrota ya cuenta -1, se
// compensa con 1); empata = 1 punto (se compensa con 2).
function comoCapitan(t, i) {
	const out = { capv: 0, pts: 0, spd: 0 };
	for (const p of t.partidos) {
		if (p.gan === null || (p.a !== i && p.b !== i) || !capitanEn(t, p, i)) continue;
		if (p.gan === i) { out.capv++; out.pts++; continue; }
		const round = (p.a === i ? p.wa : p.wb) > 0;
		out.pts += (p.emp ? 1 : 0) - (round ? 2 : 1);
		out.spd += (p.emp ? 2 : 1) - (round ? 3 : 2);
	}
	return out;
}

// Compensación de cada derrota (la derrota ya cuenta -1): 3 si ganó un round y 2 si no, así queda en +2 y +1.
const perdidas = (t, i) => [...t.partidos.filter((p) => !p.des), ...t.llave.flat()]
	.filter((m) => m.gan !== null && m.gan !== i && (m.a === i || m.b === i))
	.reduce((n, m) => n + ((m.a === i ? m.wa : m.wb) > 0 ? 3 : 2), 0);

// Rounds ganados con cada nota (los desempates no suman, igual que en el resto de las estadísticas).
function notas(t, i) {
	const out = Object.fromEntries(GRADOS.map((c) => [c, 0]));
	for (const m of [...t.partidos.filter((p) => !p.des), ...t.llave.flat()]) {
		if (m.gan === null || !m.gr) continue;
		for (const g of m.a === i ? m.gr[0] : m.b === i ? m.gr[1] : []) if (GRADOS[g]) out[GRADOS[g]]++;
	}
	return out;
}

// Lo que se suma al ranking global: { <clave>: { pts, pj, v, d, rg, rp, fin, cam, sub, camo, subo, tor, cua, semi } }.
export function deltasRanking(t) {
	const r = resumenFinal(t);
	const out = {};
	const sumar = (k, x) => { const o = out[k]; if (!o) out[k] = x; else for (const [c, v] of Object.entries(x)) o[c] = (o[c] || 0) + v; };
	for (const f of r.filas) sumar(f.clave, { pts: f.pts + f.premio, pj: f.pj, v: f.v, d: f.d, rg: f.rg, rp: f.rp, fin: f.fin, cam: f.cam, sub: f.sub, camo: f.camo, subo: f.subo, tor: ["poder", "arcade", "super", "regional", "liga", "mundial"].includes(t.tipo) ? 0 : 1, cua: f.cua, semi: f.semi,
		arv: t.tipo === "arcade" ? f.v : 0, arc1: 0, arc2: 0, arc3: 0,
		// en el Súper Torneo perder no resta: 2-1 queda en +2 y 2-0 en +1 (la derrota ya cuenta -1)
		spd: ["super", "regional", "liga", "mundial"].includes(t.tipo) && f.d ? perdidas(t, f.i) : 0, supc: t.tipo === "super" && t.sig?.length === 1 && f.i === t.campeon ? 1 : 0,
		regv: t.tipo === "regional" && t.jornada === "oro" ? f.v : 0, regc: t.tipo === "regional" && t.jornada === "oro" && f.i === t.campeon ? 1 : 0,
		...notas(t, f.i) });
	for (const f of r.filas) {
		const c = comoCapitan(t, f.i), o = out[f.clave];
		o.capv = c.capv; o.pts += c.pts; o.spd += c.spd;
	}
	if (t.tipo === "arcade" && t.puesto) out[t.part[0].clave]["arc" + t.puesto] = 1;
	return out;
}
