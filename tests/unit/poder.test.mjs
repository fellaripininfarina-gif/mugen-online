import test from "node:test";
import assert from "node:assert/strict";
import { calcularPoder, puntajeTorneo } from "../../web/lobby/poder.js";
import { crearPoder, simularTodo, deltasRanking, combatesRestantes } from "../../web/lobby/campeonato.js";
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

test("con empate queda pendiente hasta que se juega el desempate", () => {
  const ts = torneos(10, () => ({ goku: 3, vegeta: 3 }));
  const r = calcularPoder(ts);
  assert.deepEqual(r.premios, []);
  assert.deepEqual(r.pendiente.empatados.map((x) => x.clave), ["goku", "vegeta"]);
  ts.poder1 = { fecha: 99, tipo: "poder", campeon: { clave: "vegeta" } };
  assert.deepEqual(calcularPoder(ts).premios, ["vegeta"]);
});

test("el mata-mata funciona con cualquier cantidad de empatados y solo suma combates", () => {
  const chars = Array.from({ length: 16 }, (_, i) => ({ id: "p" + i, name: "p" + i, tier: "5", vida: 1000, ataque: 100, defensa: 100 }));
  for (let n = 2; n <= 16; n++) {
    const t = crearPoder({ chars, bloque: 1, empatados: chars.slice(0, n).map((c) => ({ clave: c.id, id: c.id })) });
    assert.equal(combatesRestantes(t), n - 1, "combates con " + n);
    simularTodo(t);
    assert.equal(t.fase, "fin");
    const d = Object.values(deltasRanking(t));
    assert.equal(d.reduce((s, x) => s + x.v, 0), n - 1);
    assert.ok(d.every((x) => x.cam === 0 && x.fin === 0 && x.tor === 0));
  }
});
