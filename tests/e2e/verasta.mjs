import { chromium } from "playwright";
import fs from "node:fs";
fs.mkdirSync("caps", { recursive: true });
const { chars } = await (await fetch("https://mugen-online.pages.dev/roster.json?" + Date.now())).json();
const yuta = chars.find((c) => /yuta/i.test(c.id) && /body/i.test(c.name)) || chars.find((c) => /yuta/i.test(c.id));
const quienes = ["GilgameshKing", "Gilgamesh", "GilgameshV2"];
console.log("RIVAL", yuta.id, yuta.name);
const b = await chromium.launch({ args: ["--use-gl=swiftshader", "--enable-unsafe-swiftshader", "--autoplay-policy=no-user-gesture-required"] });
await Promise.all(quienes.map(async (gil, n) => {
	const p = await (await b.newContext({ viewport: { width: 480, height: 270 } })).newPage();
	await p.goto("https://mugen-online.pages.dev/?motor=1");
	await p.waitForFunction(() => !!window.__mugenStartEngine, null, { timeout: 120000 });
	await p.evaluate(([a, c]) => {
		window.__fin = null; window.__mugenOnEngineExit = () => { window.__fin = window.__mugenMatchResult || {}; };
		window.__mugenStartEngine(["-p1", a, "-p1.ai", "8", "-p2", c, "-p2.ai", "8", "-tier1", "2", "-tier2", "1", "-s", "stages/stage0-720.def", "-time", "180", "-rounds", "2", "-speedtest", "2", "-nosound"]);
	}, [gil, yuta.id]);
	for (let i = 0; i < 150; i++) {
		if (await p.evaluate(() => window.__fin !== null)) break;
		await p.screenshot({ path: `caps/${n}-${String(i).padStart(3, "0")}.jpg`, type: "jpeg", quality: 60 });
		await p.waitForTimeout(3000);
	}
	console.log("RES", gil, await p.evaluate(() => JSON.stringify(window.__fin)));
}));
await b.close();
