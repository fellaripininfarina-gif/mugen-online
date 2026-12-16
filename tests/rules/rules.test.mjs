// Pruebas de las reglas de Realtime Database contra el emulador (se ejecutan en CI).
import { test, before, after, beforeEach } from "node:test";
import { readFileSync } from "node:fs";
import { initializeTestEnvironment, assertFails, assertSucceeds } from "@firebase/rules-unit-testing";
import { ref, set, update, get, remove } from "firebase/database";

let env;
const V = "v1";
const db = (uid) => env.authenticatedContext(uid).database();
const anon = () => env.unauthenticatedContext().database();
const P = (name, slot, extra = {}) => ({ name, avatar: "a1", slot, ready: false, online: true, lastSeen: Date.now() - 1000, version: V, joinedAt: Date.now() - 1000, ...extra });

before(async () => {
  env = await initializeTestEnvironment({
    projectId: "demo-mugen",
    database: { rules: readFileSync(new URL("../../database.rules.json", import.meta.url), "utf8"), host: "127.0.0.1", port: 9000 },
  });
});
after(async () => env.cleanup());
beforeEach(async () => env.clearDatabase());

// Crea la sala R1 (código MGN-AB12) como lo hace el cliente: una sola escritura multi-ruta.
async function createRoom(uid = "u1", mode = "1v1") {
  await assertSucceeds(update(ref(db(uid)), {
    "rooms/R1/host": uid, "rooms/R1/code": "MGN-AB12", "rooms/R1/mode": mode, "rooms/R1/status": "lobby",
    "rooms/R1/version": V, "rooms/R1/createdAt": Date.now() - 1000,
    "rooms/R1/slots/0": uid, [`rooms/R1/players/${uid}`]: P(uid, "0"),
    "codes/MGN-AB12": { room: "R1", at: Date.now() - 1000 },
  }));
}
const join = (uid, slot) => update(ref(db(uid)), { [`rooms/R1/slots/${slot}`]: uid, [`rooms/R1/players/${uid}`]: P(uid, slot) });
const seed = (path, val) => env.withSecurityRulesDisabled((c) => set(ref(c.database(), path), val));

test("sin sesión no se puede leer ni escribir", async () => {
  await createRoom();
  await assertFails(get(ref(anon(), "rooms/R1/host")));
  await assertFails(set(ref(anon(), "codes/MGN-ZZ99"), { room: "X", at: 1 }));
});

test("crear sala y unirse por código", async () => {
  await createRoom();
  await assertSucceeds(get(ref(db("u2"), "codes/MGN-AB12")));
  await assertSucceeds(get(ref(db("u2"), "rooms/R1/status")));
  await assertFails(get(ref(db("u2"), "rooms/R1/players")));   // no es miembro aún
  await assertSucceeds(join("u2", "2"));
  await assertSucceeds(get(ref(db("u2"), "rooms/R1")));
});

test("el código no se puede pisar si la sala existe; formato validado", async () => {
  await createRoom();
  await assertFails(update(ref(db("u9")), {
    "rooms/R9/host": "u9", "rooms/R9/code": "MGN-AB12", "rooms/R9/mode": "1v1", "rooms/R9/status": "lobby",
    "rooms/R9/version": V, "rooms/R9/slots/0": "u9", "rooms/R9/players/u9": P("u9", "0"),
    "codes/MGN-AB12": { room: "R9", at: Date.now() - 1000 },
  }));
  await assertFails(set(ref(db("u9"), "codes/mgn-1"), { room: "R9", at: 1 }));
});

test("no se puede ocupar un puesto ocupado ni uno inválido en 1v1", async () => {
  await createRoom();
  await assertFails(join("u2", "0"));
  await assertFails(join("u2", "1"));        // 1v1 sólo usa 0 y 2
  await assertSucceeds(join("u2", "2"));
  await assertFails(join("u3", "2"));        // sala 1v1 llena
});

test("2v2: máximo 4 y puestos únicos", async () => {
  await createRoom("u1", "2v2");
  await assertSucceeds(join("u2", "1"));
  await assertSucceeds(join("u3", "2"));
  await assertSucceeds(join("u4", "3"));
  await assertFails(join("u5", "3"));
  await assertFails(join("u5", "4"));
});

test("sólo el anfitrión cambia el modo y eso exige readies en falso", async () => {
  await createRoom();
  await join("u2", "2");
  await assertFails(set(ref(db("u2"), "rooms/R1/mode"), "2v2"));
  await assertSucceeds(set(ref(db("u2"), "rooms/R1/players/u2/ready"), true));
  await assertFails(set(ref(db("u1"), "rooms/R1/mode"), "2v2"));
  await assertSucceeds(update(ref(db("u1")), { "rooms/R1/mode": "2v2", "rooms/R1/players/u2/ready": false }));
});

test("no se vuelve a 1v1 con más de 2 jugadores", async () => {
  await createRoom("u1", "2v2");
  await join("u2", "1"); await join("u3", "2");
  await assertFails(set(ref(db("u1"), "rooms/R1/mode"), "1v1"));
});

test("un jugador no puede marcar listo a otro", async () => {
  await createRoom();
  await join("u2", "2");
  await assertFails(set(ref(db("u1"), "rooms/R1/players/u2/ready"), true));
  await assertFails(set(ref(db("u2"), "rooms/R1/players/u1/ready"), true));
});

test("iniciar: sólo anfitrión, todos listos, misma versión", async () => {
  await createRoom();
  await join("u2", "2");
  const start = (uid) => update(ref(db(uid)), { "rooms/R1/status": "select", "rooms/R1/match": { id: "m1", startedAt: Date.now() - 1 } });
  await assertFails(start("u1"));                                   // nadie listo
  await set(ref(db("u1"), "rooms/R1/players/u1/ready"), true);
  await set(ref(db("u2"), "rooms/R1/players/u2/ready"), true);
  await assertFails(start("u2"));                                   // no es anfitrión
  await seed("rooms/R1/players/u2/version", "v0");
  await assertFails(start("u1"));                                   // versión distinta
  await seed("rooms/R1/players/u2/version", V);
  await assertSucceeds(start("u1"));
  // sala bloqueada fuera del lobby
  await assertFails(join("u3", "1"));
  await assertFails(set(ref(db("u1"), "rooms/R1/mode"), "2v2"));
  // elecciones de personaje sincronizadas
  await assertSucceeds(set(ref(db("u2"), "rooms/R1/match/picks/u2"), "Vegeta"));
  await assertFails(set(ref(db("u2"), "rooms/R1/match/picks/u1"), "Vegeta"));
  await assertFails(set(ref(db("u1"), "rooms/R1/status"), "fighting"));     // falta una elección
  await set(ref(db("u1"), "rooms/R1/match/picks/u1"), "Vegeta");
  await assertFails(set(ref(db("u1"), "rooms/R1/status"), "fighting"));     // falta votar y sortear el mapa
  await assertSucceeds(update(ref(db("u1"), "rooms/R1/match"), { votingAt: Date.now() - 1 }));
  await assertSucceeds(update(ref(db("u1"), "rooms/R1/match"), { draw: { cands: MAPAS[0], winner: MAPAS[0], at: Date.now() - 1 }, stage: MAPAS[0] }));
  await assertSucceeds(set(ref(db("u1"), "rooms/R1/status"), "fighting"));
  // volver al lobby conservando la sala
  await assertFails(set(ref(db("u1"), "rooms/R1/status"), "lobby"));      // hay listos en true
  await assertSucceeds(update(ref(db("u1")), { "rooms/R1/status": "lobby", "rooms/R1/players/u1/ready": false, "rooms/R1/players/u2/ready": false, "rooms/R1/match": null, "rooms/R1/rtc": null }));
});

// Pone la sala R1 en "select" con los personajes elegidos (1vs1: u1 y u2).
async function selectState(extraMatch = {}) {
  await createRoom();
  await join("u2", "2");
  await seed("rooms/R1/status", "select");
  await seed("rooms/R1/match", { id: "m1", startedAt: Date.now() - 1, picks: { u1: "Vegeta", u2: "Vegeta" }, ...extraMatch });
}
// Mapas votables = [ExtraStages] de select.def (las reglas se generan de ahí). Con un solo mapa, A y B coinciden.
const MAPAS = (() => { const t = readFileSync(new URL("../../content/data/select.def", import.meta.url), "utf8"); const i = t.search(/^\[ExtraStages\]/mi); return t.slice(i + 1).split(/\r?\n/).slice(1).map((l) => l.split(";")[0].trim()).filter((l) => /^stages\/.+\.def/.test(l)).map((l) => l.split(",")[0]); })();
const MAP_A = MAPAS[0], MAP_B = MAPAS[1] || MAPAS[0];

test("votación de mapa: sólo con la votación abierta, cada uno su voto, mapas válidos", async () => {
  await selectState();
  await assertFails(set(ref(db("u2"), "rooms/R1/match/votes/u2"), MAP_A));           // la votación no está abierta
  await assertFails(set(ref(db("u2"), "rooms/R1/match/votingAt"), Date.now() - 1));  // abrirla es del anfitrión
  await assertSucceeds(set(ref(db("u1"), "rooms/R1/match/votingAt"), Date.now() - 1));
  await assertFails(set(ref(db("u1"), "rooms/R1/match/votingAt"), Date.now() + 99999)); // el reloj lo pone el servidor
  await assertSucceeds(set(ref(db("u2"), "rooms/R1/match/votes/u2"), MAP_A));
  await assertSucceeds(set(ref(db("u2"), "rooms/R1/match/votes/u2"), MAP_B));        // puede cambiar su voto
  await assertFails(set(ref(db("u2"), "rooms/R1/match/votes/u1"), MAP_A));           // no vota por otro
  await assertFails(set(ref(db("u3"), "rooms/R1/match/votes/u3"), MAP_A));           // ni un ajeno a la sala
  await assertFails(set(ref(db("u2"), "rooms/R1/match/votes/u2"), "stages/../x.def")); // mapa inexistente
  await assertFails(set(ref(db("u2"), "rooms/R1/match/votes/u2"), "stages/nada.def"));
  await assertFails(set(ref(db("u2"), "rooms/R1/match/votes/u2"), 5));
  await assertSucceeds(get(ref(db("u1"), "rooms/R1/match/votes")));                  // todos ven todos
  await assertSucceeds(get(ref(db("u2"), "rooms/R1/match/votes")));
});

test("sorteo: sólo el anfitrión, mapa válido, y bloquea los votos", async () => {
  await selectState({ votingAt: Date.now() - 1, votes: { u1: MAP_A, u2: MAP_B } });
  const draw = (w, extra = {}) => ({ draw: { cands: `${MAP_A},${MAP_B}`, winner: w, at: Date.now() - 1, ...extra }, stage: w });
  await assertFails(update(ref(db("u2"), "rooms/R1/match"), draw(MAP_A)));           // no es el anfitrión
  await assertFails(update(ref(db("u1"), "rooms/R1/match"), draw("stages/nada.def"))); // ganador inválido
  await assertFails(update(ref(db("u1"), "rooms/R1/match"), draw(MAP_A, { extra: 1 }))); // campos de más
  await assertFails(update(ref(db("u1"), "rooms/R1/match"), draw(MAP_A, { at: Date.now() + 99999 })));
  await assertSucceeds(update(ref(db("u1"), "rooms/R1/match"), draw(MAP_B)));
  await assertFails(set(ref(db("u2"), "rooms/R1/match/votes/u2"), MAP_A));           // sorteado: votos cerrados
  await assertFails(set(ref(db("u2"), "rooms/R1/status"), "fighting"));              // sólo el anfitrión avanza
  await assertSucceeds(set(ref(db("u1"), "rooms/R1/status"), "fighting"));
});

test("no se puede pelear sin sorteo aunque todos hayan votado", async () => {
  await selectState({ votingAt: Date.now() - 1, votes: { u1: MAP_A, u2: MAP_A } });
  await assertFails(set(ref(db("u1"), "rooms/R1/status"), "fighting"));
});

test("carga: cada jugador marca la suya, sólo en pelea, y todos la ven", async () => {
  await selectState({ votingAt: Date.now() - 1, draw: { cands: MAP_A, winner: MAP_A, at: Date.now() - 1 }, stage: MAP_A });
  await assertFails(set(ref(db("u2"), "rooms/R1/match/loaded/u2"), true));           // todavía en selección
  await seed("rooms/R1/status", "fighting");
  await assertSucceeds(set(ref(db("u2"), "rooms/R1/match/loaded/u2"), true));
  await assertFails(set(ref(db("u2"), "rooms/R1/match/loaded/u1"), true));           // no marca por otro
  await assertFails(set(ref(db("u3"), "rooms/R1/match/loaded/u3"), true));
  await assertFails(set(ref(db("u1"), "rooms/R1/match/loaded/u1"), "si"));
  await assertSucceeds(set(ref(db("u1"), "rooms/R1/match/loaded/u1"), true));
  await assertSucceeds(get(ref(db("u2"), "rooms/R1/match/loaded")));
});

test("traspaso de anfitrión sólo si el anfitrión está ausente", async () => {
  await createRoom();
  await join("u2", "2");
  await assertFails(set(ref(db("u2"), "rooms/R1/host"), "u2"));
  await seed("rooms/R1/players/u1/online", false);
  await seed("rooms/R1/players/u1/lastSeen", Date.now() - 20000);
  await assertSucceeds(set(ref(db("u2"), "rooms/R1/host"), "u2"));
});

test("el anfitrión puede ceder el rol", async () => {
  await createRoom();
  await join("u2", "2");
  await assertSucceeds(set(ref(db("u1"), "rooms/R1/host"), "u2"));
});

test("salir libera el puesto; inactivo de más de 60 s puede ser removido", async () => {
  await createRoom("u1", "2v2");
  await join("u2", "1"); await join("u3", "2");
  await assertSucceeds(update(ref(db("u3")), { "rooms/R1/slots/2": null, "rooms/R1/players/u3": null }));
  await seed("rooms/R1/players/u2/online", false);
  await seed("rooms/R1/players/u2/lastSeen", Date.now() - 70000);
  await assertSucceeds(update(ref(db("u1")), { "rooms/R1/slots/1": null, "rooms/R1/players/u2": null }));
});

test("amigos: solicitud, aceptar, invitar", async () => {
  await seed("users/u1", { name: "Uno", friendCode: "AAAA-1111" });
  await seed("users/u2", { name: "Dos", friendCode: "BBBB-2222" });
  await seed("friendCodes", { "AAAA-1111": "u1", "BBBB-2222": "u2" });
  await assertFails(set(ref(db("u1"), "friends/u1/u2"), true));             // sin solicitud
  await assertFails(set(ref(db("u1"), "friendRequests/u2/u1"), { name: "Uno", friendCode: "BBBB-2222", at: Date.now() - 1 }));  // código ajeno
  await assertSucceeds(set(ref(db("u1"), "friendRequests/u2/u1"), { name: "Uno", friendCode: "AAAA-1111", at: Date.now() - 1 }));
  await assertFails(get(ref(db("u3"), "friendRequests/u2")));
  await assertSucceeds(update(ref(db("u2")), { "friends/u2/u1": true, "friends/u1/u2": true, "friendRequests/u2/u1": null }));
  await createRoom("u1");
  await assertSucceeds(set(ref(db("u1"), "invites/u2/R1"), { fromUid: "u1", fromName: "Uno", code: "MGN-AB12", at: Date.now() - 1 }));
  await assertFails(set(ref(db("u1"), "invites/u3/R1"), { fromUid: "u1", fromName: "Uno", code: "MGN-AB12", at: Date.now() - 1 }));  // no es amigo
  await assertSucceeds(remove(ref(db("u2"), "friends/u2/u1")));
});

test("perfil: sólo el dueño y con código propio", async () => {
  await assertSucceeds(set(ref(db("u1"), "friendCodes/AAAA-1111"), "u1"));
  await assertFails(set(ref(db("u2"), "friendCodes/AAAA-1111"), "u2"));
  await assertSucceeds(set(ref(db("u1"), "users/u1"), { name: "Uno", friendCode: "AAAA-1111" }));
  await assertFails(set(ref(db("u2"), "users/u1"), { name: "X", friendCode: "AAAA-1111" }));
  await assertFails(set(ref(db("u2"), "users/u2"), { name: "Dos", friendCode: "AAAA-1111" }));
});

// ---------- torneo con amigos ----------
const J = (name, extra = {}) => ({ name, avatar: "a1", online: true, lastSeen: Date.now() - 1000, ...extra });
async function createTorneo(uid = "u1") {
  await assertSucceeds(update(ref(db(uid)), {
    "torneos/T1/host": uid, "torneos/T1/code": "TRN-AB12", "torneos/T1/version": V, "torneos/T1/createdAt": Date.now() - 1000,
    "torneos/T1/size": 8, "torneos/T1/estado": "espera", [`torneos/T1/jugadores/${uid}`]: J(uid),
    "tcodigos/TRN-AB12": "T1",
  }));
}
const joinT = (uid) => set(ref(db(uid), `torneos/T1/jugadores/${uid}`), J(uid));

test("torneo: crear y unirse por código", async () => {
  await createTorneo();
  await assertSucceeds(get(ref(db("u2"), "tcodigos/TRN-AB12")));
  await assertSucceeds(get(ref(db("u2"), "torneos/T1/estado")));
  await assertSucceeds(joinT("u2"));
  await assertSucceeds(joinT("u3"));
  await assertSucceeds(joinT("u4"));
  await assertFails(set(ref(db("u6"), "torneos/T1/jugadores/u7"), J("u7")));   // no puede anotar a otro
  await assertFails(get(ref(anon(), "torneos/T1")));
});

test("torneo: el código no se pisa y el formato se valida", async () => {
  await createTorneo();
  await assertFails(update(ref(db("u9")), {
    "torneos/T9/host": "u9", "torneos/T9/code": "TRN-AB12", "torneos/T9/version": V, "torneos/T9/size": 4, "torneos/T9/estado": "espera",
    "torneos/T9/jugadores/u9": J("u9"), "tcodigos/TRN-AB12": "T9",
  }));
  await assertFails(set(ref(db("u9"), "tcodigos/trn-1"), "T9"));
});

test("torneo: solo el anfitrión arma el cuadro y lo inicia; los demás informan resultados", async () => {
  await createTorneo();
  await joinT("u2");
  await assertFails(set(ref(db("u2"), "torneos/T1/cuadro"), "{}"));
  await assertFails(set(ref(db("u1"), "torneos/T1/estado"), "en_curso"));      // sin cuadro todavía
  await assertSucceeds(update(ref(db("u1")), { "torneos/T1/cuadro": "{\"v\":2}", "torneos/T1/estado": "en_curso" }));
  await assertFails(joinT("u3"));                                            // ya empezó
  await assertSucceeds(set(ref(db("u2"), "torneos/T1/res/0_1"), { w: 3, by: "u2" }));
  await assertFails(set(ref(db("u2"), "torneos/T1/res/0_2"), { w: 3, by: "u1" }));   // firmado por otro
  await assertFails(set(ref(db("u5"), "torneos/T1/res/0_3"), { w: 3, by: "u5" }));   // no es del torneo
  await assertFails(set(ref(db("u2"), "torneos/T1/res/9"), { w: 3, by: "u2" }));     // clave inválida
  await assertSucceeds(set(ref(db("u1"), "torneos/T1/cuadro"), "{\"v\":2,\"ronda\":1}"));
  await assertSucceeds(set(ref(db("u2"), "torneos/T1/duelo/0_0"), { code: "MGN-ZZ99", at: Date.now() - 1 }));
  await assertFails(set(ref(db("u2"), "torneos/T1/estado"), "fin"));
  await assertSucceeds(set(ref(db("u1"), "torneos/T1/estado"), "fin"));
});

test("torneo: el anfitrión ausente pasa el rol; expulsar solo antes de empezar", async () => {
  await createTorneo();
  await joinT("u2");
  await assertFails(set(ref(db("u2"), "torneos/T1/host"), "u2"));            // el anfitrión está conectado
  await seed("torneos/T1/jugadores/u1/online", false);
  await seed("torneos/T1/jugadores/u1/lastSeen", Date.now() - 20000);
  await assertSucceeds(set(ref(db("u2"), "torneos/T1/host"), "u2"));
  await assertSucceeds(remove(ref(db("u2"), "torneos/T1/jugadores/u1")));    // el nuevo anfitrión expulsa en espera
  await assertSucceeds(remove(ref(db("u2"), "torneos/T1")));
  await assertSucceeds(remove(ref(db("u2"), "tcodigos/TRN-AB12")));
});

test("torneo: invitar a un amigo desde el torneo", async () => {
  await seed("friends/u1/u2", true); await seed("friends/u2/u1", true);
  await createTorneo();
  await assertSucceeds(set(ref(db("u1"), "invites/u2/T1"), { fromUid: "u1", fromName: "Uno", code: "TRN-AB12", at: Date.now() - 1 }));
  await assertFails(set(ref(db("u3"), "invites/u2/T1"), { fromUid: "u3", fromName: "Tres", code: "TRN-AB12", at: Date.now() - 1 }));
});

test("arcade cooperativo: la sala se marca al crearla y solo el anfitrión lleva el avance", async () => {
  const sala = (uid, extra = {}) => update(ref(db(uid)), {
    "rooms/R1/host": uid, "rooms/R1/code": "MGN-AB12", "rooms/R1/mode": "1v1", "rooms/R1/status": "lobby",
    "rooms/R1/version": V, "rooms/R1/createdAt": Date.now() - 1000,
    "rooms/R1/slots/0": uid, [`rooms/R1/players/${uid}`]: P(uid, "0"),
    "codes/MGN-AB12": { room: "R1", at: Date.now() - 1000 }, ...extra,
  });
  await assertSucceeds(sala("u1", { "rooms/R1/arcade": true }));
  await assertSucceeds(join("u2", "2"));
  const arc = (paso = 1, vidas = 3, estado = "en_curso") => ({ paso, vidas, estado, rivales: "A,B,C,D,E,F,G,H,I,J", mapas: "stages/a.def,stages/b.def" });
  await assertFails(set(ref(db("u2"), "rooms/R1/arc"), arc()));                       // un invitado no lo escribe
  await assertSucceeds(set(ref(db("u1"), "rooms/R1/arc"), arc()));
  await assertSucceeds(get(ref(db("u2"), "rooms/R1/arc")));                           // los dos lo leen
  await assertSucceeds(update(ref(db("u1"), "rooms/R1/arc"), { paso: 2 }));
  await assertFails(update(ref(db("u1"), "rooms/R1/arc"), { paso: 11 }));             // máximo 10 peldaños
  await assertFails(update(ref(db("u1"), "rooms/R1/arc"), { vidas: 4 }));
  await assertFails(update(ref(db("u1"), "rooms/R1/arc"), { estado: "ganaste" }));
  await assertFails(update(ref(db("u1"), "rooms/R1/arc"), { extra: 1 }));
  await assertFails(set(ref(db("u1"), "rooms/R1/arcade"), false));                    // la marca no se cambia después
  // una sala común no admite avance de arcade
  await env.clearDatabase();
  await createRoom();
  await assertFails(set(ref(db("u1"), "rooms/R1/arc"), arc()));
  // y la marca solo se pone al crearla
  await assertFails(set(ref(db("u1"), "rooms/R1/arcade"), true));
});

// ----- historia: personajes liberados y progreso -----
test("historia: solo el dueño escribe su progreso y las misiones van en orden cronológico", async () => {
  const st = (uid, path, v) => set(ref(db(uid), `users/u1/story/${path}`), v);
  await seed("users/u1", { name: "Uno", friendCode: "ABCD-1234" });
  await seed("friendCodes/ABCD-1234", "u1");
  await assertFails(st("u2", "hechos/dragon-ball_2_Goku", true));          // otro usuario no puede
  await assertFails(st("u1", "hechos/dragon-ball_5_Vegeta", true));         // salta a Vegeta: Goku aparece antes
  await assertSucceeds(st("u1", "hechos/dragon-ball_2_Goku", true));
  await assertFails(st("u1", "hechos/dragon-ball_2_Goku", false));          // solo true
  await assertFails(st("u1", "hechos/dragon-ball_4_inventado", true));      // clave inexistente
  await assertFails(st("u1", "hechos/dragon-ball_4_eco", true));            // ya no existen los ecos
  await assertFails(st("u1", "hechos/dragon-ball_4_BrolyDBZ", true));       // falta Vegeta
  await assertFails(st("u1", "hechos/dragon-ball_5_Vegeta", true));         // falta SonGoku, que aparece antes
  await assertSucceeds(st("u1", "hechos/dragon-ball_4_SonGoku", true));
  await assertFails(st("u1", "hechos/dragon-ball_5_Vegeta", true));         // falta Raditz, que aparece antes
  await assertSucceeds(st("u1", "hechos/dragon-ball_4_Raditz", true));
  await assertSucceeds(st("u1", "hechos/dragon-ball_5_Vegeta", true));
  await assertFails(st("u1", "hechos/dragon-ball_4_BrolyDBZ", true));       // falta Freeza, que aparece antes
  await assertFails(st("u1", "hechos/dragon-ball_3_GokuSS", true));         // falta Freeza, que aparece antes
  await assertSucceeds(st("u1", "hechos/dragon-ball_3_Freeza", true));
  await assertSucceeds(st("u1", "hechos/dragon-ball_3_GokuSS", true));
  await assertSucceeds(st("u1", "hechos/dragon-ball_3_FutureGohan", true));
  await assertSucceeds(st("u1", "hechos/dragon-ball_3_VegetaSS", true));
  await assertSucceeds(st("u1", "hechos/dragon-ball_3_Gohan", true));
  await assertSucceeds(st("u1", "hechos/dragon-ball_3_TrunksRage", true));
  await assertFails(st("u1", "hechos/dragon-ball_4_BrolyBase", true));      // falta BrolyDBZ, que aparece antes
  await assertSucceeds(st("u1", "hechos/dragon-ball_4_BrolyDBZ", true));
  await assertSucceeds(st("u1", "hechos/dragon-ball_4_BrolyBase", true));
  await assertFails(st("u1", "hechos/dragon-ball_3_VegetaMajin", true));    // falta BrolySS4, que aparece antes
  await assertSucceeds(st("u1", "hechos/dragon-ball_S_BrolySS4", true));
  await assertFails(st("u1", "hechos/dragon-ball_3_GokuSSJ2", true));       // falta VegetaMajin, que aparece antes
  await assertSucceeds(st("u1", "hechos/dragon-ball_3_VegetaMajin", true));
  await assertSucceeds(st("u1", "hechos/dragon-ball_3_GokuSSJ2", true));
});

test("historia: un personaje se libera solo después de ganar su combate real", async () => {
  const st = (path, v) => set(ref(db("u1"), `users/u1/story/${path}`), v);
  await seed("users/u1", { name: "Uno", friendCode: "ABCD-1234" });
  await seed("friendCodes/ABCD-1234", "u1");
  await assertFails(st("libres/BrolyDBZ", true));                            // sin combate ganado
  await assertFails(st("libres/Goku", true));
  await assertSucceeds(st("hechos/dragon-ball_2_Goku", true));
  await assertSucceeds(st("libres/Goku", true));
  await assertSucceeds(st("hechos/dragon-ball_4_SonGoku", true));
  await assertSucceeds(st("hechos/dragon-ball_4_Raditz", true));
  await assertSucceeds(st("hechos/dragon-ball_5_Vegeta", true));
  await assertSucceeds(st("hechos/dragon-ball_3_Freeza", true));
  await assertSucceeds(st("hechos/dragon-ball_3_GokuSS", true));
  await assertSucceeds(st("hechos/dragon-ball_3_FutureGohan", true));
  await assertSucceeds(st("hechos/dragon-ball_3_VegetaSS", true));
  await assertSucceeds(st("hechos/dragon-ball_3_Gohan", true));
  await assertSucceeds(st("hechos/dragon-ball_3_TrunksRage", true));
  await assertSucceeds(st("hechos/dragon-ball_4_BrolyDBZ", true));
  await assertSucceeds(st("libres/BrolyDBZ", true));
  await assertFails(st("libres/BrolyBase", true));                           // otro combate, todavía no
  await assertFails(st("libres/Vegeta", true));                              // tier 5: no se registra
  await assertFails(st("libres/PersonajeInventado", true));
  // universo sin tier 5: arranca por el primer personaje de la historia (Itadori) y ese enemigo también se libera
  await assertFails(st("libres/Itadori", true));
  await assertFails(st("hechos/jujutsu-kaisen_1_Sukuna", true));             // salta a Sukuna sin vencer a Itadori
  await assertSucceeds(st("hechos/jujutsu-kaisen_2_Itadori", true));
  await assertSucceeds(st("libres/Itadori", true));
  await assertFails(st("hechos/jujutsu-kaisen_4_Megumi", true));             // falta Sukuna, que aparece antes
  await assertSucceeds(st("hechos/jujutsu-kaisen_1_Sukuna", true));
  await assertFails(st("hechos/jujutsu-kaisen_4_Megumi", true));             // falta SukunaManga, que aparece antes
  await assertSucceeds(st("hechos/jujutsu-kaisen_S_SukunaManga", true));
  await assertSucceeds(st("hechos/jujutsu-kaisen_4_Megumi", true));
  await assertSucceeds(st("libres/Megumi", true));
  await assertFails(st("hechos/jujutsu-kaisen_2_Nanami", true));             // falta GojoStardust, que aparece antes
});

test("historia: las salas solo aceptan personajes tier 5 o liberados", async () => {
  await createRoom();
  await assertSucceeds(join("u2", "2"));
  await seed("rooms/R1/status", "select");
  await seed("rooms/R1/match", { id: "m1", startedAt: Date.now() - 1 });
  await assertSucceeds(set(ref(db("u1"), "rooms/R1/match/picks/u1"), "Springtrap"));   // tier 5
  await assertFails(set(ref(db("u1"), "rooms/R1/match/picks/u1"), "GojoShinjuku"));    // tier S bloqueado
  await seed("users/u1", { name: "Uno", friendCode: "ABCD-1234", story: { libres: { GojoShinjuku: true } } });
  await assertSucceeds(set(ref(db("u1"), "rooms/R1/match/picks/u1"), "GojoShinjuku"));
  await assertFails(set(ref(db("u2"), "rooms/R1/match/picks/u2"), "GojoShinjuku"));    // el amigo no lo tiene
});

test("historia con un amigo: la sala se marca al crearla y solo el anfitrión guarda la misión y el resultado", async () => {
  const sala = (uid, extra = {}) => update(ref(db(uid)), {
    "rooms/R1/host": uid, "rooms/R1/code": "MGN-AB12", "rooms/R1/mode": "1v1", "rooms/R1/status": "lobby",
    "rooms/R1/version": V, "rooms/R1/createdAt": Date.now() - 1000,
    "rooms/R1/slots/0": uid, [`rooms/R1/players/${uid}`]: P(uid, "0"), "codes/MGN-AB12": { room: "R1", at: Date.now() - 1000 }, ...extra,
  });
  await assertSucceeds(sala("u1", { "rooms/R1/story": true }));
  await assertSucceeds(join("u2", "2"));
  const sto = (extra = {}) => ({ uni: "jujutsu-kaisen", key: "jujutsu-kaisen_5_eco", ...extra });
  await assertFails(set(ref(db("u2"), "rooms/R1/sto"), sto()));                       // un invitado no la escribe
  await assertSucceeds(set(ref(db("u1"), "rooms/R1/sto"), sto()));
  await assertSucceeds(update(ref(db("u1"), "rooms/R1/sto"), { res: "v", n: 1 }));
  await assertFails(update(ref(db("u1"), "rooms/R1/sto"), { res: "ganaste" }));
  await assertFails(update(ref(db("u1"), "rooms/R1/sto"), { key: "x y" }));
  await assertFails(update(ref(db("u1"), "rooms/R1/sto"), { extra: 1 }));
  await assertFails(set(ref(db("u1"), "rooms/R1/story"), false));                     // la marca no se cambia después
  await env.clearDatabase();
  await createRoom();
  await assertFails(set(ref(db("u1"), "rooms/R1/sto"), sto()));                       // una sala común no tiene misión
  await assertFails(set(ref(db("u1"), "rooms/R1/story"), true));                      // y la marca solo se pone al crearla
});

// ----- campañas por anime (users/<uid>/story/camp) -----
test("campañas: las misiones van en orden, un personaje se libera con su misión y las faltantes no trabajan", async () => {
  const st = (uid, path, v) => set(ref(db(uid), `users/u1/story/${path}`), v);
  await seed("users/u1", { name: "Uno", friendCode: "ABCD-1234" });
  await seed("friendCodes/ABCD-1234", "u1");
  await assertFails(st("u2", "camp/naruto__equipo-7", true));                      // otro usuario
  await assertFails(st("u1", "camp/naruto__comienza-examen", true));               // falta equipo-7
  await assertSucceeds(st("u1", "camp/naruto__equipo-7", true));
  await assertFails(st("u1", "camp/naruto__equipo-7", false));                     // solo true
  await assertFails(st("u1", "camp/naruto__inventada", true));                     // misión inexistente
  await assertFails(st("u1", "libres/Gaara", true));                               // todavía no ganó contra él
  await assertFails(st("u1", "camp/naruto__sasuke-orochimaru", true));            // requiere instalar a Orochimaru: no existe en las reglas
  await assertFails(st("u1", "camp/naruto__comienza-examen", true));               // falta naruto-haku (la anterior jugable)
  await assertFails(st("u1", "camp/naruto__naruto-haku", true));                   // falta kakashi-zabuza
  await assertSucceeds(st("u1", "camp/naruto__kakashi-zabuza", true));
  await assertSucceeds(st("u1", "camp/naruto__naruto-haku", true));
  await assertFails(st("u1", "camp/naruto__lee-gaara", true));                     // falta comienza-examen (la anterior jugable)
  await assertSucceeds(st("u1", "camp/naruto__comienza-examen", true));
  await assertSucceeds(st("u1", "camp/naruto__lee-gaara", true));                  // salta las misiones con personajes faltantes
  await assertSucceeds(st("u1", "libres/Gaara", true));                            // lo libera la misión ganada
});
