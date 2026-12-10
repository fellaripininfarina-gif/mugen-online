// E2E de los controles con Esc durante la pelea (motor real, partida local IA contra IA):
// Esc abre el cuadro modal y pausa la pelea; se cambia una tecla y queda guardada; Esc vuelve y la pelea sigue.
// Uso: BASE_URL=https://mugen-online.pages.dev node pausa.e2e.mjs
import { chromium } from "playwright";
import assert from "node:assert/strict";
import { mkdirSync } from "node:fs";

const BASE = process.env.BASE_URL || "https://mugen-online.pages.dev";
const ARGS = ["--use-gl=angle", "--use-angle=swiftshader", "--enable-unsafe-swiftshader", "--ignore-gpu-blocklist", "--autoplay-policy=no-user-gesture-required"];
mkdirSync("shots", { recursive: true });
const t0 = Date.now();
let step = 0;
const log = (m) => console.log(`[${++step}] +${((Date.now() - t0) / 1000).toFixed(0)}s ${m}`);
setTimeout(() => { console.error("VIGÍA: la prueba de pausa superó 12 minutos"); process.exit(1); }, 12 * 60 * 1000).unref();

const browser = await chromium.launch({ args: ARGS });
const page = await browser.newPage({ viewport: { width: 1280, height: 720 } });
const errors = [];
page.on("pageerror", (e) => errors.push(e.message));
try {
	await page.goto(`${BASE}/?perf=1&invitado=1&partida=Springtrap,Springtrap&ai=3&s=${encodeURIComponent("stages/stage0-720.def")}`);
	const mt = () => page.evaluate(() => window.__mugenPerfGo?.matchTime ?? 0);
	await page.waitForFunction(() => (window.__mugenPerfGo?.matchTime || 0) > 0 && window.__mugenEnPelea === true, null, { timeout: 240000, polling: 1000 });
	log("pelea en curso");
	assert.equal(await page.evaluate(() => typeof window.__mugenPausa + "," + typeof window.__mugenAplicarTeclas), "function,function", "el motor expone los ganchos");

	await page.keyboard.press("Escape");
	await page.getByTestId("pausa").waitFor({ timeout: 5000 });
	assert.equal(await page.getByTestId("pausa-aviso").count(), 0, "en local no hay aviso de online (se pausa)");
	// el motor publica matchTime una vez por segundo: se deja pasar un ciclo para no leer un valor viejo
	await page.waitForTimeout(2500);
	const a = await mt();
	await page.waitForTimeout(3500);
	const b = await mt();
	assert.equal(b, a, `la pelea está en pausa (matchTime ${a} → ${b})`);
	log("Esc abre el cuadro y la pelea se pausa");

	// cambiar la tecla del puño débil y comprobar que queda guardada y que el motor la aplicó sin errores
	await page.getByTestId("pausa-key-x").click();
	await page.keyboard.press("KeyU");
	assert.equal((await page.getByTestId("pausa-key-x").innerText()).trim(), "U");
	const guardado = await page.evaluate(() => JSON.parse(localStorage.getItem("mugen.teclas.p1")).x);
	assert.equal(guardado, "KeyU");
	log("la tecla nueva se guarda y se aplica al instante");
	await page.screenshot({ path: "shots/pausa-modal.png" });

	await page.keyboard.press("Escape");
	await page.getByTestId("pausa").waitFor({ state: "detached", timeout: 5000 });
	await page.waitForTimeout(2500);
	const c = await mt();
	await page.waitForTimeout(3500);
	const d = await mt();
	assert.ok(d > c, `la pelea sigue al cerrar (matchTime ${c} → ${d})`);
	log("Esc cierra el cuadro y la pelea continúa");
	assert.deepEqual(errors, [], "sin errores de página");
	console.log("E2E pausa OK");
} catch (err) {
	console.error("E2E pausa FALLÓ en el paso", step + 1, err);
	await page.screenshot({ path: "shots/pausa-fallo.png" }).catch(() => {});
	process.exitCode = 1;
} finally {
	await browser.close();
}
