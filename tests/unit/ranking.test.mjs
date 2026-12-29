import test from "node:test";
import assert from "node:assert/strict";
import { clave, indice, ordenar, armarRanking, porcentaje, armarRankingSeries, tierRanking } from "../../web/lobby/ranking.js";

test("todas las versiones de un personaje comparten clave; el resto usa su id", () => {
	assert.equal(clave({ id: "GokuSS4", grupo: "Goku" }), "goku");
	assert.equal(clave({ id: "Goku", grupo: "Goku" }), "goku");
	assert.equal(clave({ id: "Kyojuro_Rengoku" }), "kyojuro-rengoku");
	assert.match(clave({ id: "A.B#C$[d]/e" }), /^[a-z0-9-]+$/);
});

test("índice: título 12, final perdida 6, victoria 3, derrota -1", () => {
	assert.equal(indice({ cam: 1, sub: 0, v: 5, d: 2 }), 12 + 15 - 2);
	assert.equal(indice({ cam: 0, sub: 1, v: 0, d: 0 }), 6);
});

test("una final pesa más que dos victorias; un título más que cuatro", () => {
	assert.ok(indice({ sub: 1 }) >= indice({ v: 2 }));
	assert.ok(indice({ cam: 1 }) >= indice({ v: 4 }));
});

test("orden: índice, luego puntos, victorias y menos derrotas", () => {
	const f = ordenar([
		{ nombre: "A", cam: 0, sub: 0, v: 3, d: 0, pts: 9 },
		{ nombre: "B", cam: 1, sub: 0, v: 0, d: 0, pts: 4 },
		{ nombre: "C", cam: 0, sub: 0, v: 3, d: 0, pts: 11 },
	]);
	assert.deepEqual(f.map((x) => x.nombre), ["B", "C", "A"]);
});

test("armarRanking numera las posiciones y calcula el porcentaje", () => {
	const r = armarRanking({ a: { nombre: "A", v: 1, d: 1, pj: 2 }, b: { nombre: "B", cam: 1, v: 5, pj: 5 } });
	assert.deepEqual(r.map((x) => [x.pos, x.nombre]), [[1, "B"], [2, "A"]]);
	assert.equal(porcentaje(r[1]), 50);
});

test("ranking por series: suma los personajes de cada serie y ordena con el mismo índice", () => {
	const chars = [{ id: "a", serie: "Uno" }, { id: "b", serie: "Uno" }, { id: "c", serie: "Dos" }];
	const fila = (k, x) => ({ clave: k, nombre: k, pts: 0, pj: 0, v: 0, d: 0, rg: 0, rp: 0, fin: 0, cam: 0, sub: 0, camo: 0, subo: 0, tor: 1, ...x });
	const r = armarRankingSeries([fila("a", { v: 2, pts: 6 }), fila("b", { v: 3, pts: 9 }), fila("c", { cam: 1, pts: 36 })], chars);
	assert.deepEqual(r.map((s) => [s.nombre, s.pts, s.personajes, s.pos]), [["Uno", 15, 2, 1], ["Dos", 36, 1, 2]]);
	assert.equal(r[0].mejor.clave, "b");
});

test("tier según el puesto: 30 S, 40 A, 50 B, 60 C, 70 D y el resto E", () => {
	assert.deepEqual([1, 10, 11, 30, 31, 70, 71, 120, 121, 180, 181, 250, 251, 900].map(tierRanking), ["Z", "Z", "S", "S", "A", "A", "B", "B", "C", "C", "D", "D", "E", "E"]);
});

test("un clásico ganado suma +4 extra en el índice y en la serie", () => {
	const f = armarRanking({ goku: { v: 3 }, levi: { v: 3 } }, {}, { goku: { vegeta: { v: 2, d: 1 } } });
	assert.deepEqual(f.map((x) => [x.clave, x.clv, x.indice]), [["goku", 2, 17], ["levi", 0, 9]]);
	assert.equal(armarRankingSeries(f, [{ id: "goku", serie: "Dragon Ball" }])[0].indice, 17);
});
