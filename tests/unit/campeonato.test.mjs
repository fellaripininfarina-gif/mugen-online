import test from "node:test";
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import { crearTorneo, proximoCombate, registrarCombate, simularTodo, simularProximo, tablaGrupo, estadisticas, resumenFinal, deltasRanking, puntosCombate, combatesRestantes, TAMANOS, campeonesPendientes } from "../../web/lobby/campeonato.js";
import { clave } from "../../web/lobby/ranking.js";

const rngSem = (s = 1) => () => ((s = (s * 1664525 + 1013904223) >>> 0) / 4294967296);
// catálogo de prueba: 40 personajes sueltos + un personaje con 5 versiones ("goku")
const chars = [
	...Array.from({ length: 40 }, (_, i) => ({ id: "P" + i, name: "Personaje " + i, tier: String(1 + (i % 5)), vida: 1000, ataque: 100, defensa: 100 })),
	...Array.from({ length: 5 }, (_, i) => ({ id: "Goku" + i, name: "Goku " + i, grupo: "Goku", tier: "2", vida: 1000, ataque: 100, defensa: 100 })),
];

test("puntos por combate: grupos 3 al ganador, eliminatoria 4; perder da 1, o 2 si ganó un round", () => {
	assert.deepEqual(puntosCombate(2, 0), [3, 1]);
	assert.deepEqual(puntosCombate(2, 1), [3, 2]);
	assert.deepEqual(puntosCombate(0, 2), [1, 3]);
	assert.deepEqual(puntosCombate(1, 2), [2, 3]);
	assert.deepEqual(puntosCombate(2, 0, "llave"), [4, 1]);
	assert.deepEqual(puntosCombate(1, 2, "llave"), [2, 4]);
});

test("el formato es fijo: 16 participantes", () => assert.deepEqual(TAMANOS, [16]));

test("participantes distintos: un solo Goku aunque haya muchas versiones", () => {
	for (const size of TAMANOS) {
		const t = crearTorneo({ chars, rng: rngSem(size) });
		assert.equal(t.part.length, size);
		assert.equal(new Set(t.part.map((p) => p.clave)).size, size);
		assert.equal(t.part.filter((p) => p.clave === clave({ grupo: "Goku" })).length <= 1, true);
	}
});

test("grupos de 4, todos contra todos: 6 combates por grupo", () => {
	const t = crearTorneo({ chars, rng: rngSem(3) });
	assert.equal(t.grupos.length, 4);
	assert.equal(t.partidos.length, 24);
	for (let g = 0; g < 4; g++) {
		const pares = new Set(t.partidos.filter((p) => p.g === g).map((p) => [p.a, p.b].sort().join("-")));
		assert.equal(pares.size, 6);
	}
});

test("torneo completo: llave con cruces entre grupos distintos, un campeón y un subcampeón", () => {
	for (const size of TAMANOS) {
		const t = simularTodo(crearTorneo({ chars, rng: rngSem(7) }), rngSem(9));
		assert.equal(t.fase, "fin");
		assert.notEqual(t.campeon, t.sub);
		assert.equal(proximoCombate(t), null);
		assert.equal(combatesRestantes(t), 0);
		const q = t.llave[0];
		assert.equal(q.length, size / 4);
		const grupoDe = (i) => t.grupos.findIndex((g) => g.includes(i));
		for (const m of q) assert.notEqual(grupoDe(m.a), grupoDe(m.b));
		assert.equal(t.llave[t.llave.length - 1].length, 1);
		t.grupos.forEach((_, g) => { const tp = tablaGrupo(t, g).slice(0, 2).map((x) => x.i); assert.ok(tp.every((i) => q.some((m) => m.a === i || m.b === i))); });
	}
});

test("el cuadro separa a los compañeros de grupos emparejados: solo se cruzan en la final", () => {
	const t = crearTorneo({ chars, rng: rngSem(5) });
	simularTodo(t, rngSem(11));
	const r0 = t.llave[0];
	const gr = (i) => t.grupos.findIndex((g) => g.includes(i));
	const mitad = (m) => (m < r0.length / 2 ? 0 : 1);
	const lado = {};
	r0.forEach((m, idx) => { for (const i of [m.a, m.b]) { const g = gr(i); (lado[g] = lado[g] || new Set()).add(mitad(idx)); } });
	for (const g of [0, 1]) assert.equal(lado[g].size, 2);
});

test("los rounds empatados se desempatan y siempre queda un ganador 2-1", () => {
	const t = crearTorneo({ chars, rng: rngSem(2) });
	const pc = proximoCombate(t);
	assert.throws(() => registrarCombate(t, pc, { wa: 1, wb: 1 }), /empató/);
	registrarCombate(t, pc, { wa: 1, wb: 1, ganador: 1 });
	const m = t.partidos[pc.i];
	assert.equal(m.wb, 2); assert.equal(m.wa, 1); assert.equal(m.gan, m.b);
	assert.throws(() => registrarCombate(t, pc, { wa: 2, wb: 0 }), /ya está jugado/);
});

test("premios: el campeón duplica sus propios puntos; el subcampeón suma la mitad", () => {
	const t = simularTodo(crearTorneo({ chars, rng: rngSem(4) }), rngSem(8));
	const r = resumenFinal(t);
	const st = estadisticas(t);
	const suma = st.reduce((s, x) => s + x.pts, 0);
	assert.equal(r.total, suma);
	assert.equal(r.premioCampeon, st[t.campeon].pts);
	assert.equal(r.premioSub, Math.ceil(st[t.sub].pts / 2));
	const d = deltasRanking(t);
	const kc = t.part[t.campeon].clave, ks = t.part[t.sub].clave;
	assert.equal(d[kc].pts, 2 * st[t.campeon].pts);
	assert.equal(d[kc].cam, 1); assert.equal(d[kc].fin, 1); assert.equal(d[kc].sub, 0);
	assert.equal(d[ks].pts, st[t.sub].pts + Math.ceil(st[t.sub].pts / 2));
	assert.equal(d[ks].sub, 1); assert.equal(d[ks].fin, 1);
	const otros = Object.entries(d).filter(([k]) => k !== kc && k !== ks);
	assert.ok(otros.every(([, x]) => x.cam === 0 && x.sub === 0 && x.fin === 0 && x.tor === 1));
	const V = Object.values(d).reduce((s, x) => s + x.v, 0), D = Object.values(d).reduce((s, x) => s + x.d, 0);
	assert.equal(V, D);
	assert.equal(V, 24 + 7);
	const total = (c) => Object.values(d).reduce((s, x) => s + x[c], 0);
	assert.equal(total("cua"), 8); assert.equal(total("semi"), 4);
	assert.ok(d[kc].cua === 1 && d[kc].semi === 1);
});

test("simular de a un combate avanza hasta terminar", () => {
	const t = crearTorneo({ chars, rng: rngSem(6) });
	let n = 0;
	while (simularProximo(t, rngSem(n + 1))) n++;
	assert.equal(n, 24 + 7 + t.partidos.filter((p) => p.des).length);
	assert.equal(t.fase, "fin");
});

test("Shonen de Oro: 16 campeones con su versión ganadora; el campeón duplica lo suyo y el sub también", () => {
	const unaPorClave = [...new Map(chars.map((c) => [clave(c), c])).values()].slice(0, 16);
	const nodo = Object.fromEntries(unaPorClave.map((c, i) => [clave(c), { id: c.id, nombre: c.name, torneo: "t" + String(i).padStart(2, "0") }]));
	nodo.viejo = { id: "x", nombre: "x", torneo: "a", usado: "z" };
	const pend = campeonesPendientes(nodo);
	assert.equal(pend.length, 16);
	const t = simularTodo(crearTorneo({ chars, rng: rngSem(5), oro: pend }), rngSem(9));
	assert.equal(t.tipo, "oro");
	assert.deepEqual(t.part.map((p) => p.id).sort(), unaPorClave.map((c) => c.id).sort());
	const r = resumenFinal(t), st = estadisticas(t);
	assert.equal(r.premioCampeon, st[t.campeon].pts);
	assert.equal(r.premioSub, Math.ceil(st[t.sub].pts / 2));
	const d = deltasRanking(t), k = t.part[t.campeon].clave;
	assert.equal(d[k].camo, 1); assert.equal(d[k].cam, 0); assert.equal(d[k].pts, 2 * st[t.campeon].pts);
	assert.throws(() => crearTorneo({ chars, oro: pend.slice(0, 15) }), /16 campeones/);
});

test("ningún torneo posible pasa los topes de las reglas (si no, el servidor lo rechaza entero)", () => {
	const campos = JSON.parse(readFileSync(new URL("../../database.rules.json", import.meta.url))).rules.ranking.$k;
	const tope = (c) => Number(campos[c][".validate"].match(/\? \d+ : (\d+)\)/)[1]);
	const rng = rngSem(11);
	for (let n = 0; n < 3000; n++) {
		for (const x of Object.values(deltasRanking(simularTodo(crearTorneo({ chars, rng }), rng)))) {
			for (const [c, v] of Object.entries(x)) assert.ok(v <= tope(c), `${c} = ${v} supera ${tope(c)}`);
		}
	}
});

test("desempate: empatados en puntos juegan todos contra todos; decide quién pasa y no suma al ranking", () => {
	const t = crearTorneo({ chars, rng: rngSem(5) });
	// grupo A: 0, 1 y 2 se ganan en ronda (2-0) y los tres le ganan a 3 -> 7 puntos cada uno
	const gana = { "0-1": 0, "1-2": 1, "0-2": 2 };
	let pc;
	while ((pc = proximoCombate(t)) && !t.partidos[pc.i].des) {
		const k = [pc.a, pc.b].sort().join("-");
		const g = pc.a === 3 || pc.b === 3 ? Math.min(pc.a, pc.b) : (gana[k] ?? Math.min(pc.a, pc.b));
		registrarCombate(t, pc, g === pc.a ? { wa: 2, wb: 0 } : { wa: 0, wb: 2 });
	}
	assert.equal(t.fase, "grupos");
	const desA = t.partidos.filter((p) => p.des && p.g === 0);
	assert.equal(desA.length, 3);
	assert.match(proximoCombate(t).etiqueta, /DESEMPATE/);
	const antes = estadisticas(t);
	while (t.fase === "grupos") { const p = proximoCombate(t); registrarCombate(t, p, p.a === 2 ? { wa: 2, wb: 0 } : p.b === 2 ? { wa: 0, wb: 2 } : { wa: 2, wb: 0 }); }
	assert.equal(tablaGrupo(t, 0)[0].i, 2);
	assert.deepEqual(estadisticas(t), antes);
});
