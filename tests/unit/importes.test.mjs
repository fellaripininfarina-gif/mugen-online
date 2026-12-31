// Un nombre mal importado (X.algo que el módulo no exporta) no falla al cargar: recién al usarlo, y a veces
// queda tapado por un catch. Así los tiers por rendimiento estuvieron sin aplicarse.
import test from "node:test";
import assert from "node:assert/strict";
import { readFileSync, readdirSync } from "node:fs";

const dir = new URL("../../web/lobby/", import.meta.url);
const exporta = (f) => {
	const s = readFileSync(new URL(f, dir), "utf8"), out = new Set();
	for (const m of s.matchAll(/^export\s+(?:default\s+)?(?:async\s+)?(?:function\*?|const|let|var|class)\s+([\w$]+)/gm)) out.add(m[1]);
	for (const m of s.matchAll(/^export\s+(?:const|let)\s+([^;\n]+)/gm)) for (const n of m[1].matchAll(/(?:^|,\s*)([\w$]+)\s*=(?!=|>)/g)) out.add(n[1]);
	for (const m of s.matchAll(/^export\s*\{([^}]*)\}/gm)) for (const n of m[1].split(",")) out.add(n.trim().split(/\s+as\s+/).pop());
	return out;
};

test("todo lo que se usa de un módulo, el módulo lo exporta", () => {
	const faltan = [];
	for (const f of readdirSync(dir).filter((f) => f.endsWith(".js"))) {
		const s = readFileSync(new URL(f, dir), "utf8");
		for (const [, alias, mod] of s.matchAll(/^import \* as (\w+) from "\.\/([\w-]+\.js)";/gm)) {
			const ex = exporta(mod);
			for (const [, n] of s.matchAll(new RegExp(`(?<![\\w$.])${alias}\\.([A-Za-z_$][\\w$]*)`, "g"))) if (!ex.has(n)) faltan.push(`${f}: ${alias}.${n}`);
		}
	}
	assert.deepEqual([...new Set(faltan)], []);
});
