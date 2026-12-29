import test from "node:test";
import assert from "node:assert/strict";
import { arcadePendiente, DESDE } from "../../web/lobby/arcade.js";
import { crearArcade, buscarCampeon, reemplazarQuitados, proximoCombate, registrarCombate, deltasRanking } from "../../web/lobby/campeonato.js";
import { indice } from "../../web/lobby/ranking.js";

const chars = Array.from({ length: 8 }, (_, i) => ({ id: "c" + i, name: "C" + i, tier: "3", vida: 1000, ataque: 100, defensa: 100 }));
const torneos = {};
for (let i = 0; i < 7; i++) torneos["t" + i] = { tipo: "normal", fecha: DESDE - 100 + i, campeon: { clave: "c" + i, id: "c" + i } };
torneos.nuevo = { tipo: "normal", fecha: DESDE + 1, campeon: { clave: "c7", id: "c7" } };

const jugar = (ganadas) => {
	const t = crearArcade({ chars, ...arcadePendiente(torneos) });
	for (let i = 0, pc; (pc = proximoCombate(t)); i++) registrarCombate(t, pc, i < ganadas ? { wa: 2, wb: 0 } : { wa: 0, wb: 2 });
	return t;
};

test("el Arcade lo juega el último campeón contra los 6 anteriores distintos, desde que existe", () => {
	const p = arcadePendiente(torneos);
	assert.equal(p.base, "nuevo");
	assert.deepEqual(p.rivales.map((x) => x.clave), ["c1", "c2", "c3", "c4", "c5", "c6"]);
	assert.equal(arcadePendiente({ ...torneos, arcnuevo: { tipo: "arcade" } }), null);
});

test("un campeón quitado del juego se saltea y uno renombrado se encuentra por su id", () => {
	const todos = arcadePendiente(torneos);
	const fuera = todos.rivales[0].clave;
	const p = arcadePendiente(torneos, (c) => c.clave !== fuera);
	assert.ok(!p || (p.rivales.length === 6 && p.rivales.every((r) => r.clave !== fuera)));
	const x = buscarCampeon([{ id: "Gotenks", grupo: "Gotenks", clave: "otra" }], { clave: "gotenks-viejo", id: "gotenks" });
	assert.equal(x.id, "Gotenks");
});

test("un torneo empezado con un personaje quitado sigue con otro del mismo tier", () => {
	const chars = [{ id: "a", name: "A", tier: "3" }, { id: "b", name: "B", tier: "3" }, { id: "c", name: "C", tier: "1" }];
	const t = () => ({ id: "t1", part: [{ id: "a", clave: "a", tier: "3" }, { id: "x", clave: "x", tier: "3" }] });
	const r = reemplazarQuitados(t(), chars);
	assert.equal(r.part[1].id, "b");
	assert.deepEqual(reemplazarQuitados(t(), chars).part, r.part);
});

test("puestos y puntos del Arcade: perder lo termina", () => {
	for (const [ganadas, puesto, total] of [[0, 0, 0], [1, 0, 1], [2, 3, 2], [4, 2, 4], [5, 2, 5], [6, 1, 6]]) {
		const t = jugar(ganadas), d = deltasRanking(t), yo = d.c7;
		assert.equal(t.fase, "fin");
		assert.equal(t.puesto, puesto);
		assert.equal(yo.v, total);
		assert.equal(yo.pts, 4 * total);
		assert.equal(yo.tor, 0);
		assert.equal(Object.keys(d).length, Math.min(ganadas + 1, 6) + 1);
		const bono = { 0: 0, 1: 14, 2: 8, 3: 6 }[puesto];
		assert.equal(indice(yo), 4 * total - (ganadas < 6 ? 1 : 0) + bono);
	}
});
