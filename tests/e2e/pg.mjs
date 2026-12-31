import { chromium } from "playwright";
const b = await chromium.launch({ args: ["--use-gl=angle", "--use-angle=swiftshader", "--enable-unsafe-swiftshader", "--ignore-gpu-blocklist"] });
const c = await b.newContext();
// como una pestaña oculta: document.hidden y sin fotogramas
await c.addInitScript(() => { Object.defineProperty(Document.prototype, "hidden", { get: () => true }); window.requestAnimationFrame = () => 0; });
const p = await c.newPage();
p.on("pageerror", (e) => console.log("ERROR " + e.message));
await p.goto("https://mugen-online.pages.dev/gimnasio.html?nosubir=1");
await p.locator("#lista button").first().waitFor({ timeout: 90000 });
await p.locator("#lista button").nth(1).click();
const t0 = Date.now();
await p.locator("#entrenar").click();
await p.waitForFunction(() => document.querySelectorAll("#registro li").length >= 2, null, { timeout: 900000, polling: 2000 });
console.log("REGISTRO: " + (await p.locator("#registro li").allTextContents()).join(" | ") + " en " + Math.round((Date.now() - t0) / 1000) + " s");
await p.locator("#parar").click();
console.log("PARADO recuadros=" + await p.locator("#ring iframe").count());
await b.close();
