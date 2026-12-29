import test from "node:test";
import assert from "node:assert/strict";
import * as RG from "../../web/lobby/regional.js";
import * as CA from "../../web/lobby/campeonato.js";
import * as RK from "../../web/lobby/ranking.js";

// 50 animes: la mayoría con 7 personajes, algunos con 1
const chars = Array.from({ length: 50 }, (_, s) => Array.from({ length: s < 4 ? 1 : 7 }, (_, i) => ({ id: `c${s}x${i}`, name: `C${s}x${i}`, serie: "Anime " + s, tier: "3", vida: 1000, ataque: 100, defensa: 100 }))).flat();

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

test("una liga completa: 10 fechas, campeones, Regional Dorado y edición siguiente", () => {
	const torneos = {};
	let n = 0;
	const normales = (hasta) => { while (n < hasta) torneos["n" + n] = { tipo: "normal", fecha: RG.DESDE + ++n }; };
	assert.equal(RG.estadoRegional(torneos).habilitada, false);
	const jugar = () => {
		const estado = RG.estadoRegional(torneos);
		assert.ok(estado.habilitada);
		const t = CA.crearRegional({ chars, estado });
		assert.equal(new Set(t.part.map((p) => p.clave)).size, t.part.length);
		CA.simularTodo(t);
		torneos[t.id] = { tipo: "regional", fecha: 1, pel: CA.peleasRegional(t), ...(t.jornada === 1 ? { eq: t.eq } : {}), ...(t.lid ? { lid: t.lid } : {}) };
		return t;
	};
	for (let f = 1; f <= RG.FECHAS; f++) {
		normales(2 * f);
		const t = jugar(), d = CA.deltasRanking(t);
		assert.equal(t.partidos.filter((p) => !p.des).length, 24);
		for (const x of Object.values(d)) {
			assert.ok(x.pj <= 1 && x.tor === 0 && x.cam === 0);
			assert.equal(RK.indice(x), x.v ? 3 : x.d ? (x.rg ? 2 : 1) : 0);
		}
	}
	const ligas = RG.ligasGanadas(torneos);
	assert.equal(Object.keys(ligas).length, 8);
	assert.equal(RG.estadoRegional(torneos).fecha, "oro");
	const oro = jugar(), d = CA.deltasRanking(oro);
	assert.equal(oro.part.length, 8);
	assert.equal(oro.partidos.filter((p) => !p.des).length, 28);
	const campeon = d[oro.part[oro.campeon].clave];
	assert.equal(campeon.regc, 1);
	assert.equal(RK.indice(campeon), 22 + 4 * campeon.v - campeon.d + campeon.spd);
	const sig = RG.estadoRegional(torneos);
	assert.deepEqual([sig.edicion, sig.fecha, sig.habilitada], [2, 1, false]);
	// las 8 series campeonas suman 11 en el ranking de series
	const series = RK.armarRankingSeries(Object.values(chars).map((c) => ({ clave: RK.clave(c), nombre: c.name })), chars, ligas);
	assert.equal(series.filter((s) => s.indice === 11).length, 8);
});
