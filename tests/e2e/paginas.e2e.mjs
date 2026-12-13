// E2E de las páginas de los selectores (modo sin motor): máximo 25 personajes (5x5) por página, pestañas y sin páginas con ?sinpaginas.
// Uso: BASE_URL=https://mugen-online.pages.dev node paginas.e2e.mjs
import { chromium } from "playwright";
import assert from "node:assert/strict";

const BASE = process.env.BASE_URL || "https://mugen-online.web.app";
const T = 20000;
const browser = await chromium.launch();
const errors = [];
try {
	const page = await (await browser.newContext()).newPage();
	page.on("pageerror", (e) => errors.push(`pageerror ${e.message}`));
	const id = (s) => page.getByTestId(s);
	const sep = BASE.includes("?") ? "&" : "?";
	await page.goto(BASE + sep + "sinmotor=1");
	await id("profile-name").fill("Paginas", { timeout: T });
	await id("profile-save").click();
	await id("menu-jugar").click(); await id("menu-practice").click(); await id("practice").waitFor({ timeout: T });
	const total = await page.evaluate(() => new Set(window.__mugenLobby.roster.chars.map((c) => c.grupo || c.id)).size);
	assert.ok(total > 25, "hay más de 25 tarjetas: " + total);
	const ids = () => page.$$eval('[data-testid^="pr-char-"]', (e) => e.map((x) => x.dataset.testid));
	const p1 = await ids();
	assert.ok(p1.length >= 1 && p1.length <= 25, "la página 1 tiene hasta 25 tarjetas: " + p1.length);
	// recorre todas las páginas: ninguna tarjeta repetida y entre todas están todas
	const paginasN = await page.locator('[data-testid="pag-pr-char-"] button').count();
	assert.ok(paginasN >= Math.ceil(total / 25), "hay botones de página: " + paginasN);
	let todas = [...p1];
	for (let n = 2; n <= paginasN; n++) {
		await id("pag-pr-char--" + n).click();
		const pn = await ids();
		assert.ok(pn.length >= 1 && pn.length <= 25 && pn.every((x) => !todas.includes(x)), "la página " + n + " tiene otras tarjetas");
		todas = todas.concat(pn);
	}
	assert.equal(todas.length, total, "entre las páginas están todas");
	await id("pag-pr-char--1").click();
	assert.deepEqual(await ids(), p1, "volver a la página 1");
	// mapas: nunca más de 25 por página
	const nMapas = await page.locator('[data-testid^="pr-stage-"], [data-testid^="pr-mapgrp-"]').count();
	assert.ok(nMapas <= 25 && nMapas > 0, "mapas en la página: " + nMapas);
	// pruebas: sin páginas todo entra
	await page.goto(BASE + sep + "sinmotor=1&sinpaginas=1");
	await id("menu-jugar").click(); await id("menu-practice").click();
	assert.equal(await page.locator('[data-testid^="pag-"]').count(), 0, "sin botonera con ?sinpaginas");
	assert.equal((await ids()).length, total);
	assert.deepEqual(errors, []);
	console.log("E2E paginas OK");
} catch (e) { console.error("FALLÓ:", e.message); process.exitCode = 1; } finally { await browser.close(); }
