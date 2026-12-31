import { test } from "node:test";
import assert from "node:assert/strict";
import { calcularPremios } from "../../web/lobby/poder.js";

test("premios: los registros viejos del online no cuentan como torneos", () => {
	const torneos = { viejo: { fecha: 1, res: { "0_0": { by: "x", w: 0 } } } };
	for (let i = 0; i < 9; i++) torneos["t" + i] = { fecha: 2 + i, tipo: "normal", res: { goku: 3, vegeta: 1 }, vic: { goku: 1 } };
	const P = calcularPremios(torneos);
	assert.equal(P.jugados, 9);
	assert.deepEqual(P.pendientes, []);
});
