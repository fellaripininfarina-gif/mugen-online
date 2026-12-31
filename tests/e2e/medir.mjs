import { chromium } from "playwright";
const b = await chromium.launch({ args: ["--use-gl=swiftshader", "--enable-unsafe-swiftshader", "--autoplay-policy=no-user-gesture-required"] });
const ctx = await b.newContext();
const pares = [["goku", "vegeta"], ["goku", "vegeta"], ["goku", "vegeta"]];
const { chars } = await (await fetch("https://mugen-online.pages.dev/roster.json?" + Date.now())).json();
const id = (n) => chars.find((c) => c.id.toLowerCase() === n).id;
for (const [i, par] of pares.entries()) {
	const p = await ctx.newPage();
	const t0 = Date.now(), seg = () => ((Date.now() - t0) / 1000).toFixed(1);
	p.on("console", (m) => { const t = m.text(); if (/fs:|Error|adelanto|match|Loading|load/i.test(t)) console.log(`M${i} ${seg()} ${t.slice(0, 160)}`); });
	await p.goto("https://mugen-online.pages.dev/?motor=1");
	await p.waitForFunction(() => !!window.__mugenStartEngine, null, { timeout: 120000 });
	console.log(`M${i} ${seg()} pagina-lista`);
	await p.evaluate(([a, c]) => {
		window.__fin = false; window.__mugenOnEngineExit = () => { window.__fin = true; };
		window.__mugenStartEngine(["-p1", a, "-p1.ai", "8", "-p2", c, "-p2.ai", "8", "-s", "stages/stage0-720.def", "-time", "180", "-rounds", "2", "-speedtest", "8", "-nosound"]);
	}, par.map(id));
	await p.waitForFunction(() => typeof window.__ikemenFPS === "number", null, { timeout: 600000, polling: 100 });
	console.log(`M${i} ${seg()} empieza-la-pelea`);
	await p.waitForFunction(() => window.__fin, null, { timeout: 900000, polling: 200 });
	console.log(`M${i} ${seg()} termino fps=${await p.evaluate(() => window.__ikemenFPS)}`);
	await p.close();
}
await b.close();
