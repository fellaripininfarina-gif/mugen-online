import test from "node:test";
import assert from "node:assert/strict";
import * as RG from "../../web/lobby/regional.js";
import * as CA from "../../web/lobby/campeonato.js";
import * as RK from "../../web/lobby/ranking.js";

// 112 animes: la mayoría con 7 personajes, algunos con 1
const chars = Array.from({ length: 112 }, (_, s) => Array.from({ length: s < 4 ? 1 : 7 }, (_, i) => ({ id: `c${s}x${i}`, name: `C${s}x${i}`, serie: "Anime " + s, tier: "3", vida: 1000, ataque: 100, defensa: 100 }))).flat();

test("fechas: ida y vuelta, todos contra todos", () => {
	const veces = new Map();
	for (let f = 1; f <= RG.FECHAS; f++) {
		const pares = RG.cruzarFecha(f);
		assert.equal(new Set(pares.flat()).size, 6);
		for (const p of pares) veces.set(p.join("-"), (veces.get(p.join("-")) || 0) + 1);
	}
	assert.equal(veces.size, 30);
	assert.ok([...veces.values()].every((n) => n === 1));
});

test("una liga completa: 10 fechas, campeones y pasa al Mundial", () => {
	const torneos = {}, suma = {};
	let n = 0;
	const normales = (hasta) => { while (n < hasta) torneos["n" + n] = { tipo: "normal", fecha: RG.DESDE + ++n }; };
	assert.equal(RG.estadoRegional(torneos).habilitada, false);
	const jugar = () => {
		const estado = RG.estadoRegional(torneos);
		assert.ok(estado.habilitada);
		const t = CA.crearRegional({ chars, estado });
		assert.equal(new Set(t.part.map((p) => p.clave)).size, t.part.length);
		CA.simularTodo(t);
		torneos[t.id] = { tipo: "regional", fecha: 1, pel: CA.peleasRegional(t), mitad: t.mitad, ...(CA.cuentaRanking(t).pend ? { pend: CA.cuentaRanking(t).pend } : {}), ...(t.jornada === 1 && t.mitad === 1 ? { eq: t.eq, ver: t.ver } : {}), ...(t.lid ? { lid: t.lid } : {}) };
		return t;
	};
	for (let f = 1; f <= RG.FECHAS; f++) {
		for (const mitad of [1, 2]) {
			const turnos = (f - 1) * 2 + mitad;
			normales(turnos - 1);
			assert.equal(RG.estadoRegional(torneos).habilitada, false);
			normales(turnos);
			assert.deepEqual([RG.estadoRegional(torneos).fecha, RG.estadoRegional(torneos).mitad], [f, mitad]);
			const t = jugar(), d = CA.deltasRanking(t);
			assert.equal(t.partidos.filter((p) => !p.des).length, 27);
			assert.equal(!!t.lid, f === RG.FECHAS && mitad === 2);
			const cuenta = CA.cuentaRanking(t);
			for (const [k, x] of Object.entries(d)) suma[k] = (suma[k] || 0) + x.pj;
			if (turnos < RG.FECHAS * 2) { assert.deepEqual([cuenta.d, cuenta.cl], [{}, {}]); assert.ok(cuenta.pend.length < 60000); }
			else {
				assert.equal(cuenta.pend, null);
				assert.deepEqual(Object.fromEntries(Object.entries(cuenta.d).map(([k, x]) => [k, x.pj])), suma);
				for (const k of Object.keys(cuenta.d)) assert.ok(cuenta.nombres[k] && cuenta.d[k].pj <= 18 && cuenta.d[k].pts <= 72);
				for (const rivales of Object.values(cuenta.cl)) for (const h of Object.values(rivales)) assert.ok(h.v <= 4 && h.d <= 4);
			}
			for (const x of Object.values(d)) {
				assert.ok(x.pj <= 1 && x.tor === 0 && x.cam === 0);
				assert.equal(RK.indice(x), x.capv ? 4 : x.v ? 3 : x.d ? (x.rg ? 2 : 1) - (x.spd < 2 ? (x.rg ? 2 : 1) : 0) : 0);
			}
		}
	}
	const ligas = RG.ligasGanadas(torneos);
	assert.equal(Object.keys(ligas).length, 18);
	// terminada la Liga se juega el Mundial (ver mundial.test.mjs); el Dorado ya no existe
	assert.equal(RG.estadoRegional(torneos).fecha, "mundial");
	// las 18 series campeonas suman 11 en el ranking de series
	const series = RK.armarRankingSeries(Object.values(chars).map((c) => ({ clave: RK.clave(c), nombre: c.name })), chars, ligas);
	assert.equal(series.filter((s) => s.indice === 11).length, 18);
});

test("cada anime queda siempre en su región: se sortean solo los personajes", () => {
	const uno = RG.sortearEquipos(chars, RK.clave);
	const viejos = uno.slice(0, 48); // una edición de las de 8 regiones
	const dos = RG.sortearEquipos(chars, RK.clave, Math.random, viejos);
	assert.deepEqual(dos.slice(0, 48).map((e) => e.s), viejos.map((e) => e.s));
	assert.equal(new Set(dos.map((e) => e.s)).size, 108);
	assert.equal(RG.regionesDe(viejos).length, 8);
	const t = CA.crearRegional({ chars, estado: { edicion: 1, fecha: 2, eq: viejos, pel: [] } });
	assert.equal(t.partidos.length, 12); // media fecha: 4 de las 8 regiones
});

test("plantel fijo: como mucho una vez por vuelta y dos en total", () => {
	const eq = RG.sortearEquipos(chars, RK.clave);
	for (const e of eq) {
		const fechas = Array.from({ length: RG.FECHAS }, (_, i) => RG.turno(e.c, i + 1));
		if (e.c.length < 5) continue;
		assert.equal(new Set(fechas.slice(0, 5)).size, 5);
		assert.equal(new Set(fechas.slice(5)).size, 5);
		assert.equal(new Set(fechas).size, 5);
		for (const k of e.c) assert.equal(fechas.filter((x) => x === k).length, 2);
	}
});

test("un personaje con varias tarjetas juega toda la edición con la misma", () => {
	const dobles = [...chars, ...chars.map((c) => ({ ...c, id: c.id + "-v2", grupo: c.name }))].map((c) => ({ ...c, grupo: c.grupo || c.name }));
	const eq = RG.sortearEquipos(dobles, RK.clave);
	const uno = CA.crearRegional({ chars: dobles, estado: { edicion: 1, fecha: 1, eq: null, pel: [] } });
	const otra = CA.crearRegional({ chars: dobles, estado: { edicion: 1, fecha: 7, eq: uno.eq, ver: uno.ver, pel: [] } });
	for (const p of otra.part) assert.equal(p.id, uno.ver[p.clave]);
	assert.ok(eq.length && Object.keys(uno.ver).length >= eq.length);
});
