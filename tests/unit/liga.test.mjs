import { test } from "node:test";
import assert from "node:assert/strict";
import * as LG from "../../web/lobby/liga.js";
import * as CA from "../../web/lobby/campeonato.js";
import { clave } from "../../web/lobby/ranking.js";

const semilla = (n) => () => (n = (n * 48271) % 2147483647) / 2147483647;
const chars = Array.from({ length: 420 }, (_, i) => ({ id: `p${i}`, name: `P${i}`, tier: ["S", "1", "2", "3", "4", "5"][i % 6], serie: `S${i % 30}`, vida: 1000, ataque: 100, defensa: 100 }));

const cerrar = (t, rng, decide = () => true) => { let n = 0; while (t.mk) { CA.resolverLiga(t, decide(), chars, rng); assert.ok(++n < 400); } return n; };

test("mercado: se autoriza de a uno, sin romper cupos ni plata, y lo rechazado no se hace", () => {
	const tipos = new Set();
	for (let s = 1; s <= 15; s++) {
		const rng = semilla(s), t = CA.crearLiga({ chars, estado: LG.estadoLiga({}), rng });
		assert.equal(t.partidos.length, 0);
		cerrar(t, rng);
		const todos = t.eq.flatMap((e) => e.c.map((j) => j.k));
		assert.equal(new Set(todos).size, todos.length);
		assert.ok(t.eq.every((e) => e.din >= 0 && e.c.length <= LG.CUPO && e.c.length >= 5), "cupos y plata");
		for (const m of t.mov) if (m.res === "ok") tipos.add(m.tipo + (m.pct ? "%" : "") + (m.opc ? "+opc" : ""));
		assert.equal(t.partidos.length, 50);
	}
	for (const x of ["libre", "compra", "compra%", "prestamo", "prestamo+opc"]) assert.ok(tipos.has(x), "falta " + x);
});

test("los ídolos no se venden, se negocia con charla y a veces se cae", () => {
	let caidas = 0, intransferibles = 0;
	for (let s = 1; s <= 10; s++) {
		const rng = semilla(s), t = CA.crearLiga({ chars, estado: LG.estadoLiga({}), rng });
		const idolos = t.mk.eq.flatMap((e) => e.idolos.map((k) => [e.n, k]));
		assert.ok(t.mk.eq.every((e) => e.idolos.length >= 2));
		cerrar(t, rng);
		for (const [n, k] of idolos) assert.ok(t.eq.find((e) => e.n === n).c.some((j) => j.k === k), "se fue un ídolo");
		for (const m of t.mov) if (m.res === "no") { caidas++; if (m.m === 0) intransferibles++; }
		assert.ok(t.mov.some((m) => m.res === "ok" && m.charla?.length > 3));
		assert.ok(JSON.stringify({ eq: t.eq, mov: t.mov }).length < 100000, "no entra en el registro");
	}
	assert.ok(caidas > 20 && intransferibles > 0, `${caidas} ${intransferibles}`);
});

test("si el dueño rechaza todo, los planteles no cambian", () => {
	const rng = semilla(3), t = CA.crearLiga({ chars, estado: LG.estadoLiga({}), rng });
	const antes = JSON.stringify(t.mk.eq.map((e) => [e.din, e.c.map((j) => j.k).sort()]));
	cerrar(t, rng, () => false);
	assert.equal(JSON.stringify(t.eq.map((e) => [e.din, e.c.map((j) => j.k).sort()])), antes);
});

test("más tier S, menos presupuesto", () => assert.ok(LG.presupuesto(0) > LG.presupuesto(1) && LG.presupuesto(1) > LG.presupuesto(3)));

test("38 fechas: todos contra todos, ida y vuelta", () => {
	const vistos = new Map();
	for (let f = 1; f <= LG.FECHAS; f++) {
		const c = LG.cruces(f);
		assert.equal(new Set(c.flat()).size, 20);
		for (const [a, b] of c) vistos.set(`${a}-${b}`, (vistos.get(`${a}-${b}`) || 0) + 1);
	}
	assert.equal(vistos.size, 380); // cada cruce una vez de cada lado
	assert.ok([...vistos.values()].every((n) => n === 1));
});

test("una temporada completa: 38 fechas y queda un campeón", () => {
	const rng = semilla(7), torneos = {};
	for (let f = 1; f <= LG.FECHAS; f++) {
		const estado = LG.estadoLiga(torneos);
		assert.equal(estado.fecha, f);
		const t = CA.crearLiga({ chars, estado, rng });
		if (f === 20) {
			// mercado de mitad de temporada: se abre de nuevo, sin cambiar el orden de la tabla ni regalar plata
			assert.ok(t.mk && t.mk.mitad === 20);
			assert.deepEqual(t.mk.eq.map((e) => e.n), estado.eq.map((e) => e.n));
			assert.deepEqual(t.mk.eq.map((e) => e.din), estado.eq.map((e) => LG.saldo(e, 20)));
		} else assert.equal(!!t.mk, f === 1);
		cerrar(t, rng);
		assert.equal(t.partidos.length, 50);
		CA.simularTodo(t, rng);
		assert.equal(t.fase, "fin");
		assert.ok(CA.deltasRanking(t));
		assert.ok(CA.resumenFinal(t).total <= 500);
		assert.ok(t.size <= 100);
		assert.ok(JSON.stringify({ eq: t.eq, mov: t.mov }).length < 100000);
		assert.ok(JSON.stringify(CA.peleasLiga(t)).length < 30000);
		torneos[t.id] = { tipo: "liga", fecha: f * 10, lp: JSON.stringify(CA.peleasLiga(t)), ...(LG.FECHAS_MERCADO.includes(f) ? { mer: JSON.stringify({ eq: t.eq, mov: t.mov }) } : {}) };
		torneos[`n${f}`] = { tipo: "normal", fecha: f * 10 + 1 };
	}
	const sig = LG.estadoLiga(torneos);
	assert.equal(sig.edicion, 2);
	const montos = Object.values(sig.premios).sort((a, b) => b - a);
	assert.deepEqual(montos, [300, 200, 120, 120, 80, 80, 80, 80, 50, 50, 50, 50, 50, 50, 50, 50]);
	const t2 = CA.crearLiga({ chars, estado: sig, rng });
	for (const e of t2.mk.eq) assert.equal(e.pre, sig.premios[e.n] || 0);
	// la temporada siguiente conserva los planteles
	const fin = sig.previo.flatMap((e) => e.c.map((j) => j.k));
	const ahora = new Set(t2.mk.eq.flatMap((e) => e.c.map((j) => j.k)));
	assert.ok(fin.filter((k) => ahora.has(k)).length > fin.length * 0.95);
	cerrar(t2, rng);
	assert.equal(t2.partidos.length, 50);
});

test("cansancio: un tier por partido encima, cada fecha de descanso saca uno", () => {
	const p = (f, extra = {}) => ({ f, ka: "a", kb: "b", wa: 2, wb: 0, ...extra });
	assert.equal(LG.estadoJugadores([p(1), p(2), p(3)], 3).get("a").c, 3);
	assert.equal(LG.estadoJugadores([p(1), p(2)], 3).get("a").c, 1);
	assert.equal(LG.estadoJugadores([p(1), p(2)], 4).get("a").c, 0);
	assert.equal(LG.tierCon("4", 3), "7");
	assert.equal(LG.tierCon("5", 40), "10");
});

test("lesiones: gravedad 1 son 2 fechas y gravedad 5 son 10; el mal rendimiento queda toda la temporada", () => {
	assert.equal(LG.fechasFuera(1), 2); assert.equal(LG.fechasFuera(5), 10);
	const lesion = [{ f: 1, ka: "a", kb: "b", wa: 0, wb: 2, la: 1 }];
	assert.equal(LG.estadoJugadores(lesion, 1).get("a").fuera, 2);
	assert.equal(LG.estadoJugadores(lesion, 2).get("a").fuera, 1);
	assert.equal(LG.estadoJugadores(lesion, 3).get("a").fuera, 0);
	const malas = [1, 2, 3, 4, 5].map((f) => ({ f, ka: "a", kb: "b", wa: 0, wb: 2 }));
	const s = LG.estadoJugadores(malas, 9).get("a");
	assert.ok(s.mal && s.muyMal && s.c === 1);
	assert.ok(!LG.estadoJugadores(malas, 9).get("b").mal);
	let n = 0; const rng = semilla(11);
	for (let i = 0; i < 4000; i++) { const g = LG.gravedad(rng); assert.ok(g >= 1 && g <= 5); n += g === 1; }
	assert.ok(n > 1500 && n < 2100);
});

test("alineación: 5 distintos, sin lesionados si hay sanos; descansa al cansado si el partido no pesa", () => {
	const c = Array.from({ length: 7 }, (_, i) => ({ k: `k${i}`, t: i ? "3" : "S", p: 100, r: 0 }));
	const st = new Map([["k0", { c: 2, fuera: 0 }], ["k1", { c: 0, fuera: 4 }]]);
	const con = (importante) => LG.alineacion({ n: 0, c }, st, { importante }).map((x) => x.j.k);
	assert.ok(con(true).includes("k0") && !con(true).includes("k1"));
	assert.ok(!con(false).includes("k0"));
	assert.equal(new Set(con(true)).size, 5);
	const cortos = LG.alineacion({ n: 0, c: c.slice(0, 5) }, st, {});
	assert.equal(cortos.length, 5);
	assert.ok(cortos.find((x) => x.j.k === "k1").infiltrado);
});

test("al muy flojo le pueden rescindir el contrato, sin bajar de 5", () => {
	const rng = semilla(5), t = CA.crearLiga({ chars, estado: LG.estadoLiga({}), rng });
	cerrar(t, rng);
	const flojos = t.eq.map((e) => e.c.at(-1).k);
	const mk = LG.abrirMercado({ chars, clave, previo: t.eq, flojos, rng });
	const rescisiones = mk.cola.filter((x) => x.tipo === "rescision");
	assert.ok(rescisiones.length > 5);
	while (mk.cola[0]?.tipo !== "rescision") { mk.pend = mk.cola.shift(); LG.resolver(mk, false); }
	mk.pend = mk.cola.shift();
	const antes = mk.eq[mk.pend.e].c.length, club = mk.pend.e;
	assert.ok(LG.resolver(mk, true));
	assert.equal(mk.eq[club].c.length, antes - 1);
});

test("la nota de los rounds ganados pesa en el precio", () => {
	assert.equal(LG.notaDe([0, 0, 0, 0, 0, 0, 6]), 6);
	assert.equal(LG.notaDe([6, 0, 0, 0, 0, 0, 0]), 0);
	assert.equal(LG.notaDe([1, 0, 0, 0, 0, 0, 0]), null);
	const una = (grados) => LG.fichas(chars.slice(0, 1), clave, { [clave(chars[0])]: { grados } }).get(clave(chars[0])).p;
	assert.equal(una([0, 0, 0, 0, 0, 0, 6]) - una([6, 0, 0, 0, 0, 0, 0]), 42);
});

test("el último del ranking vale menos y no se puede vender caro", () => {
	const stats = Object.fromEntries(chars.map((c, i) => [clave(c), { pos: i + 1, indice: 0 }]));
	const f = LG.fichas(chars, clave, stats);
	const ultimo = f.get(clave(chars[418])), sin = LG.fichas(chars, clave).get(clave(chars[418]));
	assert.ok(ultimo.cola && ultimo.p <= sin.p / 2 + 1);
	for (let s = 1; s <= 4; s++) {
		const rng = semilla(s), t = CA.crearLiga({ chars, estado: LG.estadoLiga({}), stats, rng });
		const precios = LG.fichas(chars, clave, stats);
		cerrar(t, rng);
		for (const m of t.mov) if (m.res === "ok" && m.tipo === "compra" && precios.get(m.k)?.cola) assert.ok(m.m <= precios.get(m.k).p * LG.TOPE_COLA + 1, `${m.k} ${m.m}`);
	}
});

test("mi club: no compra solo, decido las ventas, fichar y liberar, y elijo los 5", () => {
	const rng = semilla(9), t = CA.crearLiga({ chars, estado: LG.estadoLiga({}), mio: LG.MI_CLUB, rng });
	const mk = t.mk, yo = () => mk.eq[mk.mio];
	assert.equal(yo().n, 0);
	let ventas = 0, n = 0;
	while (mk.pend) {
		if (mk.pend.tuyo === "vende") { ventas++; CA.pedirMasLiga(t, chars, rng); if (!mk.pend || mk.pend.tuyo !== "vende") continue; }
		else assert.notEqual(mk.pend.e, mk.mio);
		CA.resolverLiga(t, false, chars, rng);
		assert.ok(++n < 400);
	}
	assert.ok(t.mk, "no se cierra solo");
	assert.equal(yo().c.length, LG.CUPO);
	const libres = CA.libresLiga(t, chars), ocupados = new Set(mk.eq.flatMap((e) => e.c.map((j) => j.k)));
	const libre = libres.filter((j) => !ocupados.has(j.k)).sort((a, b) => a.p - b.p)[0];
	assert.equal(LG.ofertar(mk, libres, { k: libre.k, tipo: "libre" }).ok, false); // plantel lleno
	assert.ok(LG.liberar(mk, yo().c.at(-1).k).ok);
	yo().din += 1000;
	assert.ok(LG.ofertar(mk, libres, { k: libre.k, tipo: "libre" }).ok);
	assert.ok(yo().c.some((j) => j.k === libre.k));
	assert.ok(LG.liberar(mk, yo().c[0].k).ok);
	const ajeno = mk.eq.find((e, i) => i !== mk.mio).c.filter((j) => !mk.eq.some((e) => e.idolos.includes(j.k)))[0];
	assert.equal(LG.ofertar(mk, libres, { k: ajeno.k, tipo: "compra", monto: 1 }).ok, false);
	assert.ok(LG.ofertar(mk, libres, { k: ajeno.k, tipo: "compra", monto: 900 }).ok);
	CA.cerrarLiga(t, chars, rng);
	assert.ok(!t.mk && t.partidos.length === 50);
	const i = t.eq.findIndex((e) => e.n === 0), cinco = t.eq[i].c.slice(-5).map((j) => j.k);
	CA.elegirMios(t, cinco, chars, rng);
	assert.deepEqual(t.partidos.filter((p) => p.ea === i || p.eb === i).map((p) => t.part[p.ea === i ? p.a : p.b].clave), cinco);
	assert.throws(() => CA.elegirMios(t, cinco.slice(1), chars, rng));
	CA.simularProximo(t, rng);
	assert.throws(() => CA.elegirMios(t, cinco, chars, rng));
});

test("tier Z vale 250 de base; descanso de a un partido y el cuarto seguido lesiona", () => {
	assert.equal(LG.precio("1", 0, 0, true), 250);
	const pelea = (f) => ({ f, ka: "x", kb: "y", wa: 2, wb: 0 });
	const tres = [1, 2, 3].map(pelea);
	assert.equal(LG.estadoJugadores(tres, 3).get("x").c, 3);
	assert.equal(LG.estadoJugadores(tres, 4).get("x").c, 2);
	assert.equal(LG.estadoJugadores(tres, 6).get("x").c, 0);
});

test("premios de la liga: fecha, mes de 4 fechas y THE BEAST al final", () => {
	const p = (f, ka, kb, wa, wb) => ({ f, g: 0, ea: 0, eb: 1, ka, kb, wa, wb });
	const tiers = { debil: "5", fuerte: "1", otro: "3" }, tierDe = (k) => tiers[k] || "3";
	const g = LG.galardones([p(1, "debil", "fuerte", 2, 1), p(1, "otro", "x", 2, 0)], 1, tierDe);
	assert.equal(g.fechas[0].mejor.k, "debil"); // ganarle a uno de más tier pesa más
	assert.equal(g.meses[0].cerrado, false);
	assert.equal(g.final, null);
	const todas = Array.from({ length: LG.FECHAS }, (_, i) => p(i + 1, "a", "b", 2, 0));
	const t = LG.galardones(todas, LG.FECHAS, tierDe);
	assert.equal(t.meses.length, 10);
	assert.ok(t.meses.every((m) => m.cerrado));
	assert.deepEqual([t.final.beast.k, t.final.rounds.k, t.final.participa.pj, t.final.defensa.e, t.final.defensa.rp], ["a", "a", 38, 0, 0]);
	const torneos = Object.fromEntries(todas.map((x) => [`liga1f${x.f}`, { tipo: "liga", lp: JSON.stringify([x]) }]));
	assert.ok(LG.bombas(torneos).a.includes("🦍 The Beast"));
});

test("los premios de la liga pesan en el ranking", async () => {
	const RK = await import("../../web/lobby/ranking.js");
	const torneos = Object.fromEntries(Array.from({ length: 4 }, (_, i) => [`liga1f${i + 1}`, { lp: JSON.stringify([{ f: i + 1, ea: 0, eb: 1, ka: "a", kb: "b", wa: 2, wb: 0 }]) }]));
	assert.deepEqual(LG.premiosRanking(torneos), { a: { lfecha: 4, lmes: 1 } });
	assert.equal(RK.indice(LG.premiosRanking(torneos).a), 4 * 2 + 6);
});

test("el que va muy bien sube un tier en la Liga y en el Regional", () => {
	const peleas = [1, 2, 3, 4, 5].map((f) => ({ f, ka: "p3", kb: "p4", wa: 2, wb: 0 }));
	assert.equal(LG.penaDe({ ...LG.estadoJugadores(peleas, 5).get("p3"), c: 0 }), -1);
	assert.equal(LG.tierCon("3", -1), "2");
	assert.equal(LG.tierCon("S", -1), "S");
	const torneos = Object.fromEntries(peleas.map((x) => [`liga1f${x.f}`, { lp: JSON.stringify([x]) }]));
	assert.deepEqual(LG.enAlza(torneos), ["p3"]);
	const d = CA.cansar({ tier: "3", ataque: 110, defensa: 110, z: true }, -1);
	assert.deepEqual([d.tier, d.ataque, d.z, d.pena], ["2", 115, true, -1]);
	assert.equal(CA.cansar({ tier: "S", ataque: 125, defensa: 125 }, -1).ataque, 125);
});

test("pedir por uno tuyo: el número que quieras, con tope y sin abusar", () => {
	const op = () => ({ tuyo: "vende", tipo: "compra", e: 1, o: 0, k: "x", m: 100, max: 150, charla: [], d: 1 });
	const mk = { pend: op(), mov: [], tocados: [] };
	assert.equal(LG.pedirMas(mk, 90).ok, false);
	assert.equal(mk.pend.m, 100);
	assert.equal(LG.pedirMas(mk, 140).ok, true);
	assert.equal(mk.pend.m, 140);
	mk.pend = op();
	LG.pedirMas(mk, 170);
	assert.equal(mk.pend.m, 150); // contestan con su tope
	LG.pedirMas(mk, 170);
	assert.equal(mk.pend, null);
	mk.pend = op();
	LG.pedirMas(mk, 999);
	assert.equal(mk.pend, null);
});
