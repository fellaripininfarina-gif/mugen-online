// E2E de las misiones de Historia con un amigo (motor real, 2vs2 local IA contra IA con -coophist):
// cada jugador con su propia barra de poder y el equipo no pierde cuando cae uno. Deja una captura en shots/.
// Uso: BASE_URL=https://mugen-online.pages.dev node coop.e2e.mjs
import { chromium } from "playwright";
import assert from "node:assert/strict";
import { mkdirSync } from "node:fs";

const BASE = process.env.BASE_URL || "https://mugen-online.pages.dev";
const ARGS = ["--use-gl=angle", "--use-angle=swiftshader", "--enable-unsafe-swiftshader", "--ignore-gpu-blocklist", "--autoplay-policy=no-user-gesture-required"];
mkdirSync("shots", { recursive: true });
setTimeout(() => { console.error("VIGÍA: la prueba coop superó 12 minutos"); process.exit(1); }, 12 * 60 * 1000).unref();
const browser = await chromium.launch({ args: ARGS });
const page = await browser.newPage({ viewport: { width: 1280, height: 720 } });
try {
	await page.goto(`${BASE}/?perf=1&invitado=1&partida=Springtrap,Wesker,Midoriya,Springtrap&ai=3&coophist=1&s=${encodeURIComponent("stages/stage0-720.def")}`);
	await page.waitForFunction(() => (window.__mugenPerfGo?.players || []).length >= 4 && window.__mugenPerfGo.matchTime > 0, null, { timeout: 240000, polling: 1000 });
	await page.waitForTimeout(8000);
	const g = await page.evaluate(() => ({ ps: window.__mugenPerfGo.powerShare, lk: window.__mugenPerfGo.simulLoseOnKO }));
	console.log("powerShare", g.ps, "simulLoseOnKO", g.lk);
	await page.screenshot({ path: "shots/coop-hud.png" });
	assert.equal(g.ps, false, "cada jugador con su propia barra de poder");
	assert.equal(g.lk, false, "el equipo sigue si cae uno");
	console.log("E2E coop OK");
} catch (e) { console.error("E2E coop FALLÓ", e); await page.screenshot({ path: "shots/coop-fallo.png" }).catch(() => {}); process.exitCode = 1; } finally { await browser.close(); }
