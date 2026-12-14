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
// el orden de los combates es la cronología de aparición en el anime (cronologia en story.json)
const dataCron = { ...data, universos: { ...data.universos, "Dragon Ball": { ...data.universos["Dragon Ball"], cronologia: ["Vegeta", "Goku", "Broly", "Vegito"] }, "Jujutsu Kaisen": { ...data.universos["Jujutsu Kaisen"], cronologia: ["Gojo", "Yuki", "Sukuna"] } } };
const unis = ST.crearUniversos(chars, dataCron);
const uni = (n) => unis.find((u) => u.nombre === n);

test("jugador nuevo: solo los tier 5 están libres; sin tier no se habilita", () => {
	const libres = {};
	assert.deepEqual(ST.jugables(chars, libres).map((c) => c.id).sort(), ["Springtrap", "Vegeta"]);
	for (const c of chars.filter((c) => c.tier && c.tier !== "5")) assert.equal(ST.estaLibre(c, libres), false, c.id);
	assert.equal(ST.estaLibre(chars.find((c) => c.id === "SinTier"), { SinTier: true }), false, "sin tier no se habilita ni con registro");
	assert.equal(ST.estaLibre(chars.find((c) => c.id === "Gojo"), { Gojo: true }), true);
});

test("cada universo del catálogo aparece con una etapa por personaje, en orden cronológico", () => {
	assert.deepEqual(unis.map((u) => u.nombre).sort(), ["Dragon Ball", "Five Nights at Freddy's", "Jujutsu Kaisen", "Resident Evil"]);
	assert.deepEqual(uni("Dragon Ball").etapas.map((e) => e.peleas[0].rival), ["Vegeta", "Goku", "Broly", "Vegito"]);
	assert.deepEqual(uni("Jujutsu Kaisen").etapas.map((e) => e.peleas[0].rival), ["Gojo", "Yuki", "Sukuna"], "el orden es el de la historia, no el del tier");
	assert.deepEqual(uni("Jujutsu Kaisen").etapas.map((e) => e.tier), ["S", "2", "1"]);
	const sinCron = ST.crearUniversos(chars, { universos: {} }).find((u) => u.nombre === "Dragon Ball");
	assert.deepEqual(sinCron.etapas.map((e) => e.peleas[0].rival), ["Vegeta", "Goku", "Broly", "Vegito"], "sin cronología, los que faltan van al final en el orden del catálogo, sin mirar el tier");
	const alReves = ST.crearUniversos([mk("A", "S", "X"), mk("B", "5", "X"), mk("C", "3", "X")], { universos: {} })[0];
	assert.deepEqual(alReves.etapas.map((e) => e.peleas[0].rival), ["A", "B", "C"], "el tier no cambia el orden");
	assert.deepEqual(uni("Resident Evil").etapas.map((e) => e.tier), ["3"]);
	assert.ok(!unis.some((u) => u.nombre === "Bleach"), "un universo sin personajes con tier no aparece");
});

test("etapas: solo personajes reales, cada uno con su tier; no hay ecos", () => {
	const db = uni("Dragon Ball");
	assert.ok(db.etapas.every((e) => e.peleas.length === 1));
	assert.ok(ST.todasLasPeleas(unis).every((p) => p.eco === false && chars.find((c) => c.id === p.rival).tier === p.tier));
	const keys = ST.claves(unis);
	assert.equal(new Set(keys).size, keys.length, "claves únicas");
	for (const k of keys) assert.match(k, /^[a-z0-9-]+_[5S1-4]_[A-Za-z0-9]+$/);
});

test("las misiones se completan en orden cronológico", () => {
	const db = uni("Dragon Ball");
	const p = (t, i = 0) => db.etapas.find((e) => e.tier === t).peleas[i];
	assert.equal(ST.puedeJugar(db, p("5"), {}), true);
	assert.equal(ST.puedeJugar(db, p("2"), {}), false);
	assert.equal(ST.puedeJugar(db, p("S"), {}), false, "no se salta a la última");
	const r = ST.resolverVictoria(db, p("S"), { hechos: {}, libres: {} }, chars);
	assert.equal(r.rechazado, true);
	assert.deepEqual(r.hechos, {}, "una victoria fuera de orden no cuenta");
	assert.deepEqual(r.libres, {});
});

test("cada victoria abre el combate siguiente de la historia", () => {
	const db = uni("Dragon Ball");
	let est = ST.resolverVictoria(db, db.etapas[0].peleas[0], { hechos: {}, libres: {} }, chars);
	assert.equal(est.etapaNueva, "2");
	assert.equal(ST.puedeJugar(db, db.etapas[2].peleas[0], est.hechos), false, "Broly todavía no");
	est = ST.resolverVictoria(db, db.etapas[1].peleas[0], est, chars);
	assert.equal(est.etapaNueva, "2");
	est = ST.resolverVictoria(db, db.etapas[2].peleas[0], est, chars);
	assert.equal(est.etapaNueva, "S");
});

test("ganarle a un enemigo real lo libera (menos los tier 5, que ya estaban libres)", () => {
	const jjk = uni("Jujutsu Kaisen");
	let est = ST.resolverVictoria(jjk, jjk.etapas[0].peleas[0], { hechos: {}, libres: {} }, chars);
	assert.equal(est.liberado, "Gojo", "el primer enemigo es el primero de la historia");
	assert.equal(est.libres.Gojo, true);
	assert.equal(est.etapaNueva, "2");
	const db = uni("Dragon Ball");
	const r5 = ST.resolverVictoria(db, db.etapas[0].peleas[0], { hechos: {}, libres: {} }, chars);
	assert.equal(r5.liberado, null, "Vegeta tier 5 ya estaba libre");
	assert.equal(r5.etapaNueva, "2");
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
	assert.equal(ST.progreso(db, est.hechos).tierActual, "2");
	assert.equal(ST.progreso(re, est.hechos).completo, true, "Resident Evil solo tiene a Wesker");
	assert.equal(ST.progreso(fn, est.hechos).tierActual, "5");
	assert.equal(est.visitados["dragon-ball"], true);
	assert.equal(est.visitados["resident-evil"], true);
	// volver a Dragon Ball y seguir con el tier 2 no depende de Resident Evil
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

test("planPelea: el enemigo siempre con su tier real, en el mapa de su serie si existe", () => {
	const info = { "stages/uno.def": { serie: "Resident Evil" }, "stages/stage0-720.def": {} };
	const stages = Object.keys(info);
	const re = uni("Resident Evil");
	const real = ST.planPelea(re, re.etapas[0].peleas[0], { stages, stageInfo: info });
	assert.equal(real.tierForzado, null, "no se le cambia el tier a nadie");
	assert.equal(real.rival, "Wesker");
	assert.equal(real.mapa, "stages/uno.def");
	assert.equal(real.nivel, 5);
	const jjk = uni("Jujutsu Kaisen");
	const sinMapa = ST.planPelea(jjk, jjk.etapas[0].peleas[0], { stages, stageInfo: info });
	assert.equal(sinMapa.mapa, ST.GENERICO);
	assert.equal(sinMapa.tierForzado, null);
});

test("planPelea: con varios mapas en el universo, cada misión rota y siempre da el mismo", () => {
	const info = { "stages/a.def": { serie: "Resident Evil" }, "stages/b.def": { serie: "Resident Evil" }, "stages/c.def": { serie: "Resident Evil" }, "stages/stage0-720.def": {} };
	const stages = Object.keys(info);
	const re = uni("Resident Evil");
	const base = re.etapas[0].peleas[0];
	const peleas = ["m1", "m2", "m3", "m4", "m5", "m6", "m7", "m8"].map((key) => ({ ...base, key }));
	const usados = new Set(peleas.map((p) => ST.planPelea(re, p, { stages, stageInfo: info }).mapa));
	assert.ok(usados.size > 1, "las misiones no usan todas el mismo mapa");
	for (const m of usados) assert.ok(["stages/a.def", "stages/b.def", "stages/c.def"].includes(m));
	for (const p of peleas) assert.equal(ST.planPelea(re, p, { stages, stageInfo: info }).mapa, ST.planPelea(re, p, { stages: stages.slice().reverse().sort(), stageInfo: info, coop: true }).mapa);
});

test("argv del motor: solo, en equipo y con tier forzado", () => {
	const plan = { rival: "Wesker", mapa: "stages/x.def", tierForzado: "5", nivel: 4 };
	assert.deepEqual(ST.argvPelea(plan, { yo: "Vegeta" }), ["-p1", "Vegeta", "-p2", "Wesker", "-p2.ai", "4", "-s", "stages/x.def", "-tier2", "5"]);
	const eq = ST.argvPelea({ ...plan, tierForzado: null }, { yo: "Vegeta", amigo: "Goku" });
	assert.ok(eq.includes("-p3") && eq.includes("Goku") && !eq.includes("-tier2"));
	assert.equal(eq[eq.indexOf("-coophist") + 1], "1", "con amigo: poder propio y el equipo sigue si cae uno");
	assert.ok(!ST.argvPelea(plan, { yo: "Vegeta" }).includes("-coophist"), "solo: sin esa opción");
});

test("textos: distintos según personaje y universo; mencionan lo pedido", () => {
	const jjk = uni("Jujutsu Kaisen");
	const gojo = jjk.etapas[0].peleas[0];
	const t = ST.textoIntro(jjk, gojo, chars, data);
	assert.equal(t.universo, "JUJUTSU KAISEN");
	assert.equal(t.objetivo, "LIBERAR A GOJO");
	assert.match(t.recompensa, /GOJO.*TIER S/);
	assert.match(t.cuerpo, /Anti-Spiral/);
	const sukuna = ST.textoIntro(jjk, jjk.etapas[2].peleas[0], chars, data);
	assert.notEqual(t.cuerpo, sukuna.cuerpo);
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
	assert.deepEqual(u.etapas.map((e) => e.tier), ["5", "4"]);
	assert.equal(u.etapas[1].peleas[0].rival, "Nuevo4");
});

test("historia: solo se puede usar un personaje de tier igual o menor que el rival", () => {
	assert.equal(ST.puedeContra({ tier: "5" }, "5"), true);
	assert.equal(ST.puedeContra({ tier: "5" }, "S"), true);
	assert.equal(ST.puedeContra({ tier: "3" }, "3"), true);
	assert.equal(ST.puedeContra({ tier: "2" }, "3"), false);
	assert.equal(ST.puedeContra({ tier: "S" }, "1"), false);
	assert.equal(ST.puedeContra({ tier: "1" }, "S"), true);
	// con transformaciones cuenta el tier más alto que alcanza
	assert.equal(ST.puedeContra({ tier: "3", formas: [{ tier: "2" }] }, "3"), false);
	assert.equal(ST.puedeContra({ tier: "3", formas: [{ tier: "2" }, { tier: "1" }] }, "2"), false);
	assert.equal(ST.puedeContra({ tier: "3", formas: [{ tier: "2" }] }, "2"), true);
	assert.equal(ST.tierMaximo({ tier: "4", formas: [{ tier: "3" }, { tier: "2" }] }), "2");
	assert.equal(ST.tierMaximo({ tier: "4" }), "4");
});

test("cada personaje del catálogo está ubicado en la cronología de su anime (sin repetidos)", () => {
	const roster = JSON.parse(fs.readFileSync(new URL("../../web/roster.json", import.meta.url), "utf8"));
	const porSerie = new Map();
	for (const c of roster.chars) if (c.serie && c.tier) porSerie.set(c.serie, [...(porSerie.get(c.serie) || []), c.id]);
	for (const [serie, ids] of porSerie) {
		const cron = (data.universos[serie] || {}).cronologia || [];
		assert.equal(new Set(cron).size, cron.length, "repetidos en la cronología de " + serie);
		assert.deepEqual([...cron].sort(), [...ids].sort(), "cronología de " + serie + ": faltan o sobran personajes (ubicalos por su primera aparición en el anime)");
	}
});
