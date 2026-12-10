// E2E del sistema de tiers (partidas locales, IA contra IA).
//  1) 1vs1 Tier S contra Tier 5: vida, ataque y defensa aplicados y daño real medido golpe
//     a golpe (daño base de la técnica contra daño final que aplica el motor).
//  2) 2vs2 local con Tiers S, 1, 2 y 3: vida, ataque y defensa de los cuatro.
// Los valores esperados se leen de content/data/tiers.json (la misma tabla que usa el juego).
// Uso: BASE_URL=https://mugen-online.web.app node tiers.e2e.mjs
import { chromium } from "playwright";
import fs, { mkdirSync, readFileSync } from "node:fs";
import os from "node:os";
import path from "node:path";

const BASE = process.env.BASE_URL || "https://mugen-online.web.app";
const TIERS = JSON.parse(readFileSync(new URL("../../content/data/tiers.json", import.meta.url))).tiers;
const ARGS = ["--use-gl=angle", "--use-angle=swiftshader", "--enable-unsafe-swiftshader", "--ignore-gpu-blocklist", "--autoplay-policy=no-user-gesture-required"];
const FIGHT_MS = +(process.env.FIGHT_MS || 150000);
mkdirSync("shots", { recursive: true });
const t0 = Date.now();
let step = 0;
const log = (m) => console.log(`[${++step}] +${((Date.now() - t0) / 1000).toFixed(0)}s ${m}`);
setTimeout(() => { console.error("VIGÍA: la prueba de tiers superó 32 minutos"); process.exit(1); }, 32 * 60 * 1000).unref();
const fails = [];
const check = (ok, msg) => { log((ok ? "OK   " : "FALLA ") + msg); if (!ok) fails.push(msg); };

// Un mismo perfil de navegador para todas las peleas, como un jugador que vuelve a
// jugar: la segunda carga debe salir de la caché del navegador (fs-shim/main.js).
const PERFIL = fs.mkdtempSync(path.join(os.tmpdir(), "tiers-perfil-"));
async function match(query, label) {
	const browser = await chromium.launchPersistentContext(PERFIL, { args: ARGS, viewport: { width: 1280, height: 720 } });
	const page = browser.pages()[0] || await browser.newPage();
	const logs = [];
	page.on("console", (m) => logs.push(m.text()));
	page.on("pageerror", (e) => logs.push("PAGEERROR " + e.message));
	const t0 = Date.now();
	// Sin &s= el motor elige un mapa al azar entre los de la lista: se fija el de entrenamiento
	// (liviano, sin serie) para que estas pruebas no dependan del sorteo ni de la localía.
	const mapa = /(^|&)s=/.test(query) ? "" : "&s=" + encodeURIComponent("stages/stage0-720.def");
	await page.goto(`${BASE}/?perf=1&invitado=1&${query}${mapa}`);
	const players = async () => page.evaluate(() => window.__mugenPerfGo?.players || []);
	await page.waitForFunction(() => (window.__mugenPerfGo?.players || []).length >= 2 && window.__mugenPerfGo.matchTime > 0, null, { timeout: 240000, polling: 1000 });
	const pre = logs.find((l) => l.startsWith("fs: boot prefetch done")) || "";
	log(`${label}: pelea en curso a los ${Math.round((Date.now() - t0) / 1000)} s (${pre.replace("fs: boot prefetch done, ", "")})`);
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
	// ---------- Personajes nuevos: cargan y pelean con el tier de tiers.json ----------
	for (const [q, label, esperado] of [
		["partida=Goku,Vegeta,Wesker,Midoriya&ai=6&ai1=6", "nuevos-2vs2", { goku: "2", vegeta: "5", wesker: "3", midoriya: "3" }],
		["partida=VegitoSSB,Ichigo,Rangiku,Springtrap&ai=6&ai1=6", "nuevos2-2vs2", { vegitossb: "S", ichigo: "3", rangiku: "3", springtrap: "5" }],
		["partida=Sukuna,Pain,Dante,Springtrap&ai=6&ai1=6", "nuevos3-2vs2", { sukuna: "1", pain: "1", dante: "4", springtrap: "5" }],
		["partida=Shanks,VegetaMajin,Roger,Dante&ai=6&ai1=6", "nuevos4-2vs2", { shanks: "1", vegetamajin: "3", roger: "1", dante: "4" }],
	]) {
		const mn = await match(q, label);
		const p0 = await mn.players();
		await mn.page.waitForTimeout(30000);
		const p1 = await mn.players();
		const t1 = await mn.page.evaluate(() => window.__mugenPerfGo.matchTime);
		log(`${label}: ${p1.map((p) => `P${p.p} ${p.id} T${p.tier} ${p.life}/${p.lifeMax}`).join(", ")} (matchTime ${t1})`);
		for (const [id, t] of Object.entries(esperado)) {
			const pl = p1.find((p) => p.id === id);
			check(!!pl && pl.tierBase === t && pl.lifeMax >= TIERS[t].vida, `${id} carga con Tier ${t} (vida ${pl?.lifeMax})`);
		}
		check(p1.length === Object.keys(esperado).length && p0.length === p1.length, `${label}: están todos los personajes`);
		const errs = mn.logs.filter((l) => /PAGEERROR|BOOT-ERROR|can't be read|is corrupted|Unrecognized S(FF|ND)|Unable to|Error loading/i.test(l));
		check(errs.length === 0, `${label}: sin errores de carga${errs.length ? ": " + errs.slice(0, 3).join(" | ") : ""}`);
		await mn.close();
	}

	// ---------- Localía: en un mapa de su misma serie el personaje sube 1 tier (tope S) ----------
	{
		const cfg = JSON.parse(readFileSync(new URL("../../content/data/tiers.json", import.meta.url)));
		const orden = cfg.orden, base = (id) => (typeof cfg.personajes[id] === "string" ? cfg.personajes[id] : cfg.personajes[id].tier);
		const subido = (t) => orden[Math.max(0, orden.indexOf(t) - cfg.localia)];
		const [mapa, serieMapa] = Object.entries(cfg.mapas)[0];
		for (const [label, st] of [["local", `stages/${mapa}.def`], ["visita", "stages/stage0-720.def"]]) {
			const ml = await match(`partida=Goku,Vegeta,Wesker,GojoShinjuku&ai=6&ai1=6&s=${encodeURIComponent(st)}`, "localia-" + label);
			const pl = await ml.players();
			for (const p of pl) {
				const home = label === "local" && cfg.series[p.id] === serieMapa;
				const t = home ? subido(base(p.id)) : base(p.id);
				check(p.local === home && p.tierEfectivo === t, `localía (${label}): ${p.id} ${home ? "de local" : "sin localía"}: tier ${p.tierEfectivo} = ${t}`);
				if (p.formLevel === 0) check(p.lifeMax === TIERS[t].vida && p.attackBase === TIERS[t].ataque && p.defenceBase === TIERS[t].defensa, `localía (${label}): ${p.id} con las estadísticas del Tier ${t} (vida ${p.lifeMax})`);
			}
			check(!ml.logs.some((l) => /PAGEERROR|BOOT-ERROR/.test(l)), `localía (${label}): sin errores en la página`);
			await ml.close();
		}
	}

	// ---------- Botón D (tecla Q): los personajes con transformación se transforman al apretarlo ----------
	for (const pj of ["Goku", "Shanks", "Vegeta", "Kenpachi", "Pucci"]) {
		const md = await match(`partida=${pj},Dante&ai=0`, "botonD-" + pj); // P1 humano, P2 quieto
		const fin = Date.now() + 120000;
		let ev = [];
		while (Date.now() < fin) {
			await md.page.keyboard.press("KeyQ");
			await md.page.waitForTimeout(3000);
			ev = (JSON.parse((await md.page.evaluate(() => window.__mugenPerfGo?.formas)) || "[]") || []).filter((e) => e.P === 1);
			if (ev.some((e) => e.Hasta >= 1)) break;
		}
		check(ev.some((e) => e.Hasta >= 1), `${pj}: el botón D lo transforma (${ev.length ? "forma " + ev[0].Desde + "→" + ev[0].Hasta + ", tier " + ev[0].TierDesde + "→" + ev[0].TierHasta : "sin cambio de forma"})`);
		await md.close();
	}

	// ---------- Transformaciones reales de Goku y Vegeta (la IA se transforma al perder vida) ----------
	{
		const esperado = { 1: ["2", "1", "S"], 2: ["5", "4", "3", "2", "1", "S"] }; // P1 Goku, P2 Vegeta
		const mt = await match("partida=Goku,Vegeta&ai=8&ai1=8&vida1=700", "transformaciones");
		const fin = Date.now() + 240000;
		let ev = [];
		while (Date.now() < fin) {
			await mt.page.waitForTimeout(10000);
			ev = JSON.parse((await mt.page.evaluate(() => window.__mugenPerfGo?.formas)) || "[]") || [];
			if (ev.some((e) => e.P === 1 && e.Hasta >= 1) && ev.some((e) => e.P === 2 && e.Hasta >= 2)) break;
		}
		const nombre = { 1: "Goku", 2: "Vegeta" };
		for (const e of ev) log(`${nombre[e.P]}: forma ${e.Desde}→${e.Hasta}, tier ${e.TierDesde}→${e.TierHasta}, vida ${e.VidaAntes}/${e.MaxAntes} → ${e.VidaDespues}/${e.MaxDespues}, ataque ${e.Ataque}, defensa ${e.Defensa}`);
		for (const p of [1, 2]) {
			const mine = ev.filter((e) => e.P === p);
			if (!mine.length) { log(`AVISO ${nombre[p]} no llegó a transformarse en esta pelea`); continue; }
			const malos = mine.filter((e) => {
				const t = esperado[p][e.Hasta];
				return !t || e.TierHasta !== t || e.MaxDespues !== TIERS[t].vida || e.Ataque !== TIERS[t].ataque || e.Defensa !== TIERS[t].defensa;
			});
			check(malos.length === 0, `${nombre[p]}: ${mine.length} cambios de forma, cada uno con el tier y las estadísticas de la tabla${malos.length ? " (mal: " + JSON.stringify(malos[0]) + ")" : ""}`);
		}
		check(!mt.logs.some((l) => /PAGEERROR|BOOT-ERROR/.test(l)), "transformaciones: sin errores en la página");
		await mt.close();
	}

	// ---------- 1vs1 S contra 5 ----------
	const m = await match("partida=GojoShinjuku,GojoShinjuku&ai=8&ai1=8&tiers=S,5", "S-vs-5");
	let ps = await m.players();
	expectStats(ps[0], "S");
	expectStats(ps[1], "5");
	// volumen en vivo durante la pelea: el motor expone el control y el botón 🔊 aparece
	const au = await m.page.evaluate(() => { try { window.__mugenAudio.set("music", 40); window.__mugenAudio.mute(true); window.__mugenAudio.mute(false); return { fn: typeof window.__mugenSetAudio, btn: !!document.querySelector('[data-testid="fight-audio"]'), music: window.__mugenAudio.get().music }; } catch (e) { return { err: String(e) }; } });
	check(au.fn === "function" && au.btn && au.music === 40, `volumen ajustable durante la pelea (${JSON.stringify(au)})`);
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
	// El motor redondea cada golpe al entero (mínimo 1). Con golpes chicos (Gojo tiene muchos de
	// 1-3 de daño) eso pesa: se acepta el 8 % o medio punto por golpe, lo que sea mayor.
	const near = (p, e) => Math.abs(p.cleanFinal - p.cleanBase * e) <= Math.max(0.08 * p.cleanBase * e, 0.6 * p.cleanHits + 1);
	if (five.cleanHits > 0) check(near(five, exp5), `el ataque del Tier S multiplica el daño ×${ratio(five).toFixed(3)} (esperado ×${exp5.toFixed(3)})`);
	if (s.cleanHits > 0) check(near(s, expS), `la defensa del Tier S reduce el daño ×${ratio(s).toFixed(3)} (esperado ×${expS.toFixed(3)})`);
	// La vida perdida incluye además los agarres (TargetLifeAdd), que no pasan por HitDef:
	// en MUGEN ese daño se divide por la defensa del que lo recibe pero no usa el ataque.
	const extra = (p) => p.lifeMax - p.life - p.dmgFinal;
	log(`daño fuera de HitDef (agarres, etc.): Tier S ${extra(s)}, Tier 5 ${extra(five)}`);
	// Gojo (sistema Stardust) recupera vida en el Awakening (LifeAdd), así que la vida perdida puede
	// ser menor que el daño registrado: queda como dato, no como condición.
	check(s.life <= s.lifeMax && five.life <= five.lifeMax, "la vida nunca supera la vida máxima del tier");
	check(!m.logs.some((l) => /PAGEERROR|BOOT-ERROR/.test(l)), "sin errores en la página");
	const sndErr = m.logs.filter((l) => /can't be read|is corrupted|Unrecognized S(FF|ND)/i.test(l));
	check(sndErr.length === 0, `sprites y sonidos optimizados cargan sin errores${sndErr.length ? ": " + sndErr.slice(0, 3).join(" | ") : ""}`);
	await m.close();

	// ---------- Roger (tier de tiers.json: 1) contra Gojo (S), sin forzar tiers ----------
	{
		const r = await match("partida=Roger,GojoShinjuku&ai=8&ai1=8", "Roger-vs-Gojo");
		const pre = r.logs.find((l) => l.startsWith("fs: boot prefetch done")) || "";
		const desdeCache = Number((/desde la caché del navegador: (\d+)/.exec(pre) || [])[1] || 0);
		check(desdeCache > 0, `la segunda carga usa la caché del navegador (${desdeCache} archivos)`);
		const bajadas = Number((/piezas descargadas: (\d+)/.exec(pre) || [])[1] || 0);
		log(`Roger-vs-Gojo: ${bajadas} piezas nuevas (Roger), ${desdeCache} desde la caché (motor, datos y Gojo)`);
		let rp = await r.players();
		expectStats(rp[0], "1");
		expectStats(rp[1], "S");
		const endR = Date.now() + 240000; // en CI (sin GPU) los primeros golpes tardan ~3 min
		while (Date.now() < endR) {
			await r.page.waitForTimeout(10000);
			rp = await r.players();
			if (rp[0].life < rp[0].lifeMax && rp[1].life < rp[1].lifeMax) break;
		}
		log(`Roger ${rp[0].life}/${rp[0].lifeMax} · Gojo ${rp[1].life}/${rp[1].lifeMax}`);
		check(rp[0].life < rp[0].lifeMax || rp[1].life < rp[1].lifeMax, "Roger y Gojo pelean (hubo daño)");
		const err = r.logs.filter((l) => /PAGEERROR|BOOT-ERROR|can't be read|is corrupted|Unrecognized S(FF|ND)/i.test(l));
		check(err.length === 0, `Roger carga sprites y sonidos optimizados sin errores${err.length ? ": " + err.slice(0, 3).join(" | ") : ""}`);
		await r.close();
	}

	// ---------- 2vs2 local con S, 1, 2, 3 ----------
	const m2 = await match("partida=GojoShinjuku,GojoShinjuku,GojoShinjuku,GojoShinjuku&ai=4&ai1=4&tiers=S,1,2,3", "2vs2");
	await m2.page.waitForTimeout(3000);
	const q = await m2.players();
	log(`2vs2: ${q.map((p) => `P${p.p}=${p.tier}(${p.lifeMax}/${p.attack}/${p.defence})`).join(" ")}`);
	check(q.length === 4, "hay 4 jugadores en la pelea");
	// Orden de slots del motor: P1 y P3 equipo 1, P2 y P4 equipo 2; -tier1..4 siguen ese número
	["S", "1", "2", "3"].forEach((t, i) => { const p = q.find((x) => x.p === i + 1); if (p) expectStats(p, t); });
	await m2.close();

	// ---------- Transformaciones: 2vs2 local con bases 5, 3, 1 y S ----------
	// Formas de prueba con un ciclo determinista (GameTime): base → forma 1 → 2 → 3 → base…
	// Cubre 5→4, 3→2, transformaciones consecutivas, 1→S, S que se transforma, regreso a la
	// forma base, repetición (varios ciclos) y poca vida (P1 empieza con 40 de vida).
	const CYC = 160, F = (k) => encodeURIComponent(`(gametime % ${CYC}) >= ${k * CYC / 4}`);
	const formas = `${F(1)}|${F(2)}|${F(3)}`;
	const bases = ["5", "3", "1", "S"];
	const m3 = await match(`partida=GojoShinjuku,GojoShinjuku,GojoShinjuku,GojoShinjuku&ai=4&ai1=4&tiers=${bases.join(",")}&vida1=40` + [1, 2, 3, 4].map((i) => `&formas${i}=${formas}`).join(""), "formas");
	const ORD = ["S", "1", "2", "3", "4", "5"];
	const raise = (t, n) => ORD[Math.max(0, ORD.indexOf(t) - n)];
	let evs = [];
	const endF = Date.now() + FIGHT_MS;
	while (Date.now() < endF) {
		await m3.page.waitForTimeout(10000);
		evs = JSON.parse((await m3.page.evaluate(() => window.__mugenPerfGo?.formas)) || "[]");
		const backs = evs.filter((e) => e.Hasta === 0).length;
		if (backs >= 8) break; // al menos dos ciclos completos por jugador
	}
	log(`transformaciones registradas: ${evs.length}`);
	for (const e of evs.slice(0, 14)) log(`   P${e.P} forma ${e.Desde}→${e.Hasta}: Tier ${e.TierDesde}→${e.TierHasta}, vida ${e.VidaAntes}/${e.MaxAntes} → ${e.VidaDespues}/${e.MaxDespues}, ATQ ${e.Ataque} DEF ${e.Defensa}`);
	let bad = 0;
	for (const e of evs) {
		const base = bases[e.P - 1], want = raise(base, e.Hasta), T = TIERS[want];
		const dMax = TIERS[e.TierHasta].vida - TIERS[e.TierDesde].vida;
		const heal = e.Hasta > e.Desde ? Math.floor(e.MaxDespues * 15 / 100) : 0;
		const lifeOk = e.VidaDespues === Math.min(e.MaxDespues, e.VidaAntes + dMax + heal) || e.VidaDespues === 0 || e.VidaDespues === e.MaxDespues;
		const ok = e.TierHasta === want && e.MaxDespues - e.MaxAntes === dMax && e.Ataque === T.ataque && e.Defensa === T.defensa && lifeOk && e.Desde !== e.Hasta;
		if (!ok) { bad++; if (bad <= 5) log(`   INCORRECTO: ${JSON.stringify(e)} (esperado Tier ${want})`); }
	}
	check(evs.length > 0 && bad === 0, `cada cambio de forma da el tier correcto, ±100 de vida máxima por tier, ATQ/DEF de la tabla y conserva el daño (${evs.length} cambios, ${bad} incorrectos)`);
	const has = (p, a, b) => evs.some((e) => e.P === p && e.TierDesde === a && e.TierHasta === b);
	check(has(1, "5", "4"), "Tier 5 → Tier 4");
	check(has(2, "3", "2"), "Tier 3 → Tier 2");
	check(has(1, "4", "3") && has(1, "3", "2"), "transformaciones consecutivas (5→4→3→2)");
	check(has(3, "1", "S"), "Tier 1 → Tier S");
	const p4 = evs.filter((e) => e.P === 4);
	check(p4.length > 0 && p4.every((e) => e.TierHasta === "S" && e.MaxDespues === TIERS.S.vida && e.Ataque === TIERS.S.ataque), `un Tier S que se transforma sigue en S, ${TIERS.S.vida}/${TIERS.S.ataque}/${TIERS.S.defensa} (${p4.length} cambios)`);
	const backs = evs.filter((e) => e.Hasta === 0);
	check(backs.length > 0 && backs.every((e) => e.TierHasta === bases[e.P - 1]), `regreso a la forma base devuelve el tier base (${backs.length} regresos)`);
	const ups = (p) => evs.filter((e) => e.P === p && e.Desde === 0 && e.Hasta === 1);
	check([1, 2, 3].some((p) => ups(p).length >= 2) && [1, 2, 3].every((p) => ups(p).every((e) => e.VidaDespues === Math.min(e.MaxDespues, e.VidaAntes + (e.MaxDespues - e.MaxAntes) + Math.floor(e.MaxDespues * 0.15)))), "transformaciones repetidas sin acumular bonificaciones");
	const lowFirst = evs.find((e) => e.P === 1);
	if (lowFirst) log(`poca vida: primer cambio de P1 ${lowFirst.VidaAntes}/${lowFirst.MaxAntes} → ${lowFirst.VidaDespues}/${lowFirst.MaxDespues}`);
	check(!!lowFirst && lowFirst.VidaAntes <= 100 && lowFirst.VidaDespues === Math.min(lowFirst.MaxDespues, lowFirst.VidaAntes + 100 + Math.floor(lowFirst.MaxDespues * 0.15)), "transformación con poca vida: suma los 100 de vida máxima nuevos y cura el 15% de la vida máxima");
	const hud = await m3.page.evaluate(() => (window.__mugenTierHUDState?.() || []).map((p) => `${p.p}:${p.tier}`).join(" "));
	const chips = await m3.page.evaluate(() => [...document.querySelectorAll(".mo-tierchip")].map((e) => e.innerText.replace(/\s+/g, " ")).join(" | "));
	log(`indicador en pantalla: ${chips} (estado ${hud})`);
	check(/S|T\d/.test(chips), "el indicador de tier se muestra durante la pelea");
	check(!m3.logs.some((l) => /PAGEERROR|BOOT-ERROR/.test(l)), "sin errores en la página");
	await m3.close();
} catch (e) {
	fails.push(e.message);
	console.error("ERROR:", e.message);
}
if (fails.length) { console.error("TIERS E2E FALLÓ:\n - " + fails.join("\n - ")); process.exit(1); }
console.log("TIERS E2E OK");
process.exit(0);
