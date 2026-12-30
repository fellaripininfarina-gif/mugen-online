import test from "node:test";
import assert from "node:assert/strict";
import { noticias } from "../../web/lobby/noticias.js";

const datos = { nombre: (k) => k.toUpperCase(), club: (i) => ["Unión", "Colón"][i], tier: (k) => (k === "crack" ? "S" : "4") };
const duelo = (ka, kb, gana) => ({ f: 1, g: 0, ea: 0, eb: 1, ka, kb, wa: gana === "a" ? 1 : 0, wb: gana === "b" ? 1 : 0 });

test("ganar con un solo personaje y el crack que no gana ninguna", () => {
	const n = noticias(["crack", "b", "c", "d", "e"].map((k) => duelo("heroe", k, "a")), datos).map((x) => x.texto).join(" | ");
	assert.match(n, /HEROE/);
	assert.match(n, /un solo personaje|él solo/);
	assert.match(n, /CRACK/);
});

test("el que iba dos arriba y pierde, pecheó", () => {
	const p = [duelo("a1", "b1", "a"), duelo("a1", "b2", "a"), duelo("a1", "b3", "b")];
	for (const k of ["a2", "a3", "a4", "a5"]) p.push(duelo(k, "b3", "b"));
	assert.match(noticias(p, datos).map((x) => x.texto).join(" "), /Unión pecheó|Increíble lo de Unión/);
});
