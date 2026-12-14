// E2E de la historia (modo sin motor): bloqueo de personajes, Libro, viaje, misiones en orden, liberación y guardado.
// Uso: BASE_URL=https://mugen-online.pages.dev node historia.e2e.mjs
import { chromium } from "playwright";
import assert from "node:assert/strict";
import { mkdirSync } from "node:fs";
import { mostrarChar } from "./personajes.mjs";

mkdirSync("shots", { recursive: true });
const BASE = process.env.BASE_URL || "https://mugen-online.web.app";
const T = 20000;
let step = 0;
const log = (m) => console.log(`[${++step}] ${m}`);
const browser = await chromium.launch();
const errors = [];
try {
	const ctx = await browser.newContext();
	const page = await ctx.newPage();
	page.on("pageerror", (e) => errors.push(`pageerror ${e.message}`));
	const id = (s) => page.getByTestId(s);
	await page.goto(BASE + (BASE.includes("?") ? "&" : "?") + "sinmotor=1&sinpaginas=1");
	await id("profile-name").fill("Viajero", { timeout: T });
	await id("profile-save").click();
	await id("menu-jugar").waitFor({ timeout: T });

	// 1) cuenta nueva: solo tier 5 libres; el resto bloqueado en todos los selectores
	const estado = () => page.evaluate(() => { const S = window.__mugenLobby; return { libres: Object.keys(S.story.libres), hechos: Object.keys(S.story.hechos), t5: S.roster.chars.filter((c) => String(c.tier) === "5").map((c) => c.id), otros: S.roster.chars.filter((c) => c.tier && String(c.tier) !== "5").map((c) => c.id) }; });
	let e = await estado();
	assert.deepEqual(e.libres, [], "cuenta nueva sin liberaciones");
	assert.ok(e.t5.length >= 3 && e.otros.length >= 20);
	await id("menu-jugar").click(); await id("menu-practice").click(); await id("practice").waitFor({ timeout: T });
	for (const c of e.t5.filter((x) => x !== "Vegeta")) assert.ok(!/locked/.test(await (await mostrarChar(page, c, "pr-char-")).getAttribute("class")), "tier 5 libre: " + c);
	for (const c of e.otros.slice(0, 8)) assert.ok(/locked/.test(await (await mostrarChar(page, c, "pr-char-")).getAttribute("class")), "bloqueado: " + c);
	await (await mostrarChar(page, e.otros[0], "pr-char-")).click();
	await id("toast").waitFor({ timeout: T });
	assert.match(await id("toast").innerText(), /Desbloqueá este personaje derrotándolo en el modo Historia/);
	log("cuenta nueva: tier 5 libres, el resto con candado y mensaje");

	// 2) Libro del Multiverso: todos los universos del catálogo
	await id("back-top").click(); await id("menu-jugar").click(); await id("menu-historia").click(); await id("historia").waitFor({ timeout: T });
	if (await id("hist-intro-ok").count()) await id("hist-intro-ok").click();
	const unis = await page.evaluate(() => window.__mugenLobby.unis.map((u) => u.id));
	assert.ok(unis.length >= 16, "16 universos: " + unis.length);
	for (const u of unis) await id("hist-tab-" + u).waitFor({ timeout: T });
	log(`libro con ${unis.length} universos`);

	// 3) viajar a Jujutsu Kaisen: portal → introducción → elegir guerrero → combate
	const pelear = async (uni, esperarNombre) => {
		await id("hist-tab-" + uni).click();
		await id("hist-viajar").click();
		await id("hist-viaje").waitFor({ timeout: T });
		await id("hist-saltar").click();
		await id("hist-intro").waitFor({ timeout: T });
		assert.match(await id("hist-objetivo").innerText(), /OBJETIVO/);
		await id("hist-elegir").click();
		await (await mostrarChar(page, "Springtrap", "hist-war-")).click();
		await id("hist-confirmar").click();
		await id("hist-prep").waitFor({ timeout: T });
		assert.match(await id("hist-guerrero-nombre").innerText(), /Springtrap/);
		await id("hist-pelear").click();
		await page.waitForFunction(() => !!window.__mugenHistArgv, null, { timeout: T });
		const argv = await page.evaluate(() => { const a = window.__mugenHistArgv; window.__mugenHistArgv = null; return a; });
		return argv;
	};
	const ganar = async (w = 0) => { await page.evaluate((w) => window.__mugenHistAplicar(w), w); };
	let argv = await pelear("jujutsu-kaisen");
	assert.equal(argv[argv.indexOf("-p1") + 1], "Springtrap");
	const rival1 = argv[argv.indexOf("-p2") + 1];
	const T4 = ["MakiStardust", "Inumaki", "Megumi"], T3 = ["Jogo", "NaoyaZenin"], T2 = ["YukiTsukumo", "MeiMei", "Maki", "Itadori", "Mahito", "Nanami"], T1 = ["Sukuna", "Toji", "Yuta"];
	assert.ok(T4.includes(rival1), "sin tier 5, se arranca por el tier más bajo del universo (4): " + rival1);
	assert.equal(argv[argv.indexOf("-p2.ai") + 1], "4", "tier 4: IA del tier 4");
	assert.ok(!argv.includes("-tier2"), "los personajes reales pelean con su tier, sin cambios");
	log("viaje + introducción + guerrero + combate: arranca por el tier más bajo del universo (" + rival1 + ")");

	// 4) perder no avanza; ganar libera al enemigo real
	await ganar(1);
	await id("hist-res-derrota").waitFor({ timeout: T });
	e = await estado(); assert.deepEqual(e.hechos, []); assert.deepEqual(e.libres, []);
	await id("hist-volver-libro").click();
	await ganar(0);
	await id("hist-liberado").waitFor({ timeout: T });
	e = await estado();
	assert.deepEqual(e.libres, [rival1], "el personaje vencido queda liberado");
	log("derrota no avanza; al ganar se libera " + rival1);

	// 5) cada etapa tiene varios enemigos: hay que vencerlos a todos para abrir la siguiente (tier 3 -> 2 -> 1)
	const vistos = [rival1];
	const etapa = async (lista, ai, vistosYa) => {
		for (let n = vistosYa; n < lista.length; n++) {
			await id("hist-volver-libro").click();
			const av = await pelear("jujutsu-kaisen");
			const r = av[av.indexOf("-p2") + 1];
			assert.ok(lista.includes(r) && !vistos.includes(r), "enemigo de la etapa (" + lista.join("/") + "): " + r);
			assert.equal(av[av.indexOf("-p2.ai") + 1], ai);
			assert.ok(!av.includes("-tier2"));
			vistos.push(r);
			await ganar(0); await id("hist-liberado").waitFor({ timeout: T });
		}
	};
	await etapa(T4, "4", 1);
	await etapa(T3, "5", 0);
	await etapa(T2, "6", 0);
	await etapa(T1, "7", 0);
	e = await estado();
	const TODOS = [...T4, ...T3, ...T2, ...T1].sort();
	assert.deepEqual([...e.libres].sort(), TODOS);
	const rival = "Sukuna";
	log("etapas en orden; todos los enemigos quedan liberados");

	// 6) permanente: recargar y ver el personaje libre en el selector; otro universo conserva su propio progreso
	await page.reload();
	await id("menu-jugar").waitFor({ timeout: T });
	e = await estado();
	assert.deepEqual([...e.libres].sort(), TODOS);
	await id("menu-jugar").click(); await id("menu-practice").click();
	assert.ok(!/locked/.test(await (await mostrarChar(page, rival, "pr-char-")).getAttribute("class")), "liberado y disponible tras recargar");
	await id("back-top").click(); await id("menu-jugar").click(); await id("menu-historia").click();
	await id("hist-tab-bleach").click();
	assert.match(await id("hist-prog").innerText(), /Misiones: 0 de/);
	log("el progreso se guarda en la cuenta y cada universo es independiente");

	const rel = errors.filter((x) => !/PERMISSION_DENIED.*presence|net::ERR/i.test(x));
	if (rel.length) console.log("Errores de consola:\n" + rel.join("\n"));
	assert.equal(errors.filter((x) => /PERMISSION_DENIED.*story/i.test(x)).length, 0, "las reglas aceptaron todas las escrituras de la historia");
	console.log("E2E historia OK");
} catch (err) {
	console.error("E2E historia FALLÓ en el paso", step + 1, err);
	for (const c of browser.contexts()) for (const [i, pg] of c.pages().entries()) await pg.screenshot({ path: `shots/historia-fallo-${i}.png` }).catch(() => {});
	console.error(errors.join("\n"));
	process.exitCode = 1;
} finally {
	await browser.close();
}
