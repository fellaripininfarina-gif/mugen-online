import test from "node:test";
import assert from "node:assert/strict";
import { juntar, peleasJuego, semilla, TANDA } from "../../web/lobby/entreno.js";

const par = (g, extra) => ({ a: "a", b: "b", ka: "a", kb: "b", ta: "3", tb: "3", g, ...extra });

test("una pelea por cada victoria, sin las de personajes sin tier", () => {
	const cl = { a: { b: { v: 2, d: 1 }, x: { v: 1, d: 0 } }, b: { a: { v: 1, d: 2 } } };
	const out = peleasJuego(cl, (k) => (k === "x" ? "?" : "3"), (k) => k, "u");
	assert.deepEqual(out.map((x) => x.ka), ["a", "a", "b"]);
	assert.ok(out.every((x) => x.g === 1 && x.r === 1));
});
test("un calificado pierde la marca si en torneos rinde muy distinto", () => {
	const e = { p: { a: { d: 0, n: 0, s: 0, listo: true, v: 1 }, b: { d: 0, n: 0, s: 0, listo: true, v: 1 } } };
	assert.equal(juntar(e, [par(1)]).p.a.n, 0); // gimnasio: no le cuenta
	const x = juntar(e, Array.from({ length: TANDA }, () => par(1, { r: 1 })));
	assert.equal(x.p.a.d, 1);
	assert.ok(!x.p.a.listo);
});
test("lo jugado antes entra una sola vez", () => {
	const chars = [{ id: "a", tier: 3 }, { id: "b", tier: 3 }], clave = (c) => c.id;
	const e = semilla({}, chars, clave, { a: { d: 0, n: 4, s: 1 } }, null);
	assert.equal(e.p.a.n, 4);
	assert.equal(semilla(e, chars, clave, { a: { d: 0, n: 9, s: 1 } }, null).p.a.n, 4);
});
