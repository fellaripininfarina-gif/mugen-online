import { test } from "node:test";
import assert from "node:assert/strict";
import * as MU from "../../web/lobby/mundial.js";
import * as RG from "../../web/lobby/regional.js";
import * as CA from "../../web/lobby/campeonato.js";

const semilla = (n) => () => (n = (n * 48271) % 2147483647) / 2147483647;
const chars = Array.from({ length: 18 * 6 * 5 }, (_, i) => ({ id: `p${i}`, name: `P${i}`, serie: `S${i % 108}`, tier: "3", vida: 1000, ataque: 110, defensa: 110 }));
const lados = (t) => JSON.stringify(CA.peleasRegional(t));

test("del Regional al Mundial: 10 fechas, 9 jornadas, un campeón y vuelve a empezar", () => {
	const rng = semilla(5), torneos = {};
	let n = 0;
	const normales = () => { for (let i = 0; i < 25; i++) torneos[`n${n++}`] = { tipo: "normal", fecha: RG.DESDE + n }; };
	normales();
	for (let f = 1; f <= RG.FECHAS * 2; f++) {
		const t = CA.crearRegional({ chars, estado: RG.estadoRegional(torneos), rng });
		CA.simularTodo(t, rng);
		torneos[t.id] = { tipo: "regional", pel: JSON.parse(lados(t)), mitad: t.mitad, ...(f === 1 ? { eq: t.eq, ver: t.ver } : {}), ...(t.lid ? { lid: t.lid } : {}) };
	}
	let campeon = null, series = null;
	for (let j = 1; j <= MU.JORNADAS; j++) {
		const reg = RG.estadoRegional(torneos);
		assert.equal(reg.fecha, "mundial");
		const estado = MU.estadoMundial(torneos, reg);
		assert.equal(estado.jornada, j);
		const t = CA.crearMundial({ chars, estado, rng });
		assert.equal(t.partidos.length, MU.PARTIDOS_POR_JORNADA[j - 1] * 5);
		for (let g = 0; g < MU.PARTIDOS_POR_JORNADA[j - 1]; g++) assert.notEqual(t.partidos[g * 5].sa, t.partidos[g * 5].sb);
		if (j === 2) { series = t.md.gr.flat(); assert.equal(new Set(series).size, 48); }
		if (j === 5) assert.equal(new Set(t.partidos.flatMap((p) => [p.sa, p.sb])).size, 32);
		CA.simularTodo(t, rng);
		assert.equal(t.fase, "fin");
		assert.ok(CA.deltasRanking(t));
		assert.ok(t.size <= 300 && CA.resumenFinal(t).total <= 1500, `${t.size} ${CA.resumenFinal(t).total}`);
		assert.ok(JSON.stringify(CA.peleasMundial(t)).length < 40000);
		campeon = CA.campeonMundial(t);
		torneos[t.id] = { tipo: "mundial", mj: JSON.stringify(CA.peleasMundial(t)), ...(t.nuevo ? { md: JSON.stringify(t.nuevo) } : {}), ...(campeon ? { camp: campeon } : {}) };
	}
	assert.ok(series.includes(campeon));
	assert.equal(MU.mundialesGanados(torneos)[campeon], 1);
	const sig = RG.estadoRegional(torneos);
	assert.equal(sig.edicion, 2);
	assert.equal(sig.fecha, 1);
});
