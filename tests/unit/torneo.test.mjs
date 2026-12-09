// Pruebas de la lógica del torneo (web/lobby/torneo.js), con el catálogo de content/data/tiers.json.
import test from "node:test";
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import * as T from "../../web/lobby/torneo.js";

const cfg = JSON.parse(readFileSync(new URL("../../content/data/tiers.json", import.meta.url), "utf8"));
const dif = cfg.dificultadIA;
const chars = Object.entries(cfg.personajes).map(([id, e]) => {
	const tier = typeof e === "string" ? e : e.tier;
	const st = cfg.tiers[tier];
	return { id, name: id, tier, vida: st.vida, ataque: st.ataque, defensa: st.defensa, formas: typeof e === "string" ? [] : e.formas || [] };
});
// Generador pseudoaleatorio con semilla (resultados reproducibles)
const semilla = (s) => () => ((s = (s * 1664525 + 1013904223) >>> 0) / 4294967296);

test("la dificultad de la IA por tier es la pedida (90 a 40)", () => {
	assert.deepEqual(dif, { S: 90, 1: 80, 2: 70, 3: 60, 4: 50, 5: 40 });
});

test("crea torneos de 4, 8 y 16 con el personaje del jugador una sola vez", () => {
	for (const size of [4, 8, 16]) {
		const t = T.crearTorneo({ chars, jugadorId: chars[0].id, size, rng: semilla(size) });
		assert.equal(t.part.length, size);
		assert.equal(t.rondas.length, Math.log2(size));
		assert.equal(t.part.filter((p) => p.esJugador).length, 1);
		assert.equal(t.part[t.pos].id, chars[0].id);
		assert.ok(t.part.every((p) => p));
	}
	assert.throws(() => T.crearTorneo({ chars, jugadorId: chars[0].id, size: 6 }));
	assert.throws(() => T.crearTorneo({ chars, jugadorId: "NoExiste", size: 8 }));
});

test("los rivales son distintos mientras alcance el catálogo y las repeticiones se marcan", () => {
	for (let i = 0; i < 200; i++) {
		const t = T.crearTorneo({ chars, jugadorId: chars[i % chars.length].id, size: 8, rng: semilla(i + 1) });
		const rivales = t.part.filter((p) => !p.esJugador);
		const distintos = new Set(rivales.map((p) => p.id)).size;
		const rep = rivales.filter((p) => p.repetido).length;
		assert.equal(distintos + rep, rivales.length, "cada repetición está marcada");
		assert.equal(distintos, Math.min(rivales.length, chars.length - 1), "usa todos los distintos disponibles");
		assert.ok(rivales.every((p) => p.id !== t.part[t.pos].id || chars.length === 1));
	}
	// Con 4 participantes y catálogo suficiente no hay repetidos
	const t4 = T.crearTorneo({ chars, jugadorId: chars[0].id, size: 4, rng: semilla(9) });
	assert.equal(t4.part.filter((p) => p.repetido).length, 0);
});

test("respeta los tiers y las estadísticas de la tabla (no se alteran)", () => {
	const t = T.crearTorneo({ chars, jugadorId: chars[1].id, size: 8, rng: semilla(3) });
	for (const p of t.part) {
		const st = cfg.tiers[p.tier];
		assert.deepEqual([p.vida, p.ataque, p.defensa], [st.vida, st.ataque, st.defensa]);
	}
});

test("favorece tiers bajos al principio y altos cerca de la final, con variedad", () => {
	const primera = {}, ladoFinal = {};
	const N = 3000;
	for (let i = 0; i < N; i++) {
		const t = T.crearTorneo({ chars, jugadorId: "roger", size: 8, rng: semilla(i + 100) });
		const rv = t.part[T.proximoCombate(t).rival];
		primera[rv.tier] = (primera[rv.tier] || 0) + 1;
		// rivales del lado opuesto del cuadro (los que solo se cruzan en la final)
		const lado = [0, 1, 2, 3].map((k) => (t.pos < 4 ? 4 + k : k));
		for (const k of lado) ladoFinal[t.part[k].tier] = (ladoFinal[t.part[k].tier] || 0) + 1;
	}
	const bajos = (o) => (o[3] || 0) + (o[4] || 0) + (o[5] || 0), altos = (o) => (o.S || 0) + (o[1] || 0) + (o[2] || 0);
	assert.ok(bajos(primera) > altos(primera), "primera pelea: más tiers 3-5 que S-2");
	assert.ok(altos(ladoFinal) / 4 > altos(primera), "el lado de la final tiene más tiers altos que la primera pelea");
	assert.ok(Object.keys(primera).length >= 3, "hay variedad de tiers");
	// la final no es siempre el mismo personaje ni obligatoriamente S
	const finalistas = new Set();
	for (let i = 0; i < 300; i++) {
		const t = T.crearTorneo({ chars, jugadorId: "roger", size: 8, rng: semilla(i + 5000) });
		while (t.estado === "en_curso") T.registrarResultado(t, true, dif, semilla(i));
		const [a, b] = T.competidores(t, 2, 0);
		finalistas.add(t.part[a === t.pos ? b : a].id);
	}
	assert.ok(finalistas.size >= 3, `finalistas distintos: ${[...finalistas]}`);
});

test("el cuadro es fijo, avanza por rondas y los resultados son los reales", () => {
	const t = T.crearTorneo({ chars, jugadorId: "goku", size: 8, rng: semilla(42) });
	const firma = JSON.stringify(t.part);
	let rondas = 0;
	while (t.estado === "en_curso") {
		const pc = T.proximoCombate(t);
		assert.ok(pc, "hay combate pendiente");
		assert.equal(pc.ronda, rondas);
		const antes = JSON.stringify(t.part);
		T.registrarResultado(t, true, dif, semilla(rondas));
		assert.equal(JSON.stringify(t.part), antes, "los participantes no cambian");
		rondas++;
	}
	assert.equal(rondas, 3);
	assert.equal(t.estado, "campeon");
	assert.equal(JSON.stringify(t.part), firma);
	assert.equal(T.campeon(t), t.pos);
	// cada ganador de una ronda es uno de los dos competidores de ese combate
	t.rondas.forEach((ms, r) => ms.forEach((m, i) => assert.ok(T.competidores(t, r, i).includes(m.ganador))));
	assert.equal(T.proximoCombate(t), null);
});

test("perder elimina al jugador, completa el cuadro y permite otro torneo distinto", () => {
	const t = T.crearTorneo({ chars, jugadorId: "goku", size: 8, rng: semilla(7) });
	T.registrarResultado(t, true, dif, semilla(1));
	T.registrarResultado(t, false, dif, semilla(2));
	assert.equal(t.estado, "eliminado");
	assert.notEqual(T.campeon(t), t.pos);
	assert.ok(T.campeon(t) !== null);
	assert.equal(T.proximoCombate(t), null);
	assert.throws(() => T.registrarResultado(t, true, dif));
	const otro = T.crearTorneo({ chars, jugadorId: "goku", size: 8, rng: semilla(8) });
	assert.notEqual(otro.id, undefined);
	assert.equal(otro.estado, "en_curso");
	assert.ok(otro.rondas.every((r) => r.every((m) => m.ganador === null)), "un torneo nuevo no hereda resultados");
});

test("simulación IA contra IA coherente con estadísticas y dificultad", () => {
	const gana = (a, b, n = 3000) => { const r = semilla(11); let w = 0; for (let i = 0; i < n; i++) if (T.simularCombate(a, b, dif, r).ganador === "a") w++; return w / n; };
	const S = { tier: "S", vida: 1500, ataque: 150, defensa: 150 }, C = { tier: "5", vida: 1000, ataque: 50, defensa: 100 };
	assert.ok(gana(S, C) > 0.95, "S supera claramente a 5");
	assert.ok(gana(C, S) < 0.05);
	const x = { tier: "3", vida: 1200, ataque: 90, defensa: 120 };
	const esp = gana(x, { ...x });
	assert.ok(esp > 0.45 && esp < 0.55, `espejo equilibrado (${esp})`);
	// mismas estadísticas: la dificultad del tier inclina el resultado a favor del tier más alto
	const sa = { ...x, tier: "S" }, c5 = { ...x, tier: "5" };
	assert.ok(gana(sa, c5) > 0.7, "con iguales estadísticas, S gana más que 5");
	assert.ok(gana(sa, c5) < 1, "pero 5 puede dar la sorpresa");
});

test("tamaños 4/8/16: nombres de ronda", () => {
	assert.deepEqual([0, 1, 2].map((r) => T.nombreRonda(8, r)), ["CUARTOS DE FINAL", "SEMIFINAL", "FINAL"]);
	assert.deepEqual([0, 1].map((r) => T.nombreRonda(4, r)), ["SEMIFINAL", "FINAL"]);
	assert.equal(T.nombreRonda(16, 3), "FINAL");
});
