// Prueba cada escenario del roster en el motor real (IA contra IA, un navegador por mapa):
// que cargue (.def + .sff v2 optimizado + música .ogg), que la pelea arranque, que el
// motor no registre errores, y guarda una captura de la pelea (shots/escenario-<mapa>.png).
// Uso: BASE_URL=https://mugen-online.pages.dev node stages.e2e.mjs
import { chromium } from "playwright";
import { mkdirSync } from "node:fs";

const BASE = process.env.BASE_URL || "https://mugen-online.pages.dev";
const ARGS = ["--use-gl=angle", "--use-angle=swiftshader", "--enable-unsafe-swiftshader", "--ignore-gpu-blocklist", "--autoplay-policy=no-user-gesture-required"];
mkdirSync("shots", { recursive: true });
const t0 = Date.now();
const log = (m) => console.log(`+${((Date.now() - t0) / 1000).toFixed(0)}s ${m}`);
setTimeout(() => { console.error("VIGÍA: las pruebas de escenarios superaron 30 minutos"); process.exit(1); }, 30 * 60 * 1000).unref();

const roster = await (await fetch(`${BASE}/roster.json?${Date.now()}`)).json();
const stages = roster.stages;
const chars = roster.chars.slice(0, 2).map((c) => c.id.split("/")[0].replace(/\.zip$/, ""));
log(`${stages.length} escenarios; personajes de prueba: ${chars.join(", ")}`);
const SOLO = (process.env.SOLO || "").split(",").filter(Boolean);

const browser = await chromium.launch({ args: ARGS });
const fallos = [];
const PARTES = Number(process.env.PARTES || 1), PARTE = Number(process.env.PARTE || 0);
let nro = -1;
for (const st of stages) {
	nro++;
	if (nro % PARTES !== PARTE) continue;
	const slug = st.replace(/^stages\//, "").replace(/\.def$/, "");
	if (SOLO.length && !SOLO.includes(slug)) continue;
	const ctx = await browser.newContext({ viewport: { width: 1280, height: 720 } });
	const page = await ctx.newPage();
	const logs = [];
	page.on("console", (m) => logs.push(m.text()));
	page.on("pageerror", (e) => logs.push("PAGEERROR " + e.message));
	try {
		await page.goto(`${BASE}/?perf=1&invitado=1&partida=${chars.join(",")}&ai=4&ai1=4&s=${encodeURIComponent(st)}`);
		await page.waitForFunction(() => (window.__mugenPerfGo?.players || []).length >= 2 && window.__mugenPerfGo.matchTime > 0, null, { timeout: 240000, polling: 1000 });
		await page.waitForTimeout(6000);
		const boot = await page.evaluate(() => (window.__ikemenBootLog || []).join("\n"));
		const malos = (boot + "\n" + logs.join("\n")).split("\n").filter((l) => /panic|BOOT-ERROR|PAGEERROR|Unknown format|Failed to start/i.test(l));
		const go = await page.evaluate(() => ({ t: window.__mugenPerfGo.matchTime, n: window.__mugenPerfGo.players.length }));
		await page.screenshot({ path: `shots/escenario-${slug}.png` });
		const musica = (boot + "\n" + logs.join("\n")).split("\n").filter((l) => /\.ogg|vorbis|bgm/i.test(l)).slice(0, 3);
		if (malos.length) throw new Error("errores del motor: " + malos.slice(0, 3).join(" | "));
		log(`OK ${slug}: pelea en curso (tick ${go.t}, ${go.n} jugadores)${musica.length ? " · música: " + musica.join(" | ") : ""}`);
	} catch (e) {
		log(`FALLO ${slug}: ${e.message}`);
		await page.screenshot({ path: `shots/escenario-${slug}-FALLO.png` }).catch(() => {});
		fallos.push(slug);
	} finally {
		await ctx.close();
	}
}
await browser.close();
if (fallos.length) { console.error("Escenarios con fallo: " + fallos.join(", ")); process.exit(1); }
console.log("ESCENARIOS OK");
