// Temporal: Wandenreich contra Jiren con el motor real, mirando la vida.
import { chromium } from "playwright";
const BASE = "http://127.0.0.1:8080";
const browser = await chromium.launch({ args: ["--use-gl=angle", "--use-angle=swiftshader", "--enable-unsafe-swiftshader", "--ignore-gpu-blocklist"] });
for (const [rival, seed] of [["Goku", "11"], ["Goku", "222"], ["Jiren", "3333"], ["Jiren", "44444"]]) {
	const argv = ["-p1", rival, "-p1.ai", "8", "-tier1", "1", "-p2", "ItadoriModuloV2", "-p2.ai", "8", "-tier2", "1", "-s", "stages/stage0-720.def", "-time", "99", "-rounds", "1", "-seed", seed, "-nosound", "-speedtest", "4"];
	const page = await browser.newPage({ viewport: { width: 960, height: 540 } });
	const logs = [];
	page.on("console", (m) => logs.push(m.text()));
	await page.goto(`${BASE}/?perf=1&nosubir=1`);
	await page.waitForFunction(() => window.__mugenStartEngine);
	await page.evaluate((args) => {
		window.__fin = null; window.__t = [];
		window.__mugenOnEngineExit = (code) => { window.__fin = { code, r: window.__mugenMatchResult || null }; };
		setInterval(() => { const g = window.__mugenPerfGo; if (g?.players) window.__t.push(JSON.stringify(Array.from(g.players, (p) => ({ id: p.id, v: p.life, max: p.lifeMax })))); }, 1000);
		window.__mugenStartEngine(args);
	}, argv);
	try { await page.waitForFunction(() => window.__fin, null, { timeout: 420000, polling: 1000 }); }
	catch { console.log("SEED", seed, "NO TERMINO"); await page.screenshot({ path: `jiren-${seed}.png` }); }
	const { t, fin } = await page.evaluate(() => ({ t: window.__t, fin: window.__fin }));
	console.log("SEED", seed, rival, "FIN", JSON.stringify(fin));
	let ult = "";
	for (const x of t) if (x !== ult) { console.log("T", seed, x.slice(0, 500)); ult = x; }
	await page.close();
}
await browser.close();
