import test from "node:test";
import assert from "node:assert/strict";
import * as E from "../../web/lobby/etiquetas.js";

test("los cortes son 16, 36, 56", () => {
	assert.deepEqual([0, 15, 16, 35, 36, 56].map(E.corte), [0, 0, 16, 16, 36, 56]);
	assert.equal(E.contarTorneos({ a: { tipo: "normal" }, b: { tipo: "oro" }, poder1: { tipo: "poder" } }), 2);
});

test("cada serie recibe como mucho una etiqueta", () => {
	const de = (tor, tit, cua) => E.etiquetaDe({ tor, tit, cua });
	assert.equal(de(3, 3, 3), "");
	assert.equal(de(10, 2, 6), "aura");
	assert.equal(de(8, 0, 4), "frio");
	assert.equal(de(20, 1, 15), "duro");
	assert.equal(de(8, 0, 2), "paseo");
	assert.equal(de(10, 1, 5), "");
});

test("en el corte siguiente se juzga solo el tramo y se marca el cambio", () => {
	const uno = E.calcularEtiquetas([{ nombre: "Bleach", tor: 8, cua: 4 }, { nombre: "Naruto", tor: 8, cam: 2, cua: 6 }]);
	assert.deepEqual(uno.map((x) => [x.t, x.c]), [["frio", ""], ["aura", ""]]);
	const dos = E.calcularEtiquetas([{ nombre: "Bleach", tor: 16, cam: 2, cua: 9 }, { nombre: "Naruto", tor: 10, cam: 2, cua: 6 }], uno);
	assert.deepEqual(dos.map((x) => [x.t, x.c]), [["aura", "limpio"], ["aura", "igual"]]);
	assert.equal(E.cambio("aura", "frio"), "empeora");
	assert.equal(E.cambio("", "duro"), "mejora");
});
