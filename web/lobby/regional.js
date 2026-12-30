// SHONEN RIVALS — LIGA REGIONAL y REGIONAL DORADO. Módulo puro.
// 18 regiones de 6 animes, que quedan SIEMPRE en su región; en cada edición se sortean solo los personajes
// (5 por anime, o los que tenga) y quedan fijos; pelean por turno: una vez por vuelta cada uno. Una edición ya empezada sigue con las regiones con las que arrancó. Ida y vuelta: 10 fechas, una por
// torneo normal. Cada fecha va en dos mitades (pedido del usuario): las primeras 9 regiones tras un torneo y las
// otras 9 tras el siguiente (la segunda se guarda como f<fecha>b). En cada fecha cada anime pelea una vez contra otro de su región (un personaje al azar de cada uno).
// Liga: ganar 3, perder 2-1 2, perder 2-0 1. El anime campeón de cada región suma +11 en el ranking de series y su
// mejor luchador juega el Regional Dorado (el reducido: 18 a eliminación directa, +4 / +2 / +1 y el campeón +22).
// Cada fecha se guarda en torneos/regional<edición>f<fecha> (`pel` = resultados; la 1.ª trae `eq`, los equipos;
// la 10.ª trae `lid`, los campeones) y el Dorado en torneos/regional<edición>oro.
import { capitanDe } from "./capitanes.js";
export const NOMBRE_REGIONAL = "LIGA REGIONAL", NOMBRE_DORADO = "REGIONAL DORADO";
export const REGIONES = ["Región Norte", "Región Sur", "Región Este", "Región Oeste", "Región del Cielo", "Región del Abismo", "Región Fénix", "Región Dragón", "Región del Trueno", "Región del Hielo", "Región del Desierto", "Región del Mar", "Región del Volcán", "Región del Bosque", "Región de la Luna", "Región del Sol", "Región del Tigre", "Región del Titán"];
// Ícono y color de cada región, en el mismo orden.
export const ESTILOS = [["❄️", "#7cc4ff"], ["🌴", "#3ddc84"], ["🌅", "#ff9d4d"], ["🌵", "#e0b36a"], ["☁️", "#a9d8ff"], ["🌀", "#9d6bff"], ["🔥", "#ff5c4d"], ["🐉", "#2fd1b0"], ["⚡", "#ffd93d"], ["🧊", "#8ef0ff"], ["🏜️", "#d99a4e"], ["🌊", "#3d8bff"], ["🌋", "#ff6a2b"], ["🌲", "#6fbf4a"], ["🌙", "#c9b8ff"], ["☀️", "#ffc233"], ["🐯", "#ff8a1f"], ["🗿", "#ff6fae"]];
export const POR_REGION = 6, PLANTEL = 5, FECHAS = 10, CADA = 1;
const JORNADAS_MUNDIAL = 9;
export const DESDE = Date.parse("2026-12-29T01:00:00-03:00"); // cuentan los torneos normales desde acá

const lista = (x) => Object.values(x || {});
const azar = (arr, rng) => {
	const a = arr.slice();
	for (let i = a.length - 1; i > 0; i--) { const j = Math.floor(rng() * (i + 1)); [a[i], a[j]] = [a[j], a[i]]; }
	return a;
};

// Las regiones que tiene un juego de equipos (las ediciones viejas empezaron con 8).
export const regionesDe = (eq) => REGIONES.slice(0, lista(eq).length / POR_REGION);

// Los equipos: [{ s: serie, c: [claves] }]; la región i son los lugares 6i a 6i+5. `base` = equipos de la edición
// anterior: cada anime conserva su lugar (y su región); los lugares nuevos se sortean entre los que no tienen región.
export function sortearEquipos(chars, clave, rng = Math.random, base = null) {
	const series = new Map();
	for (const c of chars) if (c.serie) { if (!series.has(c.serie)) series.set(c.serie, new Set()); series.get(c.serie).add(clave(c)); }
	// si faltan animes para las 18, se arman las regiones que entren completas
	const total = Math.min(REGIONES.length, Math.floor(series.size / POR_REGION)) * POR_REGION;
	if (!total) throw new Error("No hay suficientes animes para la Liga Regional");
	const fijos = lista(base).map((e) => e.s), libres = azar([...series.keys()].filter((s) => !fijos.includes(s)), rng);
	return Array.from({ length: total }, (_, i) => (series.has(fijos[i]) ? fijos[i] : libres.pop()))
		.map((s) => {
			// el capitán (protagonista o co-protagonista) siempre está en el plantel
			const todos = [...series.get(s)], cap = capitanDe(s, todos, chars, clave);
			return { s, cap, c: azar([cap, ...azar(todos.filter((k) => k !== cap), rng).slice(0, PLANTEL - 1)], rng) };
		});
}

// El campeón de cada región en la última Liga terminada: { serie: número de región (1…) }. Con la Liga sin terminar no hay.
export function mejoresDeRegion(torneos) {
	let out = {};
	for (let e = 1; torneos?.[`regional${e}f1`]; e++) {
		const lid = lista((torneos[`regional${e}f${FECHAS}b`] || torneos[`regional${e}f${FECHAS}`])?.lid);
		if (lid.length) out = Object.fromEntries(lid.map((x, r) => [x.s, r + 1]));
	}
	return out;
}

// A quién le toca en la fecha f: el plantel va por turno.
export const turno = (plantel, fecha) => plantel[(fecha - 1) % plantel.length];

// Cruces de una fecha (1 a 10) entre los 6 de una región: posiciones 0..5. La vuelta invierte la ida.
export function cruzarFecha(fecha) {
	const j = (fecha - 1) % 5, rueda = [1, 2, 3, 4, 5];
	const orden = [0, ...rueda.slice(j), ...rueda.slice(0, j)];
	const pares = [[orden[0], orden[5]], [orden[1], orden[4]], [orden[2], orden[3]]];
	return fecha > 5 ? pares.map(([a, b]) => [b, a]) : pares;
}

// Lo que hizo cada lado en una pelea: [puntos de liga A, puntos B]. El capitán vale doble filo: si gana, su anime
// suma 4; si pierde no suma nada, salvo que haya sido empate (desempatado por vida), que suma 1.
export const PUNTOS_CAPITAN = 4;
const puntos = (wa, wb) => (wa > wb ? [3, wb ? 2 : 1] : [wa ? 2 : 1, 3]);
// (`cp` de la pelea: 1 = el de `a` era capitán, 2 = el de `b`; las jugadas antes de los capitanes no la tienen)
const lados = (m) => {
	let [pa, pb] = puntos(m.wa, m.wb);
	if (m.cp & 1) pa = m.wa > m.wb ? PUNTOS_CAPITAN : m.em ? 1 : 0;
	if (m.cp & 2) pb = m.wb > m.wa ? PUNTOS_CAPITAN : m.em ? 1 : 0;
	return [[m.a, m.ka, m.wa, m.wb, pa], [m.b, m.kb, m.wb, m.wa, pb]];
};

// Tabla de una región a partir de todas las peleas jugadas. Entre empatados en puntos manda el desempate.
export function tablaRegion(eq, pel, r) {
	const filas = eq.slice(r * POR_REGION, (r + 1) * POR_REGION).map((e, j) => ({ t: r * POR_REGION + j, serie: e.s, pj: 0, g: 0, p: 0, rg: 0, rp: 0, pts: 0, des: 0, ddif: 0 }));
	const de = (t) => filas[t - r * POR_REGION];
	for (const m of pel) {
		if (m.r !== r) continue;
		for (const [t, , w, l, p] of lados(m)) {
			const f = de(t);
			if (m.des) { f.des += p; f.ddif += w - l; continue; }
			f.pj++; f.pts += p; f.rg += w; f.rp += l;
			if (w > l) f.g++; else f.p++;
		}
	}
	return filas.sort((x, y) => y.pts - x.pts || y.des - x.des || y.ddif - x.ddif || (y.rg - y.rp) - (x.rg - x.rp) || y.rg - x.rg || x.t - y.t);
}

// El mejor luchador de un equipo en la liga: puntos, victorias y diferencia de rounds.
export function mejorDe(pel, t) {
	const st = new Map();
	for (const m of pel) {
		if (m.des) continue;
		for (const [ti, k, w, l, p] of lados(m)) {
			if (ti !== t) continue;
			const s = st.get(k) || { p: 0, v: 0, dif: 0 };
			s.p += p; s.v += w > l ? 1 : 0; s.dif += w - l;
			st.set(k, s);
		}
	}
	return [...st].sort((a, b) => b[1].p - a[1].p || b[1].v - a[1].v || b[1].dif - a[1].dif || a[0].localeCompare(b[0]))[0]?.[0] || null;
}

// Los puntos de ranking de un Regional se suman recién cuando termina (pedido del usuario): hasta ahí cada mitad de
// fecha los guarda en `pend`.
// Lo próximo del Regional: { edicion, mitad (1 o 2), fecha (1..10, u "oro"), habilitada, faltan, eq, pel, lid }.
export function estadoRegional(torneos) {
	const jugados = Object.values(torneos || {}).filter((t) => t?.tipo === "normal" && t.fecha >= DESDE).length;
	let edicion = 1;
	// una edición termina cuando se juega la final de su Mundial (antes de eso, con el Dorado)
	while (torneos?.[`mundial${edicion}j${JORNADAS_MUNDIAL}`] || torneos?.[`regional${edicion}oro`]) edicion++;
	// una fecha está completa con sus dos mitades (las jugadas antes, enteras, no tienen `mitad`)
	const doc = (f, b = "") => torneos?.[`regional${edicion}f${f}${b}`];
	let fecha = 1, mitad = 1;
	const hechas = [];
	for (; fecha <= FECHAS && doc(fecha); fecha++) {
		hechas.push(doc(fecha));
		if (!doc(fecha).mitad) continue;
		if (!doc(fecha, "b")) { mitad = 2; break; }
		hechas.push(doc(fecha, "b"));
	}
	// turnos usados: cada mitad de fecha y cada jornada de Mundial ocupan un torneo normal
	const usados = Object.entries(torneos || {}).filter(([id, t]) => (t?.tipo === "regional" && !id.endsWith("oro")) || t?.tipo === "mundial").length;
	const faltan = Math.max(0, (usados + 1) * CADA - jugados);
	const pend = hechas.map((t) => t.pend).filter(Boolean);
	const eq = hechas.length ? lista(hechas[0].eq).map((e) => ({ s: e.s, c: lista(e.c), ...(e.cap ? { cap: e.cap } : {}) })) : null;
	const pel = hechas.flatMap((t) => lista(t.pel)), ver = hechas[0]?.ver || null;
	// el Mundial necesita las 18 regiones; una edición vieja con menos termina con el Dorado
	if (fecha > FECHAS && eq.length < REGIONES.length * POR_REGION) return { edicion, fecha: "oro", habilitada: true, faltan: 0, eq, ver, pel, lid: lista(hechas.at(-1).lid) };
	if (fecha > FECHAS) {
		return { edicion, fecha: "mundial", habilitada: faltan === 0, faltan, eq, ver, pel, lid: lista(hechas.at(-1).lid) };
	}
	// las regiones son fijas: se heredan de la última edición que las tenga
	let base = null;
	for (let e = edicion - 1; e > 0 && !eq; e--) if (torneos[`regional${e}f1`]) { base = lista(torneos[`regional${e}f1`].eq); break; }
	return { edicion, fecha, mitad, habilitada: faltan === 0, faltan, eq, ver, base, pel, pend, lid: null };
}

// Ligas ganadas por cada serie (suman +11 en el ranking de series): { serie: cantidad }.
export function ligasGanadas(torneos) {
	const out = {};
	for (const t of Object.values(torneos || {})) if (t?.tipo === "regional") for (const x of lista(t.lid)) out[x.s] = (out[x.s] || 0) + 1;
	return out;
}
