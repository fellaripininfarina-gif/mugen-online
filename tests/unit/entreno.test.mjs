import test from "node:test";
import assert from "node:assert/strict";
import { cruces, juntar } from "../../web/lobby/entreno.js";
import { ajustar } from "../../web/lobby/niveles.js";

const clave = (c) => c.clave || c.id;
const chars = ["a", "b", "c", "d"].map((id) => ({ id, tier: "3", ataque: 110, defensa: 110 }));

test("gimnasio: pelean primero los que menos pelearon y nadie contra sí mismo", () => {
	const x = cruces(chars, clave, { p: { a: { pj: 9 }, b: { pj: 9 } } }, 1);
	assert.deepEqual([x[0].ka, x[0].kb].sort(), ["c", "d"]);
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
