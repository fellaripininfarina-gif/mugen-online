import { chromium } from "playwright";
import fs from "node:fs";
fs.mkdirSync("caps", { recursive: true });
const { chars } = await (await fetch("https://mugen-online.pages.dev/roster.json?" + Date.now())).json();
const id = (n) => chars.find((c) => c.id.toLowerCase() === n).id;
const b = await chromium.launch({ args: ["--use-gl=swiftshader", "--enable-unsafe-swiftshader", "--autoplay-policy=no-user-gesture-required"] });
const out = [];
async function pelea(g, rival, fotos) {
	const ctx = await b.newContext({ viewport: { width: 640, height: 360 } });
	const p = await ctx.newPage();
	await p.goto("https://mugen-online.pages.dev/?motor=1");
	await p.waitForFunction(() => !!window.__mugenStartEngine, null, { timeout: 120000 });
	await p.evaluate(([a, c, s]) => {
		window.__fin = null; window.__mugenOnEngineExit = () => { window.__fin = window.__mugenMatchResult || {}; };
		window.__mugenStartEngine(["-p1", a, "-p1.ai", "8", "-p2", c, "-p2.ai", "8", "-s", "stages/stage0-720.def", "-time", "180", "-rounds", "2", "-speedtest", s, "-nosound"]);
	}, [id(g), id(rival), fotos ? "1" : "8"]);
	for (let i = 0; i < 200; i++) {
		if (await p.evaluate(() => window.__fin !== null)) break;
		if (fotos && i % 1 === 0) await p.screenshot({ path: `caps/${g}-${String(i).padStart(3, "0")}.jpg`, quality: 70 });
		await p.waitForTimeout(fotos ? 4000 : 5000);
	}
	const r = `${g} vs ${rival}: ${await p.evaluate(() => JSON.stringify(window.__fin))}`;
	console.log("RES", r); out.push(r);
	await ctx.close();
}
for (const rival of ["beerus", "champa", "gogetassj", "sukunaheianjonhny"]) await Promise.all(["gogetass4", "gogetassj4nm"].map((g) => pelea(g, rival, false).catch((e) => console.log("ERR", g, rival, e.message))));
await pelea("gogetass4", "sukunaheianjonhny", true).catch((e) => console.log("ERR", e.message));
fs.writeFileSync("caps/res.txt", out.join("\n"));
await b.close();
