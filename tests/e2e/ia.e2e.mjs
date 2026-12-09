// E2E de la IA por tier (engine/src/tier_ai.go). Un MISMO personaje con las MISMAS estadísticas
// pelea contra sí mismo con el perfil de IA del Tier S contra el del Tier 5 (-aiprofN fuerza el perfil
// sin tocar vida/ataque/defensa), en las dos posiciones para descontar el lado. Si la IA por tier
// funciona, el perfil S debe hacer más daño y recibir menos que el 5, solo por cómo juega.
// Además: el perfil sigue al tier actual cuando el personaje se transforma.
// Uso: BASE_URL=https://mugen-online.web.app node ia.e2e.mjs
import { chromium } from "playwright";
import fs, { mkdirSync } from "node:fs";
import os from "node:os";
import path from "node:path";

const BASE = process.env.BASE_URL || "https://mugen-online.web.app";
const ARGS = ["--use-gl=angle", "--use-angle=swiftshader", "--enable-unsafe-swiftshader", "--ignore-gpu-blocklist", "--autoplay-policy=no-user-gesture-required"];
const TICKS = +(process.env.IA_TICKS || 9000); // fotogramas de juego a medir por pelea (150 s a 60 fps)
const MAX_MS = +(process.env.IA_MAX_MS || 300000);
const VEL = process.env.IA_SIMVEL || "10"; // la lógica corre 10 veces más rápido que el dibujo (solo pruebas)
mkdirSync("shots", { recursive: true });
const t0 = Date.now();
let step = 0;
const log = (m) => console.log(`[${++step}] +${((Date.now() - t0) / 1000).toFixed(0)}s ${m}`);
setTimeout(() => { console.error("VIGÍA: la prueba de IA superó 32 minutos"); process.exit(1); }, 32 * 60 * 1000).unref();
const fails = [];
const check = (ok, msg) => { log((ok ? "OK   " : "FALLA ") + msg); if (!ok) fails.push(msg); };
const PERFIL = fs.mkdtempSync(path.join(os.tmpdir(), "ia-perfil-"));

async function pelea(query, label, { ticks = TICKS, hasta, maxMs = MAX_MS } = {}) {
	const browser = await chromium.launchPersistentContext(PERFIL, { args: ARGS, viewport: { width: 640, height: 360 } });
	const page = browser.pages()[0] || await browser.newPage();
	const logs = [];
	page.on("console", (m) => logs.push(m.text()));
	page.on("pageerror", (e) => logs.push("PAGEERROR " + e.message));
	await page.goto(`${BASE}/?perf=1&invitado=1&${query}`);
	await page.waitForFunction(() => (window.__mugenPerfGo?.players || []).length >= 2 && window.__mugenPerfGo.matchTime > 0, null, { timeout: 300000, polling: 1000 });
	const get = () => page.evaluate(() => ({ mt: window.__mugenPerfGo.matchTime, players: window.__mugenPerfGo.players, formas: window.__mugenPerfGo.formas }));
	const ini = await get();
	const dmg = [0, 0];
	let prev = ini.players.map((p) => p.life), cur = ini, tr = [];
	const fin = Date.now() + maxMs;
	while (Date.now() < fin) {
		await page.waitForTimeout(2500);
		cur = await get();
		cur.players.forEach((p, i) => { if (i < 2) { dmg[i] += Math.max(0, prev[i] - p.life); prev[i] = p.life; } });
		if (hasta) { const r = hasta(cur); if (r) tr.push(r); if (tr.length) break; }
		else if (cur.mt - ini.mt >= ticks) break;
	}
	const res = { dmg, players: cur.players, ticks: cur.mt - ini.mt, formas: JSON.parse(cur.formas || "[]") || [], logs, tr };
	await page.screenshot({ path: `shots/ia-${label}.png` }).catch(() => {});
	await browser.close().catch(() => {});
	return res;
}

try {
	// ---------- Mismo personaje y mismas estadísticas: perfil S contra perfil 5 ----------
	const sum = { S: { dealt: 0, taken: 0, blocks: 0, attacks: 0, specials: 0, punishes: 0, combos: 0, decisions: 0 }, 5: { dealt: 0, taken: 0, blocks: 0, attacks: 0, specials: 0, punishes: 0, combos: 0, decisions: 0 } };
	for (const [prof, label] of [["S,5", "S-izq"], ["5,S", "S-der"], ["S,5", "S-izq-2"], ["5,S", "S-der-2"]]) {
		const r = await pelea(`partida=Roger,Roger&ai=1&ai1=1&tiers=3,3&tierai=1&simvel=${VEL}&aiprof=${prof}&vida1=1200&vida2=1200`, label);
		const perfiles = prof.split(",");
		r.players.slice(0, 2).forEach((p, i) => {
			const k = perfiles[i];
			sum[k].dealt += r.dmg[1 - i];
			sum[k].taken += r.dmg[i];
			sum[k].blocks += p.aiBlocks; sum[k].attacks += p.aiAttacks; sum[k].specials += p.aiSpecials;
			sum[k].punishes += p.aiPunishes; sum[k].combos += p.aiCombos; sum[k].decisions += p.aiDecisions;
		});
		log(`${label}: ${r.ticks} fotogramas | P1 (${perfiles[0]}) hizo ${r.dmg[1]} y recibió ${r.dmg[0]}; P2 (${perfiles[1]}) hizo ${r.dmg[0]} y recibió ${r.dmg[1]} | tiers motor ${r.players.map((p) => p.tier + "/" + p.aiTier).join(" ")}`);
		check(r.players.every((p) => p.tier === "3"), `${label}: las dos tienen las estadísticas del Tier 3 (vida ${r.players.map((p) => p.lifeMax)})`);
		check(r.players.slice(0, 2).every((p, i) => p.aiTier === perfiles[i]), `${label}: los perfiles de IA son ${perfiles.join(" y ")} (motor: ${r.players.map((p) => p.aiTier)})`);
		check(r.players.slice(0, 2).every((p) => p.aiDecisions > 5), `${label}: el cerebro tomó decisiones (${r.players.map((p) => p.aiDecisions)})`);
		check(!r.logs.some((l) => /PAGEERROR|BOOT-ERROR/.test(l)), `${label}: sin errores en la página`);
	}
	for (const k of ["S", "5"]) log(`perfil ${k}: daño hecho ${sum[k].dealt}, recibido ${sum[k].taken}, ataques ${sum[k].attacks}, especiales ${sum[k].specials}, bloqueos ${sum[k].blocks}, castigos ${sum[k].punishes}, combos ${sum[k].combos}`);
	check(sum.S.dealt + sum[5].dealt > 0, "hubo daño para comparar");
	check(sum.S.dealt > sum[5].dealt, `el perfil S hace más daño que el 5 con las mismas estadísticas (${sum.S.dealt} contra ${sum[5].dealt})`);
	check(sum.S.taken < sum[5].taken, `el perfil S recibe menos daño que el 5 (${sum.S.taken} contra ${sum[5].taken})`);
	check(sum.S.blocks > sum[5].blocks, `el perfil S decide bloquear más que el 5 (${sum.S.blocks} contra ${sum[5].blocks})`);
	check(sum.S.punishes + sum.S.combos >= sum[5].punishes + sum[5].combos, `el perfil S castiga y combea al menos tanto como el 5 (${sum.S.punishes + sum.S.combos} contra ${sum[5].punishes + sum[5].combos})`);

	// ---------- El perfil sigue al tier actual al transformarse ----------
	const rt = await pelea("partida=Goku,Vegeta&ai=1&ai1=1&tierai=1&simvel=" + VEL + "&vida1=700", "transformacion", {
		maxMs: 240000,
		hasta: (c) => c.players.find((p) => p.formLevel > 0 && p.aiTier === p.tier) || null,
	});
	const seen = rt.players.filter((p) => p.formLevel > 0);
	if (!seen.length) log("AVISO: nadie se transformó en esta pelea; el cambio de perfil por transformación no se pudo observar");
	else check(seen.every((p) => p.aiTier === p.tier), `tras transformarse, el perfil de IA es el del tier nuevo (${seen.map((p) => `${p.id}: tier ${p.tier}, perfil ${p.aiTier}`).join("; ")})`);
	check(!rt.logs.some((l) => /PAGEERROR|BOOT-ERROR/.test(l)), "transformación: sin errores en la página");
} catch (e) {
	console.error("E2E IA FALLÓ:", e && e.stack || e);
	process.exit(1);
}
if (fails.length) { console.error("E2E IA: fallaron " + fails.length + " comprobaciones:\n - " + fails.join("\n - ")); process.exit(1); }
log("E2E IA OK");
process.exit(0);
