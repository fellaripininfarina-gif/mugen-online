import { ajustar, clavesGim, tierDe } from "../../web/lobby/niveles.js";
import test from "node:test";
import assert from "node:assert/strict";
import { referencias, cruceAbierto, juntar, peleasJuego, semilla, TANDA } from "../../web/lobby/entreno.js";

const par = (g, extra) => ({ a: "a", b: "b", ka: "a", kb: "b", ta: "3", tb: "3", g, ...extra });
const chars = [{ id: "a", tier: 3 }, { id: "b", tier: 3 }], clave = (c) => c.id;

test("una pelea por cada victoria, sin las de personajes sin tier", () => {
	const cl = { a: { b: { v: 2, d: 1 }, x: { v: 1, d: 0 } }, b: { a: { v: 1, d: 2 } } };
	const out = peleasJuego(cl, (k) => (k === "x" ? "?" : "3"), (k) => k, "u");
	assert.deepEqual(out.map((x) => x.ka), ["a", "a", "b"]);
	assert.ok(out.every((x) => x.g === 1 && x.r === 1));
});
test("el tier confirmado queda fijo, también para torneos y ligas", () => {
	const e = { p: { a: { d: 0, n: 0, s: 0, listo: true, v: 1 }, b: { d: 0, n: 0, s: 0, listo: true, v: 1 } } };
	const x = juntar(e, Array.from({ length: TANDA }, () => par(1, { r: 1 })));
	assert.equal(x.p.a.d, 0);
	assert.ok(x.p.a.listo);
});
test("sin ninguna ganada baja aunque los rivales sean mucho más fuertes", () => {
	const x = juntar({}, Array.from({ length: TANDA }, () => par(2, { ta: "6", tb: "S" })));
	assert.equal(x.p.a.d, 0); // ya está abajo de todo: queda ahí
	const y = juntar({}, Array.from({ length: TANDA }, () => par(2, { ta: "3", tb: "S" })));
	assert.equal(y.p.a.d, -1);
	assert.ok(!y.p.a.listo);
	assert.deepEqual(y.p.a.ult, { g: 0, n: TANDA });
});
test("lo jugado antes entra una sola vez y con sus ganadas", () => {
	const cl = { a: { b: { v: 3, d: 1 } } };
	const e = semilla({}, chars, clave, cl, null);
	assert.deepEqual([e.p.a.n, e.p.a.gt, e.p.a.g], [4, 3, 3]);
	assert.equal(semilla(e, chars, clave, { a: { b: { v: 8, d: 0 } } }, null).p.a.n, 4);
	// lo que ya está anotado como pelea real no se vuelve a sumar
	assert.equal(semilla({}, chars, clave, cl, { x: par(1, { r: 1 }) }).p.a.n, 3);
});
test("el tier en el que peleó manda: no vuelve atrás al recalcular", () => {
	const ref = new Map([["a", "5"], ["b", "5"]]);
	const peleas = [par(1, { ta: "5", tb: "5" }), ...Array.from({ length: TANDA }, (_, i) => par(i < 6 ? 1 : 2, { ta: "1", tb: "1" }))];
	const x = juntar({}, peleas, ref);
	assert.equal(x.p.a.d, 4);
	assert.ok(x.p.a.listo);
	assert.deepEqual(x.p.a.ult, { g: 6, n: TANDA });
});
test("probar de nuevo saca la marca y conserva el tier", () => {
	const x = juntar({ p: { a: { d: 2, n: 0, s: 0, listo: true, v: 1 } } }, [par(1, { b: "a", kb: "a", o: 1 })]);
	assert.equal(x.p.a.d, 2);
	assert.ok(!x.p.a.listo);
	assert.equal(x.total, 0);
});
test("con 3 ganadas baja, y una pelea vieja en el tier anterior no lo devuelve", () => {
	const ref = new Map([["a", "3"], ["b", "3"]]);
	const tanda = Array.from({ length: TANDA }, (_, i) => par(i < 3 ? 1 : 2, { ta: "3", tb: "3" }));
	const x = juntar({}, tanda, ref);
	assert.equal(x.p.a.d, -1);
	assert.ok(!x.p.a.listo);
	const y = juntar(x, [par(1, { ta: "3", tb: "3" })], ref);
	assert.deepEqual([y.p.a.d, y.p.a.n], [-1, 0]);
	assert.equal(juntar(y, [par(1, { ta: "4", tb: "3" })], ref).p.a.n, 1);
});
test("después de bajar, peleas viejas alternadas no lo devuelven al tier que dejó", () => {
	const ref = new Map([["a", "3"], ["b", "3"]]);
	const x = juntar({}, Array.from({ length: TANDA }, (_, i) => par(i < 3 ? 1 : 2, { ta: "3", tb: "3" })), ref);
	const y = juntar(x, [par(2, { ta: "4", tb: "3" }), par(2, { ta: "3", tb: "3" })], ref);
	assert.deepEqual([y.p.a.d, y.p.a.n], [-1, 1]);
});
test("7 ganadas sube, 5 y 6 se queda y 4 baja, sin mirar el tier del rival", () => {
	const tanda = (g) => juntar({}, Array.from({ length: TANDA }, (_, i) => par(i < g ? 1 : 2, { ta: "3", tb: "1" }))).p.a;
	assert.equal(tanda(7).d, 1);
	for (const g of [5, 6]) assert.deepEqual([tanda(g).d, tanda(g).listo], [0, true]);
	assert.equal(tanda(4).d, -1);
});
test("desde S con 7 se llega a Z (números de S) y desde T5 con 3 a T6", () => {
	const chars = [{ id: "s", tier: "S", ataque: 125, defensa: 125 }, { id: "c", tier: "5", ataque: 100, defensa: 100 }];
	ajustar(chars, (c) => c.id, null, null, { s: { d: 1 }, c: { d: -1 } });
	assert.deepEqual([tierDe(chars[0]), chars[0].tier, chars[0].z, chars[0].ataque], ["Z", "S", true, 125]);
	assert.deepEqual([tierDe(chars[1]), chars[1].ataque], ["6", 95]);
	ajustar(chars, (c) => c.id, null, null, {});
	assert.ok(!chars[0].z && !chars[0].zg);
});
test("el gimnasio rota los rivales", () => {
	const lista = ["a", "b", "c", "d"].map((id) => ({ id, tier: "3" }));
	let e = {};
	const rivales = [];
	for (let i = 0; i < 3; i++) {
		const x = cruceAbierto(lista, clave, e, new Set(["a"]), () => 0.5);
		rivales.push(x.kb);
		e = juntar(e, [{ ...x, g: 1 }]);
	}
	assert.deepEqual([...rivales].sort(), ["b", "c", "d"]);
});
test("el gimnasio termina primero al marcado que está por llegar a 10", () => {
	const lista = ["a", "b", "c", "d"].map((id) => ({ id, tier: "3" }));
	const e = { p: { a: { d: 0, n: 2, s: 0 }, b: { d: 0, n: 9, s: 0 }, c: { d: 0, n: 5, s: 0 } } };
	const x = cruceAbierto(lista, clave, e, new Set(["a", "b"]), () => 0.5);
	assert.deepEqual([x.ka, x.kb], ["b", "c"]);
});

test("el que sigue bajando no queda calificado por el tope de tandas; el que va y viene sí", () => {
	const tanda = (ta, gana) => Array.from({ length: 10 }, () => ({ a: "a", b: "b", ka: "a", kb: "b", ta, tb: ta, g: gana ? 1 : 2, r: 1 }));
	let e = {};
	for (const t of ["1", "2", "3", "4", "5"]) e = juntar(e, tanda(t, false));
	assert.equal(e.p.a.d, -5);
	assert.ok(!e.p.a.listo);
	e = juntar(e, tanda("6", false));
	assert.ok(e.p.a.listo);
	let v = {};
	for (const [t, g] of [["3", false], ["4", true], ["3", false], ["4", true], ["3", false]]) v = juntar(v, tanda(t, g));
	assert.ok(v.p.a.listo);
});

test("cada versión de una tarjeta se prueba por separado", () => {
	const cs = [{ id: "g1", grupo: "g", tier: "3" }, { id: "g2", grupo: "g", tier: "3" }, { id: "b", tier: "3" }];
	const cl = (c) => c.grupo || c.id, ref = referencias(cs, cl, null, null);
	assert.equal(clavesGim(cs, cl).get("b"), "b");
	const e = juntar({}, Array.from({ length: TANDA }, () => ({ a: "g1", b: "b", ka: "g", kb: "b", ta: "3", tb: "3", g: 2 })), ref);
	assert.equal(e.p["g--g1"].d, -1);
	assert.equal(e.p["g--g2"], undefined);
	ajustar(cs, cl, null, null, e.p);
	assert.deepEqual([tierDe(cs[0]), tierDe(cs[1])], ["4", "3"]);
});
