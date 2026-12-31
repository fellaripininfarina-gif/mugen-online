import { chromium } from "playwright";
import fs from "node:fs";
fs.mkdirSync("caps", { recursive: true });
const { chars } = await (await fetch("https://mugen-online.pages.dev/roster.json?" + Date.now())).json();
const id = (n) => chars.find((c) => c.id.toLowerCase() === n).id;
const b = await chromium.launch({ args: ["--use-gl=swiftshader", "--enable-unsafe-swiftshader", "--autoplay-policy=no-user-gesture-required"] });
await Promise.all(["gogetass4", "gogetassj4nm"].map(async (g) => {
	const p = await (await b.newContext({ viewport: { width: 640, height: 360 } })).newPage();
	p.on("console", (m) => { const t = m.text(); if (/error|panic|warn|invalid/i.test(t)) console.log(g, t.slice(0, 200)); });
	await p.goto("https://mugen-online.pages.dev/?motor=1");
	await p.waitForFunction(() => !!window.__mugenStartEngine, null, { timeout: 120000 });
	await p.evaluate(([a, c]) => {
		window.__fin = false; window.__mugenOnEngineExit = (r) => { window.__fin = true; window.__res = r; };
		window.__mugenStartEngine(["-p1", a, "-p1.ai", "8", "-p2", c, "-p2.ai", "8", "-s", "stages/stage0-720.def", "-time", "180", "-rounds", "2", "-nosound"]);
	}, [id(g), id("beerus")]);
	await p.waitForFunction(() => typeof window.__ikemenFPS === "number", null, { timeout: 600000, polling: 100 });
	for (let i = 0; i < 150; i++) {
		if (await p.evaluate(() => window.__fin)) break;
		await p.screenshot({ path: `caps/${g}-${String(i).padStart(3, "0")}.jpg`, quality: 70 });
		await p.waitForTimeout(4000);
	}
	console.log(g, "fin", await p.evaluate(() => JSON.stringify(window.__res ?? null)));
}));
await b.close();
