import test from "node:test";
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import { peleadores, BONUS_LOCAL, BONUS_CLASICO, PASO_TIER, ORDEN_TIERS } from "../../web/lobby/campeonato.js";
import { CLASICOS, rivalesDe, esClasico, deltasClasicos } from "../../web/lobby/clasicos.js";

test("los clásicos no se repiten ni enfrentan a un personaje consigo mismo", () => {
  assert.equal(new Set(CLASICOS.map((p) => [...p].sort().join("|"))).size, CLASICOS.length);
  for (const [a, b] of CLASICOS) assert.notEqual(a, b);
  assert.ok(esClasico("vegeta", "goku"));
  assert.ok(rivalesDe("goku").includes("vegeta"));
});

test("el historial guarda todos los cruces entre personajes", () => {
  const t = { part: [{ clave: "goku" }, { clave: "vegeta" }, { clave: "levi" }],
    partidos: [{ a: 0, b: 1, gan: 1 }, { a: 0, b: 2, gan: 0 }, { a: 1, b: 2, gan: null }],
    llave: [[{ a: 0, b: 1, gan: 0 }]] };
  assert.deepEqual(deltasClasicos(t), { vegeta: { goku: { v: 1, d: 1 } }, goku: { vegeta: { v: 1, d: 1 }, levi: { v: 1, d: 0 } }, levi: { goku: { v: 0, d: 1 } } });
});

const tiers = JSON.parse(readFileSync(new URL("../../content/data/tiers.json", import.meta.url)));
test("los valores del lobby coinciden con los del motor", () => {
  assert.equal(tiers.localiaBonus.ataque, BONUS_LOCAL);
  assert.equal(tiers.clasicoBonus, BONUS_CLASICO);
  assert.deepEqual(tiers.orden, ORDEN_TIERS);
  assert.equal(tiers.tiers["4"].ataque - tiers.tiers["5"].ataque, PASO_TIER);
});

test("en un clásico los dos son locales y el que lleva más puntos suma +5", () => {
  const p = (clave) => ({ clave, tier: "5", ataque: 100, defensa: 100 });
  const t = { part: [p("goku"), p("vegeta"), p("levi")], llave: [], partidos: [{ a: 0, b: 2, gan: 0, wa: 2, wb: 0 }] };
  const r = peleadores(t, { a: 0, b: 1 });
  assert.equal(r.lider, 0);
  assert.deepEqual([r.a.tier, r.a.ataque, r.b.ataque], ["4", 120, 115]);
  assert.equal(peleadores({ ...t, partidos: [] }, { a: 0, b: 1 }).lider, null);
});
