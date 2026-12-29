import test from "node:test";
import assert from "node:assert";
import * as CA from "../../web/lobby/campeonato.js";

test("nota de cada round según la vida del ganador", () => {
	assert.deepStrictEqual([1, 0.99, 0.8, 0.65, 0.5, 0.35, 0.2, 0.19].map(CA.notaRound), [6, 5, 5, 4, 3, 2, 1, 0]);
});

test("el combate simulado trae una nota por round ganado", () => {
	const p = { vida: 1000, ataque: 100, defensa: 100 };
	const r = CA.simularCombate(p, p);
	assert.strictEqual(r.grados[0].length, r.wa);
	assert.strictEqual(r.grados[1].length, r.wb);
});
