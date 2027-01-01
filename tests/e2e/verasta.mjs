import { chromium } from "playwright";
import fs from "node:fs";
fs.mkdirSync("caps", { recursive: true });
const { chars } = await (await fetch("https://mugen-online.pages.dev/roster.json?" + Date.now())).json();
const asta = chars.find((c) => c.id === "AstaAllForms");
const rivales = chars.filter((c) => c.tier === asta.tier && c.id !== asta.id && /^(Yamato|Inuyasha|Natsu|Toshiro|Ryu|Dagon)/i.test(c.id)).slice(0, 2);
const b = await chromium.launch({ args: ["--use-gl=swiftshader", "--enable-unsafe-swiftshader", "--autoplay-policy=no-user-gesture-required"] });
await Promise.all((rivales.length ? rivales : chars.filter((c) => c.tier === asta.tier && c.id !== asta.id).slice(0, 2)).map(async (r, n) => {
	const p = await (await b.newContext({ viewport: { width: 480, height: 270 } })).newPage();
	await p.goto("https://mugen-online.pages.dev/?motor=1");
	await p.waitForFunction(() => !!window.__mugenStartEngine, null, { timeout: 120000 });
	await p.evaluate(([a, c]) => {
		window.__fin = null; window.__mugenOnEngineExit = () => { window.__fin = window.__mugenMatchResult || {}; };
		window.__mugenStartEngine(["-p1", a, "-p1.ai", "8", "-p2", c, "-p2.ai", "8", "-s", "stages/stage0-720.def", "-time", "180", "-rounds", "2", "-speedtest", "2", "-nosound"]);
	}, [asta.id, r.id]);
	for (let i = 0; i < 150; i++) {
		if (await p.evaluate(() => window.__fin !== null)) break;
		await p.screenshot({ path: `caps/${n}-${String(i).padStart(3, "0")}.jpg`, type: "jpeg", quality: 60 });
		await p.waitForTimeout(3000);
	}
	console.log("RES", r.id, await p.evaluate(() => JSON.stringify(window.__fin)));
}));
await b.close();
