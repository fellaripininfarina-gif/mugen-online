import test from "node:test";
import assert from "node:assert/strict";
import { cruceAbierto, cruces, juntar } from "../../web/lobby/entreno.js";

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

test("plan del servidor: termina uno antes de pasar al otro", () => {
	const plan = cruces(chars, k, {}, 40);
	// las peleas de cada uno como "a" van todas juntas
	const focos = plan.map((x) => x.ka), juntos = focos.filter((x, i) => x !== focos[i - 1]);
	assert.equal(juntos.length, new Set(focos).size);
	// las primeras 40 peleas dejan al menos 4 personajes con la tanda completa
	let estado = juntar({}, plan.map((x) => ({ ...x, g: 1 })));
	assert.ok(Object.values(estado.p).filter((x) => x.pj >= 10).length >= 4);
});
