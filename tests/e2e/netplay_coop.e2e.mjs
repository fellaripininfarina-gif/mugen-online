// E2E del arcade cooperativo: dos navegadores independientes crean/unen una sala de arcade,
// se conectan por WebRTC y los dos motores corren la misma pelea 2 contra 1 (P1 y P3 humanos, P2 la IA).
// Es una simulación en un solo servidor de CI, no dos PCs reales.
// Uso: BASE_URL=https://mugen-online.web.app node netplay_coop.e2e.mjs
import { chromium } from "playwright";
import { mkdirSync } from "node:fs";

// El menú ahora tiene JUGAR (historia, arcade, torneo, práctica, sala) y dentro de SALA: crear / unirse.
async function go(p, ...ids) {
	for (const i of ids) await (p.id ? p.id(i) : p.getByTestId(i)).click({ timeout: T });
}


const BASE = process.env.BASE_URL || "https://mugen-online.web.app";
const T = 30000;
mkdirSync("shots", { recursive: true });
const ARGS = ["--use-gl=angle", "--use-angle=swiftshader", "--enable-unsafe-swiftshader", "--ignore-gpu-blocklist", "--autoplay-policy=no-user-gesture-required"];
const all = [];
let step = 0;
const t0 = Date.now();
const log = (m) => console.log(`[${++step}] +${((Date.now() - t0) / 1000).toFixed(0)}s ${m}`);
const withTimeout = (p, ms, what) => Promise.race([p, new Promise((_, rej) => setTimeout(() => rej(new Error("tiempo agotado: " + what)), ms))]);
setTimeout(() => {
	console.error("VIGÍA: la prueba superó 14 minutos");
	for (const c of all) console.error(`--- ${c.name} ---\n` + c.logs.slice(-40).join("\n"));
	process.exit(1);
}, 14 * 60 * 1000).unref();

async function client(name) {
	const browser = await chromium.launch({ args: ARGS });
	const page = await browser.newPage({ viewport: { width: 480, height: 270 } }); // chico: 4 motores dibujando por software en un mismo servidor de CI
	const c = { name, browser, page, id: (s) => page.getByTestId(s), logs: [] };
	page.on("console", (m) => { const t = m.text(); c.logs.push(t); if (/netplay|motor|Network|Engine error|Error:/i.test(t) && !/already exited/.test(t)) console.log(`    (${name}) ${t.slice(0, 200)}`); });
	page.on("pageerror", (e) => c.logs.push("PAGEERROR " + e.message));
	all.push(c);
	await page.goto(BASE + "/?perf=1&sinpaginas=1");
	await c.id("profile-name").fill(name, { timeout: T });
	await c.id("profile-save").click();
	await c.id("menu-jugar").waitFor({ timeout: T });
	await page.evaluate(() => window.__mugenE2E.desbloquearTodo()); // la historia bloquea personajes: acá se prueba el combate, no el desbloqueo
	return c;
}
const bootLog = (c) => withTimeout(c.page.evaluate(() => (window.__ikemenBootLog || []).join("\n")), 10000, "log").catch(() => "");
const waitLog = (c, re, ms) => c.page.waitForFunction((src) => new RegExp(src).test((window.__ikemenBootLog || []).join("\n")), re.source, { timeout: ms, polling: 500 });
const goOf = (c) => withTimeout(c.page.evaluate(() => window.__mugenPerfGo), 15000, "perfGo");

async function _diffPct(a, b) { // sin uso: en CI 4 motores hacen que las capturas expiren
	const [pa, pb] = await withTimeout(Promise.all([a.page.screenshot({ timeout: 60000 }), b.page.screenshot({ timeout: 60000 })]), 90000, "capturas");
	return withTimeout(a.page.evaluate(async ([x, y]) => {
		const load = (s) => new Promise((r) => { const i = new Image(); i.onload = () => r(i); i.src = "data:image/png;base64," + s; });
		const [ia, ib] = await Promise.all([load(x), load(y)]);
		const cv = new OffscreenCanvas(ia.width, ia.height), g = cv.getContext("2d");
		g.drawImage(ia, 0, 0); const da = g.getImageData(0, 0, ia.width, ia.height).data;
		g.clearRect(0, 0, ia.width, ia.height); g.drawImage(ib, 0, 0); const db = g.getImageData(0, 0, ia.width, ia.height).data;
		let diff = 0, content = 0;
		for (let i = 0; i < da.length; i += 4) {
			if (Math.abs(da[i] - db[i]) > 40 || Math.abs(da[i + 1] - db[i + 1]) > 40 || Math.abs(da[i + 2] - db[i + 2]) > 40) diff++;
			if (da[i] + da[i + 1] + da[i + 2] > 30) content++;
		}
		return { diffPct: +(100 * diff / (da.length / 4)).toFixed(2), contentPct: +(100 * content / (da.length / 4)).toFixed(1) };
	}, [pa.toString("base64"), pb.toString("base64")]), 60000, "comparación");
}

try {
	const cs = await Promise.all(["Anfitrion", "Amigo"].map(client));
	const [h, g] = cs;
	log("2 navegadores independientes con sesión propia");
	await go(h, "menu-jugar", "menu-arcade");
	await h.id("ar-coop").click({ timeout: T });
	const code = (await h.id("room-code").innerText({ timeout: T })).trim();
	await go(g, "menu-jugar", "menu-sala", "menu-join");
	await g.id("join-code").fill(code);
	await g.id("join-submit").click();
	await g.id("arcade-sala").waitFor({ timeout: T });
	await h.page.waitForFunction(() => { const b = document.querySelector('[data-testid="ar-room-start"]'); return b && !b.disabled; }, null, { timeout: T });
	await h.id("ar-room-start").click();
	await h.page.waitForFunction(() => { const b = document.querySelector('[data-testid="ar-combatir"]'); return b && !b.disabled; }, null, { timeout: T + 30000 });
	const arc = await h.page.evaluate(async () => { const r = await fetch("roster.json", { cache: "no-store" }).then((x) => x.json()); return r.chars.length; });
	log(`arcade ${code} con 2 jugadores (${arc} personajes en el catálogo)`);
	await h.id("ar-combatir").click();
	for (const c of cs) await c.page.waitForFunction(() => window.__mugenNetState && window.__mugenNetState.started, null, { timeout: 240000 });
	for (const c of cs) {
		const l = await c.page.evaluate(() => window.__mugenNetState.log.join("\n"));
		if (!/-tmode1 1 -tmode2 0/.test(l) || !/-p3 /.test(l) || !/-p2\.ai \d/.test(l)) throw new Error(`${c.name}: línea de comandos inesperada: ${l.slice(-300)}`);
	}
	log("los 2 motores arrancaron en 2 contra 1 con la IA de rival");
	for (const c of cs) await waitLog(c, /netplay 2vs2: conectado/, 240000);
	for (const c of cs) await waitLog(c, /Network synchronized \(2vs2\)/, 300000);
	log("partida sincronizada (semilla y tiempo comunes)");
	for (const c of cs) {
		const bl = await bootLog(c);
		const m = bl.match(/Network synchronized \(2vs2\).*slot=(\d)/);
		if (m) log(`${c.name}: jugador del motor P${+m[1] + 1}`);
	}
	await h.page.waitForTimeout(8000);
	const keys = [["ArrowRight", "z"], ["ArrowLeft", "x"]];
	const pos = async () => { const e = JSON.parse((await goOf(h)).estado || "{}"); const k = Object.keys(e).sort((x, y) => x - y); return k.length ? e[k[k.length - 1]].replace(/:\d+,/g, ":") : ""; };
	let inicio = "";
	for (let k = 0; k < 60 && !inicio; k++) { inicio = await pos(); if (!inicio) await h.page.waitForTimeout(2000); }
	const finTeclas = Date.now() + 200000;
	let ronda = 0;
	while (Date.now() < finTeclas) {
		ronda++;
		await Promise.all(cs.map(async (c, i) => {
			await c.page.keyboard.down(keys[i][0]);
			await c.page.waitForTimeout(2500);
			await c.page.keyboard.up(keys[i][0]);
			for (let k = 0; k < 4; k++) { await c.page.keyboard.press(keys[i][1]); await c.page.waitForTimeout(300); }
		}));
		const ahora = await pos();
		if (ahora && ahora !== inicio) break;
	}
	log(`los 2 mandaron teclas (${ronda} tandas); posiciones ${inicio} → ${await pos()}`);
	await h.page.waitForTimeout(4000);
	const t1 = await Promise.all(cs.map(goOf));
	await h.page.waitForTimeout(5000);
	const t2 = await Promise.all(cs.map(goOf));
	for (let i = 0; i < 2; i++) {
		const adv = t2[i].matchTime - t1[i].matchTime;
		log(`${cs[i].name}: matchTime ${t1[i].matchTime} → ${t2[i].matchTime} (+${adv}), ${t2[i].players.length} personajes`);
		if (!(adv > 0)) throw new Error(`${cs[i].name}: la pelea no avanza`);
		if (t2[i].players.length < 3) throw new Error(`${cs[i].name}: no están los 3 personajes (2 contra 1)`);
	}
	const sig = (gg) => JSON.stringify((gg.players || []).map((p) => [p.p, p.id, p.tierBase]));
	if (sig(t2[1]) !== sig(t2[0])) throw new Error(`personajes distintos ${sig(t2[1])} vs ${sig(t2[0])}`);
	log("mismos personajes y tiers en los dos: " + sig(t2[0]));
	await h.page.waitForTimeout(10000);
	const est = await Promise.all(cs.map(async (c) => JSON.parse((await goOf(c)).estado || "{}")));
	const comunes = Object.keys(est[0]).filter((t) => est.every((e) => t in e)).sort((x, y) => x - y);
	log(`huellas comunes: ${comunes.length}`);
	if (comunes.length < 3) throw new Error("muy pocas huellas comunes para comparar");
	for (const t of comunes) if (est[1][t] !== est[0][t]) throw new Error(`desincronización (incluye a la IA) en matchTime ${t}: ${est[0][t]} | ${est[1][t]}`);
	log(`estado idéntico en los 2 (con la IA del rival) en ${comunes.length} momentos`);
	const movio = new Set(comunes.map((t) => est[0][t])).size > 1;
	if (!movio) {
		const pasos = Math.min(...t2.map((gg, i) => (gg.matchTime - t1[i].matchTime) / 5));
		if (pasos >= 6) throw new Error("el estado no cambió en toda la pelea (¿llegan las entradas?)");
		log(`AVISO: la CI corrió a ${pasos.toFixed(1)} pasos/s: no se pudo comprobar el movimiento por teclas`);
	}
	const fatal = (l) => /PAGEERROR|Synchronization error|Cannot connect|BOOT-ERROR|datos distintos/.test(l);
	for (const c of cs) {
		const bad = c.logs.concat((await bootLog(c)).split("\n")).filter(fatal);
		if (bad.length) throw new Error(`${c.name}: ${bad.slice(0, 3).join(" | ")}`);
	}
	console.log("NETPLAY ARCADE COOP E2E OK");
} catch (e) {
	console.error("NETPLAY ARCADE COOP E2E FALLÓ en el paso", step + 1, e.message);
	process.exitCode = 1;
} finally {
	for (const c of all) {
		console.log(`--- ${c.name} (log del motor) ---`);
		console.log((await bootLog(c)).split("\n").filter((l) => /netplay|Network|Tier|error|Error/i.test(l)).slice(-20).join("\n"));
		await c.page.screenshot({ path: `shots/final-coop-${c.name}.png`, timeout: 20000 }).catch(() => {});
		await withTimeout(c.browser.close(), 20000, "cerrar").catch(() => {});
	}
}
process.exit(process.exitCode || 0);
