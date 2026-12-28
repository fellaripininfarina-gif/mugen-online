// Cada archivo de web/lobby tiene que poder leerlo el navegador (un nombre repetido deja el juego en "Cargando…").
import test from "node:test";
import assert from "node:assert/strict";
import { readFileSync, readdirSync } from "node:fs";
import { spawnSync } from "node:child_process";

const raiz = new URL("../../web/lobby/", import.meta.url);
for (const f of readdirSync(raiz, { recursive: true }).filter((f) => f.endsWith(".js"))) {
	test(`sintaxis de ${f}`, () => {
		const r = spawnSync(process.execPath, ["--check", "--input-type=module"], { input: readFileSync(new URL(f, raiz)) });
		assert.equal(r.status, 0, String(r.stderr));
	});
}

test("las voces por forma tienen 7 frases y se usan según la versión", async () => {
	const { default: FORMAS } = await import("../../web/lobby/voces/formas.js");
	const { dialogo } = await import("../../web/lobby/dialogos.js");
	for (const f of Object.values(FORMAS)) assert.equal(f.split("|").length, 7);
	const d = dialogo({ id: "gokuui", clave: "goku", ent: "Goku" }, { id: "x", clave: "x", ent: "Krilin" });
	assert.equal(d[0].texto, "...Ven cuando quieras, Krilin.");
});

test("las frases por forma se usan con el id real del juego (con mayúsculas)", async () => {
	const { dialogo } = await import("../../web/lobby/dialogos.js");
	for (const id of ["Guy", "Guy.zip"]) {
		const d = dialogo({ id, clave: "guy", ent: "Guy" }, { id: "Dio", clave: "dio", ent: "Dio" });
		assert.match(d[0].texto, /Octava Puerta/);
	}
});
