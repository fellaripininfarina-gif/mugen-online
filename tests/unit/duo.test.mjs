import test from "node:test";
import assert from "node:assert/strict";
import * as DUO from "../../web/lobby/duo.js";
import * as LG from "../../web/lobby/liga.js";
import * as CA from "../../web/lobby/campeonato.js";
import { readFileSync } from "node:fs";

const semilla = (s) => () => ((s = (s * 16807) % 2147483647) / 2147483647);
const chars = Array.from({ length: 420 }, (_, i) => ({ id: "p" + i, name: "P" + i, serie: "S" + (i % 40), tier: ["S", 1, 2, 3, 4, 5][i % 6], vida: 1000, ataque: 100, defensa: 100 }));
const ida = (s) => JSON.parse(JSON.stringify(s)); // como viaja por Firebase

test("liga de a dos: sala, clubes, mercado por días, los 5 y la fecha cuando aprietan los dos", () => {
	const rng = semilla(7);
	let s = DUO.crearSala({ codigo: "abc123", uid: "u1", nombre: "Yo" });
	assert.equal(DUO.listo(s, "h", chars, rng), false);
	assert.ok(DUO.unirse(s, "u2", "Amigo"));
	assert.ok(!DUO.unirse(s, "u3", "Otro"));
	assert.ok(DUO.elegirClub(s, "h", 0));
	assert.ok(!DUO.elegirClub(s, "g", 0), "no pueden elegir el mismo");
	assert.ok(DUO.elegirClub(s, "g", 3));
	assert.equal(DUO.listo(s, "h", chars, rng), false);
	assert.ok(DUO.listo(s, "g", chars, rng));
	assert.equal(s.fase, "mercado");
	let dias = 0;
	for (let n = 0; s.fase === "mercado" && n < 300; n++) {
		s = ida(s);
		const p = s.t.mk.pend;
		if (p) { const r = DUO.rolDelIndice(s, p.para); assert.ok(r, "solo espera a una persona"); DUO.responder(s, r, false, chars, rng); continue; }
		const day = s.t.mk.dia;
		DUO.listo(s, "h", chars, rng);
		assert.equal(s.fase, "mercado");
		DUO.listo(s, "g", chars, rng);
		assert.ok(s.fase !== "mercado" || s.t.mk.dia === day + 1);
		dias++;
	}
	assert.equal(dias, LG.DIAS);
	assert.equal(s.fase, "previa");
	const e = s.t.eq.find((x) => x.n === 3), cinco = e.c.slice(-5).map((j) => j.k);
	assert.ok(DUO.cinco(s, "g", cinco, chars, rng).ok);
	const i = DUO.indiceClub(s, "g");
	assert.deepEqual(s.t.partidos.filter((p) => p.ea === i || p.eb === i).map((p) => s.t.part[p.ea === i ? p.a : p.b].clave), cinco);
	DUO.listo(s, "h", chars, rng); s = ida(s); DUO.listo(s, "g", chars, rng);
	assert.equal(s.fase, "fecha");
	assert.equal(s.t.fase, "fin");
	assert.ok(s.hist.liga1f1.lp && s.hist.liga1f1.mer);
	DUO.listo(s, "h", chars, rng); DUO.listo(s, "g", chars, rng);
	assert.equal(s.fase, "previa");
	assert.equal(s.t.jornada, 2);
	assert.ok(JSON.stringify(s).length < 1500000);
});

test("liga de a dos: fichar de la tienda y ofertar al club del otro, que decide", () => {
	const rng = semilla(11), s = DUO.crearSala({ codigo: "abc124", uid: "u1", nombre: "Yo" });
	DUO.unirse(s, "u2", "Amigo"); DUO.elegirClub(s, "h", 0); DUO.elegirClub(s, "g", 3);
	DUO.listo(s, "h", chars, rng); DUO.listo(s, "g", chars, rng);
	while (s.t.mk.pend) DUO.responder(s, DUO.rolDelIndice(s, s.t.mk.pend.para), false, chars, rng);
	const h = DUO.indiceClub(s, "h"), g = DUO.indiceClub(s, "g");
	assert.ok(DUO.liberar(s, "h", s.t.mk.eq[h].c.at(-1).k).ok);
	s.t.mk.eq[h].din += 2000;
	const libres = CA.libresLiga(s.t, chars), ocupados = new Set(s.t.mk.eq.flatMap((e) => e.c.map((j) => j.k)));
	const libre = libres.find((j) => s.t.mk.tienda[s.t.mk.dia - 1].includes(j.k) && !ocupados.has(j.k));
	assert.ok(DUO.fichar(s, "h", { k: libre.k, tipo: "libre" }, chars).ok);
	const suyo = s.t.mk.eq[g].c[0];
	assert.ok(DUO.liberar(s, "h", s.t.mk.eq[h].c[0].k).ok);
	assert.ok(DUO.fichar(s, "h", { k: suyo.k, tipo: "compra", monto: 300 }, chars).ok);
	assert.match(DUO.traba(s), /Amigo/);
	assert.ok(!DUO.contestarOferta(s, "h", 0, true).ok, "no puedo aceptar mi propia oferta");
	assert.ok(DUO.contestarOferta(s, "g", 0, true).ok);
	assert.ok(s.t.mk.eq[h].c.some((j) => j.k === suyo.k));
	assert.equal(DUO.traba(s), "");
});
