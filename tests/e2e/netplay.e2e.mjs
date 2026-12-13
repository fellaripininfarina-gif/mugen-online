// E2E del combate online 1vs1: dos navegadores independientes crean/unen sala, eligen,
// se conectan por WebRTC y el motor corre el netcode sobre ese canal.
// Uso: BASE_URL=https://mugen-online.web.app node netplay.e2e.mjs
import { chromium } from "playwright";
import { mkdirSync, readFileSync } from "node:fs";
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
// Vigía: si algo se cuelga, volcar estado y salir (que el CI no quede esperando)
const withTimeout = (p, ms, what) => Promise.race([p, new Promise((_, rej) => setTimeout(() => rej(new Error("tiempo agotado: " + what)), ms))]);
setTimeout(async () => {
	console.error("VIGÍA: la prueba superó 12 minutos; volcando estado");
	for (const c of all) console.error(`--- ${c.name} ---\n` + c.logs.filter((l) => !/already exited/.test(l)).slice(-40).join("\n"));
	process.exit(1);
}, 12 * 60 * 1000).unref();

async function client(name, teclas) {
	const browser = await chromium.launch({ args: ARGS }); // navegador propio = máquina independiente
	const page = await browser.newPage({ viewport: { width: 1280, height: 720 } });
	// Teclas personalizadas guardadas desde el menú (web/teclas.js)
	if (teclas) await page.addInitScript((t) => localStorage.setItem("mugen.teclas.p1", JSON.stringify(t)), teclas);
	const c = { name, browser, page, id: (s) => page.getByTestId(s), logs: [] };
	page.on("console", (m) => { const t = m.text(); c.logs.push(t); if (/netplay|motor|Network|Engine error|Error:/i.test(t) && !/already exited/.test(t)) console.log(`    (${name}) ${t.slice(0, 200)}`); });
	page.on("pageerror", (e) => c.logs.push("PAGEERROR " + e.message));
	all.push(c);
	// Tiers y formas de prueba, idénticos en los dos navegadores (entran en la huella que
	// compara el motor): host Tier 3 con 2 formas, invitado Tier 5 con 1 forma.
	const F = (k) => encodeURIComponent(`(gametime % 160) >= ${k * 40}`);
	await page.goto(BASE + `/?perf=1&sinpaginas=1&pruebatiers=3,5&pruebaformas1=${F(1)}|${F(2)}&pruebaformas2=${F(2)}`);
	await c.id("profile-name").fill(name, { timeout: T });
	await c.id("profile-save").click();
	await c.id("menu-jugar").waitFor({ timeout: T });
	await page.evaluate(() => window.__mugenE2E.desbloquearTodo()); // la historia bloquea personajes: acá se prueba el combate, no el desbloqueo
	return c;
}
const bootLog = (c) => withTimeout(c.page.evaluate(() => (window.__ikemenBootLog || []).join("\n")), 10000, "log").catch(() => "");
async function waitLog(c, re, ms) {
	await c.page.waitForFunction((src) => new RegExp(src).test((window.__ikemenBootLog || []).join("\n")), re.source, { timeout: ms, polling: 500 });
}
async function shotDiff(a, b, label) {
	const [pa, pb] = await withTimeout(Promise.all([a.page.screenshot({ path: `shots/${label}-${a.name}.png`, timeout: 60000 }), b.page.screenshot({ path: `shots/${label}-${b.name}.png`, timeout: 60000 })]), 90000, "capturas");
	// comparar en el navegador: % de píxeles distintos (umbral por canal 40)
	return withTimeout(a.page.evaluate(async ([x, y]) => {
		const load = (b64) => new Promise((r) => { const i = new Image(); i.onload = () => r(i); i.src = "data:image/png;base64," + b64; });
		const [ia, ib] = await Promise.all([load(x), load(y)]);
		const cv = new OffscreenCanvas(ia.width, ia.height), g = cv.getContext("2d");
		g.drawImage(ia, 0, 0); const da = g.getImageData(0, 0, ia.width, ia.height).data;
		g.clearRect(0, 0, ia.width, ia.height); g.drawImage(ib, 0, 0); const db = g.getImageData(0, 0, ia.width, ia.height).data;
		let diff = 0, nonBlack = 0;
		for (let i = 0; i < da.length; i += 4) {
			if (Math.abs(da[i] - db[i]) > 40 || Math.abs(da[i + 1] - db[i + 1]) > 40 || Math.abs(da[i + 2] - db[i + 2]) > 40) diff++;
			if (da[i] + da[i + 1] + da[i + 2] > 30) nonBlack++;
		}
		return { diffPct: +(100 * diff / (da.length / 4)).toFixed(2), contentPct: +(100 * nonBlack / (da.length / 4)).toFixed(1) };
	}, [pa.toString("base64"), pb.toString("base64")]), 60000, "comparación");
}

try {
	const [a, b] = await Promise.all([client("Host"), client("Guest", { x: "KeyM" })]); // el invitado cambió Puño débil a la M
	log("2 navegadores independientes con sesión propia");
	await go(a, "menu-jugar", "menu-sala", "menu-create");
	await a.id("create-1v1").click();
	const code = (await a.id("room-code").innerText({ timeout: T })).trim();
	await go(b, "menu-jugar", "menu-sala", "menu-join");
	await b.id("join-code").fill(code);
	await b.id("join-submit").click();
	await b.id("room-code").waitFor({ timeout: T });
	log(`sala 1vs1 ${code}`);
	for (const c of [a, b]) await c.id("ready").click();
	await a.page.waitForFunction(() => !document.querySelector('[data-testid="start"]').disabled, null, { timeout: T });
	await a.id("start").click();
	for (const c of [a, b]) { await (await mostrarChar(c.page, "GojoShinjuku")).click({ timeout: T }); }
	await a.page.waitForFunction(() => !document.querySelector('[data-testid="fight"]').disabled, null, { timeout: T });
	await a.id("fight").click();
	log("selección hecha, votando mapa");
	const ros = await (await fetch(`${BASE}/roster.json?${Date.now()}`)).json();
	const mapa = ros.stages[0], mapaNom = ros.stageInfo?.[mapa]?.name || mapa;
	for (const c of [a, b]) { await abrirMapa(c.page, ros, mapa); await c.id("stage-" + mapa.replace(/^stages\/|\.def$/g, "")).click({ timeout: T }); } // los dos votan el mismo: gana ese
	await Promise.all([a, b].map((c) => c.page.waitForFunction((n) => (document.querySelector('[data-testid="draw-result"]')?.innerText || "") === "MAPA ELEGIDO: " + n, mapaNom, { timeout: T, polling: 50 })));
	log("sorteo: votaron el mismo mapa y ganó ese en ambos");
	for (const c of [a, b]) await c.page.waitForFunction(() => window.__mugenNetState && window.__mugenNetState.started, null, { timeout: 180000 });
	for (const c of [a, b]) {
		const arr = await c.page.evaluate(() => window.__mugenNetState.log.join("\n"));
		if (!arr.includes("-s " + mapa + " ")) throw new Error("el motor no arrancó con el mapa sorteado");
	}
	log("motores arrancados en el mapa sorteado");
	log("canal WebRTC abierto en ambos y motores arrancados");
	for (const c of [a, b]) await waitLog(c, /netplay web: conectado/, 180000);
	log("apretón de manos del netcode completo");
	for (const c of [a, b]) await waitLog(c, /Network synchronized/, 180000);
	log("partida sincronizada (semilla y tiempo comunes)");

	log("esperando intro del round");
	await a.page.waitForTimeout(8000); // intro del round
	let d = await shotDiff(a, b, "inicio");
	log(`captura inicio: diferencia ${d.diffPct}% (contenido ${d.contentPct}%)`);

	log("enviando teclas");
	// El host camina y ataca; el invitado camina hacia atrás y salta
	await a.page.bringToFront();
	await a.page.keyboard.down("ArrowRight"); await b.page.keyboard.down("ArrowRight");
	await a.page.waitForTimeout(1500);
	await a.page.keyboard.up("ArrowRight"); await b.page.keyboard.up("ArrowRight");
	for (let i = 0; i < 12; i++) { await a.page.keyboard.press("z"); await b.page.keyboard.press("m"); await a.page.waitForTimeout(250); }
	// Las teclas del jugador llegan al motor (13 acciones del Jugador 1 en cada navegador)
	for (const c of [a, b]) {
		const bl = await bootLog(c);
		if (!/Teclas P1: 13 acciones/.test(bl + "\n" + c.logs.join("\n"))) throw new Error(`${c.name}: el motor no aplicó las teclas del jugador`);
	}
	const xb = await b.page.evaluate(() => window.__mugenTeclas.get(1).x);
	if (xb !== "KeyM") throw new Error("el invitado no conserva su tecla personalizada");
	log("teclas personalizadas aplicadas por el motor (invitado: Puño débil = M)");
	await a.page.waitForTimeout(3000); // dejar que se asiente
	// En CI (sin GPU, pocos FPS) cada navegador puede estar en un fotograma distinto al
	// capturar; se toman hasta 3 pares y se usa el más parecido. Una desincronización
	// real difiere en todos.
	d = await shotDiff(a, b, "tras-golpes");
	for (let k = 0; k < 2 && d.diffPct > 12; k++) {
		log(`captura tras golpes: diferencia ${d.diffPct}%, repitiendo`);
		await a.page.waitForTimeout(1500);
		const d2 = await shotDiff(a, b, "tras-golpes");
		if (d2.diffPct < d.diffPct) d = d2;
	}
	log(`captura tras golpes: diferencia ${d.diffPct}% (contenido ${d.contentPct}%)`);
	const fatal = (l) => /PAGEERROR|Synchronization error|Cannot connect|BOOT-ERROR/.test(l);
	for (const c of [a, b]) {
		const bad = c.logs.filter(fatal);
		if (bad.length) throw new Error(`${c.name}: ${bad.join(" | ")}`);
	}
	if (d.contentPct < 5) throw new Error("las capturas están vacías: el motor no está dibujando");
	if (d.diffPct > 12) throw new Error(`las dos pantallas difieren ${d.diffPct}%: posible desincronización`);
	const perfOf = (c) => withTimeout(c.page.evaluate(() => window.__mugenPerf), 10000, "perf");
	const pa = await perfOf(a), pb = await perfOf(b);
	log(`rendimiento host: ${pa.fps} FPS, lógica ${pa.ticksPerSec}/s, trabajo ${pa.workMs} ms | invitado: ${pb.fps} FPS, lógica ${pb.ticksPerSec}/s`);
	// Ventana del invitado "oculta": el motor debe seguir a velocidad real (temporizador en Worker)
	await b.page.evaluate(() => Object.defineProperty(document, "hidden", { get: () => true, configurable: true }));
	await a.page.waitForTimeout(6000);
	const ha = await perfOf(a), hb = await perfOf(b);
	log(`invitado oculto → host lógica ${ha.ticksPerSec}/s, invitado lógica ${hb.ticksPerSec}/s`);
	await b.page.evaluate(() => delete document.hidden);
	// Los runners de CI dibujan por software (sin GPU): los FPS absolutos no sirven para juzgar
	// rendimiento. Sólo se exige que ocultar al rival no frene al host respecto de antes.
	if (ha.ticksPerSec < pa.ticksPerSec * 0.6) throw new Error(`con el rival oculto el host cae de ${pa.ticksPerSec} a ${ha.ticksPerSec} pasos/s`);
	// Tiempo ilimitado: regla común a ambos peers, sin reloj ni time-over.
	const goOf = (c) => withTimeout(c.page.evaluate(() => window.__mugenPerfGo), 10000, "perfGo");
	for (const c of [a, b]) {
		const g = await goOf(c);
		log(`${c.name}: maxRoundTime=${g.maxRoundTime} curRoundTime=${g.curRoundTime} matchTime=${g.matchTime}`);
		if (g.maxRoundTime !== -1 || g.curRoundTime !== -1) throw new Error(`${c.name}: la ronda tiene límite de tiempo (${g.maxRoundTime}/${g.curRoundTime})`);
	}
	// Tiers: misma tabla y mismos atributos aplicados en los dos navegadores.
	{
		const [ga, gb] = [await goOf(a), await goOf(b)];
		const sig = (g) => JSON.stringify((g.players || []).map((p) => [p.p, p.id, p.tierBase])); // el tier actual puede variar unos ticks entre navegadores; los cambios se comparan abajo
		log(`tiers host ${ga.tiersHash} ${sig(ga)} | invitado ${gb.tiersHash} ${sig(gb)}`);
		if (ga.tiersHash !== gb.tiersHash) throw new Error("la tabla de tiers difiere entre los dos navegadores");
		if (sig(ga) !== sig(gb) || !(ga.players || []).length) throw new Error("los atributos de los personajes no coinciden entre los dos navegadores");
	}
	// Transformaciones: los dos navegadores deben registrar exactamente los mismos cambios.
	{
		const ev = async (c) => JSON.parse((await goOf(c)).formas || "[]");
		const [ea, eb] = [await ev(a), await ev(b)];
		const n = Math.min(ea.length, eb.length);
		log(`formas: host ${ea.length} cambios, invitado ${eb.length}; primeros: ${ea.slice(0, 4).map((e) => `P${e.P} ${e.TierDesde}→${e.TierHasta} ${e.VidaDespues}/${e.MaxDespues}`).join(", ")}`);
		if (n < 2) throw new Error(`hubo muy pocas transformaciones para comparar (${ea.length}/${eb.length})`);
		if (JSON.stringify(ea.slice(0, n)) !== JSON.stringify(eb.slice(0, n))) throw new Error("las transformaciones o la vida difieren entre los dos navegadores");
		if (!ea.some((e) => e.P === 1 && e.TierDesde === "3" && e.TierHasta === "2")) throw new Error("no se vio la transformación Tier 3 → Tier 2 en el online");
	}
	// Cambio de tamaño en plena pelea (16:10): sin reiniciar, sin deformar y sin franjas negras.
	await b.page.setViewportSize({ width: 1280, height: 800 });
	await b.page.waitForTimeout(2500);
	// En CI (sin GPU) el relleno de los márgenes puede tardar en pintarse: hasta 20 s.
	await b.page.waitForFunction(() => {
		const amb = document.getElementById("mugen-ambient");
		if (!amb || !document.documentElement.classList.contains("mo-has-bars")) return false;
		const px = amb.getContext("2d").getImageData(0, 0, amb.width, amb.height).data;
		let t = 0; for (let i = 0; i < px.length; i += 4) t += px[i] + px[i + 1] + px[i + 2];
		return t / (px.length / 4) / 3 > 1;
	}, null, { timeout: 20000, polling: 1000 }).catch(() => {});
	const geo = await b.page.evaluate(() => {
		const r = document.getElementById("ikemen-canvas").getBoundingClientRect();
		const amb = document.getElementById("mugen-ambient");
		let lum = -1;
		if (amb) { const px = amb.getContext("2d").getImageData(0, 0, amb.width, amb.height).data; let t = 0; for (let i = 0; i < px.length; i += 4) t += px[i] + px[i + 1] + px[i + 2]; lum = t / (px.length / 4) / 3; }
		return { w: r.width, h: r.height, bars: document.documentElement.classList.contains("mo-has-bars"), lum, fs: !!document.getElementById("mugen-fs") };
	});
	log(`16:10 → canvas ${geo.w}x${geo.h} (aspecto ${(geo.w / geo.h).toFixed(3)}), márgenes rellenos=${geo.bars}, brillo relleno=${geo.lum.toFixed(1)}, botón pantalla completa=${geo.fs}`);
	if (Math.abs(geo.w / geo.h - 16 / 9) > 0.01) throw new Error("el canvas se deformó al cambiar el tamaño");
	if (!geo.bars || geo.lum <= 1) throw new Error("los márgenes no se rellenan con la escena");
	if (!geo.fs) throw new Error("falta el botón de pantalla completa");
	const ra = await perfOf(a), rb = await perfOf(b);
	log(`tras redimensionar → host lógica ${ra.ticksPerSec}/s, invitado lógica ${rb.ticksPerSec}/s`);
	// si la pelea ya terminó (el host tampoco avanza) no hay nada que comparar: la lógica se detiene sola
	if (ra.ticksPerSec > 1 && rb.ticksPerSec < pb.ticksPerSec * 0.6) throw new Error(`al redimensionar el invitado cae de ${pb.ticksPerSec} a ${rb.ticksPerSec} pasos/s`);
	for (const c of [a, b]) {
		const g = await goOf(c);
		if (g.curRoundTime !== -1) throw new Error(`${c.name}: el tiempo de ronda empezó a correr`);
	}
	const rtt = await a.page.evaluate(() => window.__mugenNetState.np?.stats.rtt);
	log(`RTT del canal: ${rtt} ms`);
	console.log("NETPLAY E2E OK");
} catch (e) {
	console.error("NETPLAY E2E FALLÓ en el paso", step + 1, e.message);
	process.exitCode = 1;
} finally {
	for (const c of all) {
		console.log(`--- ${c.name} (log del motor, últimas líneas) ---`);
		console.log((await bootLog(c)).split("\n").slice(-25).join("\n"));
		console.log(`--- ${c.name} (consola, filtrado) ---`);
		console.log(c.logs.filter((l) => /netplay|motor|Network|PAGEERROR|error/i.test(l)).slice(-25).join("\n"));
		await c.page.screenshot({ path: `shots/final-${c.name}.png`, timeout: 20000 }).catch(() => {});
		await withTimeout(c.browser.close(), 20000, "cerrar").catch(() => {});
	}
}

process.exit(process.exitCode || 0);
