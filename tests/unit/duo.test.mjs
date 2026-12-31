import test from "node:test";
import assert from "node:assert/strict";
import * as DUO from "../../web/lobby/duo.js";
import * as LG from "../../web/lobby/liga.js";
import * as CA from "../../web/lobby/campeonato.js";
import { readFileSync } from "node:fs";

const semilla = (s) => () => ((s = (s * 16807) % 2147483647) / 2147483647);
const chars = Array.from({ length: 420 }, (_, i) => ({ id: "p" + i, name: "P" + i, serie: "S" + (i % 40), tier: ["S", 1, 2, 3, 4, 5][i % 6], vida: 1000, ataque: 100, defensa: 100 }));
const ida = (s) => JSON.parse(JSON.stringify(s)); // como viaja por Firebase

test("liga de a dos: sala, clubes, mercado por días, los 5 y la fecha cuando aprietan los dos", () => {
	const rng = semilla(7);
	let s = DUO.crearSala({ codigo: "abc123", uid: "u1", nombre: "Yo" });
	assert.equal(DUO.listo(s, "h", chars, rng), false);
	assert.ok(DUO.unirse(s, "u2", "Amigo"));
		assert.ok(DUO.elegirClub(s, "h", 0));
	assert.ok(DUO.elegirClub(s, "g", 3));
	assert.equal(DUO.listo(s, "h", chars, rng), false);
	assert.ok(DUO.listo(s, "g", chars, rng));
	assert.equal(s.fase, "mercado");
	let dias = 0;
	for (let n = 0; s.fase === "mercado" && n < 300; n++) {
		s = ida(s);
		const p = s.t.mk.pend;
		if (p) { const r = DUO.rolDelIndice(s, p.para); assert.ok(r, "solo espera a una persona"); DUO.jugada(s, r, "responder", { si: false }, "", chars, rng); continue; }
		const day = s.t.mk.dia;
		DUO.listo(s, "h", chars, rng);
		assert.equal(s.fase, "mercado");
		DUO.listo(s, "g", chars, rng);
		assert.ok(s.fase !== "mercado" || s.t.mk.dia === day + 1);
		dias++;
	}
	assert.equal(dias, DUO.DIAS_DUO);
	assert.equal(s.fase, "previa");
	const e = s.t.eq.find((x) => x.n === 3), cinco = e.c.slice(-5).map((j) => j.k);
	assert.ok(DUO.cinco(s, "g", cinco, chars, rng).ok);
	const i = DUO.indiceClub(s, "g");
	assert.deepEqual(s.t.partidos.filter((p) => p.ea === i || p.eb === i).map((p) => s.t.part[p.ea === i ? p.a : p.b].clave), cinco);
	DUO.listo(s, "h", chars, rng); s = ida(s); DUO.listo(s, "g", chars, rng);
	// primero se pelean los partidos de las personas; la fecha se cierra cuando están todos
	assert.equal(s.fase, "pelea");
	assert.match(DUO.traba(s), /Falta jugar/);
	assert.ok(s.semilla > 0);
	const [primero, segundo] = DUO.pendientes(s);
	assert.ok(!DUO.resultado(s, primero, [], [], chars, rng).ok, "una pelea sin terminar no cuenta");
	const duelos = CA.simularEquipos(s.t, DUO.combateDe(s.t, primero), rng);
	assert.ok(DUO.resultado(s, primero, duelos, ["-p1"], chars, rng).ok);
	assert.ok(!DUO.resultado(s, primero, duelos, ["-p1"], chars, rng).ok, "vale el primero que llega");
	if (segundo !== undefined) DUO.resultado(s = ida(s), segundo, CA.simularEquipos(s.t, DUO.combateDe(s.t, segundo), rng), [], chars, rng);
	assert.equal(s.fase, "fecha");
	const peleas = s.t.partidos.filter((p) => p.g === primero);
	assert.equal(peleas.length, duelos.length);
	assert.deepEqual(peleas.map((p) => p.wa), duelos.map((d) => (d.g1 ? 1 : 0)));
	assert.equal(s.t.fase, "fin");
	assert.ok(s.hist.liga1f1.lp && s.hist.liga1f1.mer);
	DUO.listo(s, "h", chars, rng); DUO.listo(s, "g", chars, rng);
	assert.equal(s.fase, "previa");
	assert.equal(s.t.jornada, 2);
	assert.ok(JSON.stringify(s).length < 1500000);
});

function mercado(codigo, seed, a = 0, b = 3) {
	const rng = semilla(seed), s = DUO.crearSala({ codigo, uid: "u1", nombre: "Yo" });
	DUO.unirse(s, "u2", "Amigo"); DUO.elegirClub(s, "h", a); DUO.elegirClub(s, "g", b);
	DUO.listo(s, "h", chars, rng); DUO.listo(s, "g", chars, rng);
	const limpiar = () => { while (s.t.mk?.pend) { DUO.jugada(s, "h", "responder", { si: false }, "", chars, rng); if (s.prop.length) DUO.autorizar(s, "g", 0, true, chars, rng); else if (s.t.mk?.pend) DUO.jugada(s, "g", "responder", { si: false }, "", chars, rng); } };
	const dia = () => { limpiar(); DUO.listo(s, "h", chars, rng); DUO.listo(s, "g", chars, rng); limpiar(); };
	limpiar();
	return { s, rng, dia };
}

test("pases: investigar, al día el informe, a los dos días el precio, negociar y contrato", () => {
	const { s, rng, dia } = mercado("abc124", 12);
	assert.equal(s.t.mk.dias, DUO.DIAS_DUO);
	const h = DUO.indiceClub(s, "h"), g = DUO.indiceClub(s, "g");
	for (const x of s.t.mk.eq[h].c) x.sal = 1; // lejos del tope de salarios
	s.t.mk.eq[h].din = 5000;
	assert.ok(DUO.jugada(s, "h", "liberar", { k: s.t.mk.eq[h].c.at(-1).k }, "", chars, rng).ok);
	const o = s.t.mk.eq.findIndex((e, i) => i !== h && i !== g && e.c.length > 6);
	const k = s.t.mk.eq[o].c.filter((j) => LG.enVenta(s.t.mk, o, j.k)).sort((a, b) => b.sal - a.sal)[0].k;
	assert.ok(DUO.investigar(s, "h", k, chars).ok);
	const neg = () => s.t.mk.neg[LG.clavePase(h, k)];
	assert.deepEqual(LG.informe(s.t.mk, neg()).lineas, []);
	dia();
	let inf = LG.informe(s.t.mk, neg());
	assert.ok(inf.lineas.length >= 2 && inf.pide == null);
	dia();
	inf = LG.informe(s.t.mk, neg());
	assert.ok(inf.pide > 0);
	assert.match(DUO.jugada(s, "h", "precio", { k, monto: inf.pide }, "", chars, rng).texto, /acepta/);
	assert.match(DUO.jugada(s, "h", "contrato", { k, sueldo: 1, rol: "figura", anios: 2 }, "", chars, rng).texto, /quiero/i);
	const antes = s.t.mk.eq[h].din;
	assert.match(DUO.jugada(s, "h", "contrato", { k, sueldo: 15, rol: "figura", anios: 2 }, "", chars, rng).texto, /Oferta presentada/);
	dia(); // con amigos se firma al pasar el día
	const j = s.t.mk.eq[h].c.find((x) => x.k === k);
	assert.equal(j.hasta, s.t.mk.edicion + 1);
	assert.equal(s.t.mk.eq[h].din, antes - inf.pide);
	assert.ok(s.t.mk.mov.some((m) => m.tipo === "consulta" && m.e === h));
	assert.ok(s.t.mk.mov.some((m) => m.tipo === "consulta" && m.e !== h && m.e !== g), "se ven las consultas de los demás clubes");
});

test("rivales: se le oferta al club del amigo y decide él", () => {
	const { s, rng } = mercado("abc125", 13);
	const h = DUO.indiceClub(s, "h"), g = DUO.indiceClub(s, "g");
	for (const x of s.t.mk.eq[h].c) x.sal = 1; // lejos del tope de salarios
	s.t.mk.eq[h].din = 5000;
	DUO.jugada(s, "h", "liberar", { k: s.t.mk.eq[h].c.at(-1).k }, "", chars, rng);
	const suyo = s.t.mk.eq[g].c[0];
	assert.ok(DUO.jugada(s, "h", "ofertar", { k: suyo.k, tipo: "compra", monto: 300 }, "", chars, rng).ok);
	assert.match(DUO.traba(s), /Amigo/);
	assert.ok(DUO.jugada(s, "g", "contestarOferta", { n: 0, si: true }, "", chars, rng).ok);
	assert.ok(s.t.mk.eq[h].c.some((j) => j.k === suyo.k));
	assert.equal(DUO.traba(s), "");
});

test("cooperativo: el mismo club y cada movimiento lo autoriza el otro", () => {
	const { s, rng, dia } = mercado("abc126", 17, 2, 2);
	assert.ok(DUO.esCoop(s, "h"));
	assert.equal(s.t.mk.mios.length, 1);
	const h = DUO.indiceClub(s, "h"), k = s.t.mk.eq[h].c.at(-1).k, n = s.t.mk.eq[h].c.length;
	assert.match(DUO.jugada(s, "h", "liberar", { k }, "Liberar", chars, rng).texto, /autorice/);
	assert.equal(s.t.mk.eq[h].c.length, n);
	assert.match(DUO.traba(s), /autorizar/);
	assert.ok(!DUO.autorizar(s, "h", 0, true, chars, rng).ok, "no se autoriza solo");
	assert.ok(DUO.autorizar(s, "g", 0, true, chars, rng).ok);
	assert.equal(s.t.mk.eq[h].c.length, n - 1);
	for (let d = 0; d < DUO.DIAS_DUO; d++) dia();
	assert.equal(s.fase, "previa");
});

test("hasta 8 jugadores; en un club entran 2 y la fecha sale cuando aprietan todos", () => {
	const rng = semilla(23), s = DUO.crearSala({ codigo: "abc127", uid: "u1", nombre: "A", rng });
	for (let i = 2; i <= 8; i++) assert.ok(DUO.unirse(s, "u" + i, "J" + i, rng));
	for (const j of Object.values(s.jug)) j.club = null; // acá se eligen a mano: que el sorteo no ocupe lugares
	assert.ok(!DUO.unirse(s, "u9x", "de más"));
	const roles = DUO.enSala(s);
	assert.ok(DUO.elegirClub(s, roles[0], 0) && DUO.elegirClub(s, roles[1], 0));
	assert.ok(!DUO.elegirClub(s, roles[2], 0), "en un club no entran 3");
	roles.slice(2).forEach((r, i) => assert.ok(DUO.elegirClub(s, r, i + 1)));
	for (const r of roles.slice(0, 7)) DUO.listo(s, r, chars, rng);
	assert.equal(s.fase, "sala");
	DUO.listo(s, roles[7], chars, rng);
	assert.equal(s.fase, "mercado");
	assert.equal(s.t.mk.mios.length, 7);
	assert.ok(!DUO.unirse(s, "u9", "tarde"));
});

test("etiquetas: un solo capitán, que pasa a serlo del club", () => {
	const s = { fase: "previa", jug: { h: { club: 3 } }, t: { eq: [{ n: 3, cap: "a", c: [{ k: "a" }, { k: "b" }] }] } };
	DUO.etiquetar(s, "h", "a", "capitan");
	DUO.etiquetar(s, "h", "b", "capitan");
	assert.deepEqual(s.etiq[3], { b: "capitan" });
	assert.equal(s.t.eq[0].cap, "b");
	DUO.etiquetar(s, "h", "b", "capitan");
	assert.deepEqual(s.etiq[3], {});
	assert.ok(!DUO.etiquetar(s, "h", "z", "titular").ok);
});

test("apodos: solo a los propios, y vacío lo saca", () => {
	const s = { jug: { h: { club: 1 } }, t: { eq: [{ n: 1, c: [{ k: "a" }] }] } };
	DUO.apodar(s, "h", "a", "  El   Rayo ");
	assert.equal(s.apodos[1].a, "El Rayo");
	DUO.apodar(s, "h", "a", "");
	assert.deepEqual(s.apodos[1], {});
	assert.ok(!DUO.apodar(s, "h", "z", "x").ok);
});

test("acuerdos de palabra: el jugador se queda con el mejor contrato", () => {
	const rng = semilla(11), t = CA.crearLiga({ chars, estado: LG.estadoLiga({}), stats: {}, porDias: true, mios: [0, 1], dias: DUO.DIAS_DUO, rng });
	const libre = CA.libresLiga(t, chars).find((j) => !t.mk.eq.some((e) => e.c.some((x) => x.k === j.k)));
	const s = { fase: "previa", stats: {}, jug: { h: { club: 0 }, i: { club: 1 } }, t: { eq: t.mk.eq, edicion: t.edicion } };
	const oferta = (rol, sueldo, anios = 2) => DUO.contactar(s, rol, libre.k, { sueldo, lugar: "titular", anios }, chars);
	assert.ok(oferta("h", 900).ok);
	assert.ok(!oferta("i", 900).ok);
	assert.ok(oferta("i", 901).ok);
	assert.equal(s.acuerdos[libre.k].n, 1);
	assert.deepEqual(s.acuerdos[libre.k].perdio, [0]);
	assert.ok(oferta("h", 901, 3).ok);
	assert.deepEqual(s.acuerdos[libre.k].perdio, [1]);
});

test("acuerdos de palabra: se contacta fuera del mercado y entran al abrirlo", () => {
	const rng = semilla(11), t = CA.crearLiga({ chars, estado: LG.estadoLiga({}), stats: {}, porDias: true, mios: [0], dias: DUO.DIAS_DUO, rng });
	const eq = t.mk.eq, libre = CA.libresLiga(t, chars).find((j) => !eq.some((e) => e.c.some((x) => x.k === j.k)));
	const s = { fase: "previa", stats: {}, jug: { h: { club: 0 } }, t: { eq, edicion: t.edicion, estrellas: t.estrellas } };
	assert.ok(!DUO.contactar(s, "h", libre.k, { sueldo: 1, lugar: "titular", anios: 2 }, chars).ok || libre.p <= 20);
	assert.ok(DUO.contactar(s, "h", libre.k, { sueldo: 999, lugar: "titular", anios: 2 }, chars).ok);
	const nuevo = CA.crearLiga({ chars, estado: LG.estadoLiga({}), stats: {}, porDias: true, mios: [0], dias: DUO.DIAS_DUO, rng: semilla(11), palabras: s.acuerdos });
	assert.ok(Object.values(nuevo.mk.neg).some((n) => n.k === libre.k && n.palabra));
});

test("sueldos atrasados: se deben hasta 3; con 4 no entrena hasta que entra plata", () => {
	const jug = (k, sal) => ({ k, id: k, t: "3", p: sal * 20, sal, r: 0, s: "" });
	const e = { n: 0, din: 0, c: [jug("a", 10), jug("b", 5), jug("c", 4), jug("d", 3), jug("f", 2), jug("g", 1)] };
	assert.ok(LG.deudas(e, 13).every((x) => x.n === 3));
	assert.deepEqual(LG.impagos(e, 13), []);
	assert.equal(LG.impagos(e, 17).length, 6);
	e.din = 90; // alcanza para casi todo: la falta queda en los más caros
	assert.deepEqual(LG.impagos(e, 17).map((j) => j.k), []);
	e.din = 62;
	assert.deepEqual(LG.impagos(e, 17).map((j) => j.k), ["a"]);
	const estado = () => CA.estadoFecha({ previas: [], jornada: 17, edicion: 1, eq: [e], humanos: [0] });
	assert.ok(estado().get("a").impago && !estado().get("g"));
	e.din = 100;
	assert.ok(!estado().get("a"));
	assert.deepEqual([4, 5, 8, 9].map(LG.pagosHechos), [0, 1, 1, 2]);
});

test("con la mitad o más se sigue sin los que faltan", () => {
	const rng = semilla(5), s = DUO.crearSala({ codigo: "abc999", uid: "u1", nombre: "Yo" });
	DUO.unirse(s, "u2", "Amigo"); DUO.unirse(s, "u3", "Tercero");
	["h", "g", "p3"].forEach((r, i) => DUO.elegirClub(s, r, i));
	for (const r of ["h", "g", "p3"]) DUO.listo(s, r, chars, rng);
	assert.equal(s.fase, "mercado");
	let fechas = 0;
	for (let n = 0; n < 60 && fechas < 2; n++) {
		for (const r of ["h", "g"]) {
			while (s.t.mk?.pend && s.t.mk.pend.para === DUO.indiceClub(s, r)) DUO.jugada(s, r, "responder", { si: false }, "", chars, rng);
		}
		if (s.fase === "pelea") { assert.ok(DUO.faltantes(s, "h").length === 0 || !DUO.faltantes(s, "h").includes("h")); for (const g of DUO.pendientes(s)) if (s.t.partidos.some((p) => p.g === g && [p.ea, p.eb].some((e) => e === DUO.indiceClub(s, "h") || e === DUO.indiceClub(s, "g")))) DUO.resultado(s, g, [], [], chars, rng); }
		if (s.fase === "pelea") { const c = JSON.parse(JSON.stringify(s)); c.res = {}; c.pelea = { [s.t.partidos.find((p) => [p.ea, p.eb].includes(DUO.indiceClub(s, "p3"))).g]: true }; Object.assign(s, c); }
		if (s.fase === "fecha") fechas++;
		if (s.fase !== "pelea") { DUO.listo(s, "h", chars, rng); DUO.listo(s, "g", chars, rng); if (s.listo.h && s.listo.g) assert.deepEqual(DUO.faltantes(s, "h"), ["p3"]); }
		const r = DUO.seguirSin(s, "h", chars, rng);
		if (!r.ok) assert.equal(r.texto, "Todavía no está la mitad.");
	}
	assert.ok(fechas >= 1, "no avanzó ninguna fecha");
	// las calculadas sin motor quedan marcadas y no entran en el rendimiento
	const calc = s.t.partidos.filter((p) => p.sim);
	if (s.t.partidos.every((p) => p.gan !== null)) {
		assert.ok(calc.length > 0, "no hay peleas calculadas marcadas");
		assert.deepEqual(CA.peleasReales({ ...s.t, partidos: calc, llave: [] }), {});
	}
	const dos = DUO.crearSala({ codigo: "abc998", uid: "u1", nombre: "Yo" });
	DUO.unirse(dos, "u2", "Amigo");
	dos.fase = "fecha"; dos.listo = { h: true };
	assert.deepEqual(DUO.faltantes(dos, "h"), ["g"]);
	DUO.unirse(dos, "u3", "C", undefined, DUO.clubesParaEntrar(dos)[0]); DUO.unirse(dos, "u4", "D", undefined, DUO.clubesParaEntrar(dos)[1]);
	dos.listo = { h: true };
	assert.deepEqual(DUO.faltantes(dos, "h"), [], "uno de cuatro no alcanza");
	dos.listo = { h: true, g: true };
	assert.equal(DUO.faltantes(dos, "h").length, 2);
});

test("el club sorteado es siempre de Primera", () => {
	for (let n = 1; n <= 40; n++) {
		const rng = semilla(n), s = DUO.crearSala({ codigo: "abc997", uid: "u1", nombre: "Yo", rng });
		for (let i = 2; i <= 6; i++) DUO.unirse(s, `u${i}`, `J${i}`, rng);
		assert.ok(Object.values(s.jug).every((j) => j.club < 20));
	}
});

test("con la liga empezada se puede entrar eligiendo un club de Primera", () => {
	const { s, rng, dia } = mercado("abc555", 11);
		assert.ok(DUO.unirse(s, "u9", "Nuevo", rng), "entra sin elegir: el club sale sorteado");
	const n = s.jug[DUO.rolDe(s, "u9")].club;
	assert.ok(n < 20);
	const i = DUO.indiceClub(s, DUO.rolDe(s, "u9"));
	assert.ok(s.t.mk.mios.includes(i) && s.t.humanos.includes(n));
	for (const r of DUO.enSala(s)) while (s.t.mk?.pend && s.t.mk.pend.para === DUO.indiceClub(s, r)) DUO.jugada(s, r, "responder", { si: false }, "", chars, rng);
	const antes = s.t.mk.dia;
	dia();
	assert.ok(s.t.mk.dia >= antes);
});

test("oferta disputada: el otro la ve, la supera y se lo queda al pasar el día", () => {
	const { s, rng, dia } = mercado("abc131", 31);
	const mk = s.t.mk, a = DUO.indiceClub(s, "h"), b = DUO.indiceClub(s, "g");
	for (const i of [a, b]) { mk.eq[i].din = 100000; mk.eq[i].c = mk.eq[i].c.slice(0, 8).map((j) => ({ ...j, sal: 1 })); }
	const libres = CA.libresLiga(s.t, chars), k = LG.tiendaDe(mk, libres)[mk.dia - 1][0];
	assert.ok(DUO.investigar(s, "h", k, chars).ok);
	dia();
	const paga = (r, sueldo, pase) => DUO.jugada(s, r, "contrato", { k, sueldo, rol: "figura", anios: 2, pase }, "x", chars, rng);
	const sa = mk.eq[a].c.length, mas = LG.pretension(s.t.mk, k, s.t.mk.neg[`${a}:${k}`]?.ficha || libres.find((x) => x.k === k), "figura", 2);
	const rr = paga("h", mas, ""); assert.ok(rr.ok, rr.texto);
	assert.equal(s.t.mk.eq[a].c.length, sa, "todavía no firma");
	const p = s.t.mk.pujas[k];
	assert.equal(p.yo, a);
	assert.ok(DUO.investigar(s, "g", k, chars).ok, "el otro contesta en el momento");
	assert.ok(!paga("g", mas, p.precio).ok, "igualar no alcanza");
	assert.ok(paga("g", mas, p.precio + 1).ok);
	assert.equal(s.t.mk.pujas[k].yo, b);
	dia();
	assert.ok(s.t.mk.eq[b].c.some((j) => j.k === k), "se lo queda el que más ofreció");
	assert.ok(!s.t.mk.eq[a].c.some((j) => j.k === k));
});

test("los 5 que elijo se respetan aunque vengan cansados", () => {
	const { s, rng, dia } = mercado("abc132", 32);
	for (let n = 0; n < 30 && s.fase !== "previa"; n++) dia();
	assert.equal(s.fase, "previa");
	const n = s.jug.h.club, e = s.t.eq.find((x) => x.n === n), k = e.c[0].k;
	// dos fechas seguidas jugadas
	const jornada = 3;
	s.t.jornada = jornada;
	s.t.previas = [1, 2].map((f) => ({ f, ka: k, kb: "otro", wa: 2, wb: 0 }));
	const mios = [k, ...e.c.filter((j) => j.k !== k).slice(-4).map((j) => j.k)];
	const r = DUO.cinco(s, "h", mios, chars, rng);
	assert.ok(r.ok, r.texto);
	const g = s.t.eq.indexOf(e), filas = s.t.partidos.filter((p) => p.ea === g || p.eb === g);
	assert.deepEqual(filas.map((p) => { const x = s.t.part[p.ea === g ? p.a : p.b]; return x.lk || x.clave; }), mios);
});

test("descanso: 3 fechas seguidas como mucho, 2 el tier Z, y suspensión por cada volteado", () => {
	const fecha = (f, ka, extra = {}) => ({ f, ka, kb: "otro", wa: 1, wb: 0, ...extra });
	const tres = LG.estadoJugadores([1, 2, 3].map((f) => fecha(f, "x")), 3).get("x");
	assert.ok(LG.sinDescanso({ id: "x" }, tres));
	assert.ok(!LG.sinDescanso({ id: "x" }, LG.estadoJugadores([fecha(1, "x"), fecha(2, "x")], 2).get("x")));
	const dosZ = LG.estadoJugadores([fecha(1, "x"), fecha(2, "x")], 2).get("x");
	assert.ok(LG.sinDescanso({ id: "x", z: 1 }, dosZ));
	assert.ok(!LG.sinDescanso({ id: "x", z: 1 }, LG.estadoJugadores([fecha(1, "x")], 1).get("x")));
	const s = LG.estadoJugadores([fecha(1, "x"), fecha(2, "x", { sa: 6 })], 2).get("x");
	assert.equal(s.susp, 6);
	assert.equal(s.fuera, 6);
	assert.equal(LG.estadoJugadores([fecha(1, "x", { sa: 3 })], 4).get("x").susp, 0);
	const t = { jornada: 5, part: [{ clave: "a", lim: 1 }, { clave: "b" }, { clave: "c" }], partidos: [1, 2].map((i) => ({ g: 0, ea: 0, eb: 1, a: 0, b: i, wa: 1, wb: 0, gan: 0 })) };
	assert.deepEqual(CA.peleasLiga(t).map((p) => p.sa || 0), [6, 0]);
});

test("banco: desde las fechas nuevas se eligen 3 suplentes y son los que aparecen en el CAMBIO", () => {
	const rng = semilla(31), s = DUO.crearSala({ codigo: "abc555", uid: "u1", nombre: "Yo", rng });
	DUO.unirse(s, "u2", "Amigo"); DUO.elegirClub(s, "h", 0); DUO.elegirClub(s, "g", 3);
	DUO.listo(s, "h", chars, rng); DUO.listo(s, "g", chars, rng);
	for (let n = 0; s.fase === "mercado" && n < 300; n++) {
		if (s.t.mk.pend) { DUO.jugada(s, DUO.rolDelIndice(s, s.t.mk.pend.para), "responder", { si: false }, "", chars, rng); continue; }
		DUO.listo(s, "h", chars, rng); DUO.listo(s, "g", chars, rng);
	}
	assert.equal(s.t.banco3, true);
	const i = DUO.indiceClub(s, "g"), e = s.t.eq[i], pc = s.t.partidos.findIndex((p) => p.ea === i || p.eb === i);
	const lado = s.t.partidos[pc].ea === i ? "a" : "b";
	const juegan = new Set(s.t.partidos.filter((p) => p.ea === i || p.eb === i).map((p) => s.t.part[p[lado]].clave));
	const otros = e.c.filter((j) => !juegan.has(j.k)).slice(-3).map((j) => j.k);
	assert.ok(DUO.banco(s, "g", otros).ok);
	assert.deepEqual(CA.bancoDe(s.t, pc, lado, chars).map((p) => p.lk || p.clave).sort(), [...otros].sort());
	assert.ok(!DUO.banco(s, "g", [[...juegan][0]]).ok, "uno de los 5 no puede ir al banco");
	delete s.t.banco3; delete s.t.bancos; // la fecha que ya estaba armada sigue como antes
	assert.equal(CA.bancoDe(s.t, pc, lado, chars).length, 1);
});

test("inyección: 200 monedas una sola vez por temporada", () => {
	const { s } = mercado("iny111", 7), yo = DUO.indiceClub(s, "h"), antes = s.t.mk.eq[yo].din;
	assert.ok(DUO.jugada(s, "h", "inyeccion", {}, "", chars).ok);
	assert.equal(s.t.mk.eq[yo].din, antes + 200);
	assert.ok(!DUO.jugada(s, "h", "inyeccion", {}, "", chars).ok);
	assert.equal(s.t.mk.eq[yo].din, antes + 200);
	s.t.mk.edicion++; // temporada nueva
	assert.ok(DUO.jugada(s, "h", "inyeccion", {}, "", chars).ok);
});

test("los partidos de la liga se cobran: las peleas que se guardan alcanzan para pagar", () => {
	const eq = [{ din: 0 }, { din: 0 }];
	const t = { jornada: 2, part: [{ clave: "a", id: "a" }, { clave: "b", id: "b" }], eq: [{ n: 0, c: [] }, { n: 1, c: [] }], partidos: [{ g: 1, a: 0, b: 1, ea: 0, eb: 1, gan: 0, wa: 1, wb: 0 }] };
	LG.cobrarPartidos(eq, CA.peleasLiga(t));
	assert.equal(eq[0].gan, LG.GANA[0]);
	assert.equal(eq[1].gan, LG.PIERDE[0]);
});

test("plata atrasada: en un mercado abierto entra una sola vez; en una fecha se ve cobrada", () => {
	const lp = JSON.stringify([{ f: 1, g: 0, ea: 0, eb: 1, wa: 1, wb: 0 }]);
	const s = { t: { edicion: 1, jornada: 11, mk: { eq: [{ din: 100 }, { din: 100 }] } }, hist: { liga1f1: { lp } } };
	DUO.pagarAtrasados(s); DUO.pagarAtrasados(s);
	assert.deepEqual(s.t.mk.eq.map((e) => e.din), [115, 105]);
	const f = { t: { edicion: 1, jornada: 2, eq: [{ din: 100 }, { din: 100 }] }, hist: s.hist };
	DUO.pagarAtrasados(f); DUO.pagarAtrasados(f);
	assert.deepEqual(f.t.eq.map((e) => [e.din, e.gan]), [[100, 15], [100, 5]]);
});

test("la inyección se devuelve en cuotas con los sueldos y queda saldada al final", () => {
	const e = { din: 200, c: [], iny: { f: 1 } };
	assert.equal(LG.saldo(e, 1), 200);
	assert.equal(LG.saldo(e, 5), 200 - 22);
	assert.equal(LG.saldo(e, LG.FECHAS), 0);
	assert.equal(LG.cuotasDe(11), 7);
	assert.equal(LG.cuotasDe(20), 5);
	assert.equal(LG.devuelto({ iny: { f: 20 } }, 21), 40);
	const { s } = mercado("iny222", 9), yo = DUO.indiceClub(s, "h");
	DUO.jugada(s, "h", "inyeccion", {}, "", chars);
	assert.equal(s.t.mk.eq[yo].iny.f, s.t.jornada);
});
