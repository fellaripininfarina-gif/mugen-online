// Pruebas de la lógica del torneo con amigos (web/lobby/torneo_multi.js).
import test from "node:test";
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import * as T from "../../web/lobby/torneo_multi.js";

const cfg = JSON.parse(readFileSync(new URL("../../content/data/tiers.json", import.meta.url), "utf8"));
const chars = Object.entries(cfg.personajes).map(([id, e]) => {
	const tier = typeof e === "string" ? e : e.tier;
	const st = cfg.tiers[tier];
	return { id, name: id, tier, vida: st.vida, ataque: st.ataque, defensa: st.defensa, formas: typeof e === "string" ? [] : e.formas || [] };
});
const semilla = (s) => () => ((s = (s * 1664525 + 1013904223) >>> 0) / 4294967296);
const humanos = (n) => Array.from({ length: n }, (_, i) => ({ uid: "u" + (i + 1), name: "J" + (i + 1), charId: chars[i].id }));

test("cuadros de 4 y 8 con 2, 3 y 4 humanos: todos los lugares ocupados y humanos una sola vez", () => {
	for (const size of [4, 8]) for (const n of [2, 3, 4]) {
		const t = T.crearCuadroMulti({ chars, humanos: humanos(n), size, rng: semilla(size * 10 + n) });
		assert.equal(t.part.length, size);
		assert.ok(t.part.every((p) => p));
		assert.equal(t.part.filter((p) => p.uid).length, n);
		for (let i = 1; i <= n; i++) assert.equal(t.part.filter((p) => p.uid === "u" + i).length, 1);
		assert.equal(t.rondas.length, Math.log2(size));
	}
});

test("rechaza tamaños, cantidades y personajes inválidos", () => {
	assert.throws(() => T.crearCuadroMulti({ chars, humanos: humanos(2), size: 16 }));
	assert.throws(() => T.crearCuadroMulti({ chars, humanos: humanos(1), size: 4 }));
	assert.throws(() => T.crearCuadroMulti({ chars, humanos: [...humanos(4), { uid: "u5", name: "J5", charId: chars[5].id }], size: 8 }));
	assert.throws(() => T.crearCuadroMulti({ chars, humanos: [{ uid: "a", name: "A", charId: "NoExiste" }, ...humanos(2)], size: 8 }));
});

test("la computadora no repite el personaje de un humano mientras alcance el catálogo", () => {
	for (let i = 0; i < 100; i++) {
		const t = T.crearCuadroMulti({ chars, humanos: humanos(4), size: 8, rng: semilla(i + 1) });
		const ids = t.part.map((p) => p.id);
		assert.equal(new Set(ids).size, 8);
	}
});

// Juega un torneo entero: cada humano "gana" según la función; devuelve el torneo terminado.
function jugar(t, quienGana, rng) {
	let pasos = 0;
	while (t.estado === "en_curso") {
		assert.ok(++pasos < 50, "el torneo debe terminar");
		const pend = T.pendientes(t);
		assert.ok(pend.length > 0, "mientras dure el torneo hay combates con humanos pendientes");
		const p = pend[0];
		assert.ok(T.registrar(t, p.ronda, p.m, quienGana(t, p), rng));
	}
	return t;
}

test("el torneo avanza ronda a ronda y termina con campeón", () => {
	for (let s = 1; s <= 60; s++) {
		const rng = semilla(s);
		const t = T.crearCuadroMulti({ chars, humanos: humanos(s % 3 + 2), size: s % 2 ? 4 : 8, rng });
		jugar(t, (_, p) => (rng() < 0.5 ? p.a : p.b), rng);
		assert.equal(t.estado, "fin");
		const c = T.campeon(t);
		assert.ok(c >= 0 && c < t.size);
		assert.ok(t.rondas.every((ms) => ms.every((mt) => mt.ganador !== null)));
	}
});

test("un humano que pierde queda eliminado y el que gana sigue en carrera", () => {
	const rng = semilla(7);
	const t = T.crearCuadroMulti({ chars, humanos: humanos(2), size: 4, rng });
	const u1 = T.proximoDe(t, "u1");
	assert.ok(u1);
	if (u1.contraHumano) {
		T.registrar(t, u1.ronda, u1.m, u1.yo, rng);
		assert.ok(T.sigueEnCarrera(t, "u1"));
		assert.ok(!T.sigueEnCarrera(t, "u2"));
		assert.equal(T.proximoDe(t, "u2"), null);
	} else {
		T.registrar(t, u1.ronda, u1.m, u1.rival, rng);
		assert.ok(!T.sigueEnCarrera(t, "u1"));
		assert.equal(T.proximoDe(t, "u1"), null);
	}
});

test("resultados inválidos se ignoran (ganador ajeno, combate ya resuelto, ronda vieja)", () => {
	const rng = semilla(3);
	const t = T.crearCuadroMulti({ chars, humanos: humanos(3), size: 8, rng });
	const p = T.pendientes(t)[0];
	const ajeno = [...Array(8).keys()].find((i) => i !== p.a && i !== p.b);
	assert.equal(T.registrar(t, p.ronda, p.m, ajeno, rng), false);
	assert.equal(T.registrar(t, p.ronda + 1, 0, p.a, rng), false);
	assert.equal(T.registrar(t, p.ronda, p.m, p.a, rng), true);
	assert.equal(T.registrar(t, p.ronda, p.m, p.b, rng), false, "no se puede cambiar un resultado");
});

test("los combates de computadora contra computadora se resuelven solos al abrir la ronda", () => {
	const rng = semilla(11);
	const t = T.crearCuadroMulti({ chars, humanos: humanos(2), size: 8, rng });
	for (const p of T.pendientes(t)) assert.ok(p.humanos.length >= 1, "no quedan combates sin humanos pendientes");
	const simulados = t.rondas[0].filter((mt) => mt.simulado).length;
	assert.ok(simulados >= 1);
});
