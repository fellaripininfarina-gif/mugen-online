import { test } from "node:test";
import assert from "node:assert/strict";
import * as NV from "../../web/lobby/niveles.js";

const clave = (c) => c.name;
const chars = () => [
	{ id: "a", name: "malo", tier: "S", ataque: 125, defensa: 125, formas: [{ nombre: "F", tier: "S" }] },
	{ id: "b", name: "bueno", tier: "4", ataque: 105, defensa: 105 },
];

test("el que rinde muy por debajo baja un tier, el que rinde muy por encima sube uno, y queda en todo el juego", () => {
	const cs = chars(), clasicos = { malo: { bueno: { v: 2, d: 8 } }, bueno: { malo: { v: 8, d: 2 } } };
	NV.ajustar(cs, clave, null, clasicos);
	assert.deepEqual([cs[0].tier, cs[0].ataque, cs[1].tier, cs[1].defensa], ["1", 120, "3", 110]);
	NV.ajustar(cs, clave, null, clasicos); // repetir no acumula
	assert.equal(cs[0].tier, "1");
	assert.equal(cs[0].base.tier, "S");
});

test("con menos de 10 peleas no cambia; lo guardado manda y se revisa de a 10", () => {
	const cs = chars();
	NV.ajustar(cs, clave, null, { malo: { bueno: { v: 0, d: 9 } } });
	assert.equal(cs[0].tier, "S");
	assert.deepEqual(NV.revisar({ d: -1, n: 9, s: -5 }, { n: 1, s: -0.5 }), { d: -2, n: 0, s: 0 });
	assert.deepEqual(NV.revisar({ d: 0, n: 8, s: 0.5 }, { n: 2, s: 0.5 }), { d: 0, n: 0, s: 0 });
	NV.ajustar(cs, clave, { malo: { d: -2 } }, null);
	assert.equal(cs[0].tier, "2");
});
