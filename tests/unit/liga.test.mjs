import { test } from "node:test";
import assert from "node:assert/strict";
import * as LG from "../../web/lobby/liga.js";
import * as CA from "../../web/lobby/campeonato.js";
import { clave } from "../../web/lobby/ranking.js";

const semilla = (n) => () => (n = (n * 48271) % 2147483647) / 2147483647;
const chars = Array.from({ length: 260 }, (_, i) => ({ id: `p${i}`, name: `P${i}`, tier: ["S", "1", "2", "3", "4", "5"][i % 6], serie: `S${i % 30}`, vida: 1000, ataque: 100, defensa: 100 }));

test("mercado: 20 equipos de 10 sin repetidos, sin plata negativa y con movimientos en orden", () => {
	for (let s = 1; s <= 20; s++) {
		const { eq, mov } = LG.armarMercado(chars, clave, {}, semilla(s));
		assert.equal(eq.length, 20);
		const todos = eq.flatMap((e) => e.c.map((j) => j.k));
		assert.equal(todos.length, 200);
		assert.equal(new Set(todos).size, 200);
		assert.ok(eq.every((e) => e.din >= 0 && e.ini >= 100));
		assert.ok(mov.length > 20, `pocos movimientos: ${mov.length}`);
		assert.ok(mov.every((m, i) => !i || m.d >= mov[i - 1].d));
	}
});

test("más tier S, menos presupuesto", () => assert.ok(LG.presupuesto(0) > LG.presupuesto(1) && LG.presupuesto(1) > LG.presupuesto(3)));

test("9 fechas: todos contra todos una vez dentro de la zona", () => {
	const vistos = new Set();
	for (let f = 1; f <= 9; f++) {
		const c = LG.cruces(f, []);
		assert.equal(c.length, 10);
		assert.equal(new Set(c.flat()).size, 20);
		for (const [a, b] of c) { assert.equal(Math.floor(a / 10), Math.floor(b / 10)); vistos.add([a, b].sort((x, y) => x - y).join("-")); }
	}
	assert.equal(vistos.size, 90);
});

test("una temporada completa: 13 fechas y queda un campeón", () => {
	const rng = semilla(7), torneos = {};
	for (let f = 1; f <= LG.FECHAS; f++) {
		const estado = LG.estadoLiga(torneos);
		assert.equal(estado.fecha, f);
		assert.ok(estado.habilitada);
		const t = CA.crearLiga({ chars, estado, rng });
		assert.equal(t.partidos.length, (f <= 9 ? 10 : [8, 4, 2, 1][f - 10]) * 5);
		CA.simularTodo(t, rng);
		assert.equal(t.fase, "fin");
		assert.ok(CA.deltasRanking(t));
		assert.ok(CA.resumenFinal(t).total <= 500);
		assert.ok(t.size <= 100);
		assert.ok(JSON.stringify({ eq: t.eq, mov: t.mov }).length < 100000);
		assert.ok(JSON.stringify(CA.peleasLiga(t)).length < 30000);
		torneos[t.id] = { tipo: "liga", fecha: f * 10, lp: JSON.stringify(CA.peleasLiga(t)), ...(f === 1 ? { mer: JSON.stringify({ eq: t.eq, mov: t.mov }) } : {}) };
		assert.equal(LG.estadoLiga(torneos).habilitada, false);
		torneos[`n${f}`] = { tipo: "normal", fecha: f * 10 + 1 };
	}
	const sig = LG.estadoLiga(torneos);
	assert.equal(sig.edicion, 2);
	const montos = Object.values(sig.premios).sort((a, b) => b - a);
	assert.deepEqual(montos, [300, 200, 120, 120, 80, 80, 80, 80, 50, 50, 50, 50, 50, 50, 50, 50]);
	const t2 = CA.crearLiga({ chars, estado: sig, rng });
	for (const e of t2.eq) assert.equal(e.pre, sig.premios[e.n] || 0);
});
