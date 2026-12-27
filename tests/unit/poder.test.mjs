import test from "node:test";
import assert from "node:assert/strict";
import { calcularPoder, puntajeTorneo } from "../../web/lobby/poder.js";
import { armarRanking } from "../../web/lobby/ranking.js";

const torneos = (n, res) => Object.fromEntries(Array.from({ length: n }, (_, i) => ["t" + String(i).padStart(3, "0"), { fecha: i, res: res(i) }]));

test("se entrega uno cada 10 torneos al que más rindió en esa tanda", () => {
  assert.deepEqual(calcularPoder(torneos(9, () => ({ goku: 5 }))).premios, []);
  const r = calcularPoder(torneos(23, (i) => (i < 10 ? { goku: 9, vegeta: 5 } : { goku: 1, vegeta: 2 })));
  assert.deepEqual(r.premios, ["goku", "vegeta"]);
  assert.equal(r.jugados, 3);
});

test("los torneos viejos sin rendimiento no cuentan", () => {
  assert.equal(calcularPoder({ viejo: { fecha: 1 } }).jugados, 0);
});

test("el premio pesa en el ranking", () => {
  assert.ok(puntajeTorneo({ cam: 1, v: 6, pts: 40 }) > puntajeTorneo({ sub: 1, v: 5, pts: 48 }));
  const l = armarRanking({ goku: { nombre: "Goku", v: 5 }, levi: { nombre: "Levi" } }, { levi: 1 });
  assert.deepEqual([l[0].clave, l[0].indice, l[0].poder], ["levi", 18, 1]);
});
