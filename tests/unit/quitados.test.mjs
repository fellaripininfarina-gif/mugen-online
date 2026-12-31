import { test } from "node:test";
import assert from "node:assert/strict";
import { sinQuitados } from "../../web/lobby/quitados.js";

const chars = [{ id: "GinjoKugo", name: "Ginjo", serie: "Bleach" }, { id: "Lisa", name: "Lisa", serie: "Bleach" }, { id: "Otro", name: "Otro", serie: "X" }];

test("el personaje quitado se cambia por otro en el mismo lugar, también en lo anidado", () => {
	const sala = { t: { eq: [{ n: 0, c: [{ k: "wandenreich", id: "Wandenreich", t: "3", s: "Bleach" }] }], part: [{ id: "Wandenreich", clave: "wandenreich", nombre: "Wandenreich", ent: "Wandenreich" }] },
		cinco: { 0: ["wandenreich"] }, hist: { liga1f1: { lp: JSON.stringify([{ ka: "wandenreich", kb: "otro" }]) } } };
	const s = sinQuitados(sala, chars);
	assert.equal(s.t.eq[0].c[0].k, "ginjokugo");
	assert.equal(s.t.eq[0].c[0].id, "GinjoKugo");
	assert.equal(s.t.part[0].nombre, "Ginjo");
	assert.deepEqual(s.cinco[0], ["ginjokugo"]);
	assert.equal(JSON.parse(s.hist.liga1f1.lp)[0].ka, "ginjokugo");
	assert.equal(sinQuitados(s, chars), s);
});

test("si la liga ya tiene al primer reemplazo, entra el siguiente", () => {
	const s = sinQuitados({ c: [{ k: "ginjokugo", id: "GinjoKugo" }, { k: "wandenreich", id: "Wandenreich" }] }, chars);
	assert.deepEqual(s.c.map((j) => j.k), ["ginjokugo", "lisa"]);
});
