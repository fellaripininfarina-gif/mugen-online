// Temporal: pelea real de los personajes corregidos.
import { chromium } from "playwright";
const BASE = "https://mugen-online.pages.dev";
const browser = await chromium.launch({ args: ["--use-gl=angle", "--use-angle=swiftshader", "--enable-unsafe-swiftshader", "--ignore-gpu-blocklist"] });
let mal = 0;
for (const [a, b] of [["MadaraEdo", "Coby"], ["ItadoriModulo", "Yogiri"], ["ItadoriModuloV2", "MadaraEdo"], ["Yogiri", "Coby"]]) {
	const page = await browser.newPage({ viewport: { width: 960, height: 540 } });
	const logs = [];
	page.on("console", (m) => logs.push(m.text()));
	page.on("pageerror", (e) => logs.push("PAGEERROR " + e.message));
	await page.goto(`${BASE}/?perf=1&nosubir=1`);
	await page.waitForFunction(() => window.__mugenStartEngine);
	await page.evaluate((args) => {
		window.__fin = null;
		window.__mugenOnEngineExit = (code) => { window.__fin = { code, r: window.__mugenMatchResult ? JSON.parse(JSON.stringify(window.__mugenMatchResult)) : null }; };
		window.__mugenStartEngine(args);
	}, ["-p1", a, "-p1.ai", "8", "-tier1", "2", "-p2", b, "-p2.ai", "8", "-tier2", "2", "-s", "stages/stage0-720.def", "-time", "60", "-seed", "77", "-nosound", "-speedtest", "8"]);
	try { await page.waitForFunction(() => window.__fin, null, { timeout: 600000, polling: 1000 }); } catch { mal++; }
	console.log("PELEA", a, "vs", b, JSON.stringify(await page.evaluate(() => window.__fin)));
	const err = logs.filter((l) => /panic|Error loading|Unable to|can't be|is corrupted/i.test(l));
	if (err.length) { mal++; console.log("ERRORES", a, b, logs.slice(-25).join(" | ")); }
	await page.close();
}
console.log(mal ? "FALLAS" : "OK ia3");
await browser.close();
process.exit(mal ? 1 : 0);
