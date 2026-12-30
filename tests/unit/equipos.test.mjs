// Liga Shonen: 5 contra 5 en cadena.
import { test } from "node:test";
import assert from "node:assert/strict";
import * as CA from "../../web/lobby/campeonato.js";
import * as LG from "../../web/lobby/liga.js";

const chars = Array.from({ length: 420 }, (_, i) => ({ id: `c${i}`, name: `C${i}`, serie: `S${i % 40}`, grupo: `C${i}`, tier: String(1 + (i % 5)), vida: 1000, ataque: 100, defensa: 100 }));
const rng = (s = 7) => () => ((s = (s * 16807) % 2147483647) / 2147483647);
const nueva = (r) => { const t = CA.crearLiga({ chars, estado: LG.estadoLiga({}), rng: r }); while (t.mk) CA.resolverLiga(t, true, chars, r); return t; };

test("un partido es una sola pelea: entra el siguiente del que perdió y el ganador conserva el daño", () => {
	const r = rng(), t = nueva(r), pc = CA.proximoCombate(t);
	assert.equal(pc.equipos.a.length, 5);
	const d = CA.simularEquipos(t, pc, r);
	assert.ok(d.length >= 5 && d.length <= 9);
	d.slice(1).forEach((x, i) => {
		const antes = d[i];
		assert.equal(x.m1, antes.m1 + (antes.g1 ? 0 : 1));
		assert.equal(x.m2, antes.m2 + (antes.g1 ? 1 : 0));
		assert.ok(x.pasos[0][antes.g1 ? 0 : 1] <= (antes.g1 ? antes.v1 : antes.v2) + 1e-9);
	});
	const filas = CA.registrarEquipos(t, pc, d);
	const ga = filas.filter((x) => x.gan === x.a).length;
	assert.equal(Math.max(ga, filas.length - ga), 5);
	assert.throws(() => CA.registrarEquipos(t, pc, d));
});

test("toda la fecha se juega y las tablas cuentan bien", () => {
	const r = rng(11), t = CA.simularTodo(nueva(r), r);
	assert.equal(t.fase, "fin");
	const peleas = CA.peleasLiga(t);
	assert.equal(LG.partidosJugados(peleas).length, 10);
	for (const m of LG.partidosJugados(peleas)) assert.equal(Math.max(m.wa, m.wb), 5);
	const st = LG.estadoJugadores(peleas, 1);
	assert.ok([...st.values()].every((s) => s.c === 1)); // cansa como un partido, aunque pelee varias veces
	assert.ok([...st.values()].some((s) => s.pj > 1));
	CA.deltasRanking(t);
});

test("el motor puede reportar que los dos cayeron a la vez, y una pelea cortada no se cuenta", () => {
	const t = nueva(rng(3)), pc = CA.proximoCombate(t);
	assert.throws(() => CA.registrarEquipos(t, pc, [{ m1: 0, m2: 0, g1: true, g2: false, v1: 0.5, v2: 0 }]));
	assert.equal(t.partidos.length, 50);
	const d = [0, 1, 2, 3, 4].map((m) => ({ m1: m, m2: m, g1: true, g2: true, v1: 0, v2: 0 }));
	assert.equal(CA.registrarEquipos(t, pc, d).length, 5);
});
