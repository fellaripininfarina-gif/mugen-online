import { test } from "node:test";
import assert from "node:assert/strict";
import { mejoresDeRegion } from "../../web/lobby/regional.js";

test("mejor de la región: solo el campeón de una Liga terminada", () => {
	assert.deepEqual(mejoresDeRegion({ regional1f1: {} }), {});
	const fin = { regional1f1: {}, regional1f10: { lid: [{ s: "A" }, { s: "B" }] } };
	assert.deepEqual(mejoresDeRegion(fin), { A: 1, B: 2 });
	assert.deepEqual(mejoresDeRegion({ ...fin, regional2f1: {} }), { A: 1, B: 2 });
});
