import test from "node:test";
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import { capitanDe, cuentaCapitan, PROTAGONISTAS } from "../../web/lobby/capitanes.js";
import * as RG from "../../web/lobby/regional.js";
import * as LG from "../../web/lobby/liga.js";

const k = (c) => c.clave;

test("capitán: protagonista o co-protagonista, el de más tier; si no está, el mejor del plantel", () => {
	const chars = [{ clave: "goku", tier: "1" }, { clave: "vegeta", tier: "S" }, { clave: "cell", tier: "S" }];
	assert.equal(capitanDe("Dragon Ball", ["goku", "vegeta", "cell"], chars, k), "vegeta");
	assert.equal(capitanDe("Dragon Ball", ["goku", "cell"], chars, k), "goku");
	assert.equal(capitanDe("Dragon Ball", ["cell"], chars, k), "cell");
});

test("todas las series del juego tienen capitán anotado", () => {
	const t = JSON.parse(readFileSync(new URL("../../content/data/tiers.json", import.meta.url)));
	for (const s of new Set(Object.values(t.series))) assert.ok(PROTAGONISTAS[s], s);
});

test("regional: si gana el capitán su anime suma 4", () => {
	const eq = Array.from({ length: 6 }, (_, i) => ({ s: "s" + i, c: ["p" + i], cap: "p" + i }));
	const pel = [{ r: 0, a: 0, b: 1, ka: "p0", kb: "p1", wa: 2, wb: 1, cp: 3 }, { r: 0, a: 4, b: 5, ka: "p4", kb: "p5", wa: 2, wb: 1, cp: 2, em: true }, { r: 0, a: 2, b: 3, ka: "p2", kb: "p3", wa: 2, wb: 0 }];
	const tabla = RG.tablaRegion(eq, pel, 0), pts = (s) => tabla.find((x) => x.serie === s).pts;
	assert.deepEqual([pts("s0"), pts("s1"), pts("s2"), pts("s4"), pts("s5")], [4, 0, 3, 3, 1]);
});

test("liga: capitán es el más longevo, después el ídolo, después el más regular, y suma un punto", () => {
	const e = { c: [{ k: "nuevo", desde: 2, tier: "S", ind: 0, pos: 1 }, { k: "viejo", desde: 1, tier: "5", ind: 0, pos: 400 }, { k: "regular", desde: 1, tier: "5", ind: 0, pos: 401 }] };
	assert.equal(LG.capitan(e, { regular: 9, nuevo: 20 }), "regular");
	const peleas = [{ f: 1, g: 0, ea: 0, eb: 1, ka: "a", kb: "b", wa: 2, wb: 0, cp: 1 }];
	assert.equal(LG.partidosJugados(peleas)[0].ca, 1);
});

test("con 1 o 2 personajes la regla del capitán vale una sola vez por vuelta", () => {
	const fechas = (plantel) => Array.from({ length: 10 }, (_, i) => i + 1).filter((f) => cuentaCapitan(plantel, "c", f));
	assert.deepEqual(fechas(["c"]), [1, 6]);
	assert.deepEqual(fechas(["x", "c"]), [2, 6]);
	assert.equal(fechas(["a", "b", "c", "d", "e"]).length, 2);
});

test("bombas del mercado: premiados y campeones vigentes, más caros", () => {
	const torneos = { a: { tipo: "normal", fecha: 1, campeon: { clave: "viejo" } }, b: { tipo: "normal", fecha: 2, campeon: { clave: "goku" } } };
	const b = LG.bombas(torneos, { tandas: [{ poder: "naruto" }] });
	assert.deepEqual(Object.keys(b).sort(), ["goku", "naruto"]);
	const chars = [{ id: "g", clave: "goku", tier: "S" }, { id: "v", clave: "viejo", tier: "S" }];
	const f = LG.fichas(chars, k, {}, Math.random, b);
	assert.equal(f.get("goku").p, Math.round(f.get("viejo").p * 1.3));
});

test("clubes: 20 con presidente y cada clásico en la misma zona", () => {
	assert.equal(LG.CLUBES.length, 20); assert.equal(LG.PRESIDENTES.length, 20);
	for (let r = 0; r < 50; r++) {
		const z = LG.zonas();
		assert.equal(new Set(z).size, 20);
		for (let n = 0; n < 18; n += 2) assert.equal(z.indexOf(n) < 10, z.indexOf(n + 1) < 10);
	}
});
