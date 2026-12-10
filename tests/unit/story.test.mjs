import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import * as ST from "../../web/lobby/story.js";

const data = JSON.parse(fs.readFileSync(new URL("../../web/story.json", import.meta.url), "utf8"));
const mk = (id, tier, serie, name = id) => ({ id, name, tier, serie });
const chars = [
	mk("Wesker", "3", "Resident Evil"),
	mk("Vegeta", "5", "Dragon Ball"), mk("Goku", "2", "Dragon Ball"), mk("Broly", "2", "Dragon Ball"), mk("Vegito", "S", "Dragon Ball"),
	mk("Springtrap", "5", "Five Nights at Freddy's"),
	mk("Gojo", "S", "Jujutsu Kaisen"), mk("Sukuna", "1", "Jujutsu Kaisen"), mk("Yuki", "2", "Jujutsu Kaisen"),
	mk("SinTier", null, "Bleach"), mk("SinSerie", "4", null),
];
const unis = ST.crearUniversos(chars, data);
const uni = (n) => unis.find((u) => u.nombre === n);

test("jugador nuevo: solo los tier 5 están libres; sin tier no se habilita", () => {
	const libres = {};
	assert.deepEqual(ST.jugables(chars, libres).map((c) => c.id).sort(), ["Springtrap", "Vegeta"]);
	for (const c of chars.filter((c) => c.tier && c.tier !== "5")) assert.equal(ST.estaLibre(c, libres), false, c.id);
	assert.equal(ST.estaLibre(chars.find((c) => c.id === "SinTier"), { SinTier: true }), false, "sin tier no se habilita ni con registro");
	assert.equal(ST.estaLibre(chars.find((c) => c.id === "Gojo"), { Gojo: true }), true);
});

test("cada universo del catálogo aparece y tiene las 6 etapas en orden 5→S", () => {
	assert.deepEqual(unis.map((u) => u.nombre).sort(), ["Dragon Ball", "Five Nights at Freddy's", "Jujutsu Kaisen", "Resident Evil"]);
	for (const u of unis) assert.deepEqual(u.etapas.map((e) => e.tier), ["5", "4", "3", "2", "1", "S"]);
	assert.ok(!unis.some((u) => u.nombre === "Bleach"), "un universo sin personajes con tier no aparece");
});

test("etapas: personajes reales por tier y ecos donde faltan", () => {
	const re = uni("Resident Evil");
	assert.deepEqual(re.etapas.map((e) => e.peleas.map((p) => (p.eco ? "eco" : p.rival))), [["eco"], ["eco"], ["Wesker"], ["eco"], ["eco"], ["eco"]]);
	const db = uni("Dragon Ball");
	assert.deepEqual(db.etapas[3].peleas.map((p) => p.rival).sort(), ["Broly", "Goku"]);
	for (const e of re.etapas.filter((x) => x.peleas[0].eco)) assert.equal(e.peleas[0].rival, "Wesker", "el eco usa un personaje del universo");
	const keys = ST.claves(unis);
	assert.equal(new Set(keys).size, keys.length, "claves únicas");
	for (const k of keys) assert.match(k, /^[a-z0-9-]+_[5S1-4]_[A-Za-z0-9]+$/);
});

test("las misiones se completan en orden de tier", () => {
	const db = uni("Dragon Ball");
	const p = (t, i = 0) => db.etapas.find((e) => e.tier === t).peleas[i];
	assert.equal(ST.puedeJugar(db, p("5"), {}), true);
	assert.equal(ST.puedeJugar(db, p("4"), {}), false);
	assert.equal(ST.puedeJugar(db, p("S"), {}), false, "no se salta a tier S");
	let est = { hechos: {}, libres: {} };
	const r = ST.resolverVictoria(db, p("S"), est, chars);
	assert.equal(r.rechazado, true);
	assert.deepEqual(r.hechos, {}, "una victoria fuera de orden no cuenta");
	assert.deepEqual(r.libres, {});
	for (const t of ["5", "4", "3"]) est = ST.resolverVictoria(db, p(t), est, chars);
	assert.equal(ST.puedeJugar(db, p("2"), est.hechos), true);
	assert.equal(ST.puedeJugar(db, p("1"), est.hechos), false);
});

test("una etapa con varios enemigos se completa con todos", () => {
	const db = uni("Dragon Ball");
	let est = { hechos: {}, libres: {} };
	for (const t of ["5", "4", "3"]) est = ST.resolverVictoria(db, db.etapas.find((e) => e.tier === t).peleas[0], est, chars);
	const e2 = db.etapas.find((e) => e.tier === "2");
	est = ST.resolverVictoria(db, e2.peleas[0], est, chars);
	assert.equal(est.etapaNueva, null, "falta uno");
	assert.equal(ST.puedeJugar(db, db.etapas.find((e) => e.tier === "1").peleas[0], est.hechos), false);
	est = ST.resolverVictoria(db, e2.peleas[1], est, chars);
	assert.equal(est.etapaNueva, "1");
});

test("los reales liberan al personaje; los ecos y los tier 5 no", () => {
	const jjk = uni("Jujutsu Kaisen");
	let est = { hechos: {}, libres: {} };
	for (const e of jjk.etapas.slice(0, 3)) {
		est = ST.resolverVictoria(jjk, e.peleas[0], est, chars);
		assert.equal(est.liberado, null, "eco: nada que liberar");
	}
	assert.deepEqual(est.libres, {});
	est = ST.resolverVictoria(jjk, jjk.etapas[3].peleas[0], est, chars);
	assert.equal(est.liberado, "Yuki");
	assert.equal(est.libres.Yuki, true);
	const db = uni("Dragon Ball");
	const r5 = ST.resolverVictoria(db, db.etapas[0].peleas[0], { hechos: {}, libres: {} }, chars);
	assert.equal(r5.liberado, null, "Vegeta tier 5 ya estaba libre");
	assert.equal(r5.etapaNueva, "4");
	assert.deepEqual(r5.libres, {});
});

test("repetir un combate no duplica nada", () => {
	const db = uni("Dragon Ball");
	let est = { hechos: {}, libres: {} };
	est = ST.resolverVictoria(db, db.etapas[0].peleas[0], est, chars);
	const otra = ST.resolverVictoria(db, db.etapas[0].peleas[0], est, chars);
	assert.equal(otra.repetido, true);
	assert.deepEqual(otra.hechos, est.hechos);
	assert.equal(otra.liberado, null);
});

test("cada universo guarda su propio progreso", () => {
	const db = uni("Dragon Ball"), fn = uni("Five Nights at Freddy's"), re = uni("Resident Evil");
	let est = { hechos: {}, libres: {} };
	est = ST.resolverVictoria(db, db.etapas[0].peleas[0], est, chars);
	est = ST.resolverVictoria(re, re.etapas[0].peleas[0], est, chars);
	assert.equal(ST.progreso(db, est.hechos).tierActual, "4");
	assert.equal(ST.progreso(re, est.hechos).tierActual, "4");
	assert.equal(ST.progreso(fn, est.hechos).tierActual, "5");
	assert.equal(est.visitados["dragon-ball"], true);
	assert.equal(est.visitados["resident-evil"], true);
	// volver a Dragon Ball y seguir con tier 4 no depende de Resident Evil
	assert.equal(ST.puedeJugar(db, db.etapas[1].peleas[0], est.hechos), true);
});

test("universo completo", () => {
	const fn = uni("Five Nights at Freddy's");
	let est = { hechos: {}, libres: {} };
	for (const e of fn.etapas) est = ST.resolverVictoria(fn, e.peleas[0], est, chars);
	assert.equal(ST.progreso(fn, est.hechos).completo, true);
	assert.equal(ST.proximaPelea(fn, est.hechos), null);
	assert.equal(est.universoCompleto, true);
});

test("IA: nivel por tier (40 a 90) y +1 en cooperativo con tope 8", () => {
	assert.deepEqual(["5", "4", "3", "2", "1", "S"].map((t) => ST.nivelIA(t)), [3, 4, 5, 6, 7, 8]);
	assert.deepEqual(["5", "4", "3", "2", "1", "S"].map((t) => ST.nivelIA(t, true)), [4, 5, 6, 7, 8, 8]);
	assert.deepEqual(["S", "1", "2", "3", "4", "5"].map((t) => ST.DIFICULTAD[t]), [90, 80, 70, 60, 50, 40]);
});

test("planPelea: el eco usa el tier de la misión; el real no se toca", () => {
	const info = { "stages/uno.def": { serie: "Resident Evil" }, "stages/stage0-720.def": {} };
	const stages = Object.keys(info);
	const re = uni("Resident Evil");
	const eco4 = ST.planPelea(re, re.etapas[1].peleas[0], { stages, stageInfo: info });
	assert.equal(eco4.mapa, "stages/uno.def");
	assert.equal(eco4.tierForzado, "5", "tier 4 efectivo = base 5 + localía");
	assert.equal(eco4.nivel, 4);
	const eco5 = ST.planPelea(re, re.etapas[0].peleas[0], { stages, stageInfo: info });
	assert.equal(eco5.mapa, ST.GENERICO, "tier 5: mapa genérico (sin localía)");
	assert.equal(eco5.tierForzado, "5");
	const real = ST.planPelea(re, re.etapas[2].peleas[0], { stages, stageInfo: info });
	assert.equal(real.tierForzado, null, "el tier real de Wesker no se cambia");
	assert.equal(real.rival, "Wesker");
	const sinMapa = ST.planPelea(uni("Jujutsu Kaisen"), uni("Jujutsu Kaisen").etapas[1].peleas[0], { stages, stageInfo: info });
	assert.equal(sinMapa.mapa, ST.GENERICO);
	assert.equal(sinMapa.tierForzado, "4");
});

test("argv del motor: solo, en equipo y con tier forzado", () => {
	const plan = { rival: "Wesker", mapa: "stages/x.def", tierForzado: "5", nivel: 4 };
	assert.deepEqual(ST.argvPelea(plan, { yo: "Vegeta" }), ["-p1", "Vegeta", "-p2", "Wesker", "-p2.ai", "4", "-s", "stages/x.def", "-tier2", "5"]);
	const eq = ST.argvPelea({ ...plan, tierForzado: null }, { yo: "Vegeta", amigo: "Goku" });
	assert.ok(eq.includes("-p3") && eq.includes("Goku") && !eq.includes("-tier2"));
});

test("textos: distintos según personaje y universo; mencionan lo pedido", () => {
	const jjk = uni("Jujutsu Kaisen");
	const gojo = jjk.etapas[5].peleas[0];
	const t = ST.textoIntro(jjk, gojo, chars, data);
	assert.equal(t.universo, "JUJUTSU KAISEN");
	assert.equal(t.objetivo, "LIBERAR A GOJO");
	assert.match(t.recompensa, /GOJO.*TIER S/);
	assert.match(t.cuerpo, /Anti-Spiral/);
	const sukuna = ST.textoIntro(jjk, jjk.etapas[4].peleas[0], chars, data);
	assert.notEqual(t.cuerpo, sukuna.cuerpo);
	const eco = ST.textoIntro(jjk, jjk.etapas[1].peleas[0], chars, data);
	assert.equal(eco.eco, true);
	assert.match(eco.objetivo, /ECO/);
	const g1 = ST.textoGuerrero(jjk, gojo, "Vegeta", chars, data), g2 = ST.textoGuerrero(jjk, gojo, "Springtrap", chars, data);
	assert.match(g1.cuerpo, /Vegeta/); assert.match(g1.cuerpo, /Gojo/); assert.match(g1.cuerpo, /Jujutsu Kaisen/);
	assert.notEqual(g1.cuerpo, g2.cuerpo);
});

test("todos los personajes reales del catálogo tienen texto propio en story.json", () => {
	const roster = JSON.parse(fs.readFileSync(new URL("../../web/roster.json", import.meta.url), "utf8"));
	const faltan = roster.chars.filter((c) => c.tier && c.serie && !(data.personajes || {})[c.id]).map((c) => c.id);
	assert.deepEqual(faltan, [], "personajes sin texto en web/story.json: " + faltan);
	const sin = ST.crearUniversos(roster.chars, data).filter((u) => !(u.nombre in data.universos)).map((u) => u.nombre);
	assert.deepEqual(sin, [], "universos sin datos en story.json");
});

test("Anti-Spiral aparece según las liberaciones y una sola vez por tramo", () => {
	assert.equal(ST.mensajeAntiEspiral(data, 0, 0), null);
	const m1 = ST.mensajeAntiEspiral(data, 1, 0);
	assert.equal(m1.desde, 1);
	assert.equal(ST.mensajeAntiEspiral(data, 1, m1.indice), null, "ya se vio");
	assert.equal(ST.mensajeAntiEspiral(data, 2, m1.indice), null, "sigue sin haber uno nuevo");
	assert.equal(ST.mensajeAntiEspiral(data, 3, m1.indice).desde, 3);
});

test("batalla final: bloqueada, pendiente sin personaje y lista cuando existe", () => {
	assert.equal(ST.estadoFinal(data, chars, 3).estado, "bloqueado");
	assert.equal(ST.estadoFinal(data, chars, 99).estado, "pendiente");
	assert.equal(ST.estadoFinal({ antiEspiral: { requiere: 2, personaje: "Gojo" } }, chars, 2).estado, "listo");
	assert.equal(ST.estadoFinal({ antiEspiral: { requiere: 2, personaje: "NoExiste" } }, chars, 2).estado, "pendiente");
});

test("un personaje nuevo se integra solo: tier 5 libre, tier 4+ bloqueado, universo nuevo aparece", () => {
	const nuevos = [...chars, mk("Nuevo5", "5", "Serie Nueva"), mk("Nuevo4", "4", "Serie Nueva")];
	assert.equal(ST.estaLibre(nuevos.find((c) => c.id === "Nuevo5"), {}), true);
	assert.equal(ST.estaLibre(nuevos.find((c) => c.id === "Nuevo4"), {}), false);
	const u = ST.crearUniversos(nuevos, data).find((x) => x.nombre === "Serie Nueva");
	assert.ok(u);
	assert.equal(u.etapas[1].peleas[0].rival, "Nuevo4");
	assert.equal(u.etapas[1].peleas[0].eco, false);
});
