// E2E del torneo simulado y el ranking (sin motor y sin escribir en el ranking real: ?sinmotor=1&nosubir=1).
// Uso: BASE_URL=https://mugen-online.pages.dev node torneo.e2e.mjs
import { chromium } from "playwright";
import assert from "node:assert/strict";
import { mkdirSync } from "node:fs";

const BASE = process.env.BASE_URL || "https://mugen-online.pages.dev";
mkdirSync("shots", { recursive: true });
setTimeout(() => { console.error("VIGÍA: superó 5 minutos"); process.exit(1); }, 5 * 60 * 1000).unref();
const browser = await chromium.launch();
const page = await browser.newPage({ viewport: { width: 1280, height: 900 } });
const errors = [];
page.on("pageerror", (e) => errors.push(e.message));
try {
	await page.goto(`${BASE}/?sinmotor=1&nosubir=1&libre=1`);
	await page.getByTestId("profile-name").waitFor({ timeout: 60000 });
	await page.getByTestId("profile-name").fill("Probador");
	await page.getByTestId("profile-save").click();
	await page.getByTestId("menu-torneo").waitFor({ timeout: 30000 });
	// las pantallas viejas ya no existen
	for (const id of ["menu-jugar", "menu-amigos", "menu-historia", "menu-arcade"]) assert.equal(await page.getByTestId(id).count(), 0, id + " no debería estar");

	await page.getByTestId("menu-torneo").click();
	await page.getByTestId("menu-oro").waitFor();
	await page.locator('[data-testid=nuevo] [data-go="menu"]').click();
	// lista de personajes: grilla por series, con páginas; al tocar uno se ve su ficha
	await page.getByTestId("menu-personajes").click();
	await page.getByTestId("personajes").waitFor();
	assert.ok(Number(await page.getByTestId("pj-cuenta").innerText()) > 200, "están todos los personajes");
	await page.locator('[data-act="pj-ver"]').first().click();
	await page.getByTestId("char-card").waitFor();
	await page.getByTestId("back-top").click();
	// cancelar torneo: se borra y no queda "continuar"
	await page.getByTestId("menu-torneo").click();
	await page.getByTestId("menu-normal").click();
	await page.getByTestId("sorteo-cerrar").click();
	await page.locator('.mo-inline [data-go="menu"]').click();
	// con un torneo en curso no se puede abrir otro
	await page.getByTestId("menu-torneo").click();
	assert.ok(await page.getByTestId("menu-normal").isDisabled(), "en curso: el normal está deshabilitado");
	await page.locator('[data-testid=nuevo] [data-go="menu"]').click();
	await page.getByTestId("menu-cancelar").click();
	await page.getByTestId("menu-cancelar").click();
	await page.getByTestId("menu-torneo").waitFor();
	assert.equal(await page.getByTestId("menu-continuar").count(), 0, "cancelado: no debería poder continuarse");
	await page.getByTestId("menu-torneo").click();
	await page.getByTestId("menu-normal").click();
	// el sorteo muestra los participantes de a uno; se puede saltar
	await page.getByTestId("sorteo").waitFor();
	await page.waitForFunction(() => /^[1-9]/.test(document.querySelector('[data-testid=sorteo-cuenta]').textContent), null, { timeout: 20000 });
	await page.getByTestId("sorteo-cerrar").click();
	await page.getByTestId("tr-next").waitFor();
	assert.match(await page.getByTestId("tr-progreso").innerText(), /0 de 31/);
	for (const g of ["A", "B", "C", "D"]) assert.equal(await page.getByTestId(`grupo-${g}`).count(), 1, "grupo " + g);
	assert.equal(await page.locator('[data-testid=grupo-A] tbody tr').count(), 4, "grupos de 4");

	await page.getByTestId("tr-sim").click();
	// el combate simulado se ve en cámara rápida: saltar muestra el resultado y seguir vuelve al torneo
	await page.getByTestId("combate-cerrar").click();
	assert.match(await page.getByTestId("combate-cartel").innerText(), /Ganó .+ 2-[01]/);
	await page.getByTestId("combate-cerrar").click();
	assert.match(await page.getByTestId("tr-progreso").innerText(), /1 de 31/);
	await page.getByTestId("tr-sim-todo").click();
	await page.getByTestId("tr-final").waitFor({ timeout: 30000 });
	assert.match(await page.getByTestId("tr-progreso").innerText(), /(\d+) de \1 combates/); // 31 más los desempates que haya

	const d = await page.evaluate(() => window.__mugenDeltas);
	const claves = Object.keys(d);
	assert.equal(claves.length, 16, "16 personajes suman al ranking");
	assert.equal(claves.filter((k) => d[k].cam).length, 1, "un campeón");
	assert.equal(claves.filter((k) => d[k].sub).length, 1, "un subcampeón");
	assert.equal(claves.filter((k) => d[k].fin).length, 2, "dos finalistas");
	const pj = claves.reduce((s, k) => s + d[k].pj, 0);
	assert.equal(pj, 62, "31 combates x 2 participantes");
	await page.screenshot({ path: "shots/torneo-final.png", fullPage: true });

	await page.getByTestId("nav-ranking").click();
	await page.getByTestId("ranking").waitFor();
	await page.screenshot({ path: "shots/ranking.png", fullPage: true });
	await page.getByTestId("rk-tab-series").click();
	// Liga Shonen: se abre el mercado, se cierra y se juega la primera fecha
	await page.goto(`${BASE}/?sinmotor=1&nosubir=1&libre=1`);
	await page.getByTestId("menu-torneo").click();
	await page.getByTestId("menu-liga").click();
	await page.getByTestId("liga-mercado").waitFor({ timeout: 30000 });
	// el dueño rechaza o autoriza cada pedido hasta que se cierra el mercado
	for (let i = 0; i < 400; i++) {
		const si = page.getByTestId("mer-si");
		if (await page.getByTestId("liga-pedido").count()) await (i % 3 && (await si.isEnabled()) ? si : page.getByTestId("mer-no")).click();
		else if (await page.getByTestId("mer-dia").count()) await page.getByTestId("mer-dia").click();
		else break;
	}
	// el mercado lo cierra el usuario, el último día
	if (await page.getByTestId("mer-cerrar").count()) await page.getByTestId("mer-cerrar").click();
	await page.getByTestId("liga-fecha").waitFor();
	await page.getByTestId("tab-equipos").click();
	await page.getByTestId("liga-equipos").waitFor();
	await page.getByTestId("tr-sim-todo").click();
	await page.getByTestId("tr-final").waitFor({ timeout: 30000 });
	assert.match(await page.getByTestId("tr-progreso").innerText(), /10 de 10 partidos/);
	await page.screenshot({ path: "shots/liga.png", fullPage: true });
	assert.deepEqual(errors, [], "sin errores de página");
	console.log("OK torneo + ranking");
} catch (e) {
	await page.screenshot({ path: "shots/torneo-error.png", fullPage: true }).catch(() => {});
	console.error(e); process.exitCode = 1;
} finally { await browser.close(); }
