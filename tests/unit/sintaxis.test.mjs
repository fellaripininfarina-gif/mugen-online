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
