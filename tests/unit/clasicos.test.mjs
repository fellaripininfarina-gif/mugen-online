import test from "node:test";
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import { CLASICOS, rivalesDe, esClasico, deltasClasicos } from "../../web/lobby/clasicos.js";

test("los clásicos no se repiten ni enfrentan a un personaje consigo mismo", () => {
  assert.equal(new Set(CLASICOS.map((p) => [...p].sort().join("|"))).size, CLASICOS.length);
  for (const [a, b] of CLASICOS) assert.notEqual(a, b);
  assert.ok(esClasico("vegeta", "goku"));
  assert.ok(rivalesDe("goku").includes("vegeta"));
});

test("el historial cuenta solo los combates entre rivales", () => {
  const t = { part: [{ clave: "goku" }, { clave: "vegeta" }, { clave: "levi" }],
    partidos: [{ a: 0, b: 1, gan: 1 }, { a: 0, b: 2, gan: 0 }, { a: 1, b: 2, gan: null }],
    llave: [[{ a: 0, b: 1, gan: 0 }]] };
  assert.deepEqual(deltasClasicos(t), { vegeta: { goku: { v: 1, d: 1 } }, goku: { vegeta: { v: 1, d: 1 } } });
});
