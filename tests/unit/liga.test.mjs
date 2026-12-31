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
		if (f === 11 || f === 20) {
			// mercados de la temporada (tras 10 fechas y a mitad): se abre de nuevo, sin cambiar el orden de la tabla ni regalar plata
			assert.ok(t.mk && t.mk.mitad === f);
			assert.deepEqual(t.mk.eq.map((e) => e.n), estado.eq.map((e) => e.n));
			assert.deepEqual(t.mk.eq.map((e) => e.din), estado.eq.map((e, i) => LG.saldo(e, f) + t.mk.mov.filter((m) => m.tipo === "tope" && m.e === i).reduce((n, m) => n + m.m, 0)));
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
	assert.deepEqual(montos, [300, 200, 150, 120, 80, 80, 80, 80, 50, 50, 50, 50, 50, 50, 50, 50]);
	const t2 = CA.crearLiga({ chars, estado: sig, rng });
	for (const e of t2.mk.eq) assert.equal(e.pre, sig.premios[e.n] || 0);
	// la temporada siguiente conserva los planteles
	const fin = sig.previo.flatMap((e) => e.c.map((j) => j.k));
	const ahora = new Set(t2.mk.eq.flatMap((e) => e.c.map((j) => j.k)));
	const idos = new Set(fin.filter((k) => !ahora.has(k))); console.log("RET", JSON.stringify(t2.mk.mov.filter((m) => idos.has(m.k)).reduce((r, m) => ((r[m.tipo + " " + m.res] = (r[m.tipo + " " + m.res] || 0) + 1), r), {})), idos.size, t2.mk.mov.length);
	// (salvo los que un club del juego vende para volver al tope de sueldos)
	const vendidos = new Set(t2.mk.mov.filter((m) => m.tipo === "tope").map((m) => m.k));
	assert.ok(fin.filter((k) => ahora.has(k) || vendidos.has(k)).length > fin.length * 0.95);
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
	mk.eq[club].din = 100; // con sueldos cada 4 fechas y sin cobrar partidos, puede no quedarle para la rescisión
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

test("el que va muy bien queda marcado en alza", () => {
	const peleas = [1, 2, 3, 4, 5].map((f) => ({ f, ka: "p3", kb: "p4", wa: 2, wb: 0 }));
	assert.equal(LG.penaDe({ ...LG.estadoJugadores(peleas, 5).get("p3"), c: 0 }), 0); // en la Liga solo pesa el cansancio; el tier cambia en niveles.js
	assert.equal(LG.tierCon("3", -1), "2");
	assert.equal(LG.tierCon("S", -1), "S");
	const torneos = Object.fromEntries(peleas.map((x) => [`liga1f${x.f}`, { lp: JSON.stringify([x]) }]));
	assert.deepEqual(LG.enAlza(torneos), ["p3"]);
	const d = CA.cansar({ tier: "3", ataque: 110, defensa: 110, z: true }, -1);
	assert.deepEqual([d.tier, d.ataque, d.z, d.pena], ["2", 115, true, -1]);
	assert.equal(CA.cansar({ tier: "S", ataque: 125, defensa: 125 }, -1).ataque, 125);
});

test("tienda del mercado: 30 libres por día, sin repetir, y los clubes solo fichan lo que está hoy y les conviene", () => {
	const rng = semilla(5), t = CA.crearLiga({ chars, estado: LG.estadoLiga({}), porDias: true, rng });
	const libres = CA.libresLiga(t, chars), tienda = LG.tiendaDe(t.mk, libres);
	assert.equal(tienda.length, LG.DIAS);
	const con = new Set(t.mk.eq.flatMap((e) => e.c.map((j) => j.k)));
	const pozo = libres.filter((j) => !con.has(j.k)).length;
	for (const dia of tienda) assert.equal(new Set(dia).size, Math.min(LG.TIENDA, pozo));
	assert.equal(new Set(tienda.flat()).size, Math.min(pozo, LG.TIENDA * LG.DIAS));
	const op = LG.opiniones(t.mk, libres.find((j) => tienda[0].includes(j.k)));
	assert.equal(op.length, t.mk.eq.length);
	assert.ok(op.every((o) => typeof o.si === "boolean" && o.texto));
	for (const j of libres.filter((x) => tienda[0].includes(x.k))) for (const o of LG.opiniones(t.mk, j)) if (o.si) assert.ok(o.hasta >= j.p && o.hasta <= t.mk.eq[o.i].din);
	for (let d = 1; d <= LG.DIAS; d++) {
		assert.equal(t.mk.dia, d);
		for (let n = 0; t.mk.pend; n++) {
			const m = t.mk.pend;
			if (m.tipo === "libre") assert.ok(tienda[d - 1].includes(m.k));
			CA.resolverLiga(t, true, chars, rng);
			assert.ok(n < 100);
		}
		assert.ok(t.mk, "no se cierra solo");
		if (d < LG.DIAS) CA.pasarDiaLiga(t, chars, rng);
	}
	assert.equal(t.mk.turnos.length, 0);
	CA.cerrarLiga(t, chars, rng);
	assert.ok(!t.mk && t.partidos.length === 50);
});

test("una liga guardada con club propio pasa a ser solo de presidente", () => {
	const t = { tipo: "liga", mio: 0, mia: ["a"], mk: { mio: 3, pend: { tuyo: "vende" } } };
	CA.sinClubPropio(t);
	assert.deepEqual(t, { tipo: "liga", mk: { porDias: true, pend: null } });
});

test("rescindir un contrato cuesta cuatro sueldos y sin plata no se puede", () => {
	const jug = (k) => ({ k, id: k, p: 100, sal: 7, t: "1" });
	const mk = { eq: [{ n: 0, din: 31, c: ["a", "b", "c", "d", "e", "f", "g"].map(jug) }], mov: [], tocados: [], ventas: {} };
	assert.ok(LG.liberar(mk, 0, "a").ok);
	assert.equal(mk.eq[0].din, 3); // pagó 28
	assert.match(LG.liberar(mk, 0, "b").texto, /pagar 28/);
	assert.equal(mk.eq[0].c.length, 6);
});

test("por un ídolo se puede ofertar y con una cifra muy alta lo sueltan", () => {
	const jug = (k) => ({ k, id: k, p: 100, sal: 5, t: "1" });
	const mk = { dia: 3, edicion: 1, mov: [], tocados: [], eq: [{ n: 0, din: 9999, c: [] }, { n: 1, din: 0, idolos: ["a"], c: ["a", "b", "c", "d", "e", "f"].map(jug) }], neg: {} };
	const n = (mk.neg[LG.clavePase(0, "a")] = { yo: 0, k: "a", id: "a", o: 1, d: 1, estado: "investigando", intentos: 0, precio: 100 });
	const inf = LG.informe(mk, n);
	assert.ok(inf.idolo && inf.listo && inf.pide === null);
	const vale = LG.precioIdolo(mk, n);
	assert.ok(vale >= 200 && vale <= 300);
	LG.ofrecerPase(mk, 0, "a", vale - 1);
	assert.equal(n.estado, "investigando");
	LG.ofrecerPase(mk, 0, "a", vale);
	assert.equal(n.estado, "contrato");
});

test("entre amigos se puede contraofertar y acepta el que tiene la palabra", () => {
	const jug = (k) => ({ k, id: k, p: 100, sal: 5, t: "1" });
	const club = (n, din, ks) => ({ n, din, c: ks.map(jug) });
	const mk = { eq: [club(0, 350, ["x", "y", "z", "w", "v", "u"]), club(1, 350, ["a", "b", "c", "d", "e", "f"])], mios: [0, 1], mov: [], tocados: [], ventas: {}, ofertas: [{ d: 1, tipo: "compra", e: 0, o: 1, k: "a", id: "a", m: 200, charla: [{ q: 0, t: "Ofrecemos 200." }] }] };
	assert.ok(LG.contraofertar(mk, 1, 0, 500).ok);
	assert.ok(!LG.contestarOferta(mk, 1, 0, true).ok, "ya no le toca");
	assert.match(LG.contestarOferta(mk, 0, 0, true).texto, /No se puede/);
	assert.equal(mk.ofertas.length, 1);
	assert.ok(LG.contraofertar(mk, 0, 0, 300).ok);
	assert.ok(LG.contestarOferta(mk, 1, 0, true).ok);
	assert.equal(mk.eq[0].din, 50);
	assert.equal(mk.eq[1].din, 650);
	assert.ok(mk.eq[0].c.some((j) => j.k === "a"));
});

test("el precio propio se fija, se borra y es del club que lo puso", () => {
	const mk = { eq: [{ n: 0, c: [{ k: "a", p: 100 }] }, { n: 1, c: [] }] };
	assert.ok(LG.fijarPrecio(mk, 0, "a", "800").ok);
	assert.equal(LG.precioFijado(mk, 0, "a"), 800);
	assert.equal(LG.precioFijado(mk, 1, "a"), 0);
	assert.ok(!LG.fijarPrecio(mk, 1, "a", 5).ok);
	LG.fijarPrecio(mk, 0, "a", "");
	assert.equal(LG.precioFijado(mk, 0, "a"), 0);
});

test("se puede pedir a préstamo a un club del juego", () => {
	const jug = (k) => ({ k, id: k, p: 100, sal: 5, t: "1" });
	const club = (n, din, ks) => ({ n, din, idolos: [], c: ks.map(jug) });
	const mk = { dia: 3, edicion: 1, mov: [], tocados: [], ventas: {}, neg: {}, eq: [club(0, 16, ["x", "y", "z", "w", "v", "u"]), club(2, 0, ["a", "b", "c", "d", "e", "f"])] };
	mk.neg[LG.clavePase(0, "a")] = { yo: 0, k: "a", id: "a", o: 1, d: 1, estado: "investigando", intentos: 0, precio: 100 };
	assert.equal(LG.informe(mk, mk.neg["0:a"] || mk.neg[LG.clavePase(0, "a")]).prestamo, 15);
	assert.ok(LG.pedirPrestamo(mk, 0, "a", 15).ok);
	assert.equal(mk.eq[0].din, 1);
	assert.deepEqual(mk.eq[0].c.find((j) => j.k === "a").prest, { de: 2, opc: 130 });
});

test("al clásico no se le presta", () => {
	const jug = (k) => ({ k, id: k, p: 100, sal: 5, t: "1" });
	const club = (n, ks) => ({ n, din: 99, idolos: [], c: ks.map(jug) });
	const mk = { dia: 3, edicion: 1, mov: [], tocados: [], ventas: {}, neg: {}, eq: [club(0, ["x", "y", "z", "w", "v", "u"]), club(1, ["a", "b", "c", "d", "e", "f"])] };
	const n = (mk.neg[LG.clavePase(0, "a")] = { yo: 0, k: "a", id: "a", o: 1, d: 1, estado: "investigando", intentos: 0, precio: 250 });
	assert.equal(LG.informe(mk, n).prestamo, null);
});

test("el que llegó en este mercado no se transfiere", () => {
	const mk = { dia: 3, mov: [{ d: 1, tipo: "compra", res: "ok", k: "a" }, { d: 1, tipo: "compra", res: "no", k: "b" }] };
	assert.ok(LG.recienLlegado(mk, "a") && !LG.recienLlegado(mk, "b"));
});

test("una operación se puede cancelar y recién otro día se vuelve a investigar", () => {
	const mk = { dia: 2, neg: { "0:a": { yo: 0, k: "a", estado: "contrato", d: 1 } }, eq: [], mov: [] };
	assert.ok(LG.cancelar(mk, 0, "a").ok);
	assert.match(LG.investigar(mk, [], 0, "a").texto, /cancelaste hoy/);
	assert.ok(!LG.cancelar(mk, 0, "a").ok);
});

test("acuerdo de palabra: al abrir el mercado queda para firmar y nadie más lo toma", () => {
	const libre = { k: "x", id: "X", p: 10, sal: 3, t: "3" };
	const mk = { dia: 1, edicion: 1, eq: [{ n: 4, c: [], din: 100 }, { n: 7, c: [], din: 100 }], mov: [], tocados: [], reservados: { x: 4 } };
	assert.ok(LG.abrirPalabra(mk, [libre], 0, "x", { sueldo: 2, rol: "titular", anios: 2 }));
	assert.match(LG.investigar(mk, [libre], 1, "x").texto, /palabra/);
	assert.ok(LG.contratar(mk, 0, "x", { sueldo: 2, rol: "titular", anios: 2 }).ok);
	assert.equal(mk.eq[0].c[0].k, "x");
});

test("comprar por porcentaje: sale menos, el vendedor se queda una parte y la cobra al revender", () => {
	assert.equal(LG.precioParte(100, 0), 100);
	assert.equal(LG.precioParte(100, 50), 60);
	const j = { k: "x", id: "X", p: 100, t: "3" };
	const otros = [1, 2, 3, 4, 5, 6].map((i) => ({ k: "j" + i, id: "J", p: 5, t: "3" }));
	const mk = { dia: 3, edicion: 1, eq: [{ n: 0, c: [], din: 500 }, { n: 1, c: [j, ...otros], din: 0 }], mov: [], tocados: [], triunfos: {}, neg: {} };
	mk.neg[LG.clavePase(0, "x")] = { yo: 0, k: "x", id: "X", o: 1, d: 1, estado: "contrato", acordado: 60, pct: 50, intentos: 0 };
	assert.ok(LG.contratar(mk, 0, "x", { sueldo: 15, rol: "titular", anios: 1 }).ok);
	assert.deepEqual(mk.eq[0].c[0].pct, { n: 1, v: 50 });
	assert.equal(mk.eq[1].din, 60);
});

test("un ídolo en mal momento deja de ser intransferible", () => {
	const jugadores = (n) => Array.from({ length: 6 }, (_, i) => ({ k: `c${n}p${i}`, id: `c${n}p${i}`, t: "3", p: 50 - i, sal: 1, r: 0, s: "" }));
	const previo = Array.from({ length: 20 }, (_, i) => ({ n: i, din: 100, c: jugadores(i) }));
	const abrir = (bajos) => LG.abrirMercado({ chars: [], clave: (c) => c.id, previo, bajos, rng: () => 0.5 });
	const antes = abrir([]).eq[0].idolos, despues = abrir([antes[0]]).eq[0].idolos;
	assert.ok(antes.length >= 2);
	assert.deepEqual(despues, antes.slice(1));
});

test("segunda división: 40 clubes, cobro por partido, ascensos y descensos", () => {
	const muchos = Array.from({ length: 503 }, (_, i) => ({ id: `b${i}`, name: `B${i}`, tier: ["S", "1", "2", "3", "4", "5"][i % 6], serie: `S${i % 30}`, vida: 1000, ataque: 100, defensa: 100 }));
	const clave = (c) => c.name;
	const mk = LG.abrirMercado({ chars: muchos, clave, rng: () => 0.5 });
	assert.equal(mk.eq.length, 40);
	assert.ok(mk.eq.slice(20).every((e) => e.c.length === LG.PLANTEL_B && e.c.every((j) => !["S", "1"].includes(j.t))));
	assert.equal(new Set(mk.eq.flatMap((e) => e.c.map((j) => j.k))).size, 20 * 15 + 20 * 8);
	assert.ok(Math.max(...mk.eq.slice(20).map((e) => e.din)) < Math.max(...mk.eq.slice(0, 20).map((e) => e.din)));
	assert.equal(LG.cruces(1, 40).length, 20);
	const eq = mk.eq.map((e) => ({ ...e }));
	const peleas = [{ f: 38, g: 0, ea: 0, eb: 1, wa: 2, wb: 0, pm: 1 }, { f: 38, g: 10, ea: 20, eb: 21, wa: 2, wb: 1, pm: 1 }, { f: 37, g: 1, ea: 2, eb: 3, wa: 2, wb: 0 }];
	LG.cobrarPartidos(eq, peleas, 1);
	assert.deepEqual([eq[0].gan, eq[1].gan, eq[20].gan, eq[21].gan, eq[2].gan], [15, 5, 8, 3, 15]);
	const sube = LG.ascensos(mk.eq, peleas);
	const nueva = LG.abrirMercado({ chars: muchos, clave, previo: mk.eq, sube, edicion: 2, rng: () => 0.5 });
	const primera = new Set(nueva.eq.slice(0, 20).map((e) => e.n));
	assert.equal(nueva.eq.length, 40);
	assert.ok(sube.suben.every((n) => primera.has(n)) && sube.bajan.every((n) => !primera.has(n)));
	// una liga vieja, sin B, la estrena en la temporada nueva
	const vieja = LG.abrirMercado({ chars: muchos, clave, previo: mk.eq.slice(0, 20), edicion: 2, rng: () => 0.5 });
	assert.equal(vieja.eq.length, 40);
});

test("tope de salarios: Z cobra 11 a 20, el resto hasta 15, y el que se pasa vende", () => {
	assert.equal(LG.salarioDe({ sal: 40 }), 15);
	assert.equal(LG.salarioDe({ sal: 3, z: 1 }), 11);
	assert.equal(LG.salarioDe({ sal: 40, z: 1 }), 20);
	const c = Array.from({ length: 10 }, (_, i) => ({ k: `j${i}`, id: `j${i}`, t: "S", p: 300 - i, sal: 15 }));
	const mk = { eq: [{ n: 0, din: 0, c: [...c] }, { n: 1, din: 0, c: [...c] }], mov: [], dia: 1 };
	LG.venderExcedentes(mk, [1]);
	assert.equal(mk.eq[0].c.length, 5); // no baja de los 5
	assert.equal(mk.eq[1].c.length, 10); // el de una persona no vende solo
	assert.ok(mk.eq[0].din > 0 && mk.mov.every((m) => m.tipo === "tope"));
	assert.ok(!LG.enNorma({ eq: [{ din: 999, c }], mov: [] }, { tipo: "libre", e: 0, o: null, k: "x", m: 1, j: { k: "x", sal: 5 } }));
});

test("por un libre se puede ofrecer menos: muy poco no, cerca sí", () => {
	const jug = (k) => ({ k, id: k, p: 100, sal: 5, t: "1" });
	const mk = { dia: 3, edicion: 1, mov: [], tocados: [], ventas: {}, neg: {}, eq: [{ n: 0, din: 312, idolos: [], c: ["a", "b", "c", "d", "e"].map(jug) }] };
	const n = (mk.neg[LG.clavePase(0, "z")] = { yo: 0, k: "z", id: "z", o: null, d: 1, estado: "contrato", ficha: jug("z"), acordado: 100, intentos: 0 });
	const min = LG.minimoLibre(mk, "z", 100);
	assert.ok(min >= 75 && min <= 95);
	LG.contratar(mk, 0, "z", { sueldo: 15, rol: "figura", anios: 2, pase: min - 1 });
	assert.equal(n.estado, "contrato");
	assert.ok(LG.contratar(mk, 0, "z", { sueldo: 15, rol: "figura", anios: 2, pase: min }).ok);
	assert.equal(mk.eq[0].din, 312 - min);
});

test("de vez en cuando un club ofrece por un jugador de una persona, una vez por día como mucho", () => {
	const jug = (k, p) => ({ k, id: k, p, sal: 5, t: "1" });
	const club = (n, din, pre, p) => ({ n, din, idolos: [], c: ["a", "b", "c", "d", "e", "f"].map((x) => jug(pre + x, p)) });
	const mk = { dia: 2, dias: 15, porDias: true, edicion: 1, mov: [], tocados: [], ventas: {}, triunfos: {}, cola: [], turnos: [], pend: null, neg: {}, mios: [0], eq: [club(0, 100, "m", 100), club(5, 900, "r", 40)] };
	const op = LG.proponer(mk, [], () => 0.1);
	assert.ok(op && op.tuyo === "vende" && op.para === 0 && op.e === 1 && op.m >= 100);
	mk.pend = null;
	assert.equal(LG.proponer(mk, [], () => 0.1), null);
});

test("lista de en venta: por uno que no está no se negocia; la persona marca los suyos", () => {
	const jug = (k) => ({ k, id: k, p: 100, sal: 5, t: "1" });
	const club = (n, pre) => ({ n, din: 500, idolos: [], c: Array.from({ length: 12 }, (_, i) => jug(pre + i)) });
	const mk = { dia: 1, edicion: 1, mov: [], tocados: [], ventas: {}, neg: {}, triunfos: {}, mios: [0], eq: [club(0, "m"), club(5, "r")] };
	const si = mk.eq[1].c.find((j) => LG.enVenta(mk, 1, j.k)), no = mk.eq[1].c.find((j) => !LG.enVenta(mk, 1, j.k));
	assert.ok(si && no);
	assert.equal(LG.investigar(mk, [], 0, no.k).texto, "No está en venta.");
	assert.ok(LG.investigar(mk, [], 0, si.k).ok);
	assert.ok(!LG.enVenta(mk, 0, "m1"));
	LG.marcarVenta(mk, 0, "m1");
	assert.ok(LG.enVenta(mk, 0, "m1"));
	LG.marcarVenta(mk, 0, "m1");
	assert.ok(!LG.enVenta(mk, 0, "m1"));
});

test("a un ídolo se le puede pedir el préstamo, a ciegas y más caro", () => {
	const jug = (k) => ({ k, id: k, p: 100, sal: 5, t: "1" });
	const club = (n, pre, idolos = []) => ({ n, din: 900, idolos, c: Array.from({ length: 8 }, (_, i) => jug(pre + i)) });
	const mk = { dia: 3, edicion: 1, mov: [], tocados: [], ventas: {}, neg: {}, triunfos: {}, eq: [club(0, "m"), club(5, "r", ["r0"])] };
	const n = (mk.neg[LG.clavePase(0, "r0")] = { yo: 0, k: "r0", id: "r0", o: 1, d: 1, estado: "investigando", intentos: 0, precio: 200 });
	assert.ok(LG.informe(mk, n).ciego);
	const pide = LG.prestamoIdolo(mk, n);
	assert.ok(pide >= 60 && pide <= 90);
	LG.pedirPrestamo(mk, 0, "r0", pide - 1);
	assert.equal(n.estado, "investigando");
	assert.ok(LG.pedirPrestamo(mk, 0, "r0", pide).ok);
	assert.ok(mk.eq[0].c.some((j) => j.k === "r0" && j.prest));
});

test("la opción de compra la propone la persona: muy baja no, razonable sí", () => {
	const jug = (k) => ({ k, id: k, p: 100, sal: 5, t: "1" });
	const club = (n, pre) => ({ n, din: 900, idolos: [], c: Array.from({ length: 8 }, (_, i) => jug(pre + i)) });
	const mk = { dia: 3, edicion: 1, mov: [], tocados: [], ventas: {}, neg: {}, triunfos: {}, eq: [club(0, "m"), club(5, "r")] };
	const n = (mk.neg[LG.clavePase(0, "r7")] = { yo: 0, k: "r7", id: "r7", o: 1, d: 1, estado: "investigando", intentos: 0, precio: 100 });
	const inf = LG.informe(mk, n), min = LG.minimaOpcion(mk, "r7", inf.opcion);
	LG.pedirPrestamo(mk, 0, "r7", inf.prestamo, min - 1);
	assert.equal(n.estado, "investigando");
	assert.ok(LG.pedirPrestamo(mk, 0, "r7", inf.prestamo, min).ok);
	assert.equal(mk.eq[0].c.find((j) => j.k === "r7").prest.opc, min);
});

test("pedir un poco más por uno tuyo no los baja; abusar sí", () => {
	const oferta = () => ({ dia: 1, edicion: 1, mov: [], tocados: [], eq: [{ n: 0, c: [] }, { n: 5, din: 500, c: [] }], pend: { tuyo: "vende", tipo: "compra", e: 1, o: 0, k: "a", m: 100, max: 100, charla: [] } });
	let mk = oferta();
	assert.ok(LG.pedirMas(mk, 115).ok);
	assert.equal(mk.pend.m, 115);
	mk = oferta();
	assert.ok(LG.pedirMas(mk, 150).ok);
	assert.ok(mk.pend.m >= 120 && mk.pend.m <= 140);
	assert.ok(LG.pedirMas(mk, 150).ok && mk.pend);
	assert.ok(!LG.pedirMas(mk, 150).ok && !mk.pend);
	mk = oferta();
	LG.pedirMas(mk, 900);
	assert.ok(mk.pend);
	LG.pedirMas(mk, 900);
	assert.equal(mk.pend, null);
});

test("renovar: solo al que está en su última temporada, y por lo que pide", () => {
	const jug = (k, hasta) => ({ k, id: k, p: 100, sal: 5, t: "1", hasta });
	const mk = { dia: 1, edicion: 1, mov: [], eq: [{ n: 0, din: 100, idolos: [], c: [jug("a", 1), jug("b", 2), jug("c"), jug("d"), jug("e")] }] };
	assert.ok(!LG.renovar(mk, 0, "b", { sueldo: 15, rol: "figura", anios: 2 }).ok);
	LG.renovar(mk, 0, "a", { sueldo: 1, rol: "figura", anios: 2 });
	assert.equal(mk.eq[0].c[0].hasta, 1);
	assert.ok(LG.renovar(mk, 0, "a", { sueldo: 15, rol: "figura", anios: 2 }).ok);
	assert.equal(mk.eq[0].c[0].hasta, 3);
});
