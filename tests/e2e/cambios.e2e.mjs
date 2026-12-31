// Temporal: prueba del botón CAMBIO con el motor real. Uso: BASE_URL=http://127.0.0.1:8080 node cambios.e2e.mjs
import { chromium } from "playwright";
const BASE = process.env.BASE_URL || "http://127.0.0.1:8080";
const ARGS = ["--use-gl=angle", "--use-angle=swiftshader", "--enable-unsafe-swiftshader", "--ignore-gpu-blocklist"];
// cada lado: 5 titulares y 3 suplentes (-p11 a -p16, pasa de los 12 números de jugador del motor)
const A = ["Coby", "Coby", "Coby", "Coby", "Coby", "Tiamat", "Tiamat", "Tiamat"], B = ["SaitamaV2", "ThorIW", "Saitama", "SonicBlack", "Yuta", "Yuta", "Yuta", "Yuta"];
const argv = ["-tmode1", "2", "-tmode2", "2", "-titulares", "5"];
A.forEach((c, m) => argv.push(`-p${2 * m + 1}`, c, `-p${2 * m + 1}.ai`, "8", `-tier${2 * m + 1}`, m >= 5 ? "S" : "10"));
B.forEach((c, m) => argv.push(`-p${2 * m + 2}`, c, `-p${2 * m + 2}.ai`, "8", `-tier${2 * m + 2}`, "S"));
argv.push("-s", "stages/stage0-720.def", "-time", "30", "-seed", "1234", "-nosound", "-speedtest", "16");
const browser = await chromium.launch({ args: ARGS });
async function pelea(nombre, extra, cambio) {
	const page = await browser.newPage({ viewport: { width: 960, height: 540 } });
	const logs = [];
	page.on("console", (m) => logs.push(m.text()));
	page.on("pageerror", (e) => logs.push("PAGEERROR " + e.message));
	await page.goto(`${BASE}/?perf=1&nosubir=1`);
	await page.waitForFunction(() => window.__mugenStartEngine);
	await page.evaluate(([args, cambio]) => {
		window.__fin = null; window.__vistos = [];
		window.__mugenOnEngineExit = (code) => { window.__fin = { code, r: window.__mugenMatchResult ? JSON.parse(JSON.stringify(window.__mugenMatchResult)) : null, turnos: window.__mugenTurnos }; };
		if (cambio) window.__mugenCambio = cambio;
		setInterval(() => { const p = window.__mugenPerfGo?.players?.find((x) => x.p === 1); if (p && !window.__vistos.some((v) => v.m === p.m && v.id === p.id)) window.__vistos.push({ m: p.m, id: p.id }); }, 100);
		window.__mugenStartEngine(args);
	}, [[...argv, ...extra], cambio]);
	try { await page.waitForFunction(() => window.__fin, null, { timeout: 900000, polling: 1000 }); }
	catch (e) { console.log(nombre, "NO TERMINÓ", logs.slice(-30).join("\n")); process.exit(1); }
	const fin = await page.evaluate(() => ({ ...window.__fin, vistos: window.__vistos }));
	console.log(nombre, JSON.stringify(fin));
	console.log(nombre, "errores:", logs.filter((l) => /PAGEERROR|panic|Error loading|Unable to|can't/i.test(l)).slice(0, 8).join(" | "));
	await page.close();
	return fin;
}
const sinCambio = await pelea("SIN", [], null);
// pedido: el suplente (5) al segundo puesto
const con = await pelea("CON", [], [[0, 6, 7, 3, 4, 1, 2, 5], null]);
const rep = await pelea("REPETIDA", ["-cambios", con.r?.cambios || ""], null);
const fallas = [];
const quien = (f, m1) => f.r.duels.find((d) => d.m1 === m1)?.o1;
if (!con.r?.cambios) fallas.push("no se aplicó el cambio");
if (quien(con, 1) !== 6 || quien(con, 2) !== 7) fallas.push("no entraron los dos suplentes: " + quien(con, 1) + " " + quien(con, 2));
if (JSON.stringify(rep.r?.duels) !== JSON.stringify(con.r?.duels)) fallas.push("la repetición no da igual");
if (!con.vistos.some((v) => v.id === "tiamat")) fallas.push("el suplente nunca se vio en la cancha");
console.log(fallas.length ? "FALLAS: " + fallas.join("; ") : "OK cambios");
await browser.close();
process.exit(fallas.length ? 1 : 0);
