import test from "node:test";
import assert from "node:assert";
import fs from "node:fs";

test("todo personaje de content/chars está en select.def", () => {
	const sel = fs.readFileSync("content/data/select.def", "utf8");
	const listados = new Set(sel.split("\n").map((l) => l.split(/[,/;]/)[0].trim().replace(/\.zip$/, "")));
	const faltan = fs.readdirSync("content/chars", { withFileTypes: true })
		.filter((d) => d.isDirectory() && fs.existsSync(`content/chars/${d.name}/${d.name}.def`) && !listados.has(d.name))
		.map((d) => d.name).filter((n) => n !== "Training");
	assert.deepStrictEqual(faltan, []);
});
