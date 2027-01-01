import test from "node:test";
import assert from "node:assert/strict";
import { cruceAbierto } from "../../web/lobby/entreno.js";

const chars = ["a", "b", "c", "d"].map((id) => ({ id, tier: 3 })), clave = (c) => c.id;

test("el elegido pelea contra uno no elegido, que no le haya tocado", () => {
	const x = cruceAbierto(chars, clave, { p: { a: { n: 2, riv: ["b", "d"] } } }, new Set(["a"]));
	assert.equal(x.ka, "a");
	assert.equal(x.kb, "c");
});
test("sin elegidos pendientes siguen los demás y los calificados no repiten de primeros", () => {
	const x = cruceAbierto(chars, clave, { p: { a: { listo: true }, d: { n: 2 } } }, new Set(["a"]));
	assert.equal(x.ka, "d");
	assert.ok(["b", "c"].includes(x.kb));
});
test("todos calificados: no hay cruce", () => {
	const p = Object.fromEntries(chars.map((c) => [c.id, { listo: true }]));
	assert.equal(cruceAbierto(chars, clave, { p }, new Set()), null);
});
