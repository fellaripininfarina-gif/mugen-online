import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import * as CP from "../../web/lobby/campana.js";

const data = JSON.parse(fs.readFileSync(new URL("../../web/campanas.json", import.meta.url), "utf8"));
const roster = JSON.parse(fs.readFileSync(new URL("../../web/roster.json", import.meta.url), "utf8"));
const camps = CP.crearCampanas(data, roster.chars);
const uni = (n) => camps.unis.find((u) => u.nombre === n);

test("cada anime tiene historia principal y las secundarias son rutas aparte", () => {
	const db = uni("Dragon Ball");
	assert.equal(db.rutas[0].id, "principal");
	assert.ok(db.rutas.slice(1).every((r) => r.tipo === "secundaria"));
	assert.ok(uni("Naruto").rutas[0].misiones.length > 10);
});
test("ids de misión únicos y válidos para claves de la base de datos", () => {
	const vistas = new Set();
	for (const u of camps.unis) for (const r of u.rutas) for (const m of r.misiones) {
		assert.match(m.id, /^[a-z0-9-]+$/);
		assert.ok(!vistas.has(m.key), "clave repetida " + m.key);
		vistas.add(m.key);
	}
});
test("Broly SSJ4 (Heroes) no está en la historia principal de Dragon Ball", () => {
	const prin = uni("Dragon Ball").rutas[0].misiones.flatMap((m) => CP.requeridos(m));
	assert.ok(!prin.includes("BrolySS4"));
	assert.ok(uni("Dragon Ball").rutas.some((r) => r.misiones.some((m) => CP.requeridos(m).includes("BrolySS4"))));
});
test("el tier no decide nada: ninguna misión menciona tiers y el orden es el de la historia", () => {
	const txt = JSON.stringify(data);
	assert.ok(!/"tier"/.test(txt));
});
test("misión con personaje faltante: se marca, no traba las siguientes y no completa la campaña", () => {
	const chars = [{ id: "A", tier: "5" }, { id: "B", tier: "3" }];
	const mk = (id, yo, rival) => ({ id, titulo: id, combates: [{ yo, rival }] });
	const d = { universos: { U: { principal: { continuidades: [{ nombre: "x", sagas: [{ id: "s", nombre: "s", misiones: [mk("m1", "A", "B"), mk("m2", "A", "Falta"), mk("m3", "B", "A")] }] }] } } } };
	const c = CP.crearCampanas(d, chars), r = c.unis[0].rutas[0], [m1, m2, m3] = r.misiones;
	assert.deepEqual(m2.faltan, ["Falta"]);
	assert.equal(CP.estadoMision(r, m2, {}), "falta");
	assert.equal(CP.estadoMision(r, m3, {}), "espera");
	let est = { hechos: {}, libres: {} };
	const a = CP.resolverMision(r, m1, est, chars);
	assert.deepEqual(a.liberados, ["B"]);
	assert.equal(CP.estadoMision(r, m3, a.hechos), "lista");
	const b = CP.resolverMision(r, m3, a, chars);
	assert.equal(b.completa, false);
	assert.equal(CP.resolverMision(r, m1, a, chars).repetido, true);
	assert.equal(CP.resolverMision(r, m3, est, chars).rechazado, true);
});
test("planCombate fuerza al protagonista de la historia", () => {
	const m = { key: "u__x", combates: [{ yo: "Goku", rival: "Vegeta" }] };
	const p = CP.planCombate(m, m.combates[0], { chars: [{ id: "Vegeta", tier: "5" }], stages: [], stageInfo: {}, nombreUniverso: "U" });
	assert.equal(p.yo, "Goku");
	assert.deepEqual(CP.argvCombate(p).slice(0, 4), ["-p1", "Goku", "-p2", "Vegeta"]);
});
test("historia principal: cada combate es entre dos personajes concretos y fijos de esa pelea", () => {
	for (const u of camps.unis) for (const m of u.rutas[0]?.misiones || []) {
		for (const c of m.combates || []) {
			assert.ok(c.yo && c.rival, `${m.key} sin protagonista o rival fijo`);
			assert.equal(typeof c.yo, "string");
			assert.equal(typeof c.rival, "string");
			assert.notEqual(c.yo, c.rival);
		}
		assert.ok(!/hipot/i.test(m.titulo), `${m.key}: un combate hipotético no va en la principal`);
	}
});
