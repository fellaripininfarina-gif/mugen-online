import test from "node:test";
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";

// Dos versiones con el grupo escrito distinto ("Meliodas" y "meliodas") salían en tarjetas separadas.
test("cada grupo de versiones se escribe siempre igual", () => {
	const { grupos } = JSON.parse(readFileSync(new URL("../../content/data/tiers.json", import.meta.url), "utf8"));
	const formas = new Map();
	for (const g of Object.values(grupos)) {
		const k = g.toLowerCase().replace(/[^a-z0-9]/g, "");
		formas.set(k, (formas.get(k) || new Set()).add(g));
	}
	assert.deepEqual([...formas.values()].filter((s) => s.size > 1).map((s) => [...s]), []);
});
