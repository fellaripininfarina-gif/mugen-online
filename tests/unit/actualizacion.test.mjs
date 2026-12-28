import test from "node:test";
import assert from "node:assert/strict";
import { llegada, reloj, DURACION, ANTES } from "../../web/lobby/actualizacion.js";

const iso = (ms) => new Date(ms).toISOString();
const t = Date.parse("2026-12-28T05:00:00Z");

test("manda la publicación que ya se está armando", () => {
	const c = [{ created_at: iso(t), build: { status: "pending" } }, { created_at: iso(t - 1e6), build: { status: "in_progress", started_at: iso(t - 60000) } }];
	assert.equal(llegada(c, t), t - 60000 + DURACION);
});

test("en espera: se cuenta desde que puede empezar; canceladas o ninguna: nada", () => {
	assert.equal(llegada([{ created_at: iso(t), build: { status: "queued" } }], t), t + ANTES + DURACION);
	assert.equal(llegada([{ created_at: iso(t), build: { status: "completed" } }], t), null);
	assert.equal(llegada([], t), null);
});

test("reloj", () => {
	assert.equal(reloj(65000), "01:05");
	assert.equal(reloj(3600000 + 5000), "1:00:05");
	assert.equal(reloj(-5), "00:00");
});
