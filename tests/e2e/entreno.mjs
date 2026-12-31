// El gimnasio en el servidor (.github/workflows/entrenamiento.yml).
//   node entreno.mjs plan <estado.json> <plan.json>
//   node entreno.mjs pelear <plan.json> <parte> <partes> <resultados.json>
//   node entreno.mjs juntar <estado.json> <dir de resultados>
import { readFileSync, writeFileSync, readdirSync, existsSync } from "node:fs";
import { ajustar, clavesGim } from "../../web/lobby/niveles.js";
import { clave } from "../../web/lobby/ranking.js";
import { conPC, cruces, juntar, referencias, semilla } from "../../web/lobby/entreno.js";
import { firebaseConfig } from "../../web/lobby/firebase-config.js";

const BASE = process.env.BASE_URL || "https://mugen-online.pages.dev";
const leer = (f, x) => (existsSync(f) ? JSON.parse(readFileSync(f, "utf8")) : x);
const [modo, ...args] = process.argv.slice(2);

// los tiers de hoy del juego se leen como cualquier jugador (sesión anónima, solo lectura)
async function delJuego() {
	const cab = { "Content-Type": "application/json", Referer: BASE + "/" };
	const s = await (await fetch(`https://identitytoolkit.googleapis.com/v1/accounts:signUp?key=${firebaseConfig.apiKey}`, { method: "POST", headers: cab, body: '{"returnSecureToken":true}' })).json();
	if (!s.idToken) throw new Error("no se pudo entrar: " + JSON.stringify(s).slice(0, 200));
	const get = async (n) => { const r = await fetch(`${firebaseConfig.databaseURL}/${n}.json?auth=${s.idToken}`); if (!r.ok) throw new Error(`${n}: ${r.status}`); return r.json(); };
	return { niveles: await get("niveles"), clasicos: await get("clasicos"), gimpc: await get("gimpc") };
}

// Sin los tiers de hoy no se puede asignar nada bien: se reintenta y, si no hay caso, falla (los resultados quedan
// guardados en la corrida) en vez de calcular con datos a medias.
async function delJuegoSeguro(intentos = 5) {
	for (let i = 1; ; i++) {
		try { return await delJuego(); } catch (e) { if (i >= intentos) throw e; console.error(`datos del juego: ${e.message}; reintento ${i}`); await new Promise((r) => setTimeout(r, i * 15000)); }
	}
}

if (modo === "plan") {
	const [estadoF, planF] = args;
	let estado = leer(estadoF, {});
	const { chars } = await (await fetch(`${BASE}/roster.json?${Date.now()}`)).json();
	const { niveles, clasicos, gimpc } = await delJuegoSeguro();
	estado = conPC(semilla(estado, chars, clave, clasicos, gimpc), gimpc, referencias(chars, clave, niveles, clasicos));
	ajustar(chars, clave, niveles, clasicos, estado.p);
	const claves = clavesGim(chars, clave), kg = (c) => claves.get(c.id);
	const plan = cruces(chars, kg, estado, 1500);
	writeFileSync(planF, JSON.stringify(plan));
	const listos = Object.values(estado.p || {}).filter((x) => x.listo).length, total = new Set(chars.map(kg)).size;
	console.log(`${plan.length} cruces preparados; ${listos} de ${total} personajes ya tienen su tier confirmado; ${estado.total || 0} peleas hechas antes`);
} else if (modo === "juntar") {
	const [estadoF, dir] = args;
	const res = readdirSync(dir, { recursive: true }).filter((f) => String(f).endsWith(".json")).flatMap((f) => leer(`${dir}/${f}`, []));
	const antes = leer(estadoF, {});
	const { gimpc, clasicos, niveles } = await delJuegoSeguro();
	const { chars } = await (await fetch(`${BASE}/roster.json?${Date.now()}`)).json();
	const previo = semilla(antes, chars, clave, clasicos, gimpc);
	const ref = referencias(chars, clave, niveles, clasicos);
	const nuevo = { ...juntar(conPC(previo, gimpc, ref), res, ref), ult: new Date().toISOString() };
	writeFileSync(estadoF, JSON.stringify(nuevo));
	const cambiados = Object.entries(nuevo.p).filter(([k, x]) => x.d !== (antes.p?.[k]?.d || 0)).map(([k, x]) => `${k} ${x.d > 0 ? "+" : ""}${x.d}`);
	console.log(`${res.length} peleas (${res.filter((r) => r.g === null).length} sin terminar), ${nuevo.total} en total. Cambiaron de tier: ${cambiados.join(", ") || "ninguno"}`);
} else if (modo === "pelear") {
	const [planF, parte, partes, salida] = args;
	const { chromium } = await import("playwright");
	const plan = leer(planF, []).filter((_, i) => i % +partes === +parte);
	const fin = Date.now() + +(process.env.MINUTOS || 80) * 60000;
	const res = [];
	const ARGS = ["--use-gl=angle", "--use-angle=swiftshader", "--enable-unsafe-swiftshader", "--ignore-gpu-blocklist", "--autoplay-policy=no-user-gesture-required"];
	let browser = await chromium.launch({ args: ARGS }), ctx = await browser.newContext({ viewport: { width: 640, height: 360 } }), hechas = 0;
	for (const x of plan) {
		if (Date.now() > fin) break;
		// un navegador nuevo cada tanto: la memoria no se libera sola
		if (hechas && hechas % 15 === 0) { await browser.close(); browser = await chromium.launch({ args: ARGS }); ctx = await browser.newContext({ viewport: { width: 640, height: 360 } }); }
		hechas += 1;
		const t0 = Date.now(), page = await ctx.newPage();
		let g = null;
		try {
			await page.goto(`${BASE}/?perf=1&nosubir=1&libre=1&invitado=1`);
			await page.getByTestId("profile-name").waitFor({ timeout: 90000 });
			const argv = ["-p1", x.a, "-p1.ai", "8", "-p2", x.b, "-p2.ai", "8", "-s", "stages/stage0-720.def", "-time", "180", "-rounds", "2", "-tier1", x.ta === "Z" ? "S" : x.ta, "-tier2", x.tb === "Z" ? "S" : x.tb, "-speedtest", "8", "-nosound"];
			await page.evaluate((argv) => { window.__mugenOnEngineExit = () => { const r = window.__mugenMatchResult; window.__fin = { g: r ? r.winner : null }; }; window.__mugenStartEngine(argv); }, argv);
			await page.waitForFunction(() => window.__fin, null, { timeout: 900000, polling: 1000 });
			const w = await page.evaluate(() => window.__fin.g);
			// el motor da 0 si ganó el primero, 1 si ganó el segundo y -1 si nadie
			g = w === null ? null : w === 0 ? 1 : w === 1 ? 2 : 0;
		} catch (e) { console.error(`sin terminar ${x.a} vs ${x.b}: ${e.message.split("\n")[0]}`); }
		await page.close().catch(() => {});
		res.push({ ...x, g });
		writeFileSync(salida, JSON.stringify(res));
		console.log(`${res.length}. ${x.a} (${x.ta}) vs ${x.b} (${x.tb}): ${g === null ? "sin terminar" : g === 0 ? "empate" : g === 1 ? x.a : x.b} en ${Math.round((Date.now() - t0) / 1000)} s`);
	}
	await browser.close();
	writeFileSync(salida, JSON.stringify(res));
}
