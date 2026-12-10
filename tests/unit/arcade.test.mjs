import test from "node:test";
import assert from "node:assert/strict";
import * as AC from "../../web/lobby/arcade.js";

const mk = (id, tier, serie = "X") => ({ id, tier, serie });
const roster = [
	mk("Gojo", "S"), mk("VegitoSSB", "S"), mk("Roger", "1"), mk("Sukuna", "1"), mk("Pain", "1"), mk("Shanks", "1"),
	mk("Goku", "2"), mk("Wesker", "3"), mk("Midoriya", "3"), mk("Ichigo", "3"), mk("Rangiku", "3"), mk("Dante", "4"),
	mk("Vegeta", "5"), mk("Springtrap", "5"), mk("SinTier", null), mk("Pendiente", undefined),
];
const rng = (seed) => () => { seed = (seed * 1664525 + 1013904223) % 4294967296; return seed / 4294967296; };
const tierDe = (id) => roster.find((c) => c.id === id).tier;
const ORD = { 5: 0, 4: 1, 3: 2, 2: 3, 1: 4, S: 5 };

test("la escalera tiene 10 peldaños que suben de tier hasta un jefe tier S", () => {
	for (let s = 1; s <= 40; s++) {
		const e = AC.crearEscalera({ chars: roster, stages: ["a.def", "b.def", "c.def"], miId: "Goku", rng: rng(s) });
		assert.equal(e.rivales.length, 10);
		assert.equal(e.mapas.length, 10);
		const ord = e.rivales.map((id) => ORD[tierDe(id)]);
		for (let i = 1; i < 10; i++) assert.ok(ord[i] >= ord[i - 1], `sube: ${e.rivales}`);
		assert.equal(tierDe(e.rivales[0]), "5");
		assert.equal(tierDe(e.rivales[9]), "S");
		assert.ok(!e.rivales.includes("Goku"), "no se enfrenta a sí mismo");
		assert.ok(!e.rivales.includes("SinTier") && !e.rivales.includes("Pendiente"), "sin tier no entra");
	}
});

test("si el jugador es el único S de tier más alto, el jefe es el otro S; sin repetir mientras alcance", () => {
	const e = AC.crearEscalera({ chars: roster, stages: ["a.def"], miId: "Gojo", rng: rng(3) });
	assert.equal(e.rivales[9], "VegitoSSB");
	const dist = new Set(e.rivales);
	assert.ok(dist.size >= 9, "casi no hay repetidos: " + e.rivales);
});

test("con un catálogo chico igual arma 10 peldaños (repite lo mínimo)", () => {
	const chico = [mk("A", "5"), mk("B", "S")];
	const e = AC.crearEscalera({ chars: chico, stages: [], miId: null, rng: rng(1) });
	assert.equal(e.rivales.length, 10);
	assert.equal(e.rivales[9], "B");
	assert.deepEqual(e.mapas, new Array(10).fill("stages/stage0-720.def"));
});

test("evita el mapa de la serie del rival y no repite mapa seguido", () => {
	const chars = roster.map((c) => ({ ...c, serie: c.id === "Vegeta" ? "Dragon Ball" : "Otra" }));
	const serie = { "db.def": "Dragon Ball", "x.def": null, "y.def": null };
	for (let s = 1; s <= 30; s++) {
		const e = AC.crearEscalera({ chars, stages: Object.keys(serie), stageSerie: (m) => serie[m], rng: rng(s) });
		e.rivales.forEach((id, i) => { if (id === "Vegeta") assert.notEqual(e.mapas[i], "db.def"); });
		for (let i = 1; i < 10; i++) assert.notEqual(e.mapas[i], e.mapas[i - 1]);
	}
});

test("sin ningún personaje con tier falla con un mensaje claro", () => {
	assert.throws(() => AC.crearEscalera({ chars: [mk("A", null)], stages: [], rng }), /tier/);
});

test("avanza al ganar, pierde una vida al perder y no cambia si el combate no terminó", () => {
	const esc = AC.crearEscalera({ chars: roster, stages: ["a.def", "b.def"], miId: "Goku", rng: rng(5) });
	let e = AC.nuevoEstado(esc);
	assert.deepEqual([e.paso, e.vidas, e.estado], [1, 3, "en_curso"]);
	e = AC.aplicarResultado(e, 0);
	assert.equal(e.paso, 2);
	e = AC.aplicarResultado(e, -1);
	assert.deepEqual([e.paso, e.vidas], [2, 3]);
	e = AC.aplicarResultado(e, 1);
	assert.deepEqual([e.paso, e.vidas, e.estado], [2, 2, "en_curso"]);
	assert.equal(AC.rivalActual(e), esc.rivales[1]);
	assert.equal(AC.mapaActual(e), esc.mapas[1]);
});

test("tres derrotas terminan el arcade y ganar el peldaño 10 lo completa", () => {
	const esc = AC.crearEscalera({ chars: roster, stages: ["a.def"], rng: rng(7) });
	let e = AC.nuevoEstado(esc);
	for (let i = 0; i < 3; i++) e = AC.aplicarResultado(e, 1);
	assert.deepEqual([e.vidas, e.estado], [0, "fin"]);
	assert.equal(AC.aplicarResultado(e, 0).paso, 1, "terminado: no avanza");
	e = AC.nuevoEstado(esc);
	for (let i = 0; i < 10; i++) e = AC.aplicarResultado(e, 0);
	assert.deepEqual([e.paso, e.estado], [10, "victoria"]);
});

test("el estado se guarda en la base como texto y vuelve igual", () => {
	const esc = AC.crearEscalera({ chars: roster, stages: ["stages/a.def", "stages/b.def"], rng: rng(9) });
	const e = AC.aplicarResultado(AC.nuevoEstado(esc), 0);
	const db = AC.aDb(e);
	assert.equal(typeof db.rivales, "string");
	assert.deepEqual(AC.deDb(db), e);
	assert.equal(AC.deDb({ paso: 1 }), null);
	assert.equal(AC.deDb(null), null);
});

test("la IA sube con los peldaños y es un nivel más fuerte de a dos, con tope 8", () => {
	for (let p = 2; p <= 10; p++) assert.ok(AC.nivelIA(p, false) >= AC.nivelIA(p - 1, false));
	assert.equal(AC.nivelIA(1, false), 2);
	assert.equal(AC.nivelIA(1, true), 3);
	assert.equal(AC.nivelIA(10, true), 8);
});
