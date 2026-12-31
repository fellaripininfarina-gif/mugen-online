// Pruebas de las reglas de Realtime Database contra el emulador (se ejecutan en CI).
import assert from "node:assert/strict";
import { test, before, after, beforeEach } from "node:test";
import { readFileSync } from "node:fs";
import { initializeTestEnvironment, assertFails, assertSucceeds } from "@firebase/rules-unit-testing";
import { ref, set, update, get, increment, serverTimestamp } from "firebase/database";

let env;
const db = (uid) => env.authenticatedContext(uid).database();
const anon = () => env.unauthenticatedContext().database();
const seed = (path, val) => env.withSecurityRulesDisabled((c) => set(ref(c.database(), path), val));

before(async () => {
  env = await initializeTestEnvironment({
    projectId: "demo-mugen",
    database: { rules: readFileSync(new URL("../../database.rules.json", import.meta.url), "utf8"), host: "127.0.0.1", port: 9000 },
  });
});
after(async () => env.cleanup());
beforeEach(async () => env.clearDatabase());

const CAMPOS = ["pts", "pj", "v", "d", "rg", "rp", "fin", "cam", "sub", "camo", "subo", "tor", "cua", "semi"];
const CERO = Object.fromEntries(CAMPOS.map((c) => [c, 0]));
// Lo que sube el cliente al terminar un torneo: el registro del torneo y la suma a cada fila del ranking, en UNA escritura.
function subida(uid, tid, filas, extra = {}) {
  const claves = Object.keys(filas);
  const up = {
    [`torneos/${tid}`]: {
      fecha: Date.now() - 1000, por: uid, porNombre: "Ana", size: 16, total: 90,
      campeon: { clave: claves[0], nombre: "Uno" }, sub: { clave: claves[1] || claves[0], nombre: "Dos" },
      part: Object.fromEntries(claves.map((k) => [k, true])), ...extra,
    },
  };
  for (const [k, x] of Object.entries(filas)) {
    up[`ranking/${k}/nombre`] = k;
    up[`ranking/${k}/ult`] = tid;
    // los campos de torneos especiales (arc1, supc…) solo se escriben si la fila los trae, como hace el juego
    for (const c of new Set([...CAMPOS, ...Object.keys(x ?? {})])) up[`ranking/${k}/${c}`] = increment((x ?? {})[c] ?? 0);
  }
  return up;
}
const fila = (extra = {}) => ({ ...CERO, pj: 4, v: 3, d: 1, rg: 7, rp: 3, pts: 10, ...extra });

test("sin sesión no se puede leer ni escribir", async () => {
  await seed("ranking/goku", { nombre: "Goku", ult: "torneo1x", ...CERO });
  await assertFails(get(ref(anon(), "ranking")));
  await assertFails(update(ref(anon()), subida("x", "tid1", { goku: fila() })));
});

test("perfil: solo el dueño escribe; se conservan campos de versiones viejas", async () => {
  await assertSucceeds(set(ref(db("u1"), "users/u1"), { name: "Ana", avatar: "🔥", createdAt: Date.now() - 1000 }));
  await assertFails(set(ref(db("u2"), "users/u1"), { name: "Pirata" }));
  await assertSucceeds(get(ref(db("u2"), "users/u1/name")));
  await assertFails(set(ref(db("u1"), "users/u1"), { avatar: "x" }));            // falta el nombre
  await assertFails(set(ref(db("u1"), "users/u1"), { name: "" }));                // nombre vacío
  await seed("users/u3", { name: "Vieja", friendCode: "ABCD-EFGH", story: { libres: { a: 1 } } });
  await assertSucceeds(update(ref(db("u3"), "users/u3"), { name: "Nueva" }));    // el perfil viejo sigue pudiéndose editar
});

test("un torneo terminado suma al ranking (con el registro del torneo en la misma escritura)", async () => {
  await assertSucceeds(update(ref(db("u1")), subida("u1", "torneo1", { goku: fila({ cam: 1, fin: 1, pts: 36 }), vegeta: fila({ sub: 1, fin: 1, pts: 30 }) })));
  const r = (await get(ref(db("u2"), "ranking/goku"))).val();
  assert.equal(r.pts, 36); assert.equal(r.cam, 1); assert.equal(r.ult, "torneo1");
  assert.ok((await get(ref(db("u2"), "torneos/torneo1/campeon/clave"))).exists());
});

test("una segunda suma de OTRO torneo acumula; la del MISMO torneo se rechaza", async () => {
  await assertSucceeds(update(ref(db("u1")), subida("u1", "torneo1", { goku: fila(), vegeta: fila() })));
  await assertSucceeds(update(ref(db("u1")), subida("u1", "torneo2", { goku: fila(), vegeta: fila() })));
  const r = (await get(ref(db("u1"), "ranking/goku"))).val();
  assert.equal(r.pts, 20); assert.equal(r.v, 6); assert.equal(r.tor, 0);
  // repetir el torneo 2 (ya registrado): no se puede pisar el torneo ni sumar de nuevo
  await assertFails(update(ref(db("u1")), subida("u1", "torneo2", { goku: fila(), vegeta: fila() })));
});

test("no se puede sumar al ranking sin registrar el torneo en la misma escritura", async () => {
  const up = subida("u1", "torneoa9", { goku: fila(), vegeta: fila() });
  delete up["torneos/torneoa9"];
  await assertFails(update(ref(db("u1")), up));
});

test("no se puede sumar con un torneo registrado a nombre de otro usuario", async () => {
  await assertFails(update(ref(db("u2")), subida("u1", "torneob9", { goku: fila(), vegeta: fila() })));
});

test("no se puede sumar a un personaje que no participó en el torneo", async () => {
  const ajeno = subida("u1", "torneoc9", { goku: fila(), vegeta: fila() });
  ajeno["ranking/naruto/nombre"] = "Naruto"; ajeno["ranking/naruto/ult"] = "torneoc9";
  for (const c of CAMPOS) ajeno[`ranking/naruto/${c}`] = increment(1);
  await assertFails(update(ref(db("u1")), ajeno));
});

test("no se puede sumar a un personaje sin cambiar el torneo de referencia", async () => {
  await assertSucceeds(update(ref(db("u1")), subida("u1", "torneod9", { goku: fila(), vegeta: fila() })));
  await assertFails(update(ref(db("u1")), { "ranking/goku/pts": increment(5) }));
});

test("los contadores solo suben y con tope por torneo", async () => {
  await assertFails(update(ref(db("u1")), subida("u1", "torneo1x", { goku: fila({ pts: 500 }), vegeta: fila() })));
  await assertFails(update(ref(db("u1")), subida("u1", "torneo2x", { goku: fila({ v: 20 }), vegeta: fila() })));
  await assertFails(update(ref(db("u1")), subida("u1", "torneo3x", { goku: fila({ cam: 2 }), vegeta: fila() })));
  await assertFails(update(ref(db("u1")), subida("u1", "torneo4x", { goku: fila({ pts: -5 }), vegeta: fila() })));
  await assertSucceeds(update(ref(db("u1")), subida("u1", "torneo5x", { goku: fila({ pts: 36, cam: 1, fin: 1 }), vegeta: fila() })));
});

test("el ranking no se puede borrar ni editar directamente, y las claves tienen formato", async () => {
  await assertSucceeds(update(ref(db("u1")), subida("u1", "torneo1", { goku: fila(), vegeta: fila() })));
  await assertFails(set(ref(db("u1"), "ranking/goku/pts"), 99999));
  await assertFails(set(ref(db("u1"), "ranking/goku"), null));                                           // no se borra
  await assertFails(update(ref(db("u1")), subida("u1", "torneox9", { "Goku Raro": fila(), vegeta: fila() })));   // clave inválida
});

test("los torneos son de solo escritura única y con formato válido", async () => {
  const t = (o = {}) => ({ fecha: Date.now() - 1000, por: "u1", size: 16, total: 50, campeon: { clave: "a", nombre: "A" }, sub: { clave: "b", nombre: "B" }, part: { a: true, b: true }, ...o });
  await assertSucceeds(set(ref(db("u1"), "torneos/abc123"), t()));
  await assertFails(set(ref(db("u1"), "torneos/abc123"), t({ total: 60 })));              // no se pisa
  await assertFails(set(ref(db("u1"), "torneos/abc124"), t({ size: 8 })));                // solo 16 participantes
  await assertFails(set(ref(db("u1"), "torneos/abc125"), t({ total: 9999 })));
  await assertFails(set(ref(db("u1"), "torneos/abc126"), t({ por: "u2" })));
  await assertFails(set(ref(db("u1"), "torneos/abc127"), t({ campeon: { clave: "A B", nombre: "A" } })));
  await assertSucceeds(get(ref(db("u2"), "torneos/abc123")));
});

test("cosas viejas del juego ya no se pueden escribir (salas, amigos, códigos)", async () => {
  await assertFails(set(ref(db("u1"), "rooms/R1/host"), "u1"));
  await assertFails(set(ref(db("u1"), "friends/u1/u2"), true));
  await assertFails(set(ref(db("u1"), "codes/MGN-AB12"), { room: "R1", at: 1 }));
});

const DIECISEIS = Array.from({ length: 16 }, (_, i) => "c" + i);
const pendientes = () => Object.fromEntries(DIECISEIS.map((k, i) => [k, { id: k, nombre: k, torneo: "viejo" + i }]));
function subidaOro(uid, tid, { marcar = true } = {}) {
  const filas = Object.fromEntries(DIECISEIS.map((k) => [k, fila()]));
  filas.c0 = fila({ cam: 0, camo: 1, fin: 1, pts: 36 });
  const up = subida(uid, tid, filas, { tipo: "oro" });
  if (marcar) for (const k of DIECISEIS) up[`oro/${k}/usado`] = tid;
  return up;
}

test("el campeón de un torneo normal queda anotado para el Oro, y solo el campeón", async () => {
  const anotar = (tid, k) => ({ ...subida("u1", tid, { goku: fila(), vegeta: fila() }, { tipo: "normal" }), [`oro/${k}`]: { id: k, nombre: k, torneo: tid } });
  await assertFails(update(ref(db("u1")), anotar("normal01", "vegeta")));
  await assertSucceeds(update(ref(db("u1")), anotar("normal02", "goku")));
  await assertFails(set(ref(db("u1"), "oro/goku"), null));
  await assertFails(set(ref(db("u1"), "oro/goku/id"), "otro"));
  await assertFails(set(ref(db("u1"), "oro/naruto"), { id: "n", nombre: "n", torneo: "normal02" }));
});

test("Shonen de Oro: suma al ranking, consume a los campeones y no se repite", async () => {
  await seed("oro", pendientes());
  await assertFails(update(ref(db("u1")), subidaOro("u1", "oro0001", { marcar: false })));
  await assertSucceeds(update(ref(db("u1")), subidaOro("u1", "oro0002")));
  const r = (await get(ref(db("u1"), "ranking/c0"))).val();
  assert.equal(r.pts, 36); assert.equal(r.camo, 1); assert.equal(r.cam, 0);
  await assertFails(update(ref(db("u1")), subidaOro("u1", "oro0003")));   // ya jugaron
});

test("Shonen de Oro: sin campeones pendientes no se puede; un torneo normal no usa los topes del Oro", async () => {
  await assertFails(update(ref(db("u1")), subidaOro("u1", "oro0004")));
  await assertFails(update(ref(db("u1")), subida("u1", "normal03", { goku: fila({ camo: 1 }), vegeta: fila() }, { tipo: "normal" })));
});

test("clásicos: suman con un torneo propio donde jugaron los dos, una sola vez y con tope", async () => {
  await assertSucceeds(update(ref(db("u1")), subida("u1", "torneocl1", { goku: fila(), vegeta: fila() })));
  const suma = (tid, rival, v) => ({ [`clasicos/goku/${rival}/ult`]: tid, [`clasicos/goku/${rival}/v`]: increment(v), [`clasicos/goku/${rival}/d`]: increment(0) });
  await assertFails(update(ref(db("u2")), suma("torneocl1", "vegeta", 1)));
  await assertFails(update(ref(db("u1")), suma("torneocl1", "naruto", 1)));
  await assertFails(update(ref(db("u1")), suma("torneocl1", "vegeta", 3)));
  await assertSucceeds(update(ref(db("u1")), suma("torneocl1", "vegeta", 1)));
  await assertFails(update(ref(db("u1")), suma("torneocl1", "vegeta", 1)));
});

test("desempate del Poder Dorado: menos de 16, id propio y una sola vez", async () => {
  const sube = (uid, tid) => { const up = subida(uid, tid, { goku: fila(), vegeta: fila() }); Object.assign(up[`torneos/${tid}`], { tipo: "poder", size: 2 }); return up; };
  await assertFails(update(ref(db("u1")), sube("u1", "otroid12")));
  await assertSucceeds(update(ref(db("u1")), sube("u1", "poder1")));
  await assertSucceeds(update(ref(db("u1")), sube("u1", "vict1")));
  await assertSucceeds(update(ref(db("u1")), sube("u1", "part1")));
  await assertFails(update(ref(db("u2")), sube("u2", "poder1")));
});

test("torneos: el rendimiento (res) solo admite números de participantes", async () => {
  const base = (tid, res) => { const up = subida("u1", tid, { goku: fila(), vegeta: fila() }); up[`torneos/${tid}`].res = res; return up; };
  await assertFails(update(ref(db("u1")), base("torneopd1", { naruto: 1 })));
  await assertFails(update(ref(db("u1")), base("torneopd2", { goku: "mucho" })));
  await assertSucceeds(update(ref(db("u1")), base("torneopd3", { goku: 27021, vegeta: -999 })));
});

test("etiquetas de series: se escriben una sola vez por corte", async () => {
  const lista = { fecha: Date.now() - 1000, series: [{ s: "Bleach", t: "aura", c: "", tor: 8, tit: 2, cua: 5 }, { s: "Naruto", t: "", c: "igual", tor: 4, tit: 0, cua: 1 }] };
  await assertFails(update(ref(db("u1")), { "etiquetas/x16": lista }));
  await assertSucceeds(update(ref(db("u1")), { "etiquetas/t16": lista }));
  await assertFails(update(ref(db("u2")), { "etiquetas/t16": lista }));
});

test("Copa de Leyendas: admite más de 16 participantes", async () => {
  const claves = Array.from({ length: 20 }, (_, i) => "pj" + i);
  const up = subida("u1", "copa1", Object.fromEntries(claves.map((k) => [k, fila()])));
  Object.assign(up["torneos/copa1"], { tipo: "poder", size: 20 });
  await assertSucceeds(update(ref(db("u1")), up));
});

test("Torneo Classic: id propio, una sola vez", async () => {
  const sube = (uid, tid) => subida(uid, tid, { goku: fila(), vegeta: fila() }, { tipo: "classic" });
  await assertFails(update(ref(db("u1")), sube("u1", "otroid34")));
  await assertSucceeds(update(ref(db("u1")), sube("u1", "clasico1")));
  await assertFails(update(ref(db("u2")), sube("u2", "clasico1")));
});

test("Arcade Dorado: id propio y sus campos solo los suma un arcade", async () => {
  const sube = (tid, extra, f) => { const up = subida("u1", tid, { goku: fila(f), vegeta: fila() }); Object.assign(up[`torneos/${tid}`], extra); return up; };
  await assertFails(update(ref(db("u1")), sube("torneoarc1", {}, { arc1: 1 })));
  await assertFails(update(ref(db("u1")), sube("otro1234", { tipo: "arcade", size: 7 }, {})));
  await assertSucceeds(update(ref(db("u1")), sube("arcabc123", { tipo: "arcade", size: 7, puesto: 1 }, { arc1: 1, arv: 6, pj: 6, v: 6, d: 0, pts: 24 })));
});

test("Súper Torneo: id por jornada, más de 16 y sus campos solo los suma él", async () => {
  const claves = Array.from({ length: 72 }, (_, i) => "pj" + i);
  const sube = (tid, extra, f) => { const up = subida("u1", tid, Object.fromEntries(claves.map((k, i) => [k, fila(i ? {} : f)]))); Object.assign(up[`torneos/${tid}`], extra); return up; };
  await assertFails(update(ref(db("u1")), sube("torneosu1", {}, { supc: 1 })));
  await assertFails(update(ref(db("u1")), sube("otro5678", { tipo: "super", size: 72 }, {})));
  await assertSucceeds(update(ref(db("u1")), sube("super1j1", { tipo: "super", size: 72, total: 180, sig: [{ clave: "pj0", id: "Pj0" }] }, { supc: 1, spd: 3 })));
});

test("Liga Regional: id propio, hasta 7 peleas y sus campos solo los suma ella", async () => {
  const sube = (tid, extra, f) => { const up = subida("u1", tid, { goku: fila(f), vegeta: fila() }); Object.assign(up[`torneos/${tid}`], extra); return up; };
  const pelea = { r: 0, a: 0, b: 1, ka: "goku", kb: "vegeta", wa: 2, wb: 1 };
  await assertFails(update(ref(db("u1")), sube("torneore1", {}, { regc: 1 })));
  await assertFails(update(ref(db("u1")), sube("otro9999", { tipo: "regional", size: 8 }, {})));
  await assertSucceeds(update(ref(db("u1")), sube("regional1oro", { tipo: "regional", size: 8, total: 90, pel: [pelea], eq: [{ s: "Dragon Ball", c: ["goku"] }], lid: [{ s: "Dragon Ball", clave: "goku" }] }, { regc: 1, regv: 7, pj: 7, v: 7, d: 0, rg: 14, rp: 2, pts: 28 })));
});

test("Liga Shonen: id por fecha y guarda mercado y peleas como texto", async () => {
  const sube = (tid, extra, f) => { const up = subida("u1", tid, { goku: fila(f), vegeta: fila() }); Object.assign(up[`torneos/${tid}`], extra); return up; };
  await assertFails(update(ref(db("u1")), sube("otro4444", { tipo: "liga", size: 2 }, {})));
  await assertSucceeds(update(ref(db("u1")), sube("liga1f1", { tipo: "liga", size: 2, total: 4, mer: "{}", lp: "[]" }, {})));
});

test("Mundial: id por jornada y guarda peleas, sorteo y campeón", async () => {
  const sube = (tid, extra) => { const up = subida("u1", tid, { goku: fila(), vegeta: fila() }); Object.assign(up[`torneos/${tid}`], extra); return up; };
  await assertFails(update(ref(db("u1")), sube("mundial1j99", { tipo: "mundial", size: 2 })));
  await assertSucceeds(update(ref(db("u1")), sube("mundial1j9", { tipo: "mundial", size: 2, total: 4, mj: "[]", md: "{}", camp: "Naruto" })));
});

test("liga con amigos: la sala la cambian solo sus integrantes", async () => {
  const sala = (extra = {}) => ({ h: "u1", estado: "{}", ...extra });
  await assertFails(set(ref(db("u2"), "salas/abc123"), sala()));
  await assertSucceeds(set(ref(db("u1"), "salas/abc123"), sala()));
  await assertSucceeds(set(ref(db("u2"), "salas/abc123"), sala({ g: "u2" })));
  await assertSucceeds(set(ref(db("u1"), "salas/abc123"), sala({ g: "u2", estado: "{\"x\":1}" })));
  await assertFails(set(ref(db("u3"), "salas/abc123"), sala({ g: "u3" })));
  await assertFails(set(ref(db("u2"), "salas/abc123"), null)); // solo la borra quien la creó
  await assertSucceeds(set(ref(db("u1"), "salas/abc123"), null));
  await assertSucceeds(set(ref(db("u1"), "salas/abc123"), sala({ g: "u2" })));
  await assertSucceeds(set(ref(db("u3"), "salas/abc123"), sala({ g: "u2", p3: "u3" })));
  await assertFails(set(ref(db("u2"), "salas/abc123"), sala({ g: "u2", h: "u2" })));
});

test("el invitado tiene su propio ranking y solo él lo escribe", async () => {
  const enMundo = (up) => Object.fromEntries(Object.entries(up).map(([k, v]) => [`mundos/u2/${k}`, v]));
  const up = subida("u2", "duoabc123e1f1", { goku: fila(), vegeta: fila() }, { tipo: "duo", size: 2, total: 4 });
  await assertFails(update(ref(db("u1")), enMundo(up)));
  await assertSucceeds(update(ref(db("u2")), enMundo(up)));
  await assertSucceeds(update(ref(db("u1")), subida("u1", "duoabc123e1f1", { goku: fila(), vegeta: fila() }, { tipo: "duo", size: 2, total: 4 })));
});

test("amigos: código de una sola vez, lista de a dos e invitaciones", async () => {
  await assertSucceeds(set(ref(db("u1"), "codigos/abc234"), "u1"));
  await assertFails(set(ref(db("u2"), "codigos/abc234"), "u2"));
  await assertFails(set(ref(db("u2"), "codigos/zzz999"), "u1"));
  await assertSucceeds(update(ref(db("u2")), { "amigos/u2/u1": "Uno", "amigos/u1/u2": "Dos" }));
  await assertFails(set(ref(db("u3"), "amigos/u1/u2"), "Intruso"));
  await assertSucceeds(set(ref(db("u1"), "invitaciones/u2/abc123"), { de: "u1", nombre: "Uno" }));
  await assertFails(set(ref(db("u3"), "invitaciones/u2/abc123"), { de: "u1", nombre: "Uno" }));
  await assertSucceeds(set(ref(db("u2"), "invitaciones/u2/abc123"), null));
});

test("respaldo: solo su dueño lo lee y lo escribe", async () => {
  await assertSucceeds(set(ref(db("u1"), "respaldo/u1"), { t: 1, torneo: "{}", sala: "abc123" }));
  await assertFails(set(ref(db("u2"), "respaldo/u1"), { t: 2 }));
  await assertFails(get(ref(db("u2"), "respaldo/u1")));
});

test("niveles: de a un escalón y solo con un torneo propio donde peleó", async () => {
  await seed("torneos/tn1", { por: "u1", part: { goku: true, vegeta: true } });
  await assertFails(set(ref(db("u1"), "niveles/naruto"), { d: 1, n: 0, s: 0, ult: "tn1" }));
  await assertFails(set(ref(db("u2"), "niveles/goku"), { d: 1, n: 0, s: 0, ult: "tn1" }));
  await assertSucceeds(set(ref(db("u1"), "niveles/goku"), { d: 1, n: 3, s: 0.5, ult: "tn1" }));
  await assertFails(set(ref(db("u1"), "niveles/goku"), { d: 3, n: 0, s: 0, ult: "tn1" }));
  await assertSucceeds(set(ref(db("u1"), "niveles/goku"), { d: 0, n: 0, s: 0, ult: "tn1" }));
});

test("gimpc: cada pelea se anota una vez y a nombre propio", async () => {
  const x = { a: "goku", b: "vegeta", ka: "goku", kb: "vegeta", ta: "3", tb: "3", g: 1, u: "u1" };
  await assertSucceeds(set(ref(db("u1"), "gimpc/p1"), x));
  await assertSucceeds(set(ref(db("u1"), "gimpc/p4"), { ...x, r: 1 })); // pelea de torneo o liga
  const yo = { n: "Ana", k: "goku,vegeta", d: Date.now() - 1000, t: serverTimestamp() };
  await assertSucceeds(set(ref(db("u1"), "gimsel/u1"), yo));
  await assertFails(set(ref(db("u2"), "gimsel/u1"), yo));
  await assertSucceeds(set(ref(db("u1"), "gimpc/p5"), { ...x, o: 1 })); // probar de nuevo
  await assertFails(set(ref(db("u1"), "gimpc/p1"), { ...x, g: 2 }));
  await assertFails(set(ref(db("u2"), "gimpc/p2"), x));
  await assertFails(set(ref(db("u1"), "gimpc/p3"), { ...x, g: 3 }));
});
