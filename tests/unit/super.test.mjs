import test from "node:test";
import assert from "node:assert/strict";
import { jornadaPendiente, DESDE } from "../../web/lobby/super.js";
import { crearJornada, proximoCombate, registrarCombate, deltasRanking } from "../../web/lobby/campeonato.js";
import { indice } from "../../web/lobby/ranking.js";

const chars = Array.from({ length: 130 }, (_, i) => ({ id: "c" + i, name: "C" + i, tier: "3", vida: 1000, ataque: 100, defensa: 100 }));
const normales = (n) => Object.fromEntries(Array.from({ length: n }, (_, i) => ["t" + i, { tipo: "normal", fecha: DESDE + i }]));

test("las 7 jornadas se habilitan alternando y la edición dura 10 torneos", () => {
	assert.equal(jornadaPendiente({}).habilitada, false);
	const torneos = normales(10), tamanos = [];
	const campeones = new Set();
	for (let k = 1; k <= 7; k++) {
		const p = jornadaPendiente(torneos);
		assert.deepEqual([p.edicion, p.jornada, p.habilitada], [1, k, true]);
		const t = crearJornada({ chars, ...p });
		tamanos.push(t.llave[0].length);
		for (let pc, i = 0; (pc = proximoCombate(t)); i++) registrarCombate(t, pc, i % 2 ? { wa: 2, wb: 1 } : { wa: 2, wb: 0 });
		const d = Object.values(deltasRanking(t));
		for (const x of d) assert.equal(indice(x), x.v ? 3 + (x.supc ? 22 : 0) : x.rg ? 2 : 1);
		if (k === 7) campeones.add(d.filter((x) => x.supc).length);
		else assert.equal(d.filter((x) => x.supc).length, 0);
		torneos["super1j" + k] = { tipo: "super", sig: t.sig };
	}
	assert.deepEqual(tamanos, [36, 32, 16, 8, 4, 2, 1]);
	assert.deepEqual([...campeones], [1]);
	const sig = jornadaPendiente(torneos);
	assert.deepEqual([sig.edicion, sig.jornada, sig.faltan], [2, 1, 1]);
});

test("la jornada 2 todavía no toca después del primer torneo", () => {
	const p = jornadaPendiente({ ...normales(1), super1j1: { tipo: "super", sig: [] } });
	assert.deepEqual([p.jornada, p.habilitada, p.faltan], [2, false, 2]);
});
