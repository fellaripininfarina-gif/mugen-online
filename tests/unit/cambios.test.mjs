import test from "node:test";
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import { subir, entrar } from "../../web/lobby/cambios.js";
import * as CA from "../../web/lobby/campeonato.js";
import * as LG from "../../web/lobby/liga.js";

test("cambios: solo se mueve a los que no entraron y entra uno solo del banco", () => {
	const o = [0, 1, 2, 3, 4, 5, 6];
	assert.deepEqual(subir(o, 3, 1), [0, 1, 3, 2, 4, 5, 6]);
	assert.deepEqual(subir(o, 2, 1), o); // el que entra ya es el primero de la fila
	const a = entrar(o, 5, 2, 1);
	assert.deepEqual(a, [0, 1, 5, 3, 4, 2, 6]);
	assert.deepEqual(entrar(a, 6, 3, 1), a); // el segundo del banco no puede
	assert.deepEqual(entrar(o, 5, 1, 1), o); // el que está en la cancha no sale
});

test("cambios: el resultado con un suplente queda anotado a su nombre", () => {
	const chars = JSON.parse(readFileSync(new URL("../../web/roster.json", import.meta.url))).chars;
	let n = 7;
	const rng = () => (n = (n * 48271) % 2147483647) / 2147483647;
	const t = CA.crearLiga({ chars, estado: LG.estadoLiga({}), rng });
	while (t.mk) CA.resolverLiga(t, true, chars, rng);
	const pc = CA.proximoCombate(t), banco = CA.bancoDe(t, pc.i, "a", chars);
	assert.ok(banco.length >= 1);
	assert.deepEqual(CA.bancoDe(t, pc.i, "a", chars).map((p) => p.clave), banco.map((p) => p.clave));
	const d = (m1, m2, o1, o2) => ({ m1, m2, o1, o2, g1: true, g2: false, v1: 0.5, v2: 0 });
	// gana siempre el del primer lugar de A... salvo que pierde y entra el suplente en el segundo puesto
	const duelos = [{ ...d(0, 0, 0, 0), g1: false, g2: true }, d(1, 0, 5, 0), d(1, 1, 5, 1), d(1, 2, 5, 2), d(1, 3, 5, 3), d(1, 4, 5, 4)];
	const antes = t.part.length;
	assert.throws(() => CA.registrarEquipos(structuredClone(t), pc, [duelos[0], d(1, 0, 0, 0)], chars));
	const filas = CA.registrarEquipos(t, pc, duelos, chars);
	assert.equal(t.part.length, antes + 1);
	assert.equal(filas[1].a, antes);
	assert.equal(t.part[filas[1].a].clave, banco[0].clave);
});

test("cambios: con banco elegido entran hasta 2", () => {
	const o = [0, 1, 2, 3, 4, 5, 6, 7];
	const uno = entrar(o, 5, 1, 0, 2), dos = entrar(uno, 6, 2, 0, 2);
	assert.equal(dos.slice(0, 5).filter((x) => x >= 5).length, 2);
	assert.deepEqual(entrar(dos, 7, 3, 0, 2), dos);
});
