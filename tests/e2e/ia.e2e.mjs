// E2E de la IA de combate (motor real, IA contra IA). Es lo único del motor que se prueba.
//  1) Un torneo de verdad: VER COMBATE arranca la pelea y los dos se pegan.
//  2) Los últimos personajes de select.def (los más nuevos) cargan y pelean, de a dos.
// Uso: BASE_URL=https://mugen-online.pages.dev node ia.e2e.mjs
import { chromium } from "playwright";
import { mkdirSync, readFileSync } from "node:fs";

const BASE = process.env.BASE_URL || "https://mugen-online.pages.dev";
const NUEVOS = +(process.env.NUEVOS || 30);
const ARGS = ["--use-gl=angle", "--use-angle=swiftshader", "--enable-unsafe-swiftshader", "--ignore-gpu-blocklist", "--autoplay-policy=no-user-gesture-required"];
mkdirSync("shots", { recursive: true });
const fails = [];
const browser = await chromium.launch({ args: ARGS });

async function pelea(label, url, arrancar) {
	const page = await browser.newPage({ viewport: { width: 1280, height: 720 } });
	const logs = [];
	page.on("console", (m) => logs.push(m.text()));
	page.on("pageerror", (e) => logs.push("PAGEERROR " + e.message));
	const t0 = Date.now();
	try {
		await page.goto(url);
		if (arrancar) await arrancar(page);
		const estado = () => page.evaluate(() => window.__mugenPerfGo?.players || []);
		await page.waitForFunction(() => (window.__mugenPerfGo?.players || []).length >= 2 && window.__mugenPerfGo.matchTime > 0, null, { timeout: 240000, polling: 1000 });
		let ps = [];
		const fin = Date.now() + 300000; // en CI (sin GPU) los primeros golpes pueden tardar varios minutos
		while (Date.now() < fin) {
			await page.waitForTimeout(5000);
			ps = await estado();
			if (ps.some((p) => p.life < p.lifeMax)) break;
		}
		if (!ps.some((p) => p.life < p.lifeMax)) throw new Error("la IA no hizo daño");
		const err = logs.filter((l) => /PAGEERROR|BOOT-ERROR|can't be read|is corrupted|Unrecognized S(FF|ND)|Error loading/i.test(l));
		if (err.length) throw new Error(err.slice(0, 3).join(" | "));
		console.log(`OK ${label} (${Math.round((Date.now() - t0) / 1000)} s): ${ps.map((p) => `${p.id} ${p.life}/${p.lifeMax}`).join(" · ")}`);
	} catch (e) {
		fails.push(label);
		console.error(`FALLA ${label}: ${e.message}`);
		console.error(logs.slice(-15).join("\n"));
		await page.screenshot({ path: `shots/ia-${fails.length}.png` }).catch(() => {});
	}
	await page.close();
}

await pelea("combate de un torneo", `${BASE}/?perf=1&nosubir=1&libre=1`, async (page) => {
	await page.getByTestId("profile-name").waitFor({ timeout: 60000 });
	await page.getByTestId("profile-name").fill("Probador");
	await page.getByTestId("profile-save").click();
	await page.getByTestId("menu-torneo").click();
	await page.getByTestId("menu-normal").click();
	await page.getByTestId("sorteo-cerrar").click();
	await page.getByTestId("tr-ver").click();
	await page.getByTestId("vel-mas").click();
	if (await page.getByTestId("vel-valor").innerText() !== "x2") throw new Error("el botón de velocidad no anda");
});

// "Simular combate": la pelea real acelerada tiene que terminar sola, volver al torneo y anotar el resultado.
{
	const page = await browser.newPage({ viewport: { width: 1280, height: 720 } });
	const t0 = Date.now();
	const logs = [];
	let quienes = "";
	page.on("console", (m) => logs.push(m.text()));
	page.on("pageerror", (e) => logs.push("PAGEERROR " + e.message));
	page.on("crash", () => logs.push("LA PÁGINA SE CAYÓ"));
	try {
		await page.goto(`${BASE}/?perf=1&nosubir=1&libre=1`);
		await page.getByTestId("profile-name").waitFor({ timeout: 60000 });
		await page.getByTestId("profile-name").fill("Probador");
		await page.getByTestId("profile-save").click();
		await page.getByTestId("menu-torneo").click();
		await page.getByTestId("menu-normal").click();
		await page.getByTestId("sorteo-cerrar").click();
		quienes = (await page.getByTestId("tr-next").innerText()).replace(/\s+/g, " ");
		await page.getByTestId("tr-sim").click();
		await page.getByTestId("tr-msg").filter({ hasText: "Resultado" }).waitFor({ timeout: 1200000 }); // 3 rounds largos sin GPU pueden pasar los 10 minutos
		console.log(`OK simular (${Math.round((Date.now() - t0) / 1000)} s): ${await page.getByTestId("tr-msg").innerText()}`);
	} catch (e) {
		fails.push("simular");
		console.error(`FALLA simular: ${e.message}`);
		const estado = await page.evaluate(() => JSON.stringify(window.__mugenPerfGo || null)).catch(() => "sin respuesta");
		const vidas = await page.evaluate(() => { const g = window.__mugenPerfGo || {}; return `ticks ${g.matchTime} · ${(g.players || []).map((p) => `${p.id} ${p.life}/${p.lifeMax}`).join(" · ")}`; }).catch(() => "sin respuesta");
		console.error(`vidas: ${vidas}`);
		console.error(`pelea: ${quienes}\nestado: ${String(estado).slice(0, 600)}\n${logs.slice(-25).join("\n")}`);
		await page.screenshot({ path: "shots/ia-simular.png" }).catch(() => {});
	}
	await page.close();
}

// Liga Shonen: un partido es una sola pelea de 5 contra 5 (modo por turnos del motor). Tiene que terminar
// sola y anotar el partido.
{
	const page = await browser.newPage({ viewport: { width: 1280, height: 720 } });
	const logs = [], t0 = Date.now();
	page.on("console", (m) => logs.push(m.text()));
	page.on("pageerror", (e) => logs.push("PAGEERROR " + e.message));
	page.on("crash", () => logs.push("LA PÁGINA SE CAYÓ"));
	const t = (id) => page.getByTestId(id);
	try {
		await page.goto(`${BASE}/?perf=1&nosubir=1&libre=1`);
		await t("profile-name").waitFor({ timeout: 60000 });
		await t("profile-name").fill("Probador");
		await t("profile-save").click();
		await t("menu-torneo").click();
		await t("menu-liga").click();
		await t("liga-mercado").waitFor({ timeout: 60000 });
		for (let i = 0; i < 400; i++) {
			if (await t("liga-pedido").count()) await ((await t("mer-si").isEnabled()) ? t("mer-si") : t("mer-no")).click();
			else if (await t("mer-dia").count()) await t("mer-dia").click();
			else break;
		}
		if (await t("mer-cerrar").count()) await t("mer-cerrar").click();
		await t("tab-fecha").click();
		await t("tr-sim").click();
		await t("tr-msg").filter({ hasText: "Resultado" }).waitFor({ timeout: 1200000 });
		console.log(`OK liga 5 contra 5 (${Math.round((Date.now() - t0) / 1000)} s): ${await t("tr-msg").innerText()}`);
	} catch (e) {
		fails.push("liga 5 contra 5");
		console.error(`FALLA liga 5 contra 5: ${e.message}`);
		console.error(logs.slice(-25).join("\n"));
		await page.screenshot({ path: "shots/ia-liga.png" }).catch(() => {});
	}
	await page.close();
}

// Liga con amigos: la misma pelea con la misma semilla tiene que dar el mismo resultado en dos celulares.
async function conSemilla(a, b) {
	const page = await browser.newPage({ viewport: { width: 1280, height: 720 } });
	const argv = ["-p1", a, "-p1.ai", "8", "-p2", b, "-p2.ai", "8", "-s", "stages/stage0-720.def", "-time", "30", "-seed", "12345", "-speedtest", "8", "-nosound"];
	try {
		await page.goto(`${BASE}/?perf=1&nosubir=1&libre=1`);
		await page.getByTestId("profile-name").waitFor({ timeout: 60000 });
		// el resultado se guarda antes de que la página haga otra cosa
		await page.evaluate((argv) => { window.__mugenOnEngineExit = () => { const r = window.__mugenMatchResult; window.__fin = JSON.stringify(r ? [r.winner, r.wins1, r.wins2, r.life1, r.life2] : null); }; window.__mugenStartEngine(argv); }, argv);
		await page.waitForFunction(() => window.__fin, null, { timeout: 900000, polling: 1000 });
		return await page.evaluate(() => window.__fin);
	} finally { await page.close(); }
}

const def = readFileSync(new URL("../../content/data/select.def", import.meta.url), "utf8");
const seccion = def.split(/^\s*\[Characters\]\s*$/im)[1].split(/^\s*\[/m)[0];
const chars = seccion.split(/\r?\n/).map((l) => l.split(";")[0].split(",")[0].trim()).filter((c) => c && !/^(randomselect|blank|empty)$/i.test(c));
try {
	const x = await conSemilla(chars[0], chars[1]), y = await conSemilla(chars[0], chars[1]);
	if (x !== y || x === "null") throw new Error(`no coinciden: ${x} y ${y}`);
	console.log(`OK misma semilla, mismo resultado: ${x}`);
} catch (e) { fails.push("misma semilla"); console.error(`FALLA misma semilla: ${e.message}`); }
const ultimos = chars.slice(-NUEVOS);
for (let i = 0; i < ultimos.length; i += 2) {
	const a = ultimos[i], b = ultimos[i + 1] || ultimos[0];
	await pelea(`${a} vs ${b}`, `${BASE}/?perf=1&invitado=1&partida=${encodeURIComponent(a)},${encodeURIComponent(b)}&ai=8&ai1=8&s=${encodeURIComponent("stages/stage0-720.def")}`);
}
await browser.close();
if (fails.length) { console.error("Fallaron: " + fails.join(", ")); process.exit(1); }
console.log("OK IA de combate");
