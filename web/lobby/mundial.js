// SHONEN RIVALS — MUNDIAL DE ANIMES. Módulo puro (sin DOM ni red).
// Se juega cuando termina la Liga Regional: cada anime es una selección (su plantel de la Liga). Los 2 primeros de
// cada región clasifican directo (36); los 18 terceros juegan el repechaje (6 zonas de 3, pasan 2). Con los 48:
// 12 grupos de 4, pasan 2 y los 8 mejores terceros, y eliminación directa desde 16avos. Cada partido son 5 peleas.
// Una jornada por torneo normal: torneos/mundial<edición>j<1..9> (`mj` = peleas; `md` = sorteo en la 1 y la 2).
import * as RG from "./regional.js";

export const NOMBRE_MUNDIAL = "MUNDIAL DE ANIMES", JORNADAS = 9, PELEAS = 5;
export const ETAPAS = ["REPECHAJE", "GRUPOS · FECHA 1", "GRUPOS · FECHA 2", "GRUPOS · FECHA 3", "16AVOS DE FINAL", "OCTAVOS DE FINAL", "CUARTOS DE FINAL", "SEMIFINALES", "FINAL Y TERCER PUESTO"];
export const nombreJornada = (j) => ETAPAS[j - 1];
export const PARTIDOS_POR_JORNADA = [18, 24, 24, 24, 16, 8, 4, 2, 2];

const lista = (x) => Object.values(x || {});
const leer = (x, def) => { try { return JSON.parse(x) ?? def; } catch { return def; } };
const azar = (arr, rng) => {
	const a = arr.slice();
	for (let i = a.length - 1; i > 0; i--) { const j = Math.floor(rng() * (i + 1)); [a[i], a[j]] = [a[j], a[i]]; }
	return a;
};

// Cómo quedó cada región: { primeros, segundos, terceros } (nombres de anime).
export function clasificados(eq, pel) {
	const tablas = RG.regionesDe(eq).map((_, r) => RG.tablaRegion(eq, pel, r));
	return { primeros: tablas.map((t) => t[0].serie), segundos: tablas.map((t) => t[1].serie), terceros: tablas.map((t) => t[2].serie) };
}

// Partidos agrupados por (jornada, número): { f, g, a, b, wa, wb, ra, rb }.
export function partidosJugados(peleas) {
	const m = new Map();
	for (const x of peleas) {
		const k = `${x.f}:${x.g}`;
		if (!m.has(k)) m.set(k, { f: x.f, g: x.g, a: x.a, b: x.b, wa: 0, wb: 0, ra: 0, rb: 0 });
		const p = m.get(k);
		p.wa += x.wa > x.wb ? 1 : 0; p.wb += x.wb > x.wa ? 1 : 0; p.ra += x.wa; p.rb += x.wb;
	}
	return [...m.values()].sort((x, y) => x.f - y.f || x.g - y.g);
}
const ganador = (m) => (m.wa > m.wb ? m.a : m.b);
const perdedor = (m) => (m.wa > m.wb ? m.b : m.a);

// Tabla de una zona o grupo, con los partidos de las jornadas `desde` a `hasta`.
export function tabla(equipos, peleas, desde, hasta) {
	const filas = equipos.map((s, i) => ({ s, i, pj: 0, g: 0, p: 0, gf: 0, gc: 0, rf: 0, rc: 0, pts: 0 }));
	const de = new Map(filas.map((f) => [f.s, f]));
	for (const m of partidosJugados(peleas)) {
		if (m.f < desde || m.f > hasta || !de.has(m.a) || !de.has(m.b)) continue;
		for (const [s, w, l, rw, rl] of [[m.a, m.wa, m.wb, m.ra, m.rb], [m.b, m.wb, m.wa, m.rb, m.ra]]) {
			const f = de.get(s);
			f.pj++; f.gf += w; f.gc += l; f.rf += rw; f.rc += rl;
			if (w > l) { f.g++; f.pts += 3; } else f.p++;
		}
	}
	return filas.sort(mejor);
}
const mejor = (x, y) => y.pts - x.pts || (y.gf - y.gc) - (x.gf - x.gc) || (y.rf - y.rc) - (x.rf - x.rc) || y.rf - x.rf || x.i - y.i;

// Los 12 que salen del repechaje y los 48 del Mundial.
export const delRepechaje = (rep, peleas) => rep.flatMap((z) => tabla(z, peleas, 1, 1).slice(0, 2).map((x) => x.s));
// Cuatro bolilleros de 12: primeros de región, segundos y repechaje; cada grupo recibe uno de cada uno.
export function sortearGrupos({ primeros, segundos }, repechaje, rng = Math.random) {
	const orden = [...azar(primeros, rng), ...azar(segundos, rng), ...azar(repechaje, rng)];
	const bolas = [0, 1, 2, 3].map((n) => azar(orden.slice(n * 12, n * 12 + 12), rng));
	return Array.from({ length: 12 }, (_, g) => bolas.map((b) => b[g]));
}
const CRUCES_GRUPO = [[[0, 1], [2, 3]], [[0, 2], [1, 3]], [[0, 3], [1, 2]]];
// Orden de cabezas de serie de una llave de n: los mejores se cruzan recién al final.
const siembra = (n) => { let o = [0]; while (o.length < n) o = o.flatMap((s) => [s, o.length * 2 - 1 - s]); return o; };
export function clasificadosDeGrupos(gr, peleas) {
	const tablas = gr.map((g) => tabla(g, peleas, 2, 4));
	const puesto = (n) => tablas.map((t, g) => ({ ...t[n], i: g })).sort(mejor);
	return [...puesto(0), ...puesto(1), ...puesto(2).slice(0, 8)].map((x) => x.s);
}

// Los partidos de una jornada: [[anime, anime]].
export function cruces(j, md, peleas) {
	if (j === 1) return md.rep.flatMap((z) => [[z[0], z[1]], [z[1], z[2]], [z[2], z[0]]]);
	if (j <= 4) return md.gr.flatMap((g) => CRUCES_GRUPO[j - 2].map(([a, b]) => [g[a], g[b]]));
	if (j === 5) {
		const c = clasificadosDeGrupos(md.gr, peleas), o = siembra(32);
		return Array.from({ length: 16 }, (_, i) => [c[o[2 * i]], c[o[2 * i + 1]]]);
	}
	const antes = partidosJugados(peleas).filter((m) => m.f === j - 1);
	if (j === 9) return [[perdedor(antes[0]), perdedor(antes[1])], [ganador(antes[0]), ganador(antes[1])]]; // tercer puesto y final
	return Array.from({ length: antes.length / 2 }, (_, i) => [ganador(antes[2 * i]), ganador(antes[2 * i + 1])]);
}

// Lo próximo del Mundial: solo cuando la Liga Regional terminó (`regional.fecha === "mundial"`).
export function estadoMundial(torneos, regional) {
	if (regional?.fecha !== "mundial") return null;
	const e = regional.edicion;
	let jornada = 1;
	while (torneos?.[`mundial${e}j${jornada}`]) jornada++;
	const hechas = Array.from({ length: jornada - 1 }, (_, i) => torneos[`mundial${e}j${i + 1}`]);
	const md = { ...leer(hechas[0]?.md, {}), ...leer(hechas[1]?.md, {}) };
	return { edicion: e, jornada, habilitada: regional.habilitada, faltan: regional.faltan, eq: regional.eq, ver: regional.ver, pelRegional: regional.pel, md, peleas: hechas.flatMap((t) => leer(t.mj, [])) };
}

// Mundiales ganados por cada anime: { anime: cantidad }.
export function mundialesGanados(torneos) {
	const out = {};
	for (const t of lista(torneos)) if (t?.tipo === "mundial" && t.camp) out[t.camp] = (out[t.camp] || 0) + 1;
	return out;
}
