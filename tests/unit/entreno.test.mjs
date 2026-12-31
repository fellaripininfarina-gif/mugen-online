import test from "node:test";
import assert from "node:assert/strict";
import { cruces, juntar, conPC } from "../../web/lobby/entreno.js";
import { ajustar } from "../../web/lobby/niveles.js";

const clave = (c) => c.clave || c.id;
const chars = ["a", "b", "c", "d"].map((id) => ({ id, tier: "3", ataque: 110, defensa: 110 }));

test("gimnasio: pelean solo los que faltan y nadie contra sí mismo", () => {
	const x = cruces(chars, clave, { p: { a: { listo: true }, b: { listo: true } } }, 100);
	assert.equal(x.length, 10); // una tanda para c y d, y nada más
	assert.deepEqual([x[0].ka, x[0].kb].sort(), ["c", "d"]);
	assert.equal(cruces(chars, clave, { p: Object.fromEntries(chars.map((c) => [c.id, { listo: true }])) }, 100).length, 0);
	assert.ok(cruces(chars, clave, {}, 20).every((m) => m.ka !== m.kb));
});

test("gimnasio: a las 10 peleas sube o baja, y el juego lo aplica", () => {
	const res = Array.from({ length: 10 }, () => ({ a: "a", b: "b", ka: "a", kb: "b", ta: "3", tb: "3", g: 1 }));
	const e = juntar({}, [...res, { a: "c", b: "d", g: null }]);
	assert.equal(e.total, 10);
	assert.equal(e.p.a.d, 1);
	assert.equal(e.p.b.d, -1);
	assert.equal(e.fallas.c, 1);
	const hoy = chars.map((c) => ({ ...c }));
	ajustar(hoy, clave, null, null, e.p);
	assert.equal(hoy[0].tier, "2");
	assert.equal(hoy[1].tier, "4");
});

test("gimnasio: con el tier confirmado no suma más", () => {
	const par = (g) => ({ a: "a", b: "b", ka: "a", kb: "b", ta: "3", tb: "3", g });
	const e = juntar({}, Array.from({ length: 10 }, (_, i) => par(i % 2 ? 1 : 2)));
	assert.ok(e.p.a.listo && e.p.b.listo && e.p.a.d === 0);
	assert.equal(juntar(e, [par(1)]).p.a.pj, 10);
});

test("gimnasio en la compu: solo los elegidos y sus peleas se suman una vez", () => {
	const chars = ["a", "b", "c", "d"].map((id) => ({ id, tier: "3" }));
	const x = cruces(chars, (c) => c.id, {}, 100, Math.random, new Set(["a"]));
	assert.equal(x.length, 10);
	assert.ok(x.every((y) => y.ka === "a"));
	const pelea = { a: "a", b: "b", ka: "a", kb: "b", ta: "3", tb: "3", g: 1 };
	const uno = conPC({}, { k2: pelea, k1: pelea });
	assert.equal(uno.p.a.pj, 2);
	assert.equal(conPC(uno, { k1: pelea, k2: pelea }).p.a.pj, 2);
	assert.equal(juntar(uno, [pelea]).pc, "k2");
});
