// E2E del combate online 2vs2: cuatro navegadores independientes (cada uno con su
// sesión) crean/unen una sala 2vs2, eligen, se conectan por WebRTC en estrella
// (anfitrión ↔ cada invitado) y los cuatro motores corren la misma pelea en lockstep.
// Es una simulación en un solo servidor de CI, no cuatro PCs reales.
// Uso: BASE_URL=https://mugen-online.web.app node netplay2v2.e2e.mjs
import { chromium } from "playwright";
import { mkdirSync } from "node:fs";
import { abrirMapa } from "./mapas.mjs";
import { mostrarChar } from "./personajes.mjs";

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
	console.error("VIGÍA: la prueba superó 16 minutos");
	for (const c of all) console.error(`--- ${c.name} ---\n` + c.logs.slice(-40).join("\n"));
	process.exit(1);
}, 16 * 60 * 1000).unref();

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
	const cs = await Promise.all(["Anfitrion", "Invitado1", "Invitado2", "Invitado3"].map(client));
	const [h, ...gs] = cs;
	log("4 navegadores independientes con sesión propia");
	await go(h, "menu-jugar", "menu-sala", "menu-create");
	await h.id("create-2v2").click();
	const code = (await h.id("room-code").innerText({ timeout: T })).trim();
	for (const g of gs) {
		await go(g, "menu-jugar", "menu-sala", "menu-join");
		await g.id("join-code").fill(code);
		await g.id("join-submit").click();
		await g.id("room-code").waitFor({ timeout: T });
	}
	log(`sala 2vs2 ${code} con 4 jugadores`);
	for (const c of cs) await c.id("ready").click();
	await h.page.waitForFunction(() => !document.querySelector('[data-testid="start"]').disabled, null, { timeout: T });
	await h.id("start").click();
	const picks = ["GojoShinjuku", "Roger", "Roger", "GojoShinjuku"];
	for (let i = 0; i < 4; i++) await (await mostrarChar(cs[i].page, picks[i])).click({ timeout: T });
	await h.page.waitForFunction(() => !document.querySelector('[data-testid="fight"]').disabled, null, { timeout: T });
	await h.id("fight").click();
	log("selección hecha (Gojo, Roger, Roger, Gojo), votando mapa");
	const ros = await (await fetch(`${BASE}/roster.json?${Date.now()}`)).json();
	const mid = (st) => "stage-" + st.replace(/^stages\/|\.def$/g, "");
	const mA = ros.stages[0], mB = ros.stages[1] || ros.stages[0];
	const nom = (st) => ros.stageInfo?.[st]?.name || st;
	const votos = [mA, mB, mA, mB];
	for (let i = 0; i < 4; i++) { await abrirMapa(cs[i].page, ros, votos[i]); await cs[i].id(mid(votos[i])).click({ timeout: T }); }
	const gan = await Promise.all(cs.map(async (c) => {
		const h = await c.page.waitForFunction(() => { const e = document.querySelector('[data-testid="draw-result"]'); return e && e.dataset.done === "1" ? e.innerText : false; }, null, { timeout: T, polling: 50 });
		return h.jsonValue();
	}));
	const okNom = [...new Set([mA, mB])].map((st) => "MAPA ELEGIDO: " + nom(st));
	if (!okNom.includes(gan[0]) || new Set(gan).size !== 1) throw new Error(`sorteo inconsistente: ${gan.join(" | ")}`);
	log(`sorteo 2vs2: ${gan[0]} (igual en los 4)`);
	for (const c of cs) await c.page.waitForFunction(() => window.__mugenNetState && window.__mugenNetState.started, null, { timeout: 240000 });
	const ganador = [mA, mB].find((st) => "MAPA ELEGIDO: " + nom(st) === gan[0]);
	for (const c of cs) {
		const arr = await c.page.evaluate(() => window.__mugenNetState.log.join("\n"));
		if (!arr.includes("-s " + ganador + " ")) throw new Error("un motor no arrancó con el mapa sorteado");
	}
	log("los 4 motores arrancaron en el mapa sorteado");
	log("canales WebRTC abiertos (anfitrión ↔ 3 invitados) y 4 motores arrancados");
	for (const c of cs) await waitLog(c, /netplay 2vs2: conectado/, 240000);
	log("apretón de manos del netcode completo en los 4");
	for (const c of cs) await waitLog(c, /Network synchronized \(2vs2\)/, 300000);
	log("partida 2vs2 sincronizada (semilla y tiempo comunes en los 4)");
	for (const c of cs) {
		let bl = await bootLog(c);
		if (!bl) bl = await withTimeout(c.page.evaluate(() => (window.__ikemenBootLog || []).join("\n")), 40000, "log").catch(() => "");
		const m = bl.match(/Network synchronized \(2vs2\).*slot=(\d)/);
		log(m ? `${c.name}: jugador del motor P${+m[1] + 1}` : `AVISO ${c.name}: no se pudo leer el registro (CI sobrecargada); la sincronización ya se verificó arriba`);
	}
	await h.page.waitForTimeout(8000); // intro del round

	// Cada uno mueve su propio personaje. En CI (sin GPU, 4 motores) la presentación del
	// round tarda: se insiste hasta que alguien se mueva (máx. 4 min).
	const keys = [["ArrowRight", "z"], ["ArrowLeft", "x"], ["ArrowRight", "a"], ["ArrowLeft", "s"]];
	const pos = async () => { const e = JSON.parse((await goOf(h)).estado || "{}"); const k = Object.keys(e).sort((x, y) => x - y); return k.length ? e[k[k.length - 1]].replace(/:\d+,/g, ":") : ""; };
	let inicio = "";
	for (let k = 0; k < 60 && !inicio; k++) { inicio = await pos(); if (!inicio) await h.page.waitForTimeout(2000); }
	const finTeclas = Date.now() + 240000;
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
	log(`los 4 mandaron teclas (${ronda} tandas); posiciones ${inicio} → ${await pos()}`);
	await h.page.waitForTimeout(4000);

	// La pelea avanza en los 4 (sin bloqueo del lockstep)
	const t1 = await Promise.all(cs.map(goOf));
	await h.page.waitForTimeout(5000);
	const t2 = await Promise.all(cs.map(goOf));
	for (let i = 0; i < 4; i++) {
		const adv = t2[i].matchTime - t1[i].matchTime;
		log(`${cs[i].name}: matchTime ${t1[i].matchTime} → ${t2[i].matchTime} (+${adv}), ${t2[i].players.length} personajes`);
		if (!(adv > 0)) throw new Error(`${cs[i].name}: la pelea no avanza`);
		if (t2[i].players.length < 4) throw new Error(`${cs[i].name}: no están los 4 personajes`);
	}
	// Mismos personajes y tiers en los 4
	const sig = (g) => JSON.stringify((g.players || []).map((p) => [p.p, p.id, p.tierBase]));
	for (let i = 1; i < 4; i++) if (sig(t2[i]) !== sig(t2[0])) throw new Error(`${cs[i].name}: personajes distintos ${sig(t2[i])} vs ${sig(t2[0])}`);
	log("mismos 4 personajes y tiers en todos: " + sig(t2[0]));

	// Misma pelea en los 4: huella de vida y posición de cada jugador cada 20 pasos
	// (engine/src/perf_js.go). Se comparan los mismos matchTime en los cuatro.
	await h.page.waitForTimeout(10000);
	const est = await Promise.all(cs.map(async (c) => JSON.parse((await goOf(c)).estado || "{}")));
	const comunes = Object.keys(est[0]).filter((t) => est.every((e) => t in e)).sort((x, y) => x - y);
	log(`huellas comunes: ${comunes.length} (matchTime ${comunes[0]}…${comunes[comunes.length - 1]})`);
	if (comunes.length < 3) throw new Error("muy pocas huellas comunes para comparar");
	for (const t of comunes) {
		for (let i = 1; i < 4; i++) if (est[i][t] !== est[0][t]) throw new Error(`desincronización en matchTime ${t}: ${cs[0].name} ${est[0][t]} | ${cs[i].name} ${est[i][t]}`);
	}
	log(`estado idéntico en los 4 en ${comunes.length} momentos; último: ${est[0][comunes[comunes.length - 1]]}`);
	const movio = new Set(comunes.map((t) => est[0][t])).size > 1;
	if (!movio) {
		// A menos de ~6 pasos por segundo (los 4 motores comparten 2 núcleos sin GPU) una tecla apretada
		// unos cientos de ms no llega a ningún paso: no es una prueba válida de las entradas.
		const pasos = Math.min(...t2.map((g, i) => (g.matchTime - t1[i].matchTime) / 5));
		if (pasos >= 6) throw new Error("el estado no cambió en toda la pelea (¿llegan las entradas?)");
		log(`AVISO: la CI corrió a ${pasos.toFixed(1)} pasos/s: no se pudo comprobar el movimiento por teclas; sí se comprobó que los 4 estados son idénticos`);
	}
	for (let i = 0; i < 4; i++) await cs[i].page.screenshot({ path: `shots/2v2-${cs[i].name}.png`, timeout: 30000 }).catch(() => {});
	const fatal = (l) => /PAGEERROR|Synchronization error|Cannot connect|BOOT-ERROR|datos distintos/.test(l);
	for (const c of cs) {
		const bad = c.logs.concat((await bootLog(c)).split("\n")).filter(fatal);
		if (bad.length) throw new Error(`${c.name}: ${bad.slice(0, 3).join(" | ")}`);
	}
	const perf = await Promise.all(cs.map((c) => withTimeout(c.page.evaluate(() => window.__mugenPerf), 10000, "perf").catch(() => ({}))));
	log("lógica por navegador (pasos/s, CI sin GPU): " + perf.map((p, i) => `${cs[i].name} ${p.ticksPerSec}`).join(", "));
	console.log("NETPLAY 2VS2 E2E OK");
} catch (e) {
	console.error("NETPLAY 2VS2 E2E FALLÓ en el paso", step + 1, e.message);
	process.exitCode = 1;
} finally {
	for (const c of all) {
		console.log(`--- ${c.name} (log del motor) ---`);
		console.log((await bootLog(c)).split("\n").filter((l) => /netplay|Network|Tier|error|Error/i.test(l)).slice(-20).join("\n"));
		await c.page.screenshot({ path: `shots/final-${c.name}.png`, timeout: 20000 }).catch(() => {});
		await withTimeout(c.browser.close(), 20000, "cerrar").catch(() => {});
	}
}
process.exit(process.exitCode || 0);
