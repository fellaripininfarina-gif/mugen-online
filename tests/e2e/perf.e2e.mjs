// Medición de rendimiento de una pelea (no es una prueba que falle: informa).
//  - FPS y trabajo del motor por fotograma (ms) a velocidad normal y con la CPU
//    ralentizada 4× (simula una PC o un celular más débil).
//  - Perfil de CPU de la pestaña (Chrome DevTools Protocol): las funciones del motor
//    (WebAssembly) y de JavaScript que más tiempo propio consumen.
// En CI no hay GPU (SwiftShader dibuja por software en otro proceso), así que los FPS
// absolutos son peores que en una PC real; el trabajo del motor (workMs) y el perfil
// de CPU sí son comparables entre versiones.
// Uso: BASE_URL=https://mugen-online.pages.dev node perf.e2e.mjs
import { chromium } from "playwright";
import { mkdirSync, writeFileSync } from "node:fs";

const BASE = process.env.BASE_URL || "https://mugen-online.pages.dev";
const PARTIDA = process.env.PARTIDA || "Roger,GojoShinjuku";
const MUESTRA_S = +(process.env.MUESTRA_S || 15);
const ARGS = ["--use-gl=angle", "--use-angle=swiftshader", "--enable-unsafe-swiftshader", "--ignore-gpu-blocklist", "--autoplay-policy=no-user-gesture-required"];
mkdirSync("shots", { recursive: true });
const t0 = Date.now();
const log = (m) => console.log(`+${((Date.now() - t0) / 1000).toFixed(0)}s ${m}`);
setTimeout(() => { console.error("VIGÍA: la medición superó 15 minutos"); process.exit(1); }, 15 * 60 * 1000).unref();

const browser = await chromium.launch({ args: ARGS });
const page = await browser.newPage({ viewport: { width: 1280, height: 720 } });
const logs = [];
page.on("console", (m) => logs.push(m.text()));
page.on("pageerror", (e) => logs.push("PAGEERROR " + e.message));
const cdp = await page.context().newCDPSession(page);

await page.goto(`${BASE}/?perf=1&invitado=1&partida=${PARTIDA}&ai=4&ai1=4&s=stages%2Fstage0-720.def`);
await page.waitForFunction(() => (window.__mugenPerfGo?.players || []).length >= 2 && window.__mugenPerfGo.matchTime > 0, null, { timeout: 300000, polling: 1000 });
log(`pelea en curso (${PARTIDA})`);
await page.waitForTimeout(5000);

{
	const vistos = { 1: [], 2: [] }, ult = { 1: -1, 2: -1 };
	for (let i = 1; i <= 80; i++) {
		await page.waitForTimeout(1000);
		const d = JSON.parse(await page.evaluate(() => window.__mugenPerfGo.diag || "[]"));
		for (const e of d) if (e.T > ult[e.P]) { ult[e.P] = e.T; const k = `s${e.St}/a${e.Anim}@${Math.round(e.PX)},${Math.round(e.PY)}${e.Inv ? "i" : ""}`; const l = vistos[e.P]; if (!l.length || l[l.length - 1].k !== k) l.push({ t: e.T, k }); }
	}
	for (const p of [1, 2]) {
		const l = vistos[p];
		log(`P${p} cambios ${l.length}; primeros: ` + l.slice(0, 50).map((x) => `${x.t}:${x.k}`).join(" "));
		log(`P${p} ultimos: ` + l.slice(-30).map((x) => `${x.t}:${x.k}`).join(" "));
		const est = {}; for (const x of l) { const s = x.k.split("/")[0]; est[s] = (est[s] || 0) + 1; }
		log(`P${p} estados: ${JSON.stringify(est)}`);
	}
}

async function medir(etiqueta) {
	const desde = await page.evaluate(() => window.__mugenPerfHistory.length);
	await page.waitForTimeout(MUESTRA_S * 1000);
	const h = await page.evaluate((d) => window.__mugenPerfHistory.slice(d), desde);
	const prom = (k) => h.reduce((a, s) => a + (s[k] || 0), 0) / Math.max(1, h.length);
	const max = (k) => Math.max(...h.map((s) => s[k] || 0));
	const r = {
		fps: +prom("fps").toFixed(1), fpsMin: Math.min(...h.map((s) => s.fps)), logica: +prom("ticksPerSec").toFixed(1),
		workMs: +prom("workMs").toFixed(2), maxFrameMs: max("maxFrameMs"), glLlamadas: Math.round(prom("glCallsPerFrame")),
		draws: +prom("drawsPerFrame").toFixed(1), gcPorSeg: +prom("gcPerSec").toFixed(2), heapMB: +prom("goHeapMB").toFixed(0),
		texturasPorSeg: +prom("texUploadsPerSec").toFixed(1),
	};
	log(`${etiqueta}: ${JSON.stringify(r)}`);
	return r;
}

async function perfil(etiqueta) {
	await cdp.send("Profiler.enable");
	await cdp.send("Profiler.setSamplingInterval", { interval: 200 });
	await cdp.send("Profiler.start");
	await page.waitForTimeout(MUESTRA_S * 1000);
	const { profile } = await cdp.send("Profiler.stop");
	writeFileSync(`shots/perfil-${etiqueta}.cpuprofile`, JSON.stringify(profile));
	// Tiempo propio por función: cada muestra cuenta para el nodo hoja.
	const porId = new Map(profile.nodes.map((n) => [n.id, n]));
	const cuenta = new Map();
	for (const id of profile.samples) cuenta.set(id, (cuenta.get(id) || 0) + 1);
	const total = profile.samples.length;
	const propio = new Map();
	for (const [id, c] of cuenta) {
		const f = porId.get(id).callFrame;
		const archivo = (f.url || "").split("/").pop().replace(/\?.*$/, "");
		const k = `${f.functionName || "(anónima)"} [${archivo}${f.url && !f.url.includes("wasm") ? ":" + (f.lineNumber + 1) : ""}]`;
		propio.set(k, (propio.get(k) || 0) + c);
	}
	const filas = [...propio].sort((a, b) => b[1] - a[1]);
	const pct = (c) => ((100 * c) / total).toFixed(1).padStart(5) + "%";
	const ocioso = filas.filter(([k]) => /^\((idle|program|garbage collector)\)/.test(k)).map(([k, c]) => `${k.split(" ")[0]} ${pct(c)}`).join(", ");
	log(`perfil ${etiqueta}: ${total} muestras; ${ocioso}`);
	// Agrupado: motor Go (wasm), puente Go↔JS (syscall/js y wasm_exec.js), recolector y JS del sitio.
	const grupos = {};
	for (const [k, c] of filas) {
		let g = "otros";
		if (/^\((idle|program)\)/.test(k)) continue;
		if (/garbage collector/.test(k)) g = "GC de JavaScript";
		else if (/wasm_exec\.js|^syscall\/js\./.test(k)) g = "puente Go↔JS (syscall/js)";
		else if (/^runtime\.(gc|mark|scan|sweep|bgsweep|bgscavenge|greyobject|findObject|heapBits|wbBuf|gcWrite|gcDrain)/.test(k)) g = "GC de Go";
		else if (/^runtime\.(mallocgc|newobject|makeslice|growslice|convT|memclr|memmove|nextFreeFast|newarray|mapassign|mapaccess|makemap|concatstring|slicebytetostring|rawstring)/.test(k)) g = "memoria de Go (asignar/copiar/mapas)";
		else if (/^runtime\./.test(k)) g = "runtime de Go (otros)";
		else if (/^main\./.test(k)) g = "motor (main.*)";
		else if (/\[.*\.js:/.test(k)) g = "JavaScript del sitio/navegador";
		else if (/wasm/.test(k) || /^[a-z0-9_/.]+\.[A-Za-z(]/.test(k)) g = "bibliotecas Go";
		grupos[g] = (grupos[g] || 0) + c;
	}
	const activos = Object.values(grupos).reduce((a, b) => a + b, 0);
	log(`perfil ${etiqueta} por grupo (del tiempo activo): ` + Object.entries(grupos).sort((a, b) => b[1] - a[1]).map(([g, c]) => `${g} ${((100 * c) / activos).toFixed(1)}%`).join(" | "));
	console.log(filas.filter(([k]) => !/^\((idle|program)\)/.test(k)).slice(0, 45).map(([k, c]) => `   ${pct(c)}  ${k}`).join("\n"));
}

try {
	await medir("velocidad normal");
	await perfil("normal");
	await cdp.send("Emulation.setCPUThrottlingRate", { rate: 4 });
	await page.waitForTimeout(3000);
	await medir("CPU 4× más lenta");
	await perfil("cpu-4x");
	await cdp.send("Emulation.setCPUThrottlingRate", { rate: 1 });
	await page.screenshot({ path: "shots/perf.png" });
	const err = logs.filter((l) => l.startsWith("PAGEERROR"));
	if (err.length) log("errores de la página: " + err.slice(0, 5).join(" | "));
	console.log("PERF OK");
} finally {
	await browser.close();
}
