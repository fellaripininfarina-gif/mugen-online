import test from "node:test";
import assert from "node:assert/strict";
import { cruceAbierto, juntar } from "../../web/lobby/entreno.js";

const chars = Array.from({ length: 36 }, (_, i) => ({ id: `p${String(i).padStart(2, "0")}`, tier: String(2 + (i % 3)) }));
const k = (c) => c.id;

test("gimnasio: termina un elegido antes de pasar a otro, con rivales distintos", () => {
	const elegidos = new Set(["p00", "p03", "p06"]); // los tres en T2
	let estado = {};
	const focos = [], rivales = [];
	for (let i = 0; i < 10; i++) {
		const x = cruceAbierto(chars, k, estado, elegidos);
		focos.push(x.ka); rivales.push(x.kb);
		estado = juntar(estado, [{ ...x, g: i % 2 ? 1 : 2 }]); // 5 y 5: queda confirmado
	}
	assert.equal(new Set(focos).size, 1);
	assert.equal(estado.p[focos[0]].listo, true);
	assert.equal(new Set(rivales).size, 10);
	assert.notEqual(cruceAbierto(chars, k, estado, elegidos).ka, focos[0]);
});
