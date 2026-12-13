// Prueba de extremo a extremo del lobby con clientes independientes (Chromium y Firefox)
// contra el sitio publicado. Uso: BASE_URL=https://mugen-online.web.app node lobby.e2e.mjs
import { chromium, firefox } from "playwright";
import assert from "node:assert/strict";
import { mkdirSync } from "node:fs";
import { abrirMapa } from "./mapas.mjs";
import { mostrarChar } from "./personajes.mjs";

// El menú ahora tiene JUGAR (historia, arcade, torneo, práctica, sala) y dentro de SALA: crear / unirse.
async function go(p, ...ids) {
	for (const i of ids) await (p.id ? p.id(i) : p.getByTestId(i)).click({ timeout: T });
}

mkdirSync("shots", { recursive: true });
const shot = (c, n) => c.page.screenshot({ path: `shots/${n}.png` }).catch(() => {});

const BASE = process.env.BASE_URL || "https://mugen-online.web.app";
const T = 20000;
const browsers = { chromium: await chromium.launch(), firefox: await firefox.launch() };
const errors = [];
const all = [];
let step = 0;
const log = (m) => console.log(`[${++step}] ${m}`);

async function client(name, engine, opts = {}) {
	const ctx = await browsers[engine].newContext(); // contexto aislado = jugador/sesión independiente
	const page = await ctx.newPage();
	page.on("pageerror", (e) => errors.push(`${name}: pageerror ${e.name} ${e.message} ${e.stack || ""}`));
	page.on("console", (m) => { if (m.type() === "error" && !/favicon|ikemen/i.test(m.text())) errors.push(`${name}: ${m.text()}`); });
	await page.goto(BASE + (BASE.includes("?") ? "&" : "?") + "sinmotor=1&sinpaginas=1"); // el combate con motores se prueba en netplay2v2.e2e
	await page.getByTestId("profile-name").fill(name, { timeout: T });
	await page.getByTestId("profile-save").click();
	await page.getByTestId("menu-jugar").waitFor({ timeout: T });
	if (!opts.bloqueados) await page.evaluate(() => window.__mugenE2E.desbloquearTodo()); // la historia bloquea personajes; el lobby se prueba con todos
	const c = { name, ctx, page, id: (s) => page.getByTestId(s) };
	all.push(c);
	return c;
}
const textOf = (c, id) => c.id(id).innerText({ timeout: T });
async function expectText(c, id, re) {
	await c.page.waitForFunction(([id, src, flags]) => { const el = document.querySelector(`[data-testid="${id}"]`); return el && new RegExp(src, flags).test(el.innerText); }, [id, re.source, re.flags], { timeout: T + 60000 });
}
async function join(c, code) {
	await go(c, "menu-jugar", "menu-sala", "menu-join");
	await c.id("join-code").fill(code);
	await c.id("join-submit").click();
}
async function errorIs(c, re) { await expectText(c, "error", re); }

try {
	const [p1, p2] = await Promise.all([client("Ana", "chromium"), client("Beto", "chromium")]);
	const [p3, p4] = await Promise.all([client("Caro", "firefox"), client("Dani", "firefox")]);
	log("4 clientes con sesión propia (2 Chromium, 2 Firefox)");

	// Código inválido / inexistente
	await join(p4, "12");
	await errorIs(p4, /inválido/);
	await p4.id("join-code").fill("MGN-1111");
	await p4.id("join-submit").click();
	await errorIs(p4, /no existe/);
	await p4.page.getByText("Volver").first().click();
	log("errores de código inválido e inexistente");

	// Crear sala 2v2 y unirse por código
	await go(p1, "menu-jugar", "menu-sala", "menu-create");
	await p1.id("create-2v2").click();
	const code = (await textOf(p1, "room-code")).trim();
	assert.match(code, /^MGN-[0-9A-Z]{4}$/);
	log(`sala creada ${code}`);
	for (const p of [p2, p3, p4]) { await join(p, code); await expectText(p, "room-code", new RegExp(code)); }
	for (const p of [p1, p2, p3, p4]) await p.page.waitForFunction((names) => names.every((n) => [...document.querySelectorAll('[data-testid$="-name"]')].some((e) => e.innerText === n)), ["Ana", "Beto", "Caro", "Dani"], { timeout: T });
	const slots = {};
	for (const s of ["0", "1", "2", "3"]) slots[s] = await textOf(p1, `slot-${s}-name`);
	assert.equal(new Set(Object.values(slots)).size, 4, "puestos únicos");
	assert.equal(slots["0"], "Ana");
	await expectText(p3, "slot-0-host", /ANFITRIÓN/);
	await shot(p3, "lobby-2v2-firefox");
	log(`los 4 ven el mismo lobby: azul=${slots[0]},${slots[1]} rojo=${slots[2]},${slots[3]}`);

	// Un 5º jugador no entra (sala llena)
	const p5 = await client("Eli", "chromium");
	await join(p5, code);
	await errorIs(p5, /llena/);
	log("5º jugador rechazado: sala llena");

	// Sin anfitrión no se cambia el modo; 1v1 imposible con 4
	assert.equal(await p2.id("mode-1v1").isDisabled(), true);
	await p1.id("mode-1v1").click();
	await errorIs(p1, /máximo 2/);
	log("cambio de modo validado");

	// Listos
	assert.equal(await p1.id("start").isDisabled(), true);
	for (const p of [p1, p2, p3, p4]) {
		await p.id("ready").click();
		const s = await p.page.locator(".mo-slot.mine").getAttribute("data-testid");
		await expectText(p, `${s}-ready`, /^LISTO/);
	}
	for (const s of ["0", "1", "2", "3"]) await expectText(p4, `slot-${s}-ready`, /^LISTO/);
	await p1.page.waitForFunction(() => !document.querySelector('[data-testid="start"]').disabled, null, { timeout: T });
	log("todos listos → INICIAR habilitado");

	await p1.id("start").click();
	for (const p of [p1, p2, p3, p4]) await mostrarChar(p.page, "GojoShinjuku");
	await shot(p2, "seleccion");
	log("selección de personaje sincronizada en los 4");

	// Sala en partida: no se puede entrar
	await p5.id("join-code").fill(code);
	await p5.id("join-submit").click();
	await errorIs(p5, /en partida/);
	log("unirse a sala en partida: rechazado");

	for (const p of [p1, p2, p3, p4]) await (await mostrarChar(p.page, "GojoShinjuku")).click();
	// Selector: ficha con nombre, tier, vida, ataque, defensa e imagen (valores de roster.json ← tiers.json)
	{
		await p1.page.waitForFunction(() => { const i = document.querySelector('[data-testid="char-card"] img'); return i && i.complete && i.naturalWidth > 0; }, null, { timeout: T }).catch(() => {});
		const card = await p1.page.evaluate(async () => {
			const r = await (await fetch("roster.json", { cache: "no-store" })).json();
			const c = r.chars.find((x) => x.id === "GojoShinjuku");
			const q = (s) => document.querySelector(`[data-testid="${s}"]`);
			const img = document.querySelector('[data-testid="char-card"] img');
			return { c, vida: q("stat-vida")?.innerText, ataque: q("stat-ataque")?.innerText, defensa: q("stat-defensa")?.innerText, tier: q("tier-GojoShinjuku")?.innerText, img: img ? img.naturalWidth : 0, txt: q("char-card")?.innerText };
		});
		log(`ficha del selector: ${JSON.stringify(card.txt)} (imagen ${card.img}px)`);
		if (!card.c || !card.vida?.includes(String(card.c.vida)) || !card.ataque?.includes(String(card.c.ataque)) || !card.defensa?.includes(String(card.c.defensa))) throw new Error("la ficha del selector no muestra las estadísticas del personaje");
		if (!card.img) throw new Error("la ficha del selector no muestra la imagen del personaje");
		if (!card.tier) throw new Error("la ficha del selector no muestra el indicador de tier");
		const roger = await p1.page.evaluate(() => document.querySelector('[data-testid="tier-Roger"]')?.innerText || "");
		if (!/1/.test(roger)) throw new Error(`Roger no aparece en el selector con Tier 1 ("${roger}")`);
		log(`Roger en el selector: ${roger.replace(/\s+/g, " ")}`);
	}
	await p1.page.waitForFunction(() => !document.querySelector('[data-testid="fight"]').disabled, null, { timeout: T });
	for (const s of ["0", "1", "2", "3"]) await expectText(p2, `pick-${s}`, /Gojo/);
	await p1.id("fight").click();
	// 1) Votación de mapa: todos ven los votos de todos (usa los mapas del roster, sean 1 o más)
	const ros = await (await fetch(`${BASE}/roster.json?${Date.now()}`)).json();
	const MS = ros.stages, mid = (st) => "stage-" + st.replace(/^stages\/|\.def$/g, ""), vid = (st) => "voters-" + st.replace(/^stages\/|\.def$/g, "");
	const mA = MS[0], mB = MS[1] || MS[0], mC = MS[2] || MS[0];
	const nom = (st) => ros.stageInfo?.[st]?.name || st;
	for (const p of [p1, p2, p3, p4]) await p.id("vote").waitFor({ timeout: T });
	// los mapas de una serie (2 o más) van en una sola tarjeta "N mapas": se cuentan sueltos + los de cada serie
	const nMapas = await p2.page.evaluate(() => document.querySelectorAll('[data-testid^="stage-"]').length + [...document.querySelectorAll(".mo-sgrp .mo-count")].reduce((a, e) => a + (parseInt(e.textContent) || 0), 0));
	if (nMapas !== MS.length) throw new Error(`la votación muestra ${nMapas} mapas (el roster tiene ${MS.length})`);
	const sinImg = await p2.page.evaluate(() => [...document.querySelectorAll(".mo-stage")].filter((c) => !c.querySelector("img")?.getAttribute("src")).length);
	if (sinImg) throw new Error(`${sinImg} mapas sin imagen en la votación`);
	await shot(p2, "votacion");
	const votar = async (p, st) => { await abrirMapa(p.page, ros, st); await p.id(mid(st)).click(); };
	await votar(p1, mA); await votar(p2, mB); await votar(p3, mA);
	const nA = mA === mB ? 3 : 2;
	await abrirMapa(p4.page, ros, mA);
	await p4.page.waitForFunction(([a, n]) => document.querySelector(`[data-testid="${a}"]`)?.children.length === n, [vid(mA), nA], { timeout: T });
	await p1.page.waitForTimeout(1500);
	if (await p1.id("draw").count()) throw new Error("se sorteó antes de que votaran los 4");
	log("votación: los 4 ven los votos de todos; no sortea hasta que votan todos");
	await votar(p4, mC);
	// 2) Sorteo (pantalla aparte, sin la selección de mapas)
	for (const p of [p1, p2, p3, p4]) await p.id("draw").waitFor({ timeout: T });
	if (await p1.id("vote").count()) throw new Error("la votación sigue visible durante el sorteo");
	await shot(p3, "sorteo");
	const ganadores = await Promise.all([p1, p2, p3, p4].map(async (p) => {
		const h = await p.page.waitForFunction(() => { const e = document.querySelector('[data-testid="draw-result"]'); return e && e.dataset.done === "1" ? e.innerText : false; }, null, { timeout: T, polling: 50 });
		return h.jsonValue();
	}));
	const votados = [...new Set([mA, mB, mC])].map((st) => "MAPA ELEGIDO: " + nom(st));
	if (!votados.includes(ganadores[0])) throw new Error(`el sorteo eligió un mapa que nadie votó: ${ganadores[0]}`);
	if (new Set(ganadores).size !== 1) throw new Error(`los 4 no ven el mismo ganador: ${ganadores.join(" | ")}`);
	log(`sorteo: ${ganadores[0]} (el mismo en los 4)`);
	// 3) Carga de la partida: barra, pasos y estado de cada jugador
	for (const p of [p1, p2, p3, p4]) await p.id("loading").waitFor({ timeout: T });
	const mapaCarga = await textOf(p2, "load-map");
	if (!ganadores[0].endsWith(mapaCarga)) throw new Error(`la carga muestra otro mapa (${mapaCarga})`);
	for (const p of [p1, p2, p3, p4]) await p.page.waitForFunction(() => /Conectados los 4/.test(document.querySelector('[data-testid="netplay-status"]')?.innerText || ""), null, { timeout: 60000 });
	for (const p of [p1, p2, p3, p4]) await p.page.waitForFunction(() => document.querySelector('[data-testid="load-pct"]')?.innerText === "100%" && [0, 1, 2, 3].every((s) => /Listo/.test(document.querySelector(`[data-testid="loader-${s}"]`)?.innerText || "")), null, { timeout: 180000 });
	log("barra de carga al 100% con los 4 jugadores en 'Listo'");
	await shot(p4, "partida-preparada");
	log("partida 2vs2 preparada: los 4 navegadores conectados por WebRTC (anfitrión con cada invitado)");

	await p1.id("back-lobby").click();
	for (const p of [p1, p2, p3, p4]) await expectText(p, "room-code", new RegExp(code));
	for (const s of ["0", "1", "2", "3"]) await expectText(p3, `slot-${s}-ready`, /NO LISTO/);
	log("vuelta al lobby conservando la sala, listos reiniciados");

	// Amigos: solicitud, aceptar, invitar
	await p5.page.getByText("Volver").first().click();
	// Novedades: el menú abre la pantalla y lista las actualizaciones con su fecha
	{
		const pg = p5.page;
		await p5.id("menu-novedades").click({ timeout: T });
		await pg.locator('[data-testid="news-item"]').first().waitFor({ timeout: T });
		const n = await pg.locator('[data-testid="news-item"]').count();
		const f = await pg.locator(".mo-news-date").first().innerText();
		if (n < 1 || !/^\d{1,2} [a-z]{3} \d{4} · \d\d:\d\d$/.test(f)) throw new Error(`novedades: ${n} entradas, fecha "${f}"`);
		// el botón Volver también está arriba de la pantalla
		if (await pg.locator('[data-testid="back-top"]').count() !== 1) throw new Error("falta el botón Volver de arriba en Novedades");
		await pg.locator('[data-testid="back-top"]').click();
		log(`novedades: ${n} entradas, la primera del ${f}`);
	}
	// Grupos de personajes (mismo personaje, varias versiones): una tarjeta "N personajes" que abre el panel
	{
		const pg = p5.page;
		const [a, b] = await pg.evaluate(() => { const c = window.__mugenLobby.roster.chars; c[0].grupo = "GrupoPrueba"; c[1].grupo = "GrupoPrueba"; return [c[0].id, c[1].id]; });
		await go(p5, "menu-jugar", "menu-practice");
		await p5.id("practice").waitFor({ timeout: T });
		if (await pg.locator('[data-testid="pr-char-' + a + '"]').count() !== 0) throw new Error("grupo: los miembros no deben verse sueltos");
		const tarjeta = pg.locator('[data-testid="pr-char-grupo-GrupoPrueba"]');
		if (!/2 personajes/.test(await tarjeta.innerText())) throw new Error("grupo: falta el contador '2 personajes'");
		await tarjeta.click();
		await p5.id("grp-panel").waitFor({ timeout: T });
		await p5.id("pr-char-" + b).click(); // elige la versión: vuelve al selector
		if (await pg.locator('[data-testid="grp-panel"]').count() !== 0) throw new Error("grupo: el panel debe cerrarse al elegir");
		if (!(await pg.locator('[data-testid="pr-char-grupo-GrupoPrueba"]').getAttribute("class")).includes("on")) throw new Error("grupo: la tarjeta debe quedar marcada");
		await pg.locator('[data-testid="pr-char-grupo-GrupoPrueba"]').click();
		await p5.id("grp-close").click();
		if (await pg.locator('[data-testid="grp-panel"]').count() !== 0) throw new Error("grupo: Volver al selector no cerró el panel");
		await pg.evaluate(() => { for (const c of window.__mugenLobby.roster.chars) delete c.grupo; });
		await pg.locator('[data-act="pr-step"][data-id="me"]').click(); // deja Práctica como estaba para el resto de la prueba
		await pg.locator('[data-testid="back-top"]').click();
		log("grupos de personajes: tarjeta con contador, panel de versiones y selección OK");
	}
	// Práctica: elegir personaje, rival y modo; con ?sinmotor solo se verifica la línea de comandos
	{
		const pg = p5.page;
		await go(p5, "menu-jugar", "menu-practice");
		await p5.id("practice").waitFor({ timeout: T });
		const ids = await pg.$$eval('[data-testid^="pr-char-"]', (els) => els.map((e) => e.dataset.testid.slice(8)));
		if (ids.length < 2) throw new Error("práctica: roster vacío");
		await p5.id("pr-char-" + ids[1]).click();
		await p5.id("pr-char-" + ids[0]).click(); // pasa automáticamente a elegir rival
		await p5.id("pr-lvl-6").click();
		await p5.id("pr-start").click();
		let argv = await pg.waitForFunction(() => window.__mugenPracticeArgv, null, { timeout: T }).then((h) => h.jsonValue());
		if (argv.join(" ").indexOf(`-p1 ${ids[1]} -p2 ${ids[0]} -p2.ai 6 -s `) !== 0) throw new Error("práctica CPU: argv " + argv.join(" "));
		await pg.evaluate(() => { delete window.__mugenPracticeArgv; });
		// Mapa elegible en la práctica: el último de la lista llega al motor con -s
		const rosP = await (await fetch(`${BASE}/roster.json?${Date.now()}`)).json();
		const ultimo = rosP.stages[rosP.stages.length - 1];
		await abrirMapa(pg, rosP, ultimo, "pr-");
		await p5.id("pr-stage-" + ultimo.replace(/^stages\/|\.def$/g, "")).click();
		await p5.id("pr-dummy").click();
		await p5.id("pr-start").click();
		argv = await pg.waitForFunction(() => window.__mugenPracticeArgv, null, { timeout: T }).then((h) => h.jsonValue());
		if (!argv.join(" ").includes("-p2.ai 0")) throw new Error("práctica muñeco: argv " + argv.join(" "));
		if (!argv.join(" ").endsWith("-s " + ultimo)) throw new Error("práctica: mapa elegido no llegó al motor: " + argv.join(" "));
		console.log("OK práctica:", argv.join(" "));
		await pg.getByText("Volver").first().click();
	}
	// Torneo: cuadro de 8, avance por rondas, derrota, campeón y guardado (sin motor: ?sinmotor)
	{
		const pg = p5.page;
		await go(p5, "menu-jugar", "menu-torneo");
		await p5.id("torneo-hub").waitFor({ timeout: T });
		await p5.id("tr-new").click();
		await p5.id("torneo-sel").waitFor({ timeout: T });
		const ids = await pg.$$eval('[data-testid^="tr-char-"]', (els) => els.map((e) => e.dataset.testid.slice(8)));
		await p5.id("tr-char-" + ids[0]).click();
		await p5.id("tr-create").click();
		await p5.id("cuadro").waitFor({ timeout: T });
		const nPart = await pg.$$eval(".mo-br-col:first-child .mo-br-p", (e) => e.length);
		if (nPart !== 8) throw new Error("el cuadro debe tener 8 participantes en la primera ronda, hay " + nPart);
		const cols = await pg.$$eval(".mo-br-col h4", (e) => e.map((x) => x.innerText.trim()));
		if (cols.join("|") !== "CUARTOS DE FINAL|SEMIFINAL|FINAL") throw new Error("rondas: " + cols.join("|"));
		await expectText(p5, "tr-next", /próximo rival/i);
		// El cuadro queda guardado: recargar y continuar
		await pg.reload();
		await go(p5, "menu-jugar", "menu-torneo");
		await p5.id("tr-continue").click({ timeout: T });
		await p5.id("cuadro").waitFor({ timeout: T });
		const sig = await pg.evaluate(() => JSON.stringify(window.__mugenLobby.tr.part.map((p) => p.id)));
		// Pelea 1: argv con IA por tier; se gana y se avanza
		await p5.id("tr-fight").click();
		const argv = await pg.waitForFunction(() => window.__mugenTorneoArgv, null, { timeout: T }).then((h) => h.jsonValue());
		if (!/^-p1 \S+ -p2 \S+ -p2\.ai 4 -s /.test(argv.join(" "))) throw new Error("torneo argv: " + argv.join(" "));
		await pg.evaluate(() => window.__mugenTorneoAplicar(true));
		await expectText(p5, "tr-msg", /Ganaste contra/i);
		const rondaTxt = await textOf(p5, "tr-next");
		if (!/SEMIFINAL/.test(rondaTxt)) throw new Error("tras ganar debe tocar la semifinal: " + rondaTxt);
		if (await pg.evaluate(() => JSON.stringify(window.__mugenLobby.tr.part.map((p) => p.id))) !== sig) throw new Error("el cuadro cambió a mitad del torneo");
		await pg.evaluate(() => window.__mugenTorneoAplicar(true));
		await expectText(p5, "tr-next", /FINAL/);
		await pg.evaluate(() => window.__mugenTorneoAplicar(true));
		await p5.id("tr-champion").waitFor({ timeout: T });
		// Torneo nuevo: otra selección, y perder elimina
		await p5.id("tr-again").click();
		await p5.id("tr-char-" + ids[1]).click();
		await p5.id("tr-create").click();
		await p5.id("cuadro").waitFor({ timeout: T });
		await pg.evaluate(() => window.__mugenTorneoAplicar(false));
		await p5.id("tr-eliminated").waitFor({ timeout: T });
		await p5.id("tr-again").click();
		await p5.id("torneo-sel").waitFor({ timeout: T });
		console.log("OK torneo: cuadro de 8, avance, campeón, derrota y guardado");
		await pg.getByText("Volver").first().click();
		await p5.id("torneo-hub").waitFor({ timeout: T });
		await pg.getByText("Volver").first().click();
	}
	// Arcade en solitario: escalera de 10 peldaños (tier 5 → S), línea de comandos, avance y vidas (sin motor)
	{
		const a = await client("Ari", "chromium");
		await go(a, "menu-jugar", "menu-arcade");
		await a.id("arcade-hub").waitFor({ timeout: T });
		await a.id("ar-solo").click();
		await a.id("arcade-solo").waitFor({ timeout: T });
		for (let i = 1; i <= 10; i++) await a.id("ar-step-" + i).waitFor({ timeout: T });
		const esc = await a.page.evaluate(() => {
			const e = JSON.parse(localStorage.getItem("mugen.arcade"));
			return fetch("roster.json", { cache: "no-store" }).then((r) => r.json()).then((ro) => ({ e, tiers: e.rivales.map((id) => (ro.chars.find((c) => c.id === id) || {}).tier) }));
		});
		const ord = { 5: 0, 4: 1, 3: 2, 2: 3, 1: 4, S: 5 };
		assert.equal(esc.tiers[9], "S", "el jefe final es tier S");
		for (let i = 1; i < 10; i++) assert.ok(ord[esc.tiers[i]] >= ord[esc.tiers[i - 1]], "la escalera sube: " + esc.tiers);
		assert.equal(esc.tiers[0], "5");
		assert.ok(!esc.e.rivales.includes(esc.e.char), "no se enfrenta a su propio personaje");
		await a.id("ar-fight").click();
		const argv = await a.page.waitForFunction(() => window.__mugenArcadeArgv, null, { timeout: T }).then((h) => h.jsonValue());
		assert.deepEqual(argv.slice(0, 2), ["-p1", esc.e.char]);
		assert.equal(argv[3], esc.e.rivales[0]);
		assert.equal(argv[4], "-p2.ai");
		await a.page.evaluate(() => window.__mugenArcadeAplicar(0));
		await expectText(a, "ar-msg", /Ganaste el peldaño 1/);
		await a.page.evaluate(() => window.__mugenArcadeAplicar(1));
		await expectText(a, "ar-msg", /Te quedan 2 vidas/);
		await a.page.evaluate(() => { window.__mugenArcadeAplicar(1); window.__mugenArcadeAplicar(1); });
		await a.id("ar-fin").waitFor({ timeout: T });
		await a.page.reload();
		await go(a, "menu-jugar", "menu-arcade");
		await a.id("ar-continue").click({ timeout: T });
		await a.id("ar-fin").waitFor({ timeout: T });
		log("arcade solo: escalera 5→S, comando de pelea, avance, vidas y guardado");
		await a.ctx.close();
	}

	// Arcade con un amigo: sala marcada, los dos pasan a pelear contra un solo enemigo (sin motor)
	{
		const [f, g] = await Promise.all([client("Fer", "chromium"), client("Gus", "firefox")]);
		await go(f, "menu-jugar", "menu-arcade");
		await f.id("ar-coop").click({ timeout: T });
		await f.id("arcade-sala").waitFor({ timeout: T });
		const code = (await textOf(f, "room-code")).trim();
		await expectText(f, "ar-espera", /Esperando a tu amigo/);
		await join(g, code);
		await g.id("arcade-sala").waitFor({ timeout: T });
		await f.page.waitForFunction(() => { const b = document.querySelector('[data-testid="ar-room-start"]'); return b && !b.disabled; }, null, { timeout: T });
		await f.id("ar-room-start").click();
		for (const c of [f, g]) for (let i = 1; i <= 10; i++) await c.id("ar-step-" + i).waitFor({ timeout: T });
		await f.page.waitForFunction(() => { const b = document.querySelector('[data-testid="ar-combatir"]'); return b && !b.disabled; }, null, { timeout: T + 30000 });
		await f.id("ar-combatir").click();
		for (const c of [f, g]) await c.id("loading").waitFor({ timeout: 90000 });
		log("arcade con amigo: ambos en la pantalla de carga del peldaño 1");
		await f.id("back-lobby").click();
		for (const c of [f, g]) await c.id("arcade-sala").waitFor({ timeout: T });
		await g.id("leave").click();
		await f.page.waitForTimeout(2500); // que el servidor termine de procesar la salida de Gus antes de que salga Fer
		await f.id("leave").click();
		await f.id("menu-jugar").waitFor({ timeout: T });
		log("arcade con amigo: vuelve a la sala y se sale");
		await f.ctx.close(); await g.ctx.close();
	}

	// Torneo con amigos: crear, unirse por código, iniciar, pelear contra la IA y resolver el cuadro (sin motor)
	{
		const [f, g] = await Promise.all([client("Fer", "chromium"), client("Gus", "firefox")]);
		await go(f, "menu-jugar", "menu-torneo");
		await f.id("tn-new").click();
		await f.id("tn-sala").waitFor({ timeout: T });
		const tcode = (await textOf(f, "tn-code")).trim();
		assert.match(tcode, /^TRN-[0-9A-Z]{4}$/);
		await expectText(f, "tn-blockers", /Falta al menos un amigo/);
		await go(g, "menu-jugar", "menu-torneo");
		await g.id("tn-join-code").fill(tcode);
		await g.id("tn-join").click();
		await g.id("tn-sala").waitFor({ timeout: T });
		for (const p of [f, g]) await p.page.waitForFunction(() => document.querySelectorAll('[data-testid="tn-player"]').length === 2, null, { timeout: T });
		const ids = await f.page.$$eval('[data-testid^="tn-char-"]', (els) => els.map((e) => e.dataset.testid.slice(8)));
		await f.id("tn-char-" + ids[0]).click();
		await g.id("tn-char-" + ids[1]).click();
		await f.page.waitForFunction(() => { const b = document.querySelector('[data-testid="tn-start"]'); return b && !b.disabled; }, null, { timeout: T });
		await f.id("tn-start").click();
		for (const p of [f, g]) await p.id("tn-cuadro").waitFor({ timeout: T });
		for (const p of [f, g]) {
			const n = await p.page.$$eval(".mo-br-col:first-child .mo-br-p", (e) => e.length);
			if (n !== 8) throw new Error("torneo con amigos: el cuadro debe tener 8 participantes, hay " + n);
		}
		log(`torneo con amigos ${tcode}: 2 jugadores, cuadro de 8 igual para los dos`);
		// Combate contra la computadora: argv del motor (si le tocó un humano, se resuelve más abajo)
		for (const p of [f, g]) {
			const btn = p.id("tn-fight");
			if (await btn.count() && /^PELEAR$/.test((await btn.innerText()).trim())) {
				await btn.click();
				const argv = await p.page.waitForFunction(() => window.__mugenTorneoArgv, null, { timeout: T }).then((h) => h.jsonValue());
				if (!/^-p1 \S+ -p2 \S+ -p2\.ai 4 -s /.test(argv.join(" "))) throw new Error("torneo con amigos argv: " + argv.join(" "));
			}
		}
		// El anfitrión da por ganador a alguien en cada combate pendiente hasta que haya campeón
		for (let i = 0; i < 12 && !(await f.id("tn-champion").count()); i++) {
			const w = f.page.locator('[data-act="tn-win"]').first();
			await w.waitFor({ timeout: T });
			const antes = await f.page.evaluate(() => JSON.stringify(window.__mugenLobby.tn.cuadro));
			// el clic se ignora si la acción anterior sigue confirmándose en el servidor: se reintenta
			let cambio = false;
			for (let k = 0; k < 4 && !cambio; k++) {
				await f.page.locator('[data-act="tn-win"]').first().click();
				cambio = await f.page.waitForFunction((a) => JSON.stringify(window.__mugenLobby.tn.cuadro) !== a, antes, { timeout: 6000 }).then(() => true, () => false);
			}
			if (!cambio) throw new Error("torneo con amigos: el cuadro no avanzó tras dar por ganador a alguien");
		}
		for (const p of [f, g]) await p.id("tn-champion").waitFor({ timeout: T });
		log("torneo con amigos: el cuadro avanzó hasta el campeón y lo ven los dos");
		await g.id("tn-leave").click();
		await g.id("torneo-hub").waitFor({ timeout: T });
		await f.id("tn-leave").click();
		await f.id("torneo-hub").waitFor({ timeout: T });
	}
	// Controles: reasignar una tecla, que quede guardada tras recargar, intercambio y restaurar
	{
		const pg = p5.page;
		await p5.id("menu-settings").click();
		await p5.id("settings-controls").click();
		await expectText(p5, "key-a", /^Z$/);
		await p5.id("key-a").click();
		await expectText(p5, "key-a", /Apretá/);
		await pg.keyboard.press("m");
		await expectText(p5, "key-a", /^M$/);
		await p5.id("key-b").click();
		await pg.keyboard.press("m"); // M ya era de A → se intercambian
		await expectText(p5, "key-b", /^M$/);
		await expectText(p5, "key-a", /^X$/);
		await p5.id("key-c").click();
		await pg.keyboard.press("Escape"); // cancelar
		await expectText(p5, "key-c", /^C$/);
		await pg.reload();
		await p5.id("menu-settings").click({ timeout: T });
		await p5.id("settings-controls").click();
		await expectText(p5, "key-b", /^M$/);
		const argv = await pg.evaluate(() => window.__mugenTeclas.argv().join(" "));
		if (!/-teclas1 .*b=KeyM/.test(argv) || !/a=KeyX/.test(argv)) throw new Error("argumentos del motor sin las teclas elegidas: " + argv);
		await p5.id("ctl-reset").click();
		await expectText(p5, "key-b", /^X$/);
		await shot(p5, "controles");
		await p5.id("ctl-done").click();
		await p5.page.getByText("Volver").first().click();
		await p5.id("menu-friends").waitFor({ timeout: T });
		log("controles: reasignar, intercambiar, cancelar, persistir tras recargar y restaurar");
		// menú simplificado: JUGAR agrupa los modos y SALA
		const cards = await pg.evaluate(() => [...document.querySelectorAll(".mo-cards .mo-card b")].map((b) => b.innerText.trim()));
		if (cards.join("|") !== "JUGAR|AMIGOS|NOVEDADES|CONFIGURACIÓN") throw new Error("menú inesperado: " + cards.join(", "));
		await go(p5, "menu-jugar");
		const modos = await pg.evaluate(() => [...document.querySelectorAll(".mo-cards .mo-card b")].map((b) => b.innerText.trim()));
		if (modos.join("|") !== "HISTORIA|ARCADE|TORNEO|PRÁCTICA|SALA") throw new Error("JUGAR inesperado: " + modos.join(", "));
		await go(p5, "menu-sala");
		const sala = await pg.evaluate(() => [...document.querySelectorAll(".mo-cards .mo-card b")].map((b) => b.innerText.trim()));
		if (sala.join("|") !== "CREAR SALA|UNIRSE A SALA") throw new Error("SALA inesperado: " + sala.join(", "));
		await p5.page.getByText("Volver").first().click();
		await p5.page.getByText("Volver").first().click();
		await p5.id("menu-jugar").waitFor({ timeout: T });
		// sonido: deslizadores, silenciar/restaurar, persistir y restablecer
		await p5.id("menu-settings").click({ timeout: T });
		await p5.id("vol-music").fill("30");
		await p5.id("vol-sfx").fill("55");
		const A = () => pg.evaluate(() => window.__mugenAudio.get());
		let a = await A();
		if (a.music !== 30 || a.sfx !== 55) throw new Error("los deslizadores no cambian el volumen: " + JSON.stringify(a));
		await p5.id("vol-mute").check();
		a = await A();
		if (!a.muted || a.master + a.music + a.sfx + a.voice + a.ui + a.amb !== 0) throw new Error("Silenciar todo no silencia: " + JSON.stringify(a));
		await pg.reload();
		await p5.id("menu-settings").click({ timeout: T });
		if (!(await p5.id("vol-mute").isChecked())) throw new Error("el silencio no se guardó");
		await p5.id("vol-mute").uncheck();
		a = await A();
		if (a.muted || a.music !== 30 || a.sfx !== 55 || a.master !== 100) throw new Error("al quitar el silencio no vuelven los niveles: " + JSON.stringify(a));
		await shot(p5, "sonido");
		await p5.id("vol-reset").click();
		a = await A();
		if (a.master !== 100 || a.music !== 80 || a.sfx !== 100 || a.voice !== 100 || a.ui !== 80 || a.amb !== 80) throw new Error("restablecer no vuelve a los valores por defecto: " + JSON.stringify(a));
		await p5.page.getByText("Volver").first().click();
		await p5.id("menu-friends").waitFor({ timeout: T });
		log("menú sin JUGAR (4 opciones) y sonido: deslizadores, silenciar/restaurar, guardar y restablecer");
	}
	await p1.id("nav-friends").click();
	const fc1 = (await textOf(p1, "my-friend-code")).trim();
	await p5.id("menu-friends").click();
	await p5.id("friend-code").fill(fc1);
	await p5.id("friend-add").click();
	await p1.id("request-accept").click({ timeout: T });
	await p1.id("friend-row").waitFor({ timeout: T });
	await p5.id("friend-row").waitFor({ timeout: T });
	await expectText(p5, "friend-row", /Ana/);
	log("solicitud de amistad enviada y aceptada");
	await p1.id("friend-invite").click();
	await p5.id("invite-accept").click({ timeout: T });
	await errorIs(p5, /llena/); // la invitación lleva al lobby, pero la sala 2v2 está completa
	log("invitación recibida (sala llena → error claro)");

	// Desconexión del anfitrión → traspaso; luego remoción por inactividad
	await shot(p5, "amigos");
	await p1.ctx.close();
	await p2.page.waitForFunction(() => /desconectado/.test(document.querySelector('[data-testid="slot-0"]').innerText), null, { timeout: T + 30000 });
	log("los demás ven al anfitrión desconectado");
	await p2.page.waitForFunction(() => document.querySelector('[data-testid$="-host"]') && !document.querySelector('[data-testid="slot-0-host"]'), null, { timeout: 60000 });
	await shot(p2, "host-traspasado");
	log("anfitrión traspasado automáticamente");
	await p2.page.waitForFunction(() => /Libre/.test(document.querySelector('[data-testid="slot-0"]').innerText), null, { timeout: 120000 });
	log("jugador inactivo removido de la sala");

	for (const p of [p2, p3, p4]) await p.id("leave").click();
	await p5.id("friend-row").waitFor();
	log("salida de todos los jugadores");

	const relevant = errors.filter((e) => !/PERMISSION_DENIED.*presence|net::ERR/i.test(e));
	if (relevant.length) console.log("Errores de consola:\n" + relevant.join("\n"));
	console.log("E2E OK");
} catch (e) {
	console.error("E2E FALLÓ en el paso", step + 1, e);
	for (const b of Object.values(browsers)) for (const c of b.contexts()) for (const [i, pg] of c.pages().entries()) await pg.screenshot({ path: `shots/fallo-${b.browserType().name()}-${i}.png` }).catch(() => {});
	console.error(errors.join("\n"));
	for (const c of all) {
		const t = await c.page.evaluate(() => document.querySelector(".mo-main")?.innerText + " || ERROR: " + (document.querySelector('[data-testid="error"]')?.innerText || "-")).catch((x) => "n/a " + x.message);
		console.error(`--- ${c.name} ---\n${String(t).replace(/\n+/g, " | ")}`);
	}
	process.exitCode = 1;
} finally {
	for (const b of Object.values(browsers)) await b.close();
}
