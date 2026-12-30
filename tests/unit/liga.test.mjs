import { test } from "node:test";
import assert from "node:assert/strict";
import * as LG from "../../web/lobby/liga.js";
import * as CA from "../../web/lobby/campeonato.js";
import { clave } from "../../web/lobby/ranking.js";

const semilla = (n) => () => (n = (n * 48271) % 2147483647) / 2147483647;
const chars = Array.from({ length: 260 }, (_, i) => ({ id: `p${i}`, name: `P${i}`, tier: ["S", "1", "2", "3", "4", "5"][i % 6], serie: `S${i % 30}`, vida: 1000, ataque: 100, defensa: 100 }));

const cerrar = (t, rng, decide = () => true) => { let n = 0; while (t.mk) { CA.resolverLiga(t, decide(), chars, rng); assert.ok(++n < 400); } return n; };

test("mercado: se autoriza de a uno, sin romper cupos ni plata, y lo rechazado no se hace", () => {
	const tipos = new Set();
	for (let s = 1; s <= 15; s++) {
		const rng = semilla(s), t = CA.crearLiga({ chars, estado: LG.estadoLiga({}), rng });
		assert.equal(t.partidos.length, 0);
		cerrar(t, rng);
		const todos = t.eq.flatMap((e) => e.c.map((j) => j.k));
		assert.equal(new Set(todos).size, todos.length);
		assert.ok(t.eq.every((e) => e.din >= 0 && e.c.length <= 10 && e.c.length >= 8), "cupos y plata");
		for (const m of t.mov) if (m.res === "ok") tipos.add(m.tipo + (m.pct ? "%" : "") + (m.opc ? "+opc" : ""));
		assert.equal(t.partidos.length, 50);
	}
	for (const x of ["libre", "compra", "compra%", "prestamo", "prestamo+opc"]) assert.ok(tipos.has(x), "falta " + x);
});

test("los ídolos no se venden, se negocia con charla y a veces se cae", () => {
	let caidas = 0, intransferibles = 0;
	for (let s = 1; s <= 10; s++) {
		const rng = semilla(s), t = CA.crearLiga({ chars, estado: LG.estadoLiga({}), rng });
		const idolos = t.mk.eq.flatMap((e) => e.idolos.map((k) => [e.n, k]));
		assert.ok(t.mk.eq.every((e) => e.idolos.length >= 2));
		cerrar(t, rng);
		for (const [n, k] of idolos) assert.ok(t.eq.find((e) => e.n === n).c.some((j) => j.k === k), "se fue un ídolo");
		for (const m of t.mov) if (m.res === "no") { caidas++; if (m.m === 0) intransferibles++; }
		assert.ok(t.mov.some((m) => m.res === "ok" && m.charla?.length > 3));
		assert.ok(JSON.stringify({ eq: t.eq, mov: t.mov }).length < 100000, "no entra en el registro");
	}
	assert.ok(caidas > 20 && intransferibles > 0, `${caidas} ${intransferibles}`);
});

test("si el dueño rechaza todo, los planteles no cambian", () => {
	const rng = semilla(3), t = CA.crearLiga({ chars, estado: LG.estadoLiga({}), rng });
	const antes = JSON.stringify(t.mk.eq.map((e) => [e.din, e.c.map((j) => j.k).sort()]));
	cerrar(t, rng, () => false);
	assert.equal(JSON.stringify(t.eq.map((e) => [e.din, e.c.map((j) => j.k).sort()])), antes);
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
		cerrar(t, rng);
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
	for (const e of t2.mk.eq) assert.equal(e.pre, sig.premios[e.n] || 0);
	// la temporada siguiente conserva los planteles
	const fin = sig.previo.flatMap((e) => e.c.map((j) => j.k));
	const ahora = new Set(t2.mk.eq.flatMap((e) => e.c.map((j) => j.k)));
	assert.ok(fin.filter((k) => ahora.has(k)).length > fin.length * 0.95);
	cerrar(t2, rng);
	assert.equal(t2.partidos.length, 50);
});
