import test from "node:test";
import assert from "node:assert/strict";
import { peleadores } from "../../web/lobby/campeonato.js";

test("Liga Regional: solo el primero es local; el Dorado no tiene local", () => {
	const p = (clave) => ({ clave, tier: "3", ataque: 110, defensa: 110 });
	const t = { tipo: "regional", jornada: 1, part: [p("x"), p("y")], partidos: [], llave: [] };
	const liga = peleadores(t, { a: 0, b: 1 });
	assert.deepEqual([liga.local, liga.a.tier, liga.a.ataque, liga.b.tier, liga.b.ataque], [0, "2", 125, "3", 110]);
	const oro = peleadores({ ...t, jornada: "oro" }, { a: 0, b: 1 });
	assert.deepEqual([oro.local, oro.a.ataque, oro.b.ataque], [undefined, 110, 110]);
});
