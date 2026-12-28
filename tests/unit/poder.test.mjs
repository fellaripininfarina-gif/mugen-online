import test from "node:test";
import assert from "node:assert/strict";
import { calcularPremios, puntajeTorneo } from "../../web/lobby/poder.js";
import { crearPoder, simularTodo, deltasRanking, combatesRestantes } from "../../web/lobby/campeonato.js";
import { armarRanking } from "../../web/lobby/ranking.js";

const torneos = (n, res) => Object.fromEntries(Array.from({ length: n }, (_, i) => ["t" + String(i).padStart(3, "0"), { fecha: i, res: res(i) }]));

test("cada 10 torneos se entregan todos los premios", () => {
  assert.equal(calcularPremios(torneos(9, () => ({ goku: 5 }))).tandas.length, 0);
  const serie = (k) => (k === "levi" ? "Titanes" : "Dragon Ball");
  const ts = torneos(11, (i) => (i === 0 ? { goku: 30, vegeta: 2, levi: 1 } : { goku: 1 }));
  for (const t of Object.values(ts)) t.vic = { goku: 1 };
  const r = calcularPremios(ts, serie);
  assert.equal(r.tandas.length, 1);
  assert.equal(r.jugados, 1);
  const x = r.tandas[0];
  assert.deepEqual([x.poder, x.vict, x.part], ["goku", "goku", "goku"]);
  assert.deepEqual(x.series, [{ serie: "Dragon Ball", clave: "goku" }, { serie: "Titanes", clave: "levi" }]);
  assert.deepEqual(r.porClave.goku, { poder: 1, pser: 1, maxv: 1, maxp: 1, corona: 0 });
  assert.equal(r.pendientes[0].premio, "copa");
  const c = calcularPremios({ ...ts, copa1: { fecha: 99, tipo: "poder", campeon: { clave: "levi" } } }, serie);
  assert.equal(c.porClave.levi.corona, 1);
  assert.equal(c.pendientes.length, 0);
});

test("los torneos viejos sin rendimiento no cuentan", () => {
  assert.equal(calcularPremios({ viejo: { fecha: 1 } }).jugados, 0);
});

test("los premios pesan en el ranking", () => {
  assert.ok(puntajeTorneo({ cam: 1, v: 6 }) > puntajeTorneo({ sub: 1, v: 5 }));
  const l = armarRanking({ goku: { nombre: "Goku", v: 5 }, levi: { nombre: "Levi" } }, { levi: { poder: 1, pser: 1 } });
  assert.deepEqual([l[0].clave, l[0].indice], ["levi", 22]);
});

test("con empate queda pendiente hasta que se juega cada desempate", () => {
  const ts = torneos(10, () => ({ goku: 3, vegeta: 3 }));
  const r = calcularPremios(ts);
  assert.deepEqual(r.pendientes.map((p) => p.premio), ["poder", "vict", "part"]);
  assert.deepEqual(r.pendientes[0].empatados.map((x) => x.clave), ["goku", "vegeta"]);
  for (const id of ["poder1", "vict1", "part1"]) ts[id] = { fecha: 99, tipo: "poder", campeon: { clave: "vegeta" } };
  const fin = calcularPremios(ts);
  assert.equal(fin.pendientes.length, 0);
  assert.deepEqual(fin.porClave.vegeta, { poder: 1, pser: 0, maxv: 1, maxp: 1, corona: 0 });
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

test("la Copa de Leyendas se juega entre muchos premiados y suma la Corona", () => {
	const chars = Array.from({ length: 40 }, (_, i) => ({ id: "c" + i, name: "C" + i, tier: "3", vida: 1000, ataque: 100, defensa: 100 }));
	const t = crearPoder({ chars, bloque: 1, premio: "copa", nombre: "COPA DE LEYENDAS", empatados: chars.map((c) => ({ clave: c.id, id: c.id })) });
	assert.equal(t.id, "copa1");
	assert.equal(combatesRestantes(t), 39);
	simularTodo(t);
	assert.equal(t.fase, "fin");
	assert.ok(Object.values(deltasRanking(t)).every((d) => d.pj <= 6 && d.cam === 0));
});

test("cada 10 torneos hay un Torneo Classic: 8 clásicos con versiones al azar", async () => {
	const { crearTorneo, proximoCombate, peleadores, simularTodo } = await import("../../web/lobby/campeonato.js");
	const { CLASICOS, esClasico } = await import("../../web/lobby/clasicos.js");
	const chars = [...new Set(CLASICOS.flat())].flatMap((k) => [1, 2].map((v) => ({ id: k + v, name: k + v, clave: k, tier: "3", vida: 1000, ataque: 110, defensa: 110 })));
	const t = crearTorneo({ chars, classic: 1 });
	assert.deepEqual([t.id, t.tipo, new Set(t.part.map((p) => p.clave)).size], ["clasico1", "classic", 16]);
	assert.deepEqual([t.grupos.length, t.partidos.length, t.fase, t.llave.map((r) => r.length)], [0, 0, "llave", [8, 4, 2, 1]]);
	for (const m of t.llave[0]) assert.ok(esClasico(t.part[m.a].clave, t.part[m.b].clave));
	assert.ok(peleadores(t, proximoCombate(t)).clasico);
	simularTodo(t);
	assert.equal(t.fase, "fin");
	const ts = torneos(10, () => ({ goku: 3 }));
	assert.deepEqual(calcularPremios(ts).classics, [1]);
	assert.deepEqual(calcularPremios({ ...ts, clasico1: { fecha: 99, tipo: "classic" } }).classics, []);
});

test("el Torneo Classic suma un extra a su campeón y subcampeón", () => {
	const p = calcularPremios({ clasico1: { fecha: 1, tipo: "classic", campeon: { clave: "goku" }, sub: { clave: "vegeta" } } });
	assert.deepEqual([p.porClave.goku.camc, p.porClave.vegeta.subc], [1, 1]);
});
