import test from "node:test";
import assert from "node:assert/strict";
import { dialogo, VOCES } from "../../web/lobby/dialogos.js";
import { armarRanking } from "../../web/lobby/ranking.js";
import PAREJO from "../../web/lobby/voces/parejo.js";
import DUELOS from "../../web/lobby/duelos.js";
import { CLASICOS } from "../../web/lobby/clasicos.js";

const p = (clave, serie, tier) => ({ clave, ent: clave, serie, tier });

test("todas las voces tienen sus 7 frases y cada clásico su saludo", () => {
	for (const [k, v] of Object.entries(VOCES)) assert.equal(v.split("|").length, 7, k);
	for (const [a, b] of CLASICOS) assert.ok(DUELOS[`${a}|${b}`] || DUELOS[`${b}|${a}`], a + " " + b);
});

test("el diálogo depende del historial, del favorito y de la serie", () => {
	const g = p("goku", "Dragon Ball", "1"), b = p("broly", "Dragon Ball", "1"), n = p("naruto", "Naruto", "3");
	const primera = dialogo(g, n);
	assert.equal(primera.length, 4);
	const ganando = dialogo(g, n, { v: 2, d: 0 });
	assert.notDeepEqual(primera, ganando);
	assert.ok(ganando.some((x) => x.q === 0 && x.texto === VOCES.goku.split("|")[1]));
	assert.ok(ganando.some((x) => x.q === 1 && x.texto === VOCES.naruto.split("|")[2]));
	assert.equal(dialogo(g, b).length, 4); // mismo anime + mismo tier
	assert.ok(dialogo(g, b).some((x) => x.q === 0 && x.texto === PAREJO.goku.replaceAll("{r}", "broly")));
});

test("para el ranking solo suman los clásicos del historial", () => {
	const r = armarRanking({ goku: { pts: 1 } }, {}, { goku: { vegeta: { v: 2, d: 0 }, naruto: { v: 5, d: 0 } } });
	assert.equal(r[0].clv, 2);
});

test("cada voz tiene su frase para el mismo tier", () => {
	for (const k of Object.keys(VOCES)) assert.ok(PAREJO[k], k);
});
