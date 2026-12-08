// E2E del sistema de tiers (partidas locales, IA contra IA).
//  1) 1vs1 Tier S contra Tier 5: vida, ataque y defensa aplicados y daño real medido golpe
//     a golpe (daño base de la técnica contra daño final que aplica el motor).
//  2) 2vs2 local con Tiers S, 1, 2 y 3: vida, ataque y defensa de los cuatro.
// Los valores esperados se leen de content/data/tiers.json (la misma tabla que usa el juego).
// Uso: BASE_URL=https://mugen-online.web.app node tiers.e2e.mjs
import { chromium } from "playwright";
import { mkdirSync, readFileSync } from "node:fs";

const BASE = process.env.BASE_URL || "https://mugen-online.web.app";
const TIERS = JSON.parse(readFileSync(new URL("../../content/data/tiers.json", import.meta.url))).tiers;
const ARGS = ["--use-gl=angle", "--use-angle=swiftshader", "--enable-unsafe-swiftshader", "--ignore-gpu-blocklist", "--autoplay-policy=no-user-gesture-required"];
const FIGHT_MS = +(process.env.FIGHT_MS || 150000);
mkdirSync("shots", { recursive: true });
const t0 = Date.now();
let step = 0;
const log = (m) => console.log(`[${++step}] +${((Date.now() - t0) / 1000).toFixed(0)}s ${m}`);
setTimeout(() => { console.error("VIGÍA: la prueba de tiers superó 14 minutos"); process.exit(1); }, 14 * 60 * 1000).unref();
const fails = [];
const check = (ok, msg) => { log((ok ? "OK   " : "FALLA ") + msg); if (!ok) fails.push(msg); };

async function match(query, label) {
	const browser = await chromium.launch({ args: ARGS });
	const page = await browser.newPage({ viewport: { width: 1280, height: 720 } });
	const logs = [];
	page.on("console", (m) => logs.push(m.text()));
	page.on("pageerror", (e) => logs.push("PAGEERROR " + e.message));
	await page.goto(`${BASE}/?perf=1&invitado=1&${query}`);
	const players = async () => page.evaluate(() => window.__mugenPerfGo?.players || []);
	await page.waitForFunction(() => (window.__mugenPerfGo?.players || []).length >= 2 && window.__mugenPerfGo.matchTime > 0, null, { timeout: 240000, polling: 1000 });
	log(`${label}: pelea en curso`);
	return { browser, page, logs, players, close: async () => { await page.screenshot({ path: `shots/tiers-${label}.png` }).catch(() => {}); await browser.close().catch(() => {}); } };
}

function expectStats(p, tier) {
	const t = TIERS[tier];
	check(p.tier === tier, `P${p.p} tiene tier ${tier} (motor: "${p.tier}")`);
	check(p.lifeMax === t.vida, `P${p.p} Tier ${tier}: vida máxima ${p.lifeMax} = ${t.vida}`);
	check(p.attackBase === t.ataque && Math.abs(p.attack - t.ataque) < 0.01, `P${p.p} Tier ${tier}: ataque ${p.attack} = ${t.ataque}`);
	check(p.defenceBase === t.defensa && Math.abs(p.defence - t.defensa) < 0.01, `P${p.p} Tier ${tier}: defensa ${p.defence} = ${t.defensa}`);
}

try {
	// ---------- 1vs1 S contra 5 ----------
	const m = await match("partida=kfm,kfm&ai=8&ai1=8&tiers=S,5", "S-vs-5");
	let ps = await m.players();
	expectStats(ps[0], "S");
	expectStats(ps[1], "5");
	check(ps[0].life === ps[0].lifeMax && ps[1].life === ps[1].lifeMax, `barras llenas al empezar (${ps[0].life}/${ps[0].lifeMax}, ${ps[1].life}/${ps[1].lifeMax})`);
	log(`dejando pelear a la IA ${FIGHT_MS / 1000} s (en CI el motor va lento: sin GPU)`);
	const end = Date.now() + FIGHT_MS;
	while (Date.now() < end) {
		await m.page.waitForTimeout(10000);
		ps = await m.players();
		const [a, b] = ps;
		if (a.cleanHits >= 4 && b.cleanHits >= 4) break;
	}
	const [s, five] = ps;
	const ratio = (p) => (p.cleanBase ? p.cleanFinal / p.cleanBase : NaN);
	// Daño recibido por el Tier 5 (golpes del Tier S): ×150/100 ; por el Tier S (golpes del Tier 5): ×100/150
	const exp5 = TIERS.S.ataque / TIERS["5"].defensa, expS = TIERS["5"].ataque / TIERS.S.defensa;
	log(`Tier 5 recibió ${five.hits} golpes: base ${five.dmgBase} → final ${five.dmgFinal} | sin otros modificadores: ${five.cleanHits} golpes, base ${five.cleanBase} → ${five.cleanFinal} (×${ratio(five).toFixed(3)}, esperado ×${exp5.toFixed(3)})`);
	log(`Tier S recibió ${s.hits} golpes: base ${s.dmgBase} → final ${s.dmgFinal} | sin otros modificadores: ${s.cleanHits} golpes, base ${s.cleanBase} → ${s.cleanFinal} (×${ratio(s).toFixed(3)}, esperado ×${expS.toFixed(3)})`);
	log(`vida actual: Tier S ${s.life}/${s.lifeMax}, Tier 5 ${five.life}/${five.lifeMax}`);
	check(five.cleanHits > 0 && s.cleanHits > 0, "hubo golpes en ambos sentidos para medir");
	// El motor redondea cada golpe al entero y aplica mínimo 1: tolerancia del 8 %.
	if (five.cleanHits > 0) check(Math.abs(ratio(five) / exp5 - 1) < 0.08, `el ataque del Tier S multiplica el daño ×${ratio(five).toFixed(3)} (esperado ×${exp5.toFixed(3)})`);
	if (s.cleanHits > 0) check(Math.abs(ratio(s) / expS - 1) < 0.08, `la defensa del Tier S reduce el daño ×${ratio(s).toFixed(3)} (esperado ×${expS.toFixed(3)})`);
	// La vida perdida incluye además los agarres (TargetLifeAdd), que no pasan por HitDef:
	// en MUGEN ese daño se divide por la defensa del que lo recibe pero no usa el ataque.
	const extra = (p) => p.lifeMax - p.life - p.dmgFinal;
	log(`daño fuera de HitDef (agarres, etc.): Tier S ${extra(s)}, Tier 5 ${extra(five)}`);
	check(extra(s) >= 0 && extra(five) >= 0, "la barra de vida refleja todo el daño registrado");
	check(!m.logs.some((l) => /PAGEERROR|BOOT-ERROR/.test(l)), "sin errores en la página");
	await m.close();

	// ---------- 2vs2 local con S, 1, 2, 3 ----------
	const m2 = await match("partida=kfm,kfm,kfm,kfm&ai=4&ai1=4&tiers=S,1,2,3", "2vs2");
	await m2.page.waitForTimeout(3000);
	const q = await m2.players();
	log(`2vs2: ${q.map((p) => `P${p.p}=${p.tier}(${p.lifeMax}/${p.attack}/${p.defence})`).join(" ")}`);
	check(q.length === 4, "hay 4 jugadores en la pelea");
	// Orden de slots del motor: P1 y P3 equipo 1, P2 y P4 equipo 2; -tier1..4 siguen ese número
	["S", "1", "2", "3"].forEach((t, i) => { const p = q.find((x) => x.p === i + 1); if (p) expectStats(p, t); });
	await m2.close();
} catch (e) {
	fails.push(e.message);
	console.error("ERROR:", e.message);
}
if (fails.length) { console.error("TIERS E2E FALLÓ:\n - " + fails.join("\n - ")); process.exit(1); }
console.log("TIERS E2E OK");
process.exit(0);
