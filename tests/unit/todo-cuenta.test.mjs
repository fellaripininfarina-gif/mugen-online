import test from "node:test";
import assert from "node:assert/strict";
import { juntar, peleasJuego, semilla, TANDA } from "../../web/lobby/entreno.js";

const par = (g, extra) => ({ a: "a", b: "b", ka: "a", kb: "b", ta: "3", tb: "3", g, ...extra });
const chars = [{ id: "a", tier: 3 }, { id: "b", tier: 3 }], clave = (c) => c.id;

test("una pelea por cada victoria, sin las de personajes sin tier", () => {
	const cl = { a: { b: { v: 2, d: 1 }, x: { v: 1, d: 0 } }, b: { a: { v: 1, d: 2 } } };
	const out = peleasJuego(cl, (k) => (k === "x" ? "?" : "3"), (k) => k, "u");
	assert.deepEqual(out.map((x) => x.ka), ["a", "a", "b"]);
	assert.ok(out.every((x) => x.g === 1 && x.r === 1));
});
test("el tier confirmado queda fijo, también para torneos y ligas", () => {
	const e = { p: { a: { d: 0, n: 0, s: 0, listo: true, v: 1 }, b: { d: 0, n: 0, s: 0, listo: true, v: 1 } } };
	const x = juntar(e, Array.from({ length: TANDA }, () => par(1, { r: 1 })));
	assert.equal(x.p.a.d, 0);
	assert.ok(x.p.a.listo);
});
test("sin ninguna ganada baja aunque los rivales sean mucho más fuertes", () => {
	const x = juntar({}, Array.from({ length: TANDA }, () => par(2, { ta: "5", tb: "S" })));
	assert.equal(x.p.a.d, 0); // ya está abajo de todo: queda ahí
	const y = juntar({}, Array.from({ length: TANDA }, () => par(2, { ta: "3", tb: "S" })));
	assert.equal(y.p.a.d, -1);
	assert.ok(!y.p.a.listo);
	assert.deepEqual(y.p.a.ult, { g: 0, n: TANDA });
});
test("lo jugado antes entra una sola vez y con sus ganadas", () => {
	const cl = { a: { b: { v: 3, d: 1 } } };
	const e = semilla({}, chars, clave, cl, null);
	assert.deepEqual([e.p.a.n, e.p.a.gt, e.p.a.g], [4, 3, 3]);
	assert.equal(semilla(e, chars, clave, { a: { b: { v: 8, d: 0 } } }, null).p.a.n, 4);
	// lo que ya está anotado como pelea real no se vuelve a sumar
	assert.equal(semilla({}, chars, clave, cl, { x: par(1, { r: 1 }) }).p.a.n, 3);
});
test("el tier en el que peleó manda: no vuelve atrás al recalcular", () => {
	const ref = new Map([["a", "5"], ["b", "5"]]);
	const peleas = [par(1, { ta: "5", tb: "5" }), ...Array.from({ length: TANDA }, (_, i) => par(i < 6 ? 1 : 2, { ta: "1", tb: "1" }))];
	const x = juntar({}, peleas, ref);
	assert.equal(x.p.a.d, 4);
	assert.ok(x.p.a.listo);
	assert.deepEqual(x.p.a.ult, { g: 6, n: TANDA });
});
test("probar de nuevo saca la marca y conserva el tier", () => {
	const x = juntar({ p: { a: { d: 2, n: 0, s: 0, listo: true, v: 1 } } }, [par(1, { b: "a", kb: "a", o: 1 })]);
	assert.equal(x.p.a.d, 2);
	assert.ok(!x.p.a.listo);
	assert.equal(x.total, 0);
});
test("con 3 ganadas baja, y una pelea vieja en el tier anterior no lo devuelve", () => {
	const ref = new Map([["a", "3"], ["b", "3"]]);
	const tanda = Array.from({ length: TANDA }, (_, i) => par(i < 3 ? 1 : 2, { ta: "3", tb: "3" }));
	const x = juntar({}, tanda, ref);
	assert.equal(x.p.a.d, -1);
	assert.ok(!x.p.a.listo);
	const y = juntar(x, [par(1, { ta: "3", tb: "3" })], ref);
	assert.deepEqual([y.p.a.d, y.p.a.n], [-1, 0]);
	assert.equal(juntar(y, [par(1, { ta: "4", tb: "3" })], ref).p.a.n, 1);
});
test("después de bajar, peleas viejas alternadas no lo devuelven al tier que dejó", () => {
	const ref = new Map([["a", "3"], ["b", "3"]]);
	const x = juntar({}, Array.from({ length: TANDA }, (_, i) => par(i < 3 ? 1 : 2, { ta: "3", tb: "3" })), ref);
	const y = juntar(x, [par(2, { ta: "4", tb: "3" }), par(2, { ta: "3", tb: "3" })], ref);
	assert.deepEqual([y.p.a.d, y.p.a.n], [-1, 1]);
});
