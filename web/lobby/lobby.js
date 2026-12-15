// MUGEN Online — menú, perfil, salas con código, lobby en tiempo real, amigos e invitaciones.
// Todo lo que importa se valida además en el servidor (database.rules.json); el cliente
// sólo muestra errores claros antes de intentar escrituras que las reglas rechazarían.
import { firebaseConfig, SDK } from "./firebase-config.js";
import { createNetplay } from "./netplay.js";
import * as TR from "./torneo.js";
import * as TM from "./torneo_multi.js";
import * as AC from "./arcade.js";
import { agrupar, agruparMapas } from "./grupos.js";
import * as ST from "./story.js";
import * as CP from "./campana.js";

const [{ initializeApp }, A, D] = await Promise.all([
	import(`${SDK}/firebase-app.js`),
	import(`${SDK}/firebase-auth.js`),
	import(`${SDK}/firebase-database.js`),
]);
const { getAuth, initializeAuth, signInAnonymously, onAuthStateChanged, GoogleAuthProvider, linkWithPopup, signInWithCredential, browserPopupRedirectResolver, setPersistence, browserLocalPersistence, inMemoryPersistence } = A;
const { getDatabase, ref, get, set, update, remove, onValue, onChildAdded, onDisconnect, serverTimestamp, push, child } = D;

const app = initializeApp(firebaseConfig);
// ?invitado=1: sesión temporal independiente (para probar 2 jugadores en una misma PC)
const TEMP_SESSION = new URLSearchParams(location.search).has("invitado");
const auth = TEMP_SESSION ? initializeAuth(app, { persistence: inMemoryPersistence, popupRedirectResolver: browserPopupRedirectResolver }) : getAuth(app);
const db = getDatabase(app);
const $root = document.getElementById("lobby-root");

const AVATARS = ["🔥", "⚡", "🌀", "🐉", "🦊", "🗡️", "👊", "🌙", "💀", "🛡️", "🎯", "🌪️"];
const ALPHA = "23456789ABCDEFGHJKLMNPQRSTUVWXYZ";
const SLOT_LABEL = ["J1", "J2", "J3", "J4"];
const HOST_TIMEOUT = 15000, INACTIVE_TIMEOUT = 60000;

const S = {
	uid: null, user: null, profile: null, version: "dev", roster: { chars: [], stages: [] },
	screen: "loading", roomId: null, room: null, offRoom: null, serverOffset: 0,
	friends: {}, friendInfo: {}, requests: {}, invites: {}, toast: null, busy: false, error: "",
	pendingCode: new URLSearchParams(location.search).get("sala"),
	story: { hechos: {}, libres: {}, visitados: {}, aviso: 0 }, data: {}, unis: [],
};
window.__mugenLobby = S; // para pruebas E2E

// ---------- utilidades ----------
const esc = (s) => String(s ?? "").replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" }[c]));
const rand = (n) => Array.from(crypto.getRandomValues(new Uint32Array(n)), (x) => ALPHA[x % ALPHA.length]).join("");
const now = () => Date.now() + S.serverOffset;
const normCode = (c) => {
	c = String(c || "").toUpperCase().replace(/[^0-9A-Z]/g, "");
	if (c.startsWith("MGN")) c = c.slice(3);
	return c.length === 4 ? "MGN-" + c : null;
};
const slotsFor = (mode) => (mode === "2v2" ? ["0", "2", "1", "3"] : ["0", "2"]);
const shareLink = (code) => `${location.origin}${location.pathname}?sala=${code}`;

// Si la pelea anterior se cortó por un error del motor, se avisa en vez de volver al menú sin decir nada.
try {
	const er = JSON.parse(sessionStorage.getItem("mugen-motor-error"));
	sessionStorage.removeItem("mugen-motor-error");
	if (er) { console.warn("motor cerrado con error " + er.code + ": " + er.log); setTimeout(() => toast("La pelea se cortó por un error del juego (código " + er.code + "). Si pasa seguido, cerrá otras pestañas y probá de nuevo.", "error"), 800); }
} catch { /* */ }
function toast(msg, kind = "info") {
	S.toast = { msg, kind, t: Date.now() };
	render();
	setTimeout(() => { if (S.toast && Date.now() - S.toast.t >= 3500) { S.toast = null; render(); } }, 3600);
}
async function guard(fn) {
	if (S.busy) return;
	S.busy = true; S.error = ""; render();
	try { await fn(); } catch (e) { if (!e.userMsg) console.error(e); S.error = humanError(e); }
	S.busy = false; render();
}
function humanError(e) {
	const m = String(e && (e.code || e.message) || e);
	if (/PERMISSION_DENIED|permission/i.test(m)) return "El servidor rechazó la acción (la sala cambió o no tenés permiso). Probá de nuevo.";
	if (/network|offline|disconnected/i.test(m)) return "Sin conexión con el servidor.";
	return e && e.userMsg ? e.userMsg : m;
}
const fail = (msg) => { const e = new Error(msg); e.userMsg = msg; throw e; };

// ---------- arranque ----------
async function init() {
	render();
	try { S.version = (await (await fetch("version.txt", { cache: "no-store" })).text()).trim() || "dev"; } catch { /* local */ }
	try { S.roster = await (await fetch("roster.json", { cache: "no-store" })).json(); } catch { S.roster = { chars: [{ id: "GojoShinjuku", name: "Gojo (Shinjuku)" }], stages: ["stages/stage0-720.def"] }; }
	try { S.data = await (await fetch("story.json", { cache: "no-store" })).json(); } catch { S.data = {}; }
	S.unis = ST.crearUniversos(S.roster.chars, S.data);
	try { S.campData = await (await fetch("campanas.json", { cache: "no-store" })).json(); } catch { S.campData = {}; }
	S.camps = CP.crearCampanas(S.campData, S.roster.chars);
	onValue(ref(db, ".info/serverTimeOffset"), (s) => { S.serverOffset = s.val() || 0; });
	if (!TEMP_SESSION) await setPersistence(auth, browserLocalPersistence).catch(() => {});
	onAuthStateChanged(auth, async (user) => {
		if (!user) { await signInAnonymously(auth).catch((e) => { S.error = humanError(e); render(); }); return; }
		S.uid = user.uid; S.user = user;
		const snap = await get(ref(db, `users/${user.uid}`));
		S.profile = snap.val();
		await cargarHistoria();
		startPresence();
		listenSocial();
		if (!S.profile) { S.screen = "profile"; render(); return; }
		S.screen = "menu";
		aplicarResultadoTorneo(); // si volvemos de una pelea de torneo, registra el resultado
		aplicarResultadoArcade(); // ídem del arcade en solitario
		await aplicarResultadoHistoria(); // y de un combate de la historia
		await aplicarResultadoCampana(); // y de una misión de campaña
		arcLeerAviso(); // y el aviso del último combate del arcade con un amigo
		await tnRetomar(); // torneo con amigos: vuelve a entrar y, si veníamos de una pelea, informa el resultado
		const lastRoom = sessionStorage.getItem("mugen-room");
		if (lastRoom && await rejoinRoom(lastRoom)) return;
		if (S.pendingCode) { const c = S.pendingCode; S.pendingCode = null; history.replaceState(null, "", location.pathname); await guard(() => joinByCode(c)); }
		render();
	});
}

function startPresence() {
	const me = ref(db, `presence/${S.uid}`);
	onValue(ref(db, ".info/connected"), async (s) => {
		if (s.val() !== true) return;
		await onDisconnect(me).set({ online: false, lastSeen: serverTimestamp() });
		await set(me, { online: true, lastSeen: serverTimestamp(), ...(S.roomId ? { room: S.roomId } : {}) });
		if (S.roomId) await roomPresence(S.roomId);
	});
}

// ---------- perfil ----------
async function saveProfile(name, avatar) {
	name = name.trim().slice(0, 20);
	if (!name) fail("Elegí un nombre visible.");
	if (S.profile) {
		await update(ref(db, `users/${S.uid}`), { name, avatar });
		S.profile = { ...S.profile, name, avatar };
		if (S.roomId) await update(ref(db, `rooms/${S.roomId}/players/${S.uid}`), { name, avatar }).catch(() => {});
		return;
	}
	for (let i = 0; i < 8; i++) {
		const fc = rand(4) + "-" + rand(4);
		const profile = { name, avatar, friendCode: fc, createdAt: serverTimestamp() };
		try {
			await update(ref(db), { [`friendCodes/${fc}`]: S.uid, [`users/${S.uid}`]: profile });
			S.profile = { ...profile, createdAt: Date.now() };
			return;
		} catch (e) { if (!/PERMISSION/i.test(String(e))) throw e; } // código de amigo repetido → otro
	}
	fail("No se pudo generar un código de amigo. Probá de nuevo.");
}

// ---------- salas ----------
function playerRecord(slot) {
	return { name: S.profile.name, avatar: S.profile.avatar || AVATARS[0], slot, ready: false, online: true, lastSeen: serverTimestamp(), version: S.version, joinedAt: serverTimestamp() };
}

async function createRoom(mode, opts = {}) {
	const roomId = push(child(ref(db), "rooms")).key;
	for (let i = 0; i < 10; i++) {
		const code = "MGN-" + rand(4);
		const existing = (await get(ref(db, `codes/${code}`))).val();
		if (existing && (await get(ref(db, `rooms/${existing.room}/host`))).exists()) continue; // colisión con una sala activa
		try {
			await update(ref(db), {
				[`rooms/${roomId}/host`]: S.uid, [`rooms/${roomId}/code`]: code, [`rooms/${roomId}/mode`]: mode,
				[`rooms/${roomId}/status`]: "lobby", [`rooms/${roomId}/version`]: S.version, [`rooms/${roomId}/createdAt`]: serverTimestamp(),
				[`rooms/${roomId}/stage`]: S.roster.stages[0] || "stages/stage0-720.def",
				[`rooms/${roomId}/slots/0`]: S.uid, [`rooms/${roomId}/players/${S.uid}`]: playerRecord("0"),
				[`codes/${code}`]: { room: roomId, at: serverTimestamp() },
				...(opts.arcade ? { [`rooms/${roomId}/arcade`]: true } : {}),
				...(opts.story ? { [`rooms/${roomId}/story`]: true } : {}),
			});
			await enterRoom(roomId);
			return code;
		} catch (e) { if (!/PERMISSION/i.test(String(e))) throw e; } // otro creó el mismo código a la vez
	}
	fail("No se pudo reservar un código de sala. Probá de nuevo.");
}

async function joinByCode(input) {
	if (/^\s*TRN/i.test(String(input || ""))) return unirseTorneo(input);
	const code = normCode(input);
	if (!code) fail("Código inválido. Tiene la forma MGN-1234.");
	const c = (await get(ref(db, `codes/${code}`))).val();
	if (!c) fail(`La sala ${code} no existe.`);
	if (c.room === S.roomId) return;
	const base = `rooms/${c.room}`;
	const [host, status, mode, version, slots] = await Promise.all(["host", "status", "mode", "version", "slots"].map((k) => get(ref(db, `${base}/${k}`)).then((s) => s.val())));
	if (!host) fail(`La sala ${code} ya no existe.`);
	if (status !== "lobby") fail("Esa sala está en partida. Esperá a que vuelvan al lobby.");
	if (version !== S.version) fail("Esa sala usa otra versión del juego. Recargá la página (Ctrl+F5) y probá de nuevo.");
	if (S.roomId) await leaveRoom();
	const taken = slots || {};
	for (const s of slotsFor(mode)) {
		if (taken[s]) continue;
		try {
			await update(ref(db), { [`${base}/slots/${s}`]: S.uid, [`${base}/players/${S.uid}`]: playerRecord(s) });
			await enterRoom(c.room);
			return;
		} catch (e) { if (!/PERMISSION/i.test(String(e))) throw e; } // alguien ocupó el puesto justo antes
	}
	fail(`La sala ${code} está llena.`);
}

async function rejoinRoom(roomId) {
	try {
		const p = (await get(ref(db, `rooms/${roomId}/players/${S.uid}`))).val();
		if (!p) { sessionStorage.removeItem("mugen-room"); return false; }
		await enterRoom(roomId);
		return true;
	} catch { sessionStorage.removeItem("mugen-room"); return false; }
}

async function roomPresence(roomId) {
	const p = ref(db, `rooms/${roomId}/players/${S.uid}`);
	await onDisconnect(child(p, "online")).set(false);
	await onDisconnect(child(p, "lastSeen")).set(serverTimestamp());
	await update(p, { online: true, lastSeen: serverTimestamp() });
	await update(ref(db, `presence/${S.uid}`), { room: roomId });
}

async function enterRoom(roomId) {
	S.roomId = roomId;
	sessionStorage.setItem("mugen-room", roomId);
	await roomPresence(roomId);
	if (S.offRoom) S.offRoom();
	S.offRoom = onValue(ref(db, `rooms/${roomId}`), (snap) => {
		const r = snap.val();
		if (!r || !r.players || !r.players[S.uid]) { kicked("Ya no estás en la sala."); return; }
		S.room = r;
		S.screen = salaView(r);
		syncNetplay(r);
		hostTick(r);
		tnDuelAuto(r);
		arcAuto(r);
		stoAuto(r);
		render();
	}, () => kicked("Saliste de la sala."));
	S.screen = "lobby";
	render();
}

function kicked(msg) {
	if (!S.roomId) return;
	const id = S.roomId;
	if (S.offRoom) S.offRoom();
	S.offRoom = null; S.roomId = null; S.room = null; S.screen = S.tduel && S.tnId ? tnScreen() : "menu"; S.tduel = null;
	sessionStorage.removeItem("mugen-room");
	onDisconnect(ref(db, `rooms/${id}/players/${S.uid}/online`)).cancel().catch(() => {});
	onDisconnect(ref(db, `rooms/${id}/players/${S.uid}/lastSeen`)).cancel().catch(() => {});
	set(ref(db, `presence/${S.uid}/room`), null).catch(() => {});
	toast(msg);
}

const R = () => S.room;
const isHost = () => R() && R().host === S.uid;
const me = () => R() && R().players[S.uid];
const occupied = (r = R()) => Object.entries(r.slots || {});

async function leaveRoom() {
	const r = R(), id = S.roomId;
	if (!r || !id) return;
	const others = occupied(r).filter(([, u]) => u !== S.uid);
	await onDisconnect(ref(db, `rooms/${id}/players/${S.uid}/online`)).cancel();
	await onDisconnect(ref(db, `rooms/${id}/players/${S.uid}/lastSeen`)).cancel();
	if (others.length === 0) {
		if (S.offRoom) S.offRoom();
		S.offRoom = null;
		await update(ref(db), { [`rooms/${id}`]: null, [`codes/${r.code}`]: null });
	} else {
		if (r.host === S.uid) {
			const next = others.map(([, u]) => u).sort((a, b) => (r.players[b]?.online ? 1 : 0) - (r.players[a]?.online ? 1 : 0))[0];
			await set(ref(db, `rooms/${id}/host`), next);
		}
		if (S.offRoom) S.offRoom();
		S.offRoom = null;
		await update(ref(db, `rooms/${id}`), { [`slots/${me().slot}`]: null, [`players/${S.uid}`]: null });
	}
	S.roomId = null; S.room = null; S.screen = "menu";
	sessionStorage.removeItem("mugen-room");
	await set(ref(db, `presence/${S.uid}/room`), null).catch(() => {});
}

async function setReady(v) { await set(ref(db, `rooms/${S.roomId}/players/${S.uid}/ready`), v); }

async function setMode(mode) {
	const r = R();
	if (!isHost() || r.mode === mode) return;
	const u = { mode };
	for (const [, uid] of occupied(r)) u[`players/${uid}/ready`] = false;
	if (mode === "1v1") {
		const list = occupied(r);
		if (list.length > 2) fail("Para pasar a 1vs1 la sala tiene que tener como máximo 2 jugadores.");
		const free = ["0", "2"].filter((s) => !(r.slots || {})[s]);
		for (const [s, uid] of list) {
			if (s === "0" || s === "2") continue;
			const to = free.shift();
			u[`slots/${s}`] = null; u[`slots/${to}`] = uid; u[`players/${uid}/slot`] = to;
		}
	}
	await update(ref(db, `rooms/${S.roomId}`), u);
}

async function moveTo(slot, uid = S.uid) {
	const r = R();
	if ((r.slots || {})[slot]) return;
	if (!slotsFor(r.mode).includes(slot)) return;
	const from = r.players[uid].slot;
	await update(ref(db, `rooms/${S.roomId}`), { [`slots/${from}`]: null, [`slots/${slot}`]: uid, [`players/${uid}/slot`]: slot, [`players/${uid}/ready`]: false });
}

async function kick(uid) {
	const r = R();
	await update(ref(db, `rooms/${S.roomId}`), { [`slots/${r.players[uid].slot}`]: null, [`players/${uid}`]: null });
}

function startProblems(r = R()) {
	const need = r.mode === "2v2" ? 4 : 2;
	const list = occupied(r);
	const out = [];
	if (list.length < need) out.push(`Faltan jugadores (${list.length}/${need}).`);
	for (const [, uid] of list) {
		const p = r.players[uid];
		if (!p) continue;
		if (!p.online) out.push(`${p.name} está desconectado.`);
		else if (!p.ready) out.push(`${p.name} no está listo.`);
		if (p.version !== r.version) out.push(`${p.name} tiene otra versión del juego.`);
	}
	return out;
}

async function startMatch() {
	const probs = startProblems();
	if (probs.length) fail(probs[0]);
	const r = R();
	const stage = r.stage || S.roster.stages[0];
	await update(ref(db, `rooms/${S.roomId}`), { status: "select", match: { id: push(child(ref(db), "m")).key, stage, startedAt: serverTimestamp() } });
}

async function pick(charId) { await set(ref(db, `rooms/${S.roomId}/match/picks/${S.uid}`), charId); }

async function toFight() { await set(ref(db, `rooms/${S.roomId}/status`), "fighting"); }

// ---------- votación de mapa, sorteo y carga ----------
// Flujo (dentro de status "select"): elegidos los personajes, el anfitrión abre la votación
// (match.votingAt). Cada jugador escribe SOLO su voto (match.votes/<uid>) y todos ven todos.
// Con todos los votos (o a los 20 s) el anfitrión sortea entre los mapas VOTADOS
// (match.draw = {cands, winner}) y fija match.stage; después pasa a "fighting".
const VOTE_MS = 20000, SPIN_HOLD_MS = 3000;
function roomScreen(r) {
	if (r.status === "lobby") return "lobby";
	if (r.status === "select") { const m = r.match || {}; return m.draw ? "draw" : m.votingAt ? "vote" : "select"; }
	return "match";
}
// Duelo de torneo: lobby y selección se resuelven solos (ver tnDuelAuto); se ve una pantalla de espera.
const duelScreen = (r) => { const s = roomScreen(r); return s === "lobby" || s === "select" ? "tnDuelo" : s; };
// Arcade con un amigo: el lobby y la selección se resuelven solos (ver arcAuto); se ve la escalera.
const arcScreen = (r) => { const s = roomScreen(r); return s === "lobby" || (s === "select") ? "arcSala" : s; };
// Misión de la historia con un amigo: igual que el arcade, el lobby y la selección se resuelven solos (ver stoAuto).
const stoScreen = (r) => { const s = roomScreen(r); return s === "lobby" || s === "select" ? "histSala" : s; };
const salaView = (r) => (S.tduel ? duelScreen(r) : r.arcade ? arcScreen(r) : r.story ? stoScreen(r) : roomScreen(r));
const sInfo = (p) => (S.roster.stageInfo && S.roster.stageInfo[p]) || { name: stageName(p) };
async function startVoting() { await set(ref(db, `rooms/${S.roomId}/match/votingAt`), serverTimestamp()); }
async function vote(stage) {
	const r = R();
	if (!r || r.status !== "select" || !r.match?.votingAt || r.match.draw) return;
	await set(ref(db, `rooms/${S.roomId}/match/votes/${S.uid}`), stage);
}
function hostTick(r) {
	if (!r || r.host !== S.uid || r.status !== "select") return;
	const m = r.match || {};
	if (!m.votingAt || m.draw || S._drawing === m.id) return;
	const online = occupied(r).map(([, u]) => u).filter((u) => r.players[u]?.online !== false);
	const votes = m.votes || {};
	if ((online.length && online.every((u) => votes[u])) || now() >= m.votingAt + VOTE_MS) {
		S._drawing = m.id;
		doDraw(r).catch(() => { S._drawing = null; });
	}
}
async function doDraw(r) {
	const all = S.roster.stages || [];
	const votes = r.match.votes || {};
	const online = occupied(r).map(([, u]) => u).filter((u) => r.players[u]?.online !== false);
	let cands = [...new Set(online.map((u) => votes[u]).filter((v) => v && all.includes(v)))];
	if (!cands.length) cands = all.slice(); // nadie votó: entra cualquier mapa
	const winner = cands[Math.floor(Math.random() * cands.length)];
	await update(ref(db, `rooms/${S.roomId}/match`), { draw: { cands: cands.join(","), winner, at: serverTimestamp() }, stage: winner });
}
async function markLoaded() { await set(ref(db, `rooms/${S.roomId}/match/loaded/${S.uid}`), true); }
const allLoaded = (r) => occupied(r).every(([, u]) => r.match?.loaded?.[u]);

// Plan del sorteo: la ruleta recorre los mapas candidatos frenando de a poco hasta el ganador.
function drawPlan(cands, winner) {
	const n = cands.length, wi = Math.max(0, cands.indexOf(winner));
	if (n <= 1) return { seq: [], times: [], spin: 0, total: SPIN_HOLD_MS, wi };
	let steps = Math.max(14, n + 1); while (steps % n !== wi) steps++;
	const seq = [], times = []; let t = 0;
	for (let i = 1; i <= steps; i++) { seq.push(i % n); t += 70 + Math.pow(i / steps, 2.4) * 330; times.push(t); }
	return { seq, times, spin: t, total: t + SPIN_HOLD_MS, wi };
}
function drawState(r) {
	const m = r.match;
	if (S._drawMatch !== m.id) {
		S._drawMatch = m.id; S._drawT0 = performance.now(); S._drawFired = false; S._drawLast = "";
		const cands = String(m.draw.cands || "").split(",").filter(Boolean);
		S._plan = { cands, ...drawPlan(cands, m.draw.winner) };
	}
	return S._plan;
}
// Se llama en cada fotograma: actualiza el DOM directo (render() lo reconstruye y no debe reiniciar la ruleta).
function drawFrame() {
	const r = R();
	if (!r || S.screen !== "draw" || !r.match?.draw) return;
	const plan = drawState(r), el = performance.now() - S._drawT0;
	let k = -1; while (k + 1 < plan.times.length && plan.times[k + 1] <= el) k++;
	const done = el >= plan.spin;
	const idx = done ? plan.wi : (k < 0 ? 0 : plan.seq[k]);
	const key = idx + ":" + done;
	if (key !== S._drawLast) {
		S._drawLast = key;
		const cand = plan.cands[idx], info = sInfo(cand);
		const img = document.getElementById("draw-img"), nm = document.getElementById("draw-name");
		if (img && info.thumb) img.src = info.thumb;
		if (nm) nm.textContent = info.name;
		document.querySelectorAll(".mo-tile").forEach((t) => t.classList.toggle("on", t.dataset.s === cand));
		const box = document.getElementById("draw-reel"); if (box) box.classList.toggle("won", done);
		const res = document.getElementById("draw-result");
		if (res) res.textContent = done ? "MAPA ELEGIDO: " + info.name : (plan.cands.length > 1 ? "Sorteando…" : "");
		if (res) res.dataset.done = done ? "1" : "0";
	}
	if (el >= plan.total && isHost() && !S._drawFired) { S._drawFired = true; toFight().catch(() => { S._drawFired = false; }); }
}
function startDrawLoop() {
	if (S._rafOn) return;
	S._rafOn = true;
	// rAF da la animación fluida; el temporizador la mantiene viva si la pestaña está en segundo plano.
	const loop = () => { if (S.screen !== "draw") { S._rafOn = false; return; } drawFrame(); requestAnimationFrame(loop); };
	requestAnimationFrame(loop);
	const iv = setInterval(() => { if (S.screen !== "draw") { clearInterval(iv); return; } drawFrame(); }, 80);
}
// Barra de carga (pantalla "match"): avance real de la descarga + conexión + todos listos.
function hudTick() {
	const r = R();
	if (!r || S.screen !== "match" || r.status !== "fighting" || !r.match) return;
	const m = r.match, picks = Object.values(m.picks || {}).filter(Boolean);
	const rvl = arcRival(r);
	if (rvl) picks.push(rvl);
	const sig = m.id + "|" + m.stage + "|" + picks.sort().join(",");
	if (S._loadSig !== sig && window.__mugenPreload) {
		S._loadSig = sig; S._loadT0 = S._loadT0 || now();
		window.__mugenPreload({ chars: picks, stage: m.stage || "stages/stage0-720.def" }).then(() => { if (S._loadSig === sig && !R()?.match?.loaded?.[S.uid]) markLoaded().catch(() => {}); });
	}
	const st = window.__mugenPreloadStatus ? window.__mugenPreloadStatus() : { pct: 1, step: "", done: true };
	const net = !!(NET.np && NET.np.bridge.ready()), mine = !!m.loaded?.[S.uid], everyone = allLoaded(r);
	const pct = Math.round(100 * Math.min(1, st.pct * 0.8 + (net ? 0.1 : 0) + (everyone ? 0.1 : 0)));
	const q = (id) => document.getElementById(id);
	if (q("load-fill")) q("load-fill").style.width = pct + "%";
	if (q("load-pct")) q("load-pct").textContent = pct + "%";
	const step = !st.done ? st.step : !mine ? "Terminando la descarga" : !net ? "Conectando con los rivales" : !everyone ? "Esperando a los demás jugadores" : "Iniciando el combate";
	if (q("load-step")) q("load-step").textContent = step;
	const marks = { dl: st.done, net, all: everyone };
	document.querySelectorAll("[data-lstep]").forEach((li) => li.classList.toggle("ok", !!marks[li.dataset.lstep]));
	if (everyone) maybeStartOnline();
}
setInterval(hudTick, 150);
setInterval(() => {
	try {
		const r = R();
		hostTick(r);
		// Respaldo: con la pestaña oculta requestAnimationFrame se detiene; el anfitrión igual pasa a la pelea.
		if (r && S.screen === "draw" && r.match?.draw && isHost()) {
			const plan = drawState(r);
			if (!S._drawFired && performance.now() - S._drawT0 >= plan.total + 300) { S._drawFired = true; toFight().catch(() => { S._drawFired = false; }); }
		}
	} catch {}
}, 500);
setInterval(() => {
	const el = document.getElementById("vote-count"), r = R();
	if (el && r?.match?.votingAt) el.textContent = Math.max(0, Math.ceil((r.match.votingAt + VOTE_MS - now()) / 1000));
}, 250);

async function backToLobby(extra = {}) {
	const u = { status: "lobby", match: null, rtc: null, ...extra };
	for (const [, uid] of occupied()) u[`players/${uid}/ready`] = false;
	await update(ref(db, `rooms/${S.roomId}`), u);
}

// ---------- combate online 1vs1 y 2vs2 (WebRTC + netcode del motor) ----------
// 1vs1: un canal entre los dos. 2vs2: estrella; el anfitrión (lugar 0) abre un canal con
// cada invitado y el motor reenvía las entradas (engine/src/netplay_multi.go).
const NET = { np: null, matchId: null, started: false, error: "", log: [], timer: null };
window.__mugenNetState = NET; // pruebas E2E
const netLog = (m) => { NET.log.push(m); console.log(m); };
// lugar del lobby → jugador del motor (equipo azul = P1 y P3, rojo = P2 y P4)
const ENGINE_SLOT = { 0: 0, 1: 2, 2: 1, 3: 3 };
const netSlots = (r) => slotsFor(r.mode);

function syncNetplay(r) {
	const inMatch = r.match && r.match.id && (r.status === "select" || r.status === "fighting");
	const slots = r.slots || {};
	const uids = netSlots(r).map((s) => slots[s]);
	const hostUid = slots["0"];
	const mine = uids.includes(S.uid);
	if (!inMatch || !mine || uids.some((u) => !u) || sessionStorage.getItem("mugen-played") === r.match?.id) { if (!NET.started) stopNetplay(); return; }
	if (NET.matchId !== r.match.id) {
		stopNetplay();
		NET.matchId = r.match.id; NET.error = "";
		const isHost = S.uid === hostUid;
		const mk = (peerUid, pair) => createNetplay({ db, D, roomId: S.roomId, matchId: r.match.id, myUid: S.uid, peerUid, isHost, pair, log: netLog });
		if (r.arcade) {
			// Arcade cooperativo: los dos humanos son P1 y P3 (mismo equipo) y P2 es la IA, que no usa la red.
			const other = isHost ? slots["2"] : hostUid, np = mk(other, true);
			const mySlot = isHost ? 0 : 2, otherSlot = isHost ? 2 : 0;
			const bridge = {
				multi: true, slot: mySlot, players: 3, remotes: [otherSlot],
				peers: [{ slot: otherSlot, bridge: np.bridge }],
				ready: () => np.bridge.ready(), send: () => false, listen: () => {},
			};
			NET.np = { bridge, peers: [{ uid: other, np }], on: (f) => np.on(f), close: () => np.close() };
			window.__mugenNet = bridge;
		} else if (r.mode === "1v1") {
			NET.np = mk(isHost ? slots["2"] : hostUid, false);
			window.__mugenNet = NET.np.bridge;
		} else {
			const peers = (isHost ? uids.filter((u) => u !== S.uid) : [hostUid]).map((u) => ({ uid: u, np: mk(u, true) }));
			const mySlot = ENGINE_SLOT[r.players[S.uid].slot];
			const bridge = {
				multi: true, slot: mySlot, players: 4,
				peers: peers.map((p) => ({ slot: ENGINE_SLOT[r.players[p.uid].slot], bridge: p.np.bridge })),
				ready: () => peers.every((p) => p.np.bridge.ready()),
				send: () => false, listen: () => {},
			};
			NET.np = {
				bridge, peers,
				on: (f) => { const offs = peers.map((p) => p.np.on(f)); return () => offs.forEach((o) => o()); },
				close: () => peers.forEach((p) => p.np.close()),
			};
			window.__mugenNet = bridge;
		}
		NET.np.on((ev) => {
			if (NET.started && (ev === "failed" || ev === "close")) { netCut(); return; }
			if (ev === "failed") { NET.error = "No se pudo establecer la conexión directa con un rival (puede ser la red/NAT). Volvé al lobby e intentá de nuevo."; render(); }
			if (ev === "open" || ev === "close") { render(); maybeStartOnline(); }
		});
		clearTimeout(NET.timer);
		NET.timer = setTimeout(() => { if (!NET.np?.bridge.ready() && !NET.started) { NET.error = NET.error || "La conexión con los rivales está tardando demasiado (posible bloqueo de red/NAT)."; render(); } }, 25000);
	}
	maybeStartOnline();
}

// Corte en plena pelea: avisar, cerrar los canales (el motor recibe EOF y termina)
// y volver al lobby aunque el motor no responda.
function netCut() {
	if (NET.cut) return;
	NET.cut = true;
	netLog("conexión cortada durante la pelea");
	const box = document.createElement("div");
	box.className = "mo-cut"; box.dataset.testid = "net-cut";
	box.textContent = "Se cortó la conexión con un jugador. Volviendo al lobby…";
	document.body.appendChild(box);
	try { NET.np && NET.np.close(); } catch {}
	const r = R();
	setTimeout(async () => {
		if (r && S.uid === r.slots["0"]) await backToLobby().catch(() => {});
		location.reload();
	}, 3500);
}

function stopNetplay() {
	if (NET.np) NET.np.close();
	NET.np = null; NET.matchId = null;
	clearTimeout(NET.timer);
	delete window.__mugenNet;
}

function maybeStartOnline() {
	const r = R();
	if (NET.started || !r || r.status !== "fighting" || !NET.np || !NET.np.bridge.ready()) return;
	if (!new URLSearchParams(location.search).has("sinmotor") && !allLoaded(r)) return; // la pelea empieza cuando TODOS terminaron de cargar
	if (sessionStorage.getItem("mugen-played") === r.match.id) return; // ya se jugó (volvimos tras recargar)
	if (new URLSearchParams(location.search).has("sinmotor")) return; // pruebas del lobby: solo verificar los canales
	const picks = r.match.picks || {};
	const sl = r.slots;
	const isHost = S.uid === sl["0"];
	const ac = r.arcade ? AC.deDb(r.arc) : null;
	if (r.arcade && !ac) return; // todavía no llegó el avance del arcade
	const sto = r.story ? stoInfo(r) : null;
	if (r.story && !sto) return; // todavía no llegó la misión
	NET.started = true;
	sessionStorage.setItem("mugen-room", S.roomId);
	sessionStorage.setItem("mugen-played", r.match.id);
	window.__mugenOnEngineExit = async (code) => {
		netLog("motor terminó: " + code);
		tnGuardarDuelo(isHost);
		if (r.story) {
			const res = window.__mugenMatchResult;
			const w = res && (res.winner === 0 || res.winner === 1) ? res.winner : -1;
			if (isHost) await stoTerminar(w).catch(() => backToLobby().catch(() => {}));
		} else if (r.arcade) {
			const res = window.__mugenMatchResult;
			const w = res && (res.winner === 0 || res.winner === 1) ? res.winner : -1;
			try { sessionStorage.setItem(AR_AVISO, JSON.stringify({ w, paso: AC.deDb(R()?.arc)?.paso || 0 })); } catch { /* */ }
			if (isHost) await arcTerminar(w).catch(() => backToLobby().catch(() => {}));
		} else if (isHost) await backToLobby().catch(() => {});
		location.reload();
	};
	const argv = sto
		// misión de la historia: los dos forman el equipo azul contra el enemigo (con el tier forzado si es un eco)
		? [...ST.argvPelea(sto.plan, { yo: picks[sl["0"]], amigo: picks[sl["2"]] }), "-ip", isHost ? "" : "rival"]
		: ac
		// 2 contra 1: los dos jugadores forman el equipo azul (P1 y P3) y el rival (P2) lo maneja la IA
		? ["-p1", picks[sl["0"]], "-p2", AC.rivalActual(ac), "-p2.ai", String(AC.nivelIA(ac.paso, true)), "-p3", picks[sl["2"]], "-p3.input", "3", "-tmode1", "1", "-tmode2", "0"]
		: ["-p1", picks[sl["0"]], "-p2", picks[sl["2"]]];
	if (!ac && !sto && r.mode === "2v2") argv.push("-p3", picks[sl["1"]], "-p4", picks[sl["3"]], "-tmode1", "1", "-tmode2", "1");
	if (!sto) argv.push("-s", (ac && AC.mapaActual(ac)) || r.match.stage || "stages/stage0-720.def", "-ip", isHost ? "" : "rival");
	// Pruebas: ?pruebatiers=4,5&pruebaformas1=... Entran en la huella que el motor compara
	// entre los navegadores: si no son idénticos en todos, la conexión se rechaza.
	const tq = new URLSearchParams(location.search);
	(tq.get("pruebatiers") || "").split(",").forEach((t, i) => { if (t && i < 4) argv.push("-tier" + (i + 1), t); });
	for (let i = 1; i <= 4; i++) if (tq.get("pruebaformas" + i)) argv.push("-formas" + i, tq.get("pruebaformas" + i));
	netLog("arrancando motor online: " + argv.join(" "));
	$root.innerHTML = "";
	$root.classList.add("gone");
	document.getElementById("credit").style.display = "none";
	window.__mugenStartEngine(argv);
}

// Mantenimiento: toma del anfitrión ausente y limpieza de jugadores inactivos.
setInterval(async () => {
	const r = R();
	if (!r || !S.roomId) return;
	const t = now();
	const hp = r.players[r.host];
	const absent = !hp || (hp.online === false && hp.lastSeen < t - HOST_TIMEOUT);
	if (absent && r.host !== S.uid) {
		// el primer jugador conectado (por puesto) toma el rol
		const first = occupied(r).map(([s, u]) => [s, u]).sort().map(([, u]) => u).find((u) => u !== r.host && r.players[u]?.online);
		if (first === S.uid) await set(ref(db, `rooms/${S.roomId}/host`), S.uid).then(() => toast("Ahora sos el anfitrión de la sala.")).catch(() => {});
		return;
	}
	if (r.host === S.uid) {
		for (const [s, uid] of occupied(r)) {
			const p = r.players[uid];
			if (uid !== S.uid && p && p.online === false && p.lastSeen < t - INACTIVE_TIMEOUT) {
				await update(ref(db, `rooms/${S.roomId}`), { [`slots/${s}`]: null, [`players/${uid}`]: null }).catch(() => {});
			}
		}
	}
}, 5000);

// ---------- amigos e invitaciones ----------
const friendUnsubs = {};
function listenSocial() {
	onValue(ref(db, `friendRequests/${S.uid}`), (s) => { S.requests = s.val() || {}; render(); });
	onValue(ref(db, `invites/${S.uid}`), (s) => {
		const prev = S.invites;
		S.invites = s.val() || {};
		for (const [rid, inv] of Object.entries(S.invites)) if (!prev[rid] && S.screen !== "loading") toast(`${inv.fromName} te invitó ${/^TRN/.test(inv.code) ? "al torneo" : "a la sala"} ${inv.code}`);
		render();
	});
	onValue(ref(db, `friends/${S.uid}`), (s) => {
		S.friends = s.val() || {};
		for (const f of Object.keys(S.friends)) {
			if (friendUnsubs[f]) continue;
			S.friendInfo[f] = S.friendInfo[f] || {};
			friendUnsubs[f] = [
				onValue(ref(db, `users/${f}`), (x) => { S.friendInfo[f] = { ...S.friendInfo[f], ...(x.val() || {}) }; render(); }),
				onValue(ref(db, `presence/${f}`), (x) => { S.friendInfo[f] = { ...S.friendInfo[f], presence: x.val() || {} }; render(); }),
			];
		}
		for (const f of Object.keys(friendUnsubs)) if (!S.friends[f]) { friendUnsubs[f].forEach((u) => u()); delete friendUnsubs[f]; delete S.friendInfo[f]; }
		render();
	});
}

async function sendRequest(input) {
	const fc = String(input || "").toUpperCase().replace(/[^0-9A-Z]/g, "");
	if (fc.length !== 8) fail("El código de amigo tiene la forma ABCD-1234.");
	const code = fc.slice(0, 4) + "-" + fc.slice(4);
	if (code === S.profile.friendCode) fail("Ese es tu propio código.");
	const uid = (await get(ref(db, `friendCodes/${code}`))).val();
	if (!uid) fail("No existe ningún jugador con ese código.");
	if (S.friends[uid]) fail("Ya son amigos.");
	if (S.requests[uid]) { await acceptRequest(uid); return; }
	await set(ref(db, `friendRequests/${uid}/${S.uid}`), { name: S.profile.name, friendCode: S.profile.friendCode, at: serverTimestamp() })
		.catch((e) => { if (/PERMISSION/i.test(String(e))) fail("Ya le enviaste una solicitud a ese jugador."); throw e; });
	toast("Solicitud enviada.");
}
async function acceptRequest(uid) {
	await update(ref(db), { [`friends/${S.uid}/${uid}`]: true, [`friends/${uid}/${S.uid}`]: true, [`friendRequests/${S.uid}/${uid}`]: null });
}
async function rejectRequest(uid) { await remove(ref(db, `friendRequests/${S.uid}/${uid}`)); }
async function removeFriend(uid) { await update(ref(db), { [`friends/${S.uid}/${uid}`]: null, [`friends/${uid}/${S.uid}`]: null }); }
async function invite(uid) {
	if (S.tnId && S.tn && S.tn.estado === "espera" && !S.roomId) return tnInvitar(uid);
	if (!S.roomId) fail("Primero creá o unite a una sala.");
	await set(ref(db, `invites/${uid}/${S.roomId}`), { fromUid: S.uid, fromName: S.profile.name, code: R().code, at: serverTimestamp() });
	toast(`Invitación enviada a ${S.friendInfo[uid]?.name || "tu amigo"}.`);
}
async function acceptInvite(rid) {
	const inv = S.invites[rid];
	await remove(ref(db, `invites/${S.uid}/${rid}`));
	await joinByCode(inv.code);
}
async function rejectInvite(rid) { await remove(ref(db, `invites/${S.uid}/${rid}`)); }

async function linkGoogle() {
	const provider = new GoogleAuthProvider();
	toast("Abriendo Google…");
	try { await linkWithPopup(auth.currentUser, provider); toast("Cuenta vinculada con Google."); render(); }
	catch (e) {
		if (e.code === "auth/credential-already-in-use" || e.code === "auth/email-already-in-use") {
			// Esa cuenta de Google ya está atada a OTRO perfil. No se cambia de cuenta sola: tu perfil invitado
			// actual (nombre y amigos) dejaría de usarse en este navegador. Solo si aceptás se entra con la otra.
			const cred = GoogleAuthProvider.credentialFromError(e);
			if (!cred) fail("Esa cuenta de Google ya está usada por otro perfil y no se pudo continuar. Probá de nuevo.");
			S.linkPending = { cred }; // se muestra un cartel dentro del juego (el aviso del navegador a veces no aparece)
			render();
		} else if (e.code === "auth/popup-closed-by-user" || e.code === "auth/cancelled-popup-request") {
			toast("Vinculación cancelada.");
		} else if (e.code === "auth/popup-blocked") {
			fail("El navegador bloqueó la ventana de Google. Permití las ventanas emergentes de este sitio y probá de nuevo.");
		} else throw e;
	}
}
async function linkEntrar() {
	const p = S.linkPending; if (!p) return;
	S.linkPending = null;
	await signInWithCredential(auth, p.cred);
	S.screen = "menu";
	toast("Entraste con tu cuenta de Google.");
}
function linkCancelar() { S.linkPending = null; toast("No se cambió nada: seguís con tu perfil actual."); }

// ---------- vistas ----------
// En la sala se adelanta la descarga y compilación del motor y de los personajes
// elegidos (main.js: __mugenPreload), para que al empezar la pelea ya estén listos.
function preloadForRoom() {
	const r = R();
	if (!window.__mugenPreload || !r || !["lobby", "select", "vote", "draw", "match"].includes(S.screen)) return;
	const picks = Object.values((r.match && r.match.picks) || {}).filter(Boolean);
	const rv = arcRival(r);
	if (rv && picks.length) picks.push(rv);
	const sig = picks.sort().join(",") + "|" + ((r.match && r.match.stage) || "");
	if (S._preloadSig === sig) return;
	S._preloadSig = sig;
	window.__mugenPreload({ chars: picks, stage: (r.match && r.match.stage) || (picks.length ? "stages/stage0-720.def" : null) });
}

function render() {
	if ($root.classList.contains("gone")) return;
	try { preloadForRoom(); } catch (e) { /* la precarga nunca bloquea el lobby */ }
	const v = { loading: vLoading, profile: vProfile, menu: vMenu, create: vCreate, join: vJoin, friends: vFriends, settings: vSettings, novedades: vNovedades, historia: vHistoria, campanas: vCampanas, campUni: vCampUni, campMision: vCampMision, campRes: vCampRes, histViaje: vHistViaje, histIntro: vHistIntro, histGuerrero: vHistGuerrero, histPrep: vHistPrep, histRes: vHistRes, histSala: vHistSala, jugar: vJugar, sala: vSala, controls: vControls, practice: vPractice, arcade: vArcade, arcSolo: vArcSolo, arcSala: vArcSala, torneo: vTorneo, torneoSel: vTorneoSel, cuadro: vCuadro, tnSala: vTnSala, tnCuadro: vTnCuadro, tnDuelo: vTnDuelo, lobby: vLobby, select: vSelect, vote: vVote, draw: vDraw, match: vMatch }[S.screen] || vMenu;
	const focus = document.activeElement && document.activeElement.id;
	// conservar lo que el usuario escribió aunque la vista se vuelva a dibujar
	const vals = {};
	$root.querySelectorAll("input[id]").forEach((i) => { vals[i.id] = i.value; });
	if (S._screenDrawn !== S.screen) { S.grpOpen = null; S.mapSerie = null; S.pag = {}; for (const k in vals) delete vals[k]; S._screenDrawn = S.screen; }
	$root.innerHTML = `<div class="mo-bg"></div>${topbar()}<main class="mo-main" data-screen="${S.screen}">${conVolverArriba(v())}</main>${S.error ? `<div class="mo-error" data-testid="error">${esc(S.error)}</div>` : ""}${S.toast ? `<div class="mo-toast" data-testid="toast">${esc(S.toast.msg)}</div>` : ""}`;
	for (const [k, v] of Object.entries(vals)) { const el = document.getElementById(k); if (el) el.value = v; }
	if (focus) { const el = document.getElementById(focus); if (el) el.focus(); }
	if (S.screen === "draw") { S._drawLast = ""; startDrawLoop(); }
}

// Botón "Volver" también arriba: toma el destino del "Volver" que ya trae cada pantalla abajo.
function conVolverArriba(html) {
	const m = /<button[^>]*data-go="([^"]+)"[^>]*>\s*Volver/.exec(html);
	return m ? `<button class="mo-back" data-go="${m[1]}" data-testid="back-top">\u2190 Volver</button>${html}` : html;
}

// ---------- páginas: grillas de hasta 5x5 (25 por página) con pestañas ----------
const POR_PAGINA = 25;
const sinPaginas = () => new URLSearchParams(location.search).has("sinpaginas"); // solo pruebas E2E: todo en una página
// Devuelve los elementos de la página actual de la grilla `clave` y la botonera (vacía si entra todo en una).
function paginar(items, clave, serieDe) {
	if (sinPaginas() || items.length <= POR_PAGINA) return { items, nav: "" };
	// Con `serieDe`, una serie nunca se parte entre dos páginas (salvo que sola no entre en una):
	// si no cabe en lo que queda de la página, empieza la siguiente.
	const paginas = [];
	if (serieDe) {
		// primer hueco: cada serie va a la primera página donde entra completa (así no quedan páginas casi vacías)
		for (let i = 0; i < items.length; ) {
			const sr = serieDe(items[i]);
			let j = i + 1;
			while (j < items.length && serieDe(items[j]) === sr) j++;
			const bloque = items.slice(i, j);
			if (bloque.length > POR_PAGINA) {
				for (const it of bloque) { let pg = paginas[paginas.length - 1]; if (!pg || pg.length >= POR_PAGINA) paginas.push(pg = []); pg.push(it); }
			} else {
				let pg = paginas.find((q) => q.length + bloque.length <= POR_PAGINA);
				if (!pg) paginas.push(pg = []);
				pg.push(...bloque);
			}
			i = j;
		}
	} else {
		for (let i = 0; i < items.length; i += POR_PAGINA) paginas.push(items.slice(i, i + POR_PAGINA));
	}
	const n = paginas.length;
	S.pag = S.pag || {};
	const act = Math.min(Math.max(+S.pag[clave] || 0, 0), n - 1);
	const nav = `<div class="mo-pages" data-testid="pag-${esc(clave)}">${Array.from({ length: n }, (_, i) => `<button class="mo-page ${i === act ? "on" : ""}" data-act="pag" data-id="${esc(clave)}:${i}" data-testid="pag-${esc(clave)}-${i + 1}">${i + 1}</button>`).join("")}<span class="mo-dim">Página ${act + 1} de ${n}</span></div>`;
	return { items: paginas[act], nav };
}

// Grilla de personajes. Los que comparten `grupo` se muestran como una sola tarjeta ("N personajes");
// al tocarla se abre el panel con todas sus versiones y ahí se elige cuál.
function rosterGrid(chars, selId, act, tp, tope) {
	const img = (c) => (c.retrato ? `<img src="${esc(c.retrato)}" alt="" loading="lazy">` : "");
	const fuerte = (c) => tope && libre(c) && !ST.puedeContra(c, tope);
	const card = (c) => fuerte(c)
		? `<button class="mo-char locked fuerte" data-act="fuerte" data-id="${esc(c.id)}" data-testid="${tp}${esc(c.id)}" title="Demasiado fuerte para este rival (contando sus transformaciones): solo tier ${esc(tope)} o menor">${img(c)}${tierBadge(c)}<b>${esc(c.name)}</b><span class="mo-lock" aria-hidden="true">\u{26D4}</span></button>`
		: libre(c)
		? `<button class="mo-char ${selId === c.id ? "on" : ""}" data-act="${act}" data-id="${esc(c.id)}" data-testid="${tp}${esc(c.id)}">${img(c)}${tierBadge(c)}<b>${esc(c.name)}</b></button>`
		: `<button class="mo-char locked" data-act="locked" data-id="${esc(c.id)}" data-testid="${tp}${esc(c.id)}" title="${esc(ST.MENSAJE_BLOQUEO)}">${img(c)}${tierBadge(c)}<b>${esc(c.name)}</b><span class="mo-lock" aria-hidden="true">\u{1F512}</span></button>`;
	const items = agrupar(chars);
	const abierto = S.grpOpen && items.find((it) => it.grupo === S.grpOpen);
	if (abierto) {
		return `<div class="mo-grp" data-testid="grp-panel"><div class="mo-grp-top"><button class="mo-back" data-act="grp-close" data-testid="grp-close">\u2190 Volver al selector</button><span>Versiones de ${esc(abierto.grupo)}</span></div>
		<div class="mo-roster">${abierto.miembros.map(card).join("")}</div></div>`;
	}
	const serieDe = (it) => (it.grupo ? it.miembros[0] : it.c).serie || "";
	const pg = paginar(items, tp, serieDe);
	// una casilla con el nombre de la serie antes del primer personaje de cada serie (y al empezar cada página)
	let antes = null;
	const sep = (it) => {
		const sr = serieDe(it);
		const poner = sr && sr !== antes;
		antes = sr;
		return poner ? `<div class="mo-serie" data-testid="serie-${esc(sr)}" aria-label="Serie: ${esc(sr)}"><small>SERIE</small><b>${esc(sr)}</b></div>` : "";
	};
	return `<div class="mo-rwrap">${pg.nav}<div class="mo-roster">${pg.items.map((it) => sep(it) + ((it0) => {
		const it = it0;
		if (!it.grupo) return card(it.c);
		const c = it.miembros.find((m) => m.id === selId) || it.miembros.find((m) => libre(m) && !fuerte(m)) || it.miembros.find(libre) || it.miembros[0];
		const todosBloq = !it.miembros.some((m) => libre(m) && !fuerte(m));
		return `<button class="mo-char ${it.miembros.some((m) => m.id === selId) ? "on" : ""} ${todosBloq ? "locked" : ""}" data-act="grp-open" data-id="${esc(it.grupo)}" data-testid="${tp}grupo-${esc(it.grupo)}">${img(c)}${tierBadge(c)}<i class="mo-count">${it.miembros.length} personajes</i><b>${esc(it.grupo)}</b>${todosBloq ? `<span class="mo-lock" aria-hidden="true">\u{1F512}</span>` : ""}</button>`;
	})(it)).join("")}</div></div>`;
}

// Grilla de mapas. Los de una misma serie (2 o más) se muestran como una sola tarjeta con el nombre de la serie;
// al tocarla se abre el panel con todos sus mapas y ahí se elige cuál. `card(mapa)` arma la tarjeta de un mapa,
// `extra(mapas)` agrega marcas a la tarjeta de la serie (por ejemplo, quién votó ahí).
function mapGrid(stages, clave, tp, card, extra, selected) {
	const items = agruparMapas(stages, (sp) => arStageSerie(sp) || "");
	const abierto = S.mapSerie && items.find((it) => it.serie === S.mapSerie);
	if (abierto) {
		return `<div class="mo-grp" data-testid="${tp}mapgrp-panel"><div class="mo-grp-top"><button class="mo-back" data-act="map-close" data-testid="${tp}mapgrp-close">\u2190 Volver a las series</button><span>Mapas de ${esc(abierto.serie)}</span></div>
		<div class="mo-stages">${abierto.mapas.map(card).join("")}</div></div>`;
	}
	const pg = paginar(items, clave);
	return `${pg.nav}<div class="mo-stages">${pg.items.map((it) => {
		if (!it.serie) return card(it.mapa);
		const info = sInfo(it.mapas[0]);
		return `<button class="mo-stage mo-sgrp ${selected && it.mapas.includes(selected) ? "on" : ""}" data-act="map-open" data-id="${esc(it.serie)}" data-testid="${tp}mapgrp-${esc(it.serie)}">
		${info.thumb ? `<img src="${esc(info.thumb)}" alt="" loading="lazy">` : `<div class="mo-noimg"></div>`}<i class="mo-count">${it.mapas.length} mapas</i><b>${esc(it.serie)}</b>${extra ? extra(it.mapas) : ""}</button>`;
	}).join("")}</div>`;
}

const prMapaCard = (sp) => { const info = sInfo(sp); return `<button class="mo-stage ${PR.stage === sp ? "on" : ""}" data-act="pr-stage" data-id="${esc(sp)}" data-testid="pr-stage-${esc(sp.replace(/^stages\/|\.def$/g, ""))}">${info.thumb ? `<img src="${esc(info.thumb)}" alt="" loading="lazy">` : `<div class="mo-noimg"></div>`}<b>${esc(info.name)}</b>${info.serie ? `<small class="mo-home">🏠 ${esc(info.serie)}: +1 tier de local</small>` : ""}</button>`; };
function topbar() {
	if (!S.profile) return `<header class="mo-top"><div class="mo-logo">SHONEN<b>RIVALS</b></div></header>`;
	const nReq = Object.keys(S.requests).length, nInv = Object.keys(S.invites).length;
	return `<header class="mo-top"><div class="mo-logo" data-go="menu">SHONEN<b>RIVALS</b></div>
	<nav>${S.roomId && !S.tduel ? `<button class="mo-pill live" data-go="lobby">SALA ${esc(R()?.code || "")}</button>` : ""}${S.tnId && S.tn ? `<button class="mo-pill live" data-go="tn" data-testid="nav-tn">TORNEO ${esc(S.tn.code)}</button>` : ""}
	<button class="mo-pill" data-go="friends" data-testid="nav-friends">AMIGOS${nReq + nInv ? `<i>${nReq + nInv}</i>` : ""}</button></nav>
	<div class="mo-me"><span class="mo-av">${esc(S.profile.avatar || "")}</span><span>${esc(S.profile.name)}</span><small>${esc(S.profile.friendCode)}</small></div></header>`;
}

const vLoading = () => `<div class="mo-center"><div class="mo-spin"></div><p>Conectando…</p></div>`;

function vProfile() {
	const p = S.profile || {};
	return `<section class="mo-panel narrow"><h2>${S.profile ? "Perfil" : "Creá tu perfil"}</h2>
	<p class="mo-dim">Tu nombre visible puede repetirse; tu código de amigo es único.</p>
	<label>Nombre visible<input id="pf-name" maxlength="20" value="${esc(p.name || "")}" data-testid="profile-name" placeholder="Tu nombre"></label>
	<div class="mo-avatars">${AVATARS.map((a) => `<button class="mo-avpick ${a === (p.avatar || S._av || AVATARS[0]) ? "on" : ""}" data-av="${a}">${a}</button>`).join("")}</div>
	<button class="mo-btn primary" data-act="save-profile" data-testid="profile-save">${S.profile ? "Guardar" : "Continuar"}</button>
	${S.profile ? `<button class="mo-btn ghost" data-go="settings">Volver</button>` : ""}</section>`;
}

function vMenu() {
	const inv = Object.entries(S.invites);
	return `<section class="mo-menu">
	<div class="mo-hero"><h1>PELEÁ<br><span>EN LÍNEA</span></h1><p class="mo-dim">Salas privadas 1vs1 y 2vs2 con código de invitación.</p></div>
	<div class="mo-cards">
	${S.roomId ? `<button class="mo-card hot" data-go="lobby"><b>VOLVER A LA SALA</b><span>${esc(R()?.code || "")}</span></button>` : ""}
	<button class="mo-card" data-go="jugar" data-testid="menu-jugar"><b>JUGAR</b><span>Historia, arcade, torneo, práctica y salas</span></button>
	<button class="mo-card" data-go="friends" data-testid="menu-friends"><b>AMIGOS</b><span>Solicitudes, lista e invitaciones</span></button>
	<button class="mo-card" data-go="novedades" data-testid="menu-novedades"><b>NOVEDADES</b><span>Qué se actualizó y cuándo</span></button>
	<button class="mo-card" data-go="settings" data-testid="menu-settings"><b>CONFIGURACIÓN</b><span>Perfil, cuenta, controles y sonido</span></button>
	</div>
	${inv.length ? `<div class="mo-panel"><h3>Invitaciones</h3>${inv.map(([rid, i]) => inviteRow(rid, i)).join("")}</div>` : ""}
	</section>`;
}
const inviteRow = (rid, i) => `<div class="mo-row" data-testid="invite-row"><span><b>${esc(i.fromName)}</b> te invita a <b>${esc(i.code)}</b></span>
	<span><button class="mo-btn small primary" data-act="inv-accept" data-id="${esc(rid)}" data-testid="invite-accept">Aceptar</button>
	<button class="mo-btn small ghost" data-act="inv-reject" data-id="${esc(rid)}">Rechazar</button></span></div>`;

const vCreate = () => `<section class="mo-panel narrow"><h2>Crear sala</h2><p class="mo-dim">Vas a ser el anfitrión. Podés cambiar el modo después desde el lobby.</p>
	<div class="mo-modes"><button class="mo-mode" data-act="create" data-mode="1v1" data-testid="create-1v1"><b>1 VS 1</b><span>2 jugadores</span></button>
	<button class="mo-mode" data-act="create" data-mode="2v2" data-testid="create-2v2"><b>2 VS 2</b><span>4 jugadores · equipos</span></button></div>
	<button class="mo-btn ghost" data-go="menu">Volver</button></section>`;

const vJoin = () => `<section class="mo-panel narrow"><h2>Unirse a sala</h2>
	<label>Código de sala<input id="join-code" maxlength="8" placeholder="MGN-4821" data-testid="join-code" autocomplete="off"></label>
	<button class="mo-btn primary" data-act="join" data-testid="join-submit">Unirse</button>
	<button class="mo-btn ghost" data-go="menu">Volver</button></section>`;

function vFriends() {
	const reqs = Object.entries(S.requests), inv = Object.entries(S.invites);
	const fr = Object.keys(S.friends).map((f) => [f, S.friendInfo[f] || {}]).sort((a, b) => (b[1].presence?.online ? 1 : 0) - (a[1].presence?.online ? 1 : 0));
	return `<section class="mo-panel"><h2>Amigos</h2>
	<p>Tu código de amigo: <b class="mo-code" data-testid="my-friend-code">${esc(S.profile.friendCode)}</b> <button class="mo-btn small ghost" data-act="copy" data-text="${esc(S.profile.friendCode)}">Copiar</button></p>
	<div class="mo-inline"><input id="friend-code" placeholder="Código de amigo (ABCD-1234)" maxlength="9" data-testid="friend-code"><button class="mo-btn primary" data-act="friend-add" data-testid="friend-add">Enviar solicitud</button></div>
	${reqs.length ? `<h3>Solicitudes recibidas</h3>${reqs.map(([u, r]) => `<div class="mo-row" data-testid="request-row"><span><b>${esc(r.name)}</b> <small>${esc(r.friendCode)}</small></span><span>
		<button class="mo-btn small primary" data-act="req-accept" data-id="${esc(u)}" data-testid="request-accept">Aceptar</button>
		<button class="mo-btn small ghost" data-act="req-reject" data-id="${esc(u)}">Rechazar</button></span></div>`).join("")}` : ""}
	${inv.length ? `<h3>Invitaciones</h3>${inv.map(([rid, i]) => inviteRow(rid, i)).join("")}` : ""}
	<h3>Lista (${fr.length})</h3>
	${fr.length ? fr.map(([u, i]) => `<div class="mo-row" data-testid="friend-row"><span><span class="mo-dot ${i.presence?.online ? "on" : ""}"></span>${esc(i.avatar || "")} <b>${esc(i.name || "…")}</b> <small>${esc(i.friendCode || "")} · ${i.presence?.online ? (i.presence.room ? "en una sala" : "en línea") : "desconectado"}</small></span><span>
		${S.roomId || (S.tnId && S.tn && S.tn.estado === "espera") ? `<button class="mo-btn small primary" data-act="invite" data-id="${esc(u)}" data-testid="friend-invite">Invitar</button>` : ""}
		<button class="mo-btn small ghost" data-act="friend-remove" data-id="${esc(u)}">Eliminar</button></span></div>`).join("") : `<p class="mo-dim">Todavía no tenés amigos agregados. Compartí tu código.</p>`}
	<button class="mo-btn ghost" data-go="${S.roomId ? "lobby" : "menu"}">Volver</button></section>`;
}

// ---------- novedades (web/novedades.json: una entrada por actualización) ----------
const MESES = ["ene", "feb", "mar", "abr", "may", "jun", "jul", "ago", "sep", "oct", "nov", "dic"];
function fechaAR(iso) {
	// La fecha ya viene en hora de Argentina (-03:00): se lee tal cual, sin depender del huso del navegador.
	const m = /^(\d{4})-(\d\d)-(\d\d)T(\d\d):(\d\d)/.exec(iso || "");
	return m ? `${+m[3]} ${MESES[+m[2] - 1]} ${m[1]} · ${m[4]}:${m[5]}` : esc(iso);
}
async function cargarNovedades() {
	if (S.novedades || S._novCargando) return;
	S._novCargando = true;
	try { S.novedades = (await (await fetch("novedades.json", { cache: "no-store" })).json()).novedades || []; }
	catch { S.novedades = []; S.novError = "No se pudieron cargar las novedades."; }
	S._novCargando = false;
	if (S.screen === "novedades") render();
}
function vJugar() {
	return `<section class="mo-menu" data-testid="jugar"><div class="mo-hero"><h1>JUGAR</h1></div>
	<div class="mo-cards">
	<button class="mo-card" data-go="campanas" data-testid="menu-historia"><b>HISTORIA</b><span>Una campaña por anime, siguiendo la historia original</span></button>
	<button class="mo-card" data-go="arcade" data-testid="menu-arcade"><b>ARCADE</b><span>10 peldaños hasta el jefe tier S · solo o con un amigo</span></button>
	<button class="mo-card" data-go="torneo" data-testid="menu-torneo"><b>TORNEO</b><span>Eliminación directa contra la IA</span></button>
	<button class="mo-card" data-go="practice" data-testid="menu-practice"><b>PRÁCTICA</b><span>Entrená contra la CPU o un muñeco</span></button>
	<button class="mo-card" data-go="sala" data-testid="menu-sala"><b>SALA</b><span>Creá una sala o unite a una con código</span></button>
	</div>
	<button class="mo-btn ghost" data-go="menu">Volver</button></section>`;
}

function vSala() {
	return `<section class="mo-menu" data-testid="sala"><div class="mo-hero"><h1>SALA</h1><p class="mo-dim">Salas privadas 1vs1 y 2vs2 con código de invitación.</p></div>
	<div class="mo-cards">
	<button class="mo-card" data-go="create" data-testid="menu-create"><b>CREAR SALA</b><span>1vs1 o 2vs2 con amigos</span></button>
	<button class="mo-card" data-go="join" data-testid="menu-join"><b>UNIRSE A SALA</b><span>Con un código MGN-XXXX</span></button>
	</div>
	<button class="mo-btn ghost" data-go="jugar">Volver</button></section>`;
}

function vNovedades() {
	cargarNovedades();
	const lista = S.novedades;
	return `<section class="mo-panel narrow"><h2>Novedades</h2>
	${!lista ? `<p class="mo-dim">Cargando…</p>` : lista.length ? lista.map((n) => `<div class="mo-news" data-testid="news-item"><div class="mo-news-date">${fechaAR(n.fecha)}</div><b>${esc(n.titulo)}</b>
	<ul>${(n.items || []).map((i) => `<li>${esc(i)}</li>`).join("")}</ul></div>`).join("") : `<p class="mo-dim">${esc(S.novError || "Todavía no hay novedades.")}</p>`}
	<button class="mo-btn ghost" data-go="menu">Volver</button></section>`;
}

function vSettings() {
	const u = auth.currentUser;
	const google = u && u.providerData.some((p) => p.providerId === "google.com");
	return `<section class="mo-panel narrow"><h2>Configuración</h2>
	<div class="mo-row"><span>Perfil: <b>${esc(S.profile.avatar)} ${esc(S.profile.name)}</b></span><button class="mo-btn small" data-go="profile">Editar</button></div>
	<div class="mo-row"><span>Cuenta: ${google ? "vinculada con Google" : "invitado (se guarda en este navegador)"}</span>${google ? "" : `<button class="mo-btn small" data-act="link-google">Vincular Google</button>`}</div>
	${S.linkPending ? `<div class="mo-panel" data-testid="link-pending"><h3>Esa cuenta de Google ya tiene otro perfil</h3>
	<p>No se puede unir a tu perfil actual <b>${esc(S.profile?.name || "")}</b> (${Object.keys(S.friends || {}).length} amigos).</p>
	<p class="mo-dim">Si entrás con Google, este perfil invitado deja de usarse en este navegador y ves el perfil y los amigos de tu cuenta de Google.</p>
	<div class="mo-row"><button class="mo-btn primary" data-act="link-cancel" data-testid="link-cancel">Seguir con mi perfil actual</button>
	<button class="mo-btn small ghost" data-act="link-go" data-testid="link-go">Entrar con Google</button></div></div>` : ""}
	<p class="mo-dim">Vinculá Google para conservar tu perfil y amigos en otros dispositivos.</p>
	<h3>Sonido</h3>
	${globalThis.__mugenAudio ? globalThis.__mugenAudio.panelHTML() : ""}
	<div class="mo-row"><span>Controles: teclas del teclado</span><button class="mo-btn small" data-go="controls" data-testid="settings-controls">Cambiar teclas</button></div>
	<p class="mo-dim">Versión: ${esc(S.version)}</p>
	<button class="mo-btn ghost" data-go="menu">Volver</button></section>`;
}

function slotCard(r, s) {
	const uid = (r.slots || {})[s];
	const usable = slotsFor(r.mode).includes(s);
	if (!usable) return `<div class="mo-slot off"><span class="mo-tag">${SLOT_LABEL[s]}</span><em>No se usa en 1vs1</em></div>`;
	if (!uid) {
		const canMove = r.status === "lobby";
		return `<div class="mo-slot empty" data-testid="slot-${s}"><span class="mo-tag">${SLOT_LABEL[s]}</span><em>Libre</em>${canMove ? `<button class="mo-btn small ghost" data-act="move" data-slot="${s}" data-testid="move-${s}">Mover acá</button>` : ""}</div>`;
	}
	const p = r.players[uid] || { name: "…" };
	const mine = uid === S.uid;
	return `<div class="mo-slot ${p.ready ? "ready" : ""} ${p.online ? "" : "offline"} ${mine ? "mine" : ""}" data-testid="slot-${s}" data-uid="${esc(uid)}">
	<span class="mo-tag">${SLOT_LABEL[s]}</span><span class="mo-av big">${esc(p.avatar || "")}</span>
	<div class="mo-pname"><b data-testid="slot-${s}-name">${esc(p.name)}</b>${r.host === uid ? `<i class="mo-crown" title="Anfitrión" data-testid="slot-${s}-host">ANFITRIÓN</i>` : ""}
	<small><span class="mo-dot ${p.online ? "on" : ""}"></span>${p.online ? "conectado" : "desconectado"}${p.version !== r.version ? " · otra versión" : ""}</small></div>
	<span class="mo-state" data-testid="slot-${s}-ready">${p.ready ? "LISTO" : "NO LISTO"}</span>
	${isHost() && !mine && r.status === "lobby" ? `<span class="mo-hostops"><button class="mo-btn tiny ghost" data-act="make-host" data-id="${esc(uid)}">Hacer anfitrión</button><button class="mo-btn tiny ghost" data-act="kick" data-id="${esc(uid)}">Expulsar</button></span>` : ""}</div>`;
}

function vLobby() {
	const r = R();
	if (!r) return vLoading();
	const m = me();
	const probs = startProblems(r);
	return `<section class="mo-lobby">
	<div class="mo-lobbyhead"><div><small>SALA</small><h2 class="mo-code" data-testid="room-code">${esc(r.code)}</h2></div>
	<div class="mo-share"><button class="mo-btn small" data-act="copy" data-text="${esc(r.code)}">Copiar código</button><button class="mo-btn small" data-act="copy" data-text="${esc(shareLink(r.code))}">Copiar link</button>
	${navigator.share ? `<button class="mo-btn small" data-act="share">Compartir</button>` : ""}<button class="mo-btn small" data-go="friends">Invitar amigos</button></div>
	<div class="mo-modesw">${["1v1", "2v2"].map((x) => `<button class="mo-seg ${r.mode === x ? "on" : ""}" ${isHost() ? `data-act="mode" data-mode="${x}"` : "disabled"} data-testid="mode-${x}">${x === "1v1" ? "1 VS 1" : "2 VS 2"}</button>`).join("")}</div></div>
	<div class="mo-teams"><div class="mo-team blue"><h3>EQUIPO AZUL</h3>${slotCard(r, "0")}${slotCard(r, "1")}</div>
	<div class="mo-vs">VS</div><div class="mo-team red"><h3>EQUIPO ROJO</h3>${slotCard(r, "2")}${slotCard(r, "3")}</div></div>
	<div class="mo-lobbyfoot">
	<button class="mo-btn ghost" data-act="leave" data-testid="leave">Salir de la sala</button>
	<button class="mo-btn ${m.ready ? "" : "primary"} big" data-act="ready" data-testid="ready">${m.ready ? "CANCELAR LISTO" : "LISTO"}</button>
	${isHost() ? `<button class="mo-btn primary big" data-act="start" data-testid="start" ${probs.length ? "disabled" : ""}>INICIAR</button>` : `<span class="mo-dim">Esperando al anfitrión…</span>`}
	</div>${isHost() && probs.length ? `<p class="mo-dim center" data-testid="start-blockers">${esc(probs[0])}</p>` : ""}
	<p class="mo-note">${r.mode === "1v1" ? "Combate online 1vs1: conexión directa entre navegadores (WebRTC). <b>Versión inicial</b>: con redes muy restrictivas puede no conectar." : "Combate online 2vs2: el anfitrión se conecta directo con cada jugador (WebRTC). <b>Versión inicial</b>: con redes muy restrictivas puede no conectar."}</p>
	</section>`;
}

function vSelect() {
	const r = R();
	const picks = (r.match && r.match.picks) || {};
	const list = occupied(r).sort();
	const all = list.every(([, u]) => picks[u]);
	return `<section class="mo-lobby"><h2>SELECCIÓN DE PERSONAJE</h2>
	<div class="mo-selwrap">${rosterGrid(S.roster.chars, picks[S.uid], "pick", "char-")}
	${charCard(charInfo(picks[S.uid]) || S.roster.chars[0])}</div>
	<div class="mo-picks">${list.map(([s, u]) => `<div class="mo-pick ${+s < 2 ? "blue" : "red"}" data-testid="pick-${s}"><span class="mo-tag">${SLOT_LABEL[s]}</span>${esc(r.players[u]?.name)} — <b>${picks[u] ? esc(charName(picks[u])) : "eligiendo…"}</b>${picks[u] ? " " + tierBadge(charInfo(picks[u]), true) : ""}</div>`).join("")}</div>
	<p class="mo-dim">Al comenzar, todos votan el mapa y se sortea entre los votados.</p>
	${isHost() ? `<button class="mo-btn primary big" data-act="fight" data-testid="fight" ${all ? "" : "disabled"}>${all ? "COMENZAR" : "Esperando elecciones…"}</button>` : ""}
	${isHost() ? `<button class="mo-btn ghost" data-act="back-lobby">Cancelar y volver al lobby</button>` : ""}</section>`;
}
// ---------- práctica (local, sin conexión) ----------
const PR = { me: null, rival: null, mode: "cpu", lvl: 4, step: "me", stage: null };
function vPractice() {
	const chars = S.roster.chars;
	if (!libre(charInfo(PR.me))) PR.me = primeroLibre();
	if (!libre(charInfo(PR.rival))) PR.rival = primeroLibre(PR.me);
	const sel = PR.step === "me" ? PR.me : PR.rival;
	const stages = S.roster.stages?.length ? S.roster.stages : ["stages/stage0-720.def"];
	if (!PR.stage || !stages.includes(PR.stage)) PR.stage = stages[0];
	const lvls = [1, 2, 3, 4, 5, 6, 7, 8].map((n) => `<button class="mo-btn small ${PR.mode === "cpu" && PR.lvl === n ? "primary" : "ghost"}" data-act="pr-lvl" data-id="${n}" data-testid="pr-lvl-${n}">${n}</button>`).join("");
	return `<section class="mo-lobby" data-testid="practice"><h2>PRÁCTICA</h2>
	<div class="mo-modes"><button class="mo-mode ${PR.step === "me" ? "on" : ""}" data-act="pr-step" data-id="me" data-testid="pr-step-me"><b>TU PERSONAJE</b><span>${esc(charName(PR.me))}</span></button>
	<button class="mo-mode ${PR.step === "rival" ? "on" : ""}" data-act="pr-step" data-id="rival" data-testid="pr-step-rival"><b>RIVAL</b><span>${esc(charName(PR.rival))}</span></button></div>
	<div class="mo-selwrap">${rosterGrid(chars, sel, "pr-pick", "pr-char-")}
	${charCard(charInfo(sel) || chars[0])}</div>
	<div class="mo-panel"><h3>Rival</h3>
	<div class="mo-inline"><button class="mo-btn ${PR.mode === "dummy" ? "primary" : "ghost"}" data-act="pr-dummy" data-testid="pr-dummy">Muñeco (no ataca)</button>
	<span class="mo-dim">CPU nivel:</span> ${lvls}</div></div>
	<div class="mo-panel"><h3>Mapa</h3>${mapGrid(stages, "pr-mapas", "pr-", prMapaCard, null, PR.stage)}</div>
	<div class="mo-inline"><button class="mo-btn ghost" data-go="menu">Volver</button>
	<button class="mo-btn primary big" data-act="pr-start" data-testid="pr-start">¡A ENTRENAR!</button></div></section>`;
}
function startPractice() {
	const argv = ["-p1", PR.me, "-p2", PR.rival, "-p2.ai", PR.mode === "dummy" ? "0" : String(PR.lvl), "-s", PR.stage || S.roster.stages?.[0] || "stages/stage0-720.def"];
	if (window.__mugenPreload) window.__mugenPreload({ chars: [PR.me, PR.rival], stage: argv[argv.length - 1] });
	window.__mugenOnEngineExit = () => location.reload();
	if (new URLSearchParams(location.search).has("sinmotor")) { window.__mugenPracticeArgv = argv; toast("Práctica: " + argv.join(" ")); return; }
	$root.innerHTML = "";
	$root.classList.add("gone");
	document.getElementById("credit").style.display = "none";
	window.__mugenStartEngine(argv);
}
// ---------- torneo (un jugador contra la IA; lógica en torneo.js) ----------
const TR_KEY = "mugen.torneo", TR_FIGHT = "mugen.torneo.fight";
const loadTr = () => { try { const t = JSON.parse(localStorage.getItem(TR_KEY)); return t && t.v === 1 ? t : null; } catch { return null; } };
const saveTr = (t) => { try { if (t) localStorage.setItem(TR_KEY, JSON.stringify(t)); else localStorage.removeItem(TR_KEY); } catch { /* sin almacenamiento */ } };
S.tr = loadTr();
S.trMsg = "";
const TS = { me: null, size: 8 };
window.__mugenTorneo = TR; // para pruebas E2E

function aplicarResultadoTorneo() {
	let raw = null;
	try { raw = localStorage.getItem(TR_FIGHT); localStorage.removeItem(TR_FIGHT); } catch { /* */ }
	if (!raw) return;
	let f; try { f = JSON.parse(raw); } catch { return; }
	const t = S.tr;
	const pc = t && TR.proximoCombate(t);
	if (!pc || t.id !== f.id || pc.ronda !== f.ronda || pc.m !== f.m) return; // peleas viejas no afectan a otro torneo
	S.screen = "cuadro";
	if (f.winner !== 0 && f.winner !== 1) { S.trMsg = "El combate no terminó: podés volver a empezarlo."; return; }
	aplicarVictoria(f.winner === 0);
}
function aplicarVictoria(gano) {
	const t = S.tr;
	const rival = t.part[TR.proximoCombate(t).rival];
	TR.registrarResultado(t, gano);
	saveTr(t);
	S.screen = "cuadro";
	S.trMsg = gano
		? (t.estado === "campeon" ? "¡Ganaste la final!" : `¡Ganaste contra ${rival.nombre}! Avanzás a la ${TR.nombreRonda(t.size, t.ronda).toLowerCase()}.`)
		: `Perdiste contra ${rival.nombre}. Quedaste eliminado.`;
}
window.__mugenTorneoAplicar = (gano) => { aplicarVictoria(!!gano); render(); }; // solo pruebas con ?sinmotor

function startTorneoFight() {
	const t = S.tr, pc = t && TR.proximoCombate(t);
	if (!pc) return;
	const rival = t.part[pc.rival];
	const stage = S.roster.stages?.[0] || "stages/stage0-720.def";
	// La IA del rival es la normal del motor, con el mismo nivel para todos: el tier solo cambia vida, ataque y defensa.
	const argv = ["-p1", t.jugadorId, "-p2", rival.id, "-p2.ai", "4", "-s", stage];
	if (new URLSearchParams(location.search).has("sinmotor")) { window.__mugenTorneoArgv = argv; toast("Torneo: " + argv.join(" ")); return; }
	const marca = { id: t.id, ronda: pc.ronda, m: pc.m, winner: -1 };
	try { localStorage.setItem(TR_FIGHT, JSON.stringify(marca)); } catch { /* */ }
	if (window.__mugenPreload) window.__mugenPreload({ chars: [t.jugadorId, rival.id], stage });
	window.__mugenOnEngineExit = () => {
		const r = window.__mugenMatchResult;
		marca.winner = r ? r.winner : -1;
		try { localStorage.setItem(TR_FIGHT, JSON.stringify(marca)); } catch { /* */ }
		location.reload();
	};
	$root.innerHTML = "";
	$root.classList.add("gone");
	document.getElementById("credit").style.display = "none";
	window.__mugenStartEngine(argv);
}

function vTorneo() {
	const t = S.tr;
	const sizes = [4, 8, 16].map((n) => `<button class="mo-btn small ${TS.size === n ? "primary" : "ghost"}" data-act="tr-size" data-id="${n}" data-testid="tr-size-${n}">${n} participantes</button>`).join("");
	return `<section class="mo-panel narrow" data-testid="torneo-hub"><h2>${esc(TR.NOMBRE)}</h2>
	<p class="mo-dim">Eliminación directa contra personajes controlados por la computadora. El tier de cada rival cambia su vida, ataque y defensa.</p>
	${t ? `<div class="mo-panel"><h3>${t.estado === "en_curso" ? "Torneo en curso" : t.estado === "campeon" ? "Último torneo: ¡campeón!" : "Último torneo: eliminado"}</h3>
	<div class="mo-inline"><button class="mo-btn primary" data-act="tr-open" data-testid="tr-continue">${t.estado === "en_curso" ? "CONTINUAR" : "VER CUADRO"}</button>
	<button class="mo-btn ghost" data-act="tr-abandon" data-testid="tr-abandon">${t.estado === "en_curso" ? "Abandonar torneo" : "Borrar"}</button></div></div>` : ""}
	<h3>Nuevo torneo</h3><div class="mo-inline">${sizes}</div>
	<div class="mo-inline"><button class="mo-btn primary big" data-act="tr-new" data-testid="tr-new">${t && t.estado === "en_curso" ? "EMPEZAR UNO NUEVO (se pierde el actual)" : "NUEVO TORNEO"}</button></div>
	<div class="mo-panel" data-testid="tn-hub"><h3>Torneo con amigos</h3>
	<p class="mo-dim">Invitá a 1, 2 o 3 amigos: pelean entre ustedes y contra la computadora hasta el campeón.</p>
	${S.tnId && S.tn ? `<div class="mo-inline"><button class="mo-btn primary" data-go="tn" data-testid="tn-open">VOLVER A MI TORNEO ${esc(S.tn.code)}</button></div>` : ""}
	<div class="mo-inline">${[4, 8].map((n) => `<button class="mo-btn small ${TN.size === n ? "primary" : "ghost"}" data-act="tn-size-new" data-id="${n}" data-testid="tn-size-new-${n}">Cuadro de ${n}</button>`).join("")}
	<button class="mo-btn primary" data-act="tn-new" data-testid="tn-new">CREAR TORNEO CON AMIGOS</button></div>
	<div class="mo-inline"><input id="tn-join-code" maxlength="8" placeholder="TRN-4821" data-testid="tn-join-code" autocomplete="off"><button class="mo-btn" data-act="tn-join" data-testid="tn-join">Unirme con código</button></div></div>
	<button class="mo-btn ghost" data-go="menu">Volver</button></section>`;
}

function vTorneoSel() {
	const chars = S.roster.chars;
	if (!libre(charInfo(TS.me))) TS.me = primeroLibre();
	return `<section class="mo-lobby" data-testid="torneo-sel"><h2>ELEGÍ TU PERSONAJE</h2>
	<p class="mo-dim">Torneo de ${TS.size} participantes. Vas a usar este personaje hasta el final.</p>
	<div class="mo-selwrap">${rosterGrid(chars, TS.me, "tr-pick", "tr-char-")}
	${charCard(charInfo(TS.me) || chars[0])}</div>
	<div class="mo-inline"><button class="mo-btn ghost" data-go="torneo">Volver</button>
	<button class="mo-btn primary big" data-act="tr-create" data-testid="tr-create">COMENZAR TORNEO</button></div></section>`;
}

// Cuadro: una columna por ronda; los puestos sin definir se muestran como "Por definir".
function vCuadro() {
	const t = S.tr;
	if (!t) return vTorneo();
	const row = (idx, mt) => {
		if (idx === null || idx === undefined) return `<div class="mo-br-p tbd">Por definir</div>`;
		const p = t.part[idx];
		const cls = [p.esJugador ? "me" : "", mt.ganador === idx ? "win" : mt.ganador !== null ? "lose" : ""].join(" ");
		return `<div class="mo-br-p ${cls}" data-testid="br-${esc(p.id)}">${p.retrato ? `<img src="${esc(p.retrato)}" alt="">` : ""}<span>${esc(p.nombre)}${p.repetido ? ' <em title="El catálogo tiene pocos personajes: se repite">(repetido)</em>' : ""}</span>${tierBadge({ id: p.id + "-br", tier: p.tier }, true)}</div>`;
	};
	const cols = t.rondas.map((ms, r) => `<div class="mo-br-col"><h4>${esc(TR.nombreRonda(t.size, r))}</h4>${ms.map((mt, m) => {
		const [a, b] = TR.competidores(t, r, m);
		return `<div class="mo-br-m ${r === t.ronda && t.estado === "en_curso" && (a === t.pos || b === t.pos) ? "now" : ""}">${row(a, mt)}${row(b, mt)}</div>`;
	}).join("")}</div>`).join("");
	const pc = TR.proximoCombate(t);
	const yo = t.part[t.pos];
	let pie = "";
	if (t.estado === "en_curso" && pc) {
		const rv = t.part[pc.rival];
		pie = `<div class="mo-panel mo-next" data-testid="tr-next"><h3>${esc(TR.nombreRonda(t.size, pc.ronda))} — próximo rival</h3>
		<div class="mo-next-in">${rv.retrato ? `<img src="${esc(rv.retrato)}" alt="">` : ""}<div><b>${esc(rv.nombre)}</b>${rv.repetido ? " (repetido)" : ""}<br>${tierBadge({ id: rv.id + "-nx", tier: rv.tier }, true)} <span class="mo-dim">vida ${rv.vida} · ataque ${rv.ataque} · defensa ${rv.defensa}</span></div></div>
		<div class="mo-inline"><button class="mo-btn primary big" data-act="tr-fight" data-testid="tr-fight">PELEAR</button>
		<button class="mo-btn ghost" data-act="tr-abandon" data-testid="tr-abandon">Abandonar torneo</button></div></div>`;
	} else if (t.estado === "campeon") {
		pie = `<div class="mo-panel mo-champ" data-testid="tr-champion"><h2>¡CAMPEÓN!</h2>${yo.retrato ? `<img src="${esc(yo.retrato)}" alt="">` : ""}<h3>${esc(yo.nombre)}</h3><p>Ganó el ${esc(TR.NOMBRE.toLowerCase())}.</p>
		<div class="mo-inline"><button class="mo-btn primary" data-act="tr-again" data-testid="tr-again">Otro torneo</button><button class="mo-btn ghost" data-go="menu">Menú</button></div></div>`;
	} else {
		const cam = t.part[TR.campeon(t)];
		pie = `<div class="mo-panel" data-testid="tr-eliminated"><h3>Quedaste eliminado</h3><p class="mo-dim">Campeón del torneo: <b>${esc(cam ? cam.nombre : "—")}</b>.</p>
		<div class="mo-inline"><button class="mo-btn primary" data-act="tr-again" data-testid="tr-again">Nuevo torneo</button><button class="mo-btn ghost" data-go="menu">Menú</button></div></div>`;
	}
	return `<section class="mo-lobby mo-cuadro" data-testid="cuadro"><h2>${esc(t.nombre)}</h2>
	<p class="mo-dim">Tu personaje: <b>${esc(yo.nombre)}</b> ${tierBadge({ id: yo.id + "-me", tier: yo.tier }, true)} · ${t.size} participantes</p>
	${S.trMsg ? `<div class="mo-wip ok" data-testid="tr-msg">${esc(S.trMsg)}</div>` : ""}
	<div class="mo-bracket">${cols}</div>${pie}
	${t.estado === "en_curso" ? `<button class="mo-btn ghost" data-go="menu">Volver al menú (el torneo se guarda)</button>` : ""}</section>`;
}
// ---------- torneo con amigos (2 a 4 jugadores; lógica pura en torneo_multi.js) ----------
// Datos en torneos/<id> (ver firebase/gen_rules.py). El anfitrión es el único que escribe el cuadro:
// cada jugador informa SOLO el resultado de sus combates (res) y el anfitrión los aplica.
// Humano contra IA: se pelea en el navegador de cada uno. Humano contra humano: sala 1vs1 que se arma sola.
const TN_KEY = "mugen.tn", TN_FIGHT = "mugen.tn.fight";
const TN = { size: 8 };
S.tnId = null; S.tn = null; S.tnT = null; S.tduel = null; S.tnMsg = "";
window.__mugenTN = TM; // para pruebas E2E

const tnCode = (input) => {
	let c = String(input || "").toUpperCase().replace(/[^0-9A-Z]/g, "");
	if (c.startsWith("TRN")) c = c.slice(3);
	return c.length === 4 ? "TRN-" + c : null;
};
const tnShareLink = (code) => `${location.origin}${location.pathname}?sala=${code}`;
const tnScreen = () => (S.tn && S.tn.estado === "espera" ? "tnSala" : "tnCuadro");
const tnHost = () => S.tn && S.tn.host === S.uid;
const tnJugadores = () => Object.entries((S.tn && S.tn.jugadores) || {}).sort((a, b) => (a[1].joinedAt || 0) - (b[1].joinedAt || 0) || (a[0] < b[0] ? -1 : 1));
const tnFicha = (extra = {}) => ({ name: S.profile.name, avatar: S.profile.avatar || AVATARS[0], online: true, lastSeen: serverTimestamp(), joinedAt: serverTimestamp(), ...extra });

async function crearTorneoAmigos() {
	if (S.roomId) fail("Salí de tu sala antes de crear un torneo.");
	if (S.tnId) await salirTorneo();
	const tid = push(child(ref(db), "torneos")).key;
	for (let i = 0; i < 10; i++) {
		const code = "TRN-" + rand(4);
		const existing = (await get(ref(db, `tcodigos/${code}`))).val();
		if (existing && (await get(ref(db, `torneos/${existing}/host`))).exists()) continue;
		try {
			await update(ref(db), {
				[`torneos/${tid}/host`]: S.uid, [`torneos/${tid}/code`]: code, [`torneos/${tid}/version`]: S.version,
				[`torneos/${tid}/createdAt`]: serverTimestamp(), [`torneos/${tid}/size`]: TN.size, [`torneos/${tid}/estado`]: "espera",
				[`torneos/${tid}/jugadores/${S.uid}`]: tnFicha({ char: charPorDefecto() }),
				[`tcodigos/${code}`]: tid,
			});
			await enterTorneo(tid);
			return;
		} catch (e) { if (!/PERMISSION/i.test(String(e))) throw e; }
	}
	fail("No se pudo reservar un código de torneo. Probá de nuevo.");
}
const charPorDefecto = () => primeroLibre();

async function unirseTorneo(input) {
	const code = tnCode(input);
	if (!code) fail("Código inválido. Tiene la forma TRN-1234.");
	const tid = (await get(ref(db, `tcodigos/${code}`))).val();
	if (!tid) fail(`El torneo ${code} no existe.`);
	if (tid === S.tnId) { S.screen = tnScreen(); return; }
	const base = `torneos/${tid}`;
	const [host, estado, version, jug] = await Promise.all(["host", "estado", "version", "jugadores"].map((k) => get(ref(db, `${base}/${k}`)).then((s) => s.val())));
	if (!host) fail(`El torneo ${code} ya no existe.`);
	if (version !== S.version) fail("Ese torneo usa otra versión del juego. Recargá la página (Ctrl+F5) y probá de nuevo.");
	if (!(jug && jug[S.uid])) {
		if (estado !== "espera") fail("Ese torneo ya empezó.");
		if (Object.keys(jug || {}).length >= TM.MAX_HUMANOS) fail("Ese torneo está completo (4 jugadores).");
	}
	if (S.roomId) await leaveRoom();
	if (S.tnId) await salirTorneo();
	if (!(jug && jug[S.uid])) await set(ref(db, `${base}/jugadores/${S.uid}`), tnFicha({ char: charPorDefecto() }));
	await enterTorneo(tid);
}

async function enterTorneo(tid) {
	S.tnId = tid;
	try { localStorage.setItem(TN_KEY, tid); } catch { /* */ }
	const p = ref(db, `torneos/${tid}/jugadores/${S.uid}`);
	await onDisconnect(child(p, "online")).set(false);
	await onDisconnect(child(p, "lastSeen")).set(serverTimestamp());
	await update(p, { online: true, lastSeen: serverTimestamp() }).catch(() => {});
	if (S.tnOff) S.tnOff();
	let primera = true;
	S.tnOff = onValue(ref(db, `torneos/${tid}`), (snap) => {
		const v = snap.val();
		if (!v || !v.jugadores || !v.jugadores[S.uid]) { tnSalirLocal(primera ? "" : "Ya no estás en el torneo."); return; }
		S.tn = v;
		try { S.tnT = v.cuadro ? JSON.parse(v.cuadro) : null; } catch { S.tnT = null; }
		if (primera || (!S.roomId && (S.screen === "tnSala" || S.screen === "tnCuadro"))) { if (!S.roomId) S.screen = tnScreen(); }
		primera = false;
		tnHostTick();
		tnDuelPendiente();
		render();
	}, () => tnSalirLocal("Saliste del torneo."));
	S.screen = "tnSala";
	render();
}

function tnSalirLocal(msg) {
	if (!S.tnId) return;
	const id = S.tnId;
	if (S.tnOff) S.tnOff();
	S.tnOff = null; S.tnId = null; S.tn = null; S.tnT = null; S.tduel = null;
	try { localStorage.removeItem(TN_KEY); } catch { /* */ }
	const p = ref(db, `torneos/${id}/jugadores/${S.uid}`);
	onDisconnect(child(p, "online")).cancel().catch(() => {});
	onDisconnect(child(p, "lastSeen")).cancel().catch(() => {});
	if (/^tn/.test(S.screen)) S.screen = "torneo";
	if (msg) toast(msg);
}

async function salirTorneo() {
	const t = S.tn, id = S.tnId;
	if (!t || !id) return;
	const otros = tnJugadores().filter(([u]) => u !== S.uid);
	if (S.tduel && S.roomId) { S.tduel = null; await leaveRoom().catch(() => {}); }
	S.tduel = null;
	const off = S.tnOff; S.tnOff = null; if (off) off();
	const p = ref(db, `torneos/${id}/jugadores/${S.uid}`);
	await onDisconnect(child(p, "online")).cancel().catch(() => {});
	await onDisconnect(child(p, "lastSeen")).cancel().catch(() => {});
	if (!otros.length) await update(ref(db), { [`torneos/${id}`]: null, [`tcodigos/${t.code}`]: null });
	else {
		const u = {};
		if (t.host === S.uid) u[`torneos/${id}/host`] = (otros.find(([, j]) => j.online) || otros[0])[0];
		u[`torneos/${id}/jugadores/${S.uid}`] = null;
		await update(ref(db), u);
	}
	S.tnId = null; S.tn = null; S.tnT = null;
	try { localStorage.removeItem(TN_KEY); } catch { /* */ }
	S.screen = "torneo";
}

async function tnElegirPersonaje(id) { await set(ref(db, `torneos/${S.tnId}/jugadores/${S.uid}/char`), id); }
async function tnTamano(n) { if (tnHost() && S.tn.estado === "espera") await set(ref(db, `torneos/${S.tnId}/size`), n); }
async function tnExpulsar(uid) { await set(ref(db, `torneos/${S.tnId}/jugadores/${uid}`), null); }

function tnProblemas() {
	const t = S.tn, out = [];
	const js = tnJugadores();
	if (js.length < 2) out.push(`Falta al menos un amigo (${js.length}/2).`);
	if (js.length > TM.MAX_HUMANOS) out.push(`Hay ${js.length} jugadores: el máximo es ${TM.MAX_HUMANOS}. Expulsá a alguien.`);
	else if (js.length > t.size) out.push(`Hay ${js.length} jugadores: elegí un cuadro de 8.`);
	for (const [, p] of js) {
		if (!p.online) out.push(`${p.name} está desconectado.`);
		if (!p.char || !charInfo(p.char)) out.push(`${p.name} no eligió personaje.`);
	}
	return out;
}
async function tnIniciar() {
	const pr = tnProblemas();
	if (pr.length) fail(pr[0]);
	const humanos = tnJugadores().map(([uid, p]) => ({ uid, name: p.name, charId: p.char }));
	const t = TM.crearCuadroMulti({ chars: S.roster.chars, humanos, size: S.tn.size });
	await update(ref(db, `torneos/${S.tnId}`), { cuadro: JSON.stringify(t), estado: "en_curso" });
}

async function tnInvitar(uid) {
	if (!S.tnId || !S.tn) fail("Primero creá un torneo.");
	await set(ref(db, `invites/${uid}/${S.tnId}`), { fromUid: S.uid, fromName: S.profile.name, code: S.tn.code, at: serverTimestamp() });
	toast(`Invitación enviada a ${S.friendInfo[uid]?.name || "tu amigo"}.`);
}

// El anfitrión aplica al cuadro los resultados que informaron los jugadores.
function tnHostTick() {
	const v = S.tn, t = S.tnT;
	if (!v || !t || !tnHost() || v.estado !== "en_curso" || t.estado !== "en_curso" || S._tnEscribiendo) return;
	let cambio = false;
	for (const p of TM.pendientes(t)) {
		const res = v.res && v.res[p.clave];
		if (res && TM.registrar(t, p.ronda, p.m, res.w)) cambio = true;
	}
	if (!cambio) return;
	S._tnEscribiendo = true;
	const u = { [`torneos/${S.tnId}/cuadro`]: JSON.stringify(t) };
	if (t.estado === "fin") u[`torneos/${S.tnId}/estado`] = "fin";
	update(ref(db), u).catch(() => {}).finally(() => { S._tnEscribiendo = false; });
}

// ----- combates -----
function tnPelear() {
	const t = S.tnT, pc = t && TM.proximoDe(t, S.uid);
	if (!pc) return;
	if (S.tn.res && S.tn.res[pc.clave]) { toast("Tu resultado ya fue enviado: esperá a que se actualice el cuadro."); return; }
	if (pc.contraHumano) return guard(() => tnDuelo(pc));
	const yo = t.part[pc.yo], rival = t.part[pc.rival];
	const stage = S.roster.stages?.[0] || "stages/stage0-720.def";
	const argv = ["-p1", yo.id, "-p2", rival.id, "-p2.ai", "4", "-s", stage];
	if (new URLSearchParams(location.search).has("sinmotor")) { window.__mugenTorneoArgv = argv; toast("Torneo con amigos: " + argv.join(" ")); return; }
	const marca = { tid: S.tnId, clave: pc.clave, yo: pc.yo, rival: pc.rival, w: -1, duelo: false };
	try { localStorage.setItem(TN_FIGHT, JSON.stringify(marca)); } catch { /* */ }
	if (window.__mugenPreload) window.__mugenPreload({ chars: [yo.id, rival.id], stage });
	window.__mugenOnEngineExit = () => {
		const r = window.__mugenMatchResult;
		marca.w = r && (r.winner === 0 || r.winner === 1) ? (r.winner === 0 ? pc.yo : pc.rival) : -1;
		try { localStorage.setItem(TN_FIGHT, JSON.stringify(marca)); } catch { /* */ }
		location.reload();
	};
	$root.innerHTML = "";
	$root.classList.add("gone");
	document.getElementById("credit").style.display = "none";
	window.__mugenStartEngine(argv);
}

// Duelo humano contra humano: el de menor lugar en el cuadro crea la sala 1vs1 y deja el código en
// torneos/<id>/duelo/<clave>; el otro se une solo. Después todo es automático (listo, personaje, inicio).
async function tnDuelo(pc) {
	if (S.roomId) fail("Salí de tu sala antes de pelear en el torneo.");
	const t = S.tnT, rv = t.part[pc.rival];
	S.tduel = { tid: S.tnId, clave: pc.clave, yo: pc.yo, rival: pc.rival, char: t.part[pc.yo].id, rivalNombre: rv.jugador, creador: pc.yo < pc.rival, t0: now() };
	S.screen = "tnDuelo";
	if (S.tduel.creador) {
		const code = await createRoom("1v1");
		await set(ref(db, `torneos/${S.tnId}/duelo/${pc.clave}`), { code, at: serverTimestamp() });
	}
	render();
}
function tnDuelPendiente() {
	const d = S.tduel;
	if (!d || d.creador || S.roomId || d.uniendo || !S.tn) return;
	const du = S.tn.duelo && S.tn.duelo[d.clave];
	if (!du || du.at < d.t0 - 20000 || now() - du.at > 120000) return;
	d.uniendo = true;
	joinByCode(du.code).catch((e) => { d.uniendo = false; S.error = humanError(e); render(); });
}
function tnDuelAuto(r) {
	const d = S.tduel;
	if (!d || !r || !me()) return;
	if (r.status === "lobby") {
		if (!me().ready && !S._tdReady) { S._tdReady = true; setReady(true).catch(() => {}).finally(() => { S._tdReady = false; }); }
		if (isHost() && !S._tdStart && startProblems(r).length === 0) { S._tdStart = true; startMatch().catch(() => {}).finally(() => { S._tdStart = false; }); }
	} else if (r.status === "select") {
		const m = r.match || {};
		if (!(m.picks && m.picks[S.uid]) && !S._tdPick) { S._tdPick = true; pick(d.char).catch(() => {}).finally(() => { S._tdPick = false; }); }
		const todos = occupied(r).every(([, u]) => m.picks && m.picks[u]);
		if (isHost() && todos && !m.votingAt && !S._tdVote) { S._tdVote = true; startVoting().catch(() => {}).finally(() => { S._tdVote = false; }); }
	}
}
function tnGuardarDuelo(soyAnfitrion) {
	const d = S.tduel;
	if (!d) return;
	const r = window.__mugenMatchResult;
	const miEquipo = soyAnfitrion ? 0 : 1;
	const w = r && (r.winner === 0 || r.winner === 1) ? (r.winner === miEquipo ? d.yo : d.rival) : -1;
	try { localStorage.setItem(TN_FIGHT, JSON.stringify({ tid: d.tid, clave: d.clave, yo: d.yo, rival: d.rival, w, duelo: true })); } catch { /* */ }
}
async function tnCancelarDuelo() {
	S.tduel = null;
	if (S.roomId) await leaveRoom();
	S.screen = S.tnId ? tnScreen() : "menu";
}

// Al volver de una pelea (la página se recarga al terminar el motor): informa el resultado.
async function tnRetomar() {
	let f = null;
	try { const raw = localStorage.getItem(TN_FIGHT); localStorage.removeItem(TN_FIGHT); f = raw ? JSON.parse(raw) : null; } catch { /* */ }
	let tid = null;
	try { tid = (f && f.tid) || localStorage.getItem(TN_KEY); } catch { /* */ }
	if (!tid) return;
	try {
		const mio = (await get(ref(db, `torneos/${tid}/jugadores/${S.uid}`))).val();
		if (!mio) { localStorage.removeItem(TN_KEY); return; }
		await enterTorneo(tid);
		S.screen = "menu";
		if (f) {
			if (f.w >= 0) await set(ref(db, `torneos/${tid}/res/${f.clave}`), { w: f.w, by: S.uid }).catch(() => {});
			else S.tnMsg = "El combate no terminó: podés volver a empezarlo.";
			if (f.duelo) { const rid = sessionStorage.getItem("mugen-room"); sessionStorage.removeItem("mugen-room"); if (rid && await rejoinRoom(rid)) await leaveRoom().catch(() => {}); }
			S.screen = "tnCuadro";
		}
	} catch (e) { console.error(e); }
}

// El anfitrión se pasa si el actual lleva 15 s sin conexión.
setInterval(async () => {
	const v = S.tn;
	if (!v || !S.tnId || v.host === S.uid) return;
	const h = v.jugadores && v.jugadores[v.host];
	if (h && !(h.online === false && h.lastSeen < now() - HOST_TIMEOUT)) return;
	const primero = tnJugadores().find(([u, j]) => u !== v.host && j.online);
	if (primero && primero[0] === S.uid) await set(ref(db, `torneos/${S.tnId}/host`), S.uid).then(() => toast("Ahora sos el anfitrión del torneo.")).catch(() => {});
}, 5000);

// ----- pantallas -----
function vTnSala() {
	const t = S.tn;
	if (!t) return vLoading();
	const js = tnJugadores(), yo = t.jugadores[S.uid] || {}, host = tnHost(), pr = tnProblemas();
	const lista = js.map(([u, p]) => `<div class="mo-slot ${p.online ? "" : "offline"} ${u === S.uid ? "mine" : ""}" data-testid="tn-player" data-uid="${esc(u)}">
		<span class="mo-av big">${esc(p.avatar || "")}</span>
		<div class="mo-pname"><b>${esc(p.name)}</b>${t.host === u ? `<i class="mo-crown">ANFITRIÓN</i>` : ""}
		<small><span class="mo-dot ${p.online ? "on" : ""}"></span>${p.online ? "conectado" : "desconectado"}</small></div>
		<span class="mo-state">${p.char && charInfo(p.char) ? esc(charName(p.char)) : "sin personaje"}</span>
		${host && u !== S.uid ? `<span class="mo-hostops"><button class="mo-btn tiny ghost" data-act="tn-kick" data-id="${esc(u)}">Expulsar</button></span>` : ""}</div>`).join("");
	const amigos = Object.keys(S.friends).map((f) => [f, S.friendInfo[f] || {}]).filter(([f]) => !(t.jugadores || {})[f])
		.sort((a, b) => (b[1].presence?.online ? 1 : 0) - (a[1].presence?.online ? 1 : 0));
	const sizes = TM.TAMANOS.map((n) => `<button class="mo-seg ${t.size === n ? "on" : ""}" ${host ? `data-act="tn-size" data-id="${n}"` : "disabled"} data-testid="tn-size-${n}">${n} participantes</button>`).join("");
	return `<section class="mo-lobby" data-testid="tn-sala">
	<div class="mo-lobbyhead"><div><small>TORNEO CON AMIGOS</small><h2 class="mo-code" data-testid="tn-code">${esc(t.code)}</h2></div>
	<div class="mo-share"><button class="mo-btn small" data-act="copy" data-text="${esc(t.code)}">Copiar código</button><button class="mo-btn small" data-act="copy" data-text="${esc(tnShareLink(t.code))}">Copiar link</button></div></div>
	<p class="mo-dim">Pueden jugar 2, 3 o 4 amigos. El resto del cuadro lo completa la computadora. Cuando todos estén unidos y hayan elegido personaje, el anfitrión inicia el torneo.</p>
	<div class="mo-panel"><h3>Jugadores (${js.length}/${TM.MAX_HUMANOS})</h3>${lista}</div>
	${amigos.length ? `<div class="mo-panel"><h3>Invitar amigos</h3>${amigos.map(([u, i]) => `<div class="mo-row" data-testid="tn-friend-row"><span><span class="mo-dot ${i.presence?.online ? "on" : ""}"></span>${esc(i.avatar || "")} <b>${esc(i.name || "…")}</b></span>
		<button class="mo-btn small primary" data-act="tn-invite" data-id="${esc(u)}" data-testid="tn-invite">Invitar</button></div>`).join("")}</div>` : `<p class="mo-dim">Para invitar, agregá amigos desde AMIGOS o compartí el código.</p>`}
	<div class="mo-panel"><h3>Tamaño del cuadro</h3><div class="mo-inline">${sizes}</div></div>
	<h3>Tu personaje: ${esc(charName(yo.char))}</h3>
	<div class="mo-selwrap">${rosterGrid(S.roster.chars, yo.char, "tn-pick", "tn-char-")}${charCard(charInfo(yo.char) || S.roster.chars[0])}</div>
	<div class="mo-lobbyfoot"><button class="mo-btn ghost" data-act="tn-leave" data-testid="tn-leave">Salir del torneo</button>
	${host ? `<button class="mo-btn primary big" data-act="tn-start" data-testid="tn-start" ${pr.length ? "disabled" : ""}>INICIAR TORNEO</button>` : `<span class="mo-dim">Esperando al anfitrión…</span>`}</div>
	${host && pr.length ? `<p class="mo-dim center" data-testid="tn-blockers">${esc(pr[0])}</p>` : ""}</section>`;
}

function vTnCuadro() {
	const t = S.tnT, v = S.tn;
	if (!t || !v) return vTnSala();
	const yoIdx = t.part.findIndex((p) => p.uid === S.uid);
	const row = (idx, mt) => {
		if (idx === null || idx === undefined) return `<div class="mo-br-p tbd">Por definir</div>`;
		const p = t.part[idx];
		const cls = [p.uid === S.uid ? "me" : "", mt.ganador === idx ? "win" : mt.ganador !== null ? "lose" : ""].join(" ");
		return `<div class="mo-br-p ${cls}" data-testid="br-${esc(p.id)}">${p.retrato ? `<img src="${esc(p.retrato)}" alt="">` : ""}<span>${esc(p.nombre)}${p.jugador ? ` <em class="mo-br-j">${esc(p.jugador)}</em>` : ""}</span>${tierBadge({ id: p.id + "-br", tier: p.tier }, true)}</div>`;
	};
	const pc = TM.proximoDe(t, S.uid);
	const cols = t.rondas.map((ms, r) => `<div class="mo-br-col"><h4>${esc(TM.nombreRonda(t.size, r))}</h4>${ms.map((mt, m) => {
		const [a, b] = TM.competidores(t, r, m);
		return `<div class="mo-br-m ${r === t.ronda && t.estado === "en_curso" && pc && pc.m === m ? "now" : ""}">${row(a, mt)}${row(b, mt)}</div>`;
	}).join("")}</div>`).join("");
	let pie = "";
	if (t.estado === "en_curso") {
		const enviado = pc && v.res && v.res[pc.clave];
		if (pc) {
			const rv = t.part[pc.rival];
			pie = `<div class="mo-panel mo-next" data-testid="tn-next"><h3>${esc(TM.nombreRonda(t.size, pc.ronda))} — tu próximo combate</h3>
			<div class="mo-next-in">${rv.retrato ? `<img src="${esc(rv.retrato)}" alt="">` : ""}<div><b>${esc(rv.nombre)}</b>${rv.jugador ? ` — <b>${esc(rv.jugador)}</b> (jugador)` : " (computadora)"}<br>${tierBadge({ id: rv.id + "-nx", tier: rv.tier }, true)}</div></div>
			${enviado ? `<p class="mo-dim" data-testid="tn-sent">Resultado enviado. Esperando a que se actualice el cuadro…</p>`
				: `<div class="mo-inline"><button class="mo-btn primary big" data-act="tn-fight" data-testid="tn-fight">${pc.contraHumano ? "PELEAR (online contra " + esc(rv.jugador) + ")" : "PELEAR"}</button></div>`}</div>`;
		} else if (yoIdx >= 0 && TM.sigueEnCarrera(t, S.uid)) {
			pie = `<div class="mo-panel" data-testid="tn-wait"><h3>Esperando a los demás combates</h3><p class="mo-dim">Cuando termine la ronda se arma la siguiente.</p></div>`;
		} else {
			pie = `<div class="mo-panel" data-testid="tn-out"><h3>Quedaste eliminado</h3><p class="mo-dim">Podés seguir el torneo desde acá.</p></div>`;
		}
		if (tnHost()) {
			const pend = TM.pendientes(t);
			pie += `<div class="mo-panel" data-testid="tn-host-tools"><h3>Herramientas del anfitrión</h3>
			<p class="mo-dim">Si un jugador se desconectó o no puede jugar su combate, elegí vos quién avanza.</p>
			${pend.map((p) => `<div class="mo-row"><span>${esc(t.part[p.a].nombre)} vs ${esc(t.part[p.b].nombre)}</span><span>
			<button class="mo-btn small ghost" data-act="tn-win" data-id="${p.clave}:${p.a}">Gana ${esc(t.part[p.a].nombre)}</button>
			<button class="mo-btn small ghost" data-act="tn-win" data-id="${p.clave}:${p.b}">Gana ${esc(t.part[p.b].nombre)}</button></span></div>`).join("")}</div>`;
		}
	} else {
		const c = t.part[TM.campeon(t)];
		pie = `<div class="mo-panel mo-champ" data-testid="tn-champion"><h2>¡CAMPEÓN!</h2>${c.retrato ? `<img src="${esc(c.retrato)}" alt="">` : ""}<h3>${esc(c.nombre)}${c.jugador ? ` — ${esc(c.jugador)}` : " (computadora)"}</h3>
		<p>${c.uid === S.uid ? "¡Ganaste el torneo!" : "Terminó el torneo."}</p></div>`;
	}
	return `<section class="mo-lobby mo-cuadro" data-testid="tn-cuadro"><h2>${esc(t.nombre)}</h2>
	<p class="mo-dim">Código ${esc(v.code)} · ${t.size} participantes · ${tnJugadores().map(([, p]) => esc(p.name)).join(", ")}</p>
	${S.tnMsg ? `<div class="mo-wip ok" data-testid="tn-msg">${esc(S.tnMsg)}</div>` : ""}
	<div class="mo-bracket">${cols}</div>${pie}
	<div class="mo-inline"><button class="mo-btn ghost" data-go="menu">Volver al menú (el torneo sigue)</button>
	<button class="mo-btn ghost" data-act="tn-leave" data-testid="tn-leave">${t.estado === "fin" ? "Cerrar torneo" : "Salir del torneo"}</button></div></section>`;
}

function vTnDuelo() {
	const d = S.tduel;
	if (!d) return vTnCuadro();
	const r = R();
	const estado = !r ? (d.creador ? "Creando la sala…" : `Esperando a que ${esc(d.rivalNombre)} abra el duelo…`)
		: r.status === "lobby" ? "Conectando con el rival…" : r.status === "select" ? "Preparando el combate…" : "Cargando…";
	return `<section class="mo-panel narrow" data-testid="tn-duelo"><h2>DUELO DE TORNEO</h2>
	<p>Contra <b>${esc(d.rivalNombre)}</b>. Los personajes ya están elegidos; el mapa se sortea entre los votados.</p>
	<div class="mo-center"><div class="mo-spin"></div><p data-testid="tn-duelo-estado">${estado}</p></div>
	<p class="mo-dim">Los dos tienen que apretar PELEAR en el cuadro para que el duelo empiece.</p>
	<button class="mo-btn ghost" data-act="tn-duelo-cancel" data-testid="tn-duelo-cancel">Cancelar</button></section>`;
}

const charName = (id) => (S.roster.chars.find((c) => c.id === id) || { name: id }).name;
const charInfo = (id) => S.roster.chars.find((c) => c.id === id);
// Personajes bloqueados: tier 5 desde el inicio; el resto se libera ganándole al poseído en la Historia (por cuenta).
const libre = (c) => ST.estaLibre(c, S.story.libres);
// historia: libre Y de tier igual o menor que el rival de la misión
const permitido = (c, tier) => libre(c) && ST.puedeContra(c, tier);
const primeroPermitido = (tier, otro) => (S.roster.chars.find((c) => permitido(c, tier) && c.id !== otro) || S.roster.chars.find((c) => permitido(c, tier)) || {}).id;
const primeroLibre = (otro) => (S.roster.chars.find((c) => libre(c) && c.id !== otro) || S.roster.chars.find(libre) || {}).id;
// Tiers: los valores vienen de roster.json, que se genera desde content/data/tiers.json
// (la misma tabla que aplica el motor). Acá no hay ninguna copia de la tabla.
const tierBadge = (c, small) => !c ? "" : c.tier
	? `<span class="mo-tier t-${esc(c.tier)} ${small ? "sm" : ""}" data-testid="tier-${esc(c.id)}">${c.tier === "S" ? "S" : "T" + esc(c.tier)}</span>`
	: `<span class="mo-tier pend ${small ? "sm" : ""}" data-testid="tier-${esc(c.id)}" title="Tier pendiente de configuración">?</span>`;
// ---------- arcade: escalera de 10 peldaños (tier 5 → tier S), solo o de a dos contra un enemigo ----------
// Lógica pura en arcade.js. Solo: el avance vive en este navegador (localStorage). Con un amigo: sala 1vs1 marcada
// `arcade` donde los dos son el mismo equipo (P1 y P3) y el rival es la IA (P2); el avance lo escribe el anfitrión en
// rooms/<id>/arc. Entre combates la sala vuelve al lobby y todo se resuelve solo (arcAuto): no hay que elegir de nuevo.
const AR_KEY = "mugen.arcade", AR_FIGHT = "mugen.arcade.fight", AR_CHAR = "mugen.arcade.char", AR_AVISO = "mugen-arc-aviso";
const AR = { me: null };
S.arMsg = "";
const arLoad = () => { try { const t = JSON.parse(localStorage.getItem(AR_KEY)); return t && t.v === 1 && Array.isArray(t.rivales) && t.rivales.length === AC.PASOS ? t : null; } catch { return null; } };
const arSave = (t) => { try { if (t) localStorage.setItem(AR_KEY, JSON.stringify(t)); else localStorage.removeItem(AR_KEY); } catch { /* sin almacenamiento */ } };
S.ar = arLoad();
window.__mugenArcade = AC; // para pruebas E2E

function arChar() {
	if (AR.me && libre(charInfo(AR.me))) return AR.me;
	let c = null;
	try { c = localStorage.getItem(AR_CHAR); } catch { /* */ }
	AR.me = libre(charInfo(c)) ? c : primeroLibre();
	return AR.me;
}
function arElegir(id) { AR.me = id; try { localStorage.setItem(AR_CHAR, id); } catch { /* */ } }
const arStageSerie = (m) => (S.roster.stageInfo && S.roster.stageInfo[m] && S.roster.stageInfo[m].serie) || null;
function arEscalera(miId, otroId = null) {
	return AC.crearEscalera({ chars: S.roster.chars, stages: S.roster.stages, miId, otroId, stageSerie: arStageSerie });
}
// rival del peldaño actual de la sala (para precargarlo); null si no es arcade o ya terminó
function arcRival(r) {
	if (r && r.story) { const i = stoInfo(r); return i ? i.plan.rival : null; }
	if (!r || !r.arcade) return null;
	const e = AC.deDb(r.arc);
	return e && e.estado === "en_curso" ? AC.rivalActual(e) : null;
}

// ----- solo -----
function arSoloNuevo() {
	const me = arChar();
	const e = { v: 1, id: Math.random().toString(36).slice(2, 10), char: me, ...AC.nuevoEstado(arEscalera(me)) };
	S.ar = e; arSave(e); S.arMsg = ""; S.screen = "arcSolo"; render();
}
function arSoloPelear() {
	const e = S.ar;
	if (!e || e.estado !== "en_curso") return;
	const rival = AC.rivalActual(e), stage = AC.mapaActual(e);
	const argv = ["-p1", e.char, "-p2", rival, "-p2.ai", String(AC.nivelIA(e.paso, false)), "-s", stage];
	if (new URLSearchParams(location.search).has("sinmotor")) { window.__mugenArcadeArgv = argv; toast("Arcade: " + argv.join(" ")); return; }
	const marca = { id: e.id, paso: e.paso, winner: -1 };
	try { localStorage.setItem(AR_FIGHT, JSON.stringify(marca)); } catch { /* */ }
	if (window.__mugenPreload) window.__mugenPreload({ chars: [e.char, rival], stage });
	window.__mugenOnEngineExit = () => {
		const r = window.__mugenMatchResult;
		marca.winner = r ? r.winner : -1;
		try { localStorage.setItem(AR_FIGHT, JSON.stringify(marca)); } catch { /* */ }
		location.reload();
	};
	$root.innerHTML = "";
	$root.classList.add("gone");
	document.getElementById("credit").style.display = "none";
	window.__mugenStartEngine(argv);
}
function arSoloAplicar(winner, rivalId) {
	const e = S.ar, antes = e.paso, rv = charName(rivalId || AC.rivalActual(e));
	const n = { ...e, ...AC.aplicarResultado(e, winner) };
	S.ar = n; arSave(n); S.screen = "arcSolo";
	if (winner !== 0 && winner !== 1) S.arMsg = "El combate no terminó: podés volver a empezarlo.";
	else if (winner === 0) S.arMsg = n.estado === "victoria" ? "¡Derrotaste al jefe final! Completaste el arcade." : `¡Ganaste el peldaño ${antes} contra ${rv}!`;
	else S.arMsg = n.estado === "fin" ? `Perdiste contra ${rv}. Se acabaron las vidas.` : `Perdiste contra ${rv}. Te quedan ${n.vidas} ${n.vidas === 1 ? "vida" : "vidas"}: reintentá el peldaño ${antes}.`;
}
// al volver de una pelea (la página se recarga al terminar el motor)
function aplicarResultadoArcade() {
	let raw = null;
	try { raw = localStorage.getItem(AR_FIGHT); localStorage.removeItem(AR_FIGHT); } catch { /* */ }
	if (!raw) return;
	let f; try { f = JSON.parse(raw); } catch { return; }
	const e = S.ar;
	if (!e || e.id !== f.id || e.paso !== f.paso || e.estado !== "en_curso") return; // peleas viejas no afectan a otro arcade
	arSoloAplicar(f.winner);
}
window.__mugenArcadeAplicar = (w) => { arSoloAplicar(w); render(); }; // solo pruebas con ?sinmotor

// ----- con un amigo -----
async function arCoopCrear() {
	if (S.roomId) fail("Ya estás en una sala: salí de ella para crear el arcade con un amigo.");
	if (S.tnId && S.tn && S.tn.estado === "espera") fail("Salí del torneo antes de crear un arcade.");
	await createRoom("1v1", { arcade: true });
}
async function arCoopComenzar() {
	const r = R();
	if (!isHost() || !r.arcade) return;
	if (occupied(r).length < 2) fail("Falta tu amigo: invitalo o pasale el código de la sala.");
	const e = AC.nuevoEstado(arEscalera(arChar()));
	S.arMsg = ""; try { sessionStorage.removeItem(AR_AVISO); } catch { /* */ }
	await set(ref(db, `rooms/${S.roomId}/arc`), AC.aDb(e));
}
async function arcTerminar(w) {
	const r = R(), e = AC.deDb(r && r.arc);
	if (!e || e.estado !== "en_curso") { await backToLobby(); return; }
	await backToLobby({ arc: AC.aDb(AC.aplicarResultado(e, w)) });
}
// después de recargar: aviso del último combate
function arcLeerAviso() {
	let a = null;
	try { a = JSON.parse(sessionStorage.getItem(AR_AVISO)); sessionStorage.removeItem(AR_AVISO); } catch { /* */ }
	if (!a) return;
	S.arMsg = a.w === 0 ? `¡Ganaron el peldaño ${a.paso}!` : a.w === 1 ? `Perdieron el peldaño ${a.paso}.` : "El combate no terminó: se repite el peldaño.";
}
// Automatismos entre combates: listo, personaje, votación (todos votan el mapa del peldaño)
function arcAuto(r) {
	if (!r || !r.arcade || !me()) return;
	const e = AC.deDb(r.arc), ch = arChar();
	if (!e || e.estado !== "en_curso" || !ch) return;
	if (r.status === "lobby") {
		if (!me().ready && !S._arReady) { S._arReady = true; setReady(true).catch(() => {}).finally(() => { S._arReady = false; }); }
	} else if (r.status === "select") {
		const m = r.match || {};
		if (!(m.picks && m.picks[S.uid]) && !S._arPick) { S._arPick = true; pick(ch).catch(() => {}).finally(() => { S._arPick = false; }); }
		const todos = occupied(r).every(([, u]) => m.picks && m.picks[u]);
		if (isHost() && todos && !m.votingAt && !S._arVote) { S._arVote = true; startVoting().catch(() => {}).finally(() => { S._arVote = false; }); }
		if (m.votingAt && !m.draw && !(m.votes && m.votes[S.uid]) && !S._arVotando) { S._arVotando = true; vote(AC.mapaActual(e)).catch(() => {}).finally(() => { S._arVotando = false; }); }
	}
}

// ----- pantallas -----
const arVidas = (n) => `<span class="mo-vidas" data-testid="ar-vidas" title="Vidas">${"❤".repeat(n)}${"♡".repeat(Math.max(0, AC.VIDAS - n))}</span>`;
// La escalera: el jefe final arriba. De los rivales que faltan se ve el tier, no quién es.
function arEscaleraHtml(e) {
	const items = e.rivales.map((id, i) => {
		const p = i + 1, c = charInfo(id) || { id, name: id };
		const hecho = e.estado === "victoria" || p < e.paso, actual = e.estado === "en_curso" && p === e.paso;
		const ver = hecho || actual || e.estado === "fin";
		return `<li class="${hecho ? "done" : ""} ${actual ? "now" : ""} ${p === AC.PASOS ? "boss" : ""}" data-testid="ar-step-${p}"><span class="n">${p === AC.PASOS ? "JEFE" : p}</span>${ver && c.retrato ? `<img src="${esc(c.retrato)}" alt="">` : `<span class="mo-q">?</span>`}<b>${ver ? esc(c.name) : "???"}</b>${tierBadge({ id: id + "-ar" + p, tier: c.tier }, true)}${hecho ? `<em>✔</em>` : ""}</li>`;
	});
	return `<ol class="mo-ladder" data-testid="ar-escalera">${items.reverse().join("")}</ol>`;
}
function arProximo(e, coop) {
	const rv = charInfo(AC.rivalActual(e)) || {}, info = sInfo(AC.mapaActual(e));
	return `<div class="mo-panel mo-next" data-testid="ar-next"><h3>Peldaño ${e.paso} de ${AC.PASOS}${e.paso === AC.PASOS ? " — JEFE FINAL" : ""}</h3>
	<div class="mo-next-in">${rv.retrato ? `<img src="${esc(rv.retrato)}" alt="">` : ""}<div><b>${esc(rv.name || AC.rivalActual(e))}</b><br>${tierBadge({ id: rv.id + "-arn", tier: rv.tier }, true)} <span class="mo-dim">vida ${rv.vida} · ataque ${rv.ataque} · defensa ${rv.defensa}</span><br><span class="mo-dim">Mapa: ${esc(info.name)} · IA nivel ${AC.nivelIA(e.paso, coop)}</span></div></div></div>`;
}

function vArcade() {
	const chars = S.roster.chars, me = arChar(), e = S.ar;
	return `<section class="mo-lobby" data-testid="arcade-hub"><h2>${esc(AC.NOMBRE.toUpperCase())}</h2>
	<p class="mo-dim">10 peldaños contra la computadora: empezás con rivales de tier 5 y llegás a un jefe final de tier S. Tenés ${AC.VIDAS} vidas. Jugalo solo o invitá a un amigo: los dos pelean juntos contra un único enemigo.</p>
	${e ? `<div class="mo-panel"><h3>${e.estado === "en_curso" ? `Arcade en curso (peldaño ${e.paso})` : e.estado === "victoria" ? "Último arcade: ¡completado!" : "Último arcade: terminado"}</h3>
	<div class="mo-inline"><button class="mo-btn primary" data-act="ar-open" data-testid="ar-continue">${e.estado === "en_curso" ? "CONTINUAR" : "VER ESCALERA"}</button>
	<button class="mo-btn ghost" data-act="ar-abandon" data-testid="ar-abandon">${e.estado === "en_curso" ? "Abandonar" : "Borrar"}</button></div></div>` : ""}
	${S.roomId && R()?.arcade ? `<div class="mo-inline"><button class="mo-btn primary" data-go="lobby" data-testid="ar-back-room">VOLVER A MI ARCADE ${esc(R().code)}</button></div>` : ""}
	<h3>Tu personaje</h3>
	<div class="mo-selwrap">${rosterGrid(chars, me, "ar-pick", "ar-char-")}
	${charCard(charInfo(me) || chars[0])}</div>
	<div class="mo-inline"><button class="mo-btn ghost" data-go="menu">Volver</button>
	<button class="mo-btn primary big" data-act="ar-solo" data-testid="ar-solo">${e && e.estado === "en_curso" ? "NUEVO ARCADE SOLO" : "JUGAR SOLO"}</button>
	<button class="mo-btn big" data-act="ar-coop" data-testid="ar-coop">JUGAR CON UN AMIGO</button></div></section>`;
}

function vArcSolo() {
	const e = S.ar;
	if (!e) return vArcade();
	const yo = charInfo(e.char) || { name: e.char };
	let pie = "";
	if (e.estado === "en_curso") {
		pie = `${arProximo(e, false)}<div class="mo-inline"><button class="mo-btn primary big" data-act="ar-fight" data-testid="ar-fight">PELEAR</button>
		<button class="mo-btn ghost" data-act="ar-abandon" data-testid="ar-abandon">Abandonar arcade</button></div>`;
	} else if (e.estado === "victoria") {
		pie = `<div class="mo-panel mo-champ" data-testid="ar-victoria"><h2>¡ARCADE COMPLETADO!</h2>${yo.retrato ? `<img src="${esc(yo.retrato)}" alt="">` : ""}<h3>${esc(yo.name)}</h3><p>Llegó a la cima de la escalera con ${e.vidas} ${e.vidas === 1 ? "vida" : "vidas"}.</p>
		<div class="mo-inline"><button class="mo-btn primary" data-act="ar-solo" data-testid="ar-again">Otro arcade</button><button class="mo-btn ghost" data-go="menu">Menú</button></div></div>`;
	} else {
		pie = `<div class="mo-panel" data-testid="ar-fin"><h3>Fin del arcade</h3><p class="mo-dim">Llegaste hasta el peldaño ${e.paso} de ${AC.PASOS}.</p>
		<div class="mo-inline"><button class="mo-btn primary" data-act="ar-solo" data-testid="ar-again">Empezar de nuevo</button><button class="mo-btn ghost" data-go="menu">Menú</button></div></div>`;
	}
	return `<section class="mo-lobby mo-arcade" data-testid="arcade-solo"><h2>${esc(AC.NOMBRE.toUpperCase())}</h2>
	<p class="mo-dim">Tu personaje: <b>${esc(yo.name)}</b> ${tierBadge({ id: yo.id + "-ars", tier: yo.tier }, true)} · vidas ${arVidas(e.vidas)}</p>
	${S.arMsg ? `<div class="mo-wip ok" data-testid="ar-msg">${esc(S.arMsg)}</div>` : ""}
	${arEscaleraHtml(e)}${pie}
	${e.estado === "en_curso" ? `<button class="mo-btn ghost" data-go="menu">Volver al menú (el arcade se guarda)</button>` : ""}</section>`;
}

function vArcSala() {
	const r = R();
	if (!r) return vLoading();
	const e = AC.deDb(r.arc), host = isHost(), jug = occupied(r).sort();
	const probs = e ? startProblems(r) : [];
	const fila = ([s, u]) => { const p = r.players[u] || { name: "…" }; return `<div class="mo-slot ${p.ready ? "ready" : ""} ${p.online ? "" : "offline"} ${u === S.uid ? "mine" : ""}" data-testid="ar-jug-${s}"><span class="mo-av big">${esc(p.avatar || "")}</span><div class="mo-pname"><b>${esc(p.name)}</b>${r.host === u ? `<i class="mo-crown">ANFITRIÓN</i>` : ""}<small><span class="mo-dot ${p.online ? "on" : ""}"></span>${p.online ? "conectado" : "desconectado"}${p.version !== r.version ? " · otra versión" : ""}</small></div><span class="mo-state">${e && e.estado === "en_curso" ? (p.ready ? "LISTO" : "…") : ""}</span></div>`; };
	const ocupado = r.status === "select";
	let acciones;
	if (!e) {
		acciones = host
			? `<button class="mo-btn primary big" data-act="ar-room-start" data-testid="ar-room-start" ${jug.length < 2 ? "disabled" : ""}>COMENZAR ARCADE</button>${jug.length < 2 ? `<p class="mo-dim center" data-testid="ar-espera">Esperando a tu amigo… pasale el código o invitalo.</p>` : ""}`
			: `<span class="mo-dim" data-testid="ar-espera">Esperando que el anfitrión comience el arcade…</span>`;
	} else if (e.estado === "en_curso") {
		acciones = ocupado ? `<span class="mo-dim" data-testid="ar-preparando"><span class="mo-spin small"></span> Preparando el combate…</span>`
			: host ? `<button class="mo-btn primary big" data-act="start" data-testid="ar-combatir" ${probs.length ? "disabled" : ""}>COMBATIR</button>${probs.length ? `<p class="mo-dim center" data-testid="start-blockers">${esc(probs[0])}</p>` : ""}`
			: `<span class="mo-dim" data-testid="ar-espera">Esperando que el anfitrión inicie el combate…</span>`;
	} else {
		acciones = host ? `<button class="mo-btn primary big" data-act="ar-room-start" data-testid="ar-room-start">${e.estado === "victoria" ? "OTRO ARCADE" : "EMPEZAR DE NUEVO"}</button>` : `<span class="mo-dim">Esperando que el anfitrión decida…</span>`;
	}
	const final = e && e.estado === "victoria" ? `<div class="mo-panel mo-champ" data-testid="ar-victoria"><h2>¡ARCADE COMPLETADO!</h2><p>Llegaron juntos a la cima de la escalera.</p></div>`
		: e && e.estado === "fin" ? `<div class="mo-panel" data-testid="ar-fin"><h3>Fin del arcade</h3><p class="mo-dim">Llegaron hasta el peldaño ${e.paso} de ${AC.PASOS}.</p></div>` : "";
	return `<section class="mo-lobby mo-arcade" data-testid="arcade-sala"><div class="mo-lobbyhead"><div><small>ARCADE CON UN AMIGO</small><h2 class="mo-code" data-testid="room-code">${esc(r.code)}</h2></div>
	<div class="mo-share"><button class="mo-btn small" data-act="copy" data-text="${esc(r.code)}">Copiar código</button><button class="mo-btn small" data-act="copy" data-text="${esc(shareLink(r.code))}">Copiar link</button>
	${navigator.share ? `<button class="mo-btn small" data-act="share">Compartir</button>` : ""}<button class="mo-btn small" data-go="friends" data-testid="ar-invitar">Invitar amigos</button></div></div>
	<div class="mo-arc-jug">${jug.map(fila).join("")}</div>
	${e ? `<p class="mo-dim">Vidas ${arVidas(e.vidas)} · los dos juntos contra un enemigo (IA nivel ${AC.nivelIA(e.paso, true)})</p>` : ""}
	${S.arMsg ? `<div class="mo-wip ok" data-testid="ar-msg">${esc(S.arMsg)}</div>` : ""}
	${e ? arEscaleraHtml(e) : ""}${e && e.estado === "en_curso" ? arProximo(e, true) : ""}${final}
	<h3>Tu personaje</h3><div class="mo-selwrap">${rosterGrid(S.roster.chars, arChar(), "ar-pick", "ar-char-")}${charCard(charInfo(arChar()))}</div>
	<div class="mo-lobbyfoot"><button class="mo-btn ghost" data-act="leave" data-testid="leave">Salir del arcade</button>${acciones}</div></section>`;
}

function charCard(c) {
	if (!c) return "";
	const bar = (v, max) => `<i style="width:${Math.min(100, Math.round(100 * v / max))}%"></i>`;
	return `<aside class="mo-charcard" data-testid="char-card">
	<div class="mo-cc-img">${c.retrato ? `<img src="${esc(c.retrato)}" alt="${esc(c.name)}">` : ""}</div>
	<div class="mo-cc-body"><h3>${esc(c.name)}</h3>
	<div class="mo-cc-tier">${tierBadge(c)} <span>${c.tier ? (c.tier === "S" ? "Tier S" : "Tier " + esc(c.tier)) : "Tier pendiente de configuración"}</span></div>
	<dl><dt>Vida</dt><dd data-testid="stat-vida"><b>${c.vida}</b><span class="mo-statbar">${bar(c.vida, 1500)}</span></dd>
	<dt>Ataque</dt><dd data-testid="stat-ataque"><b>${c.ataque}</b><span class="mo-statbar">${bar(c.ataque, 150)}</span></dd>
	<dt>Defensa</dt><dd data-testid="stat-defensa"><b>${c.defensa}</b><span class="mo-statbar">${bar(c.defensa, 150)}</span></dd></dl>
	${(c.formas || []).length ? `<div class="mo-cc-forms" data-testid="char-forms">Transformaciones: ${c.formas.map((f) => `${esc(f.nombre)} ${tierBadge({ id: c.id + "-" + f.tier, tier: f.tier }, true)}`).join(" → ")}</div>` : ""}
	${c.tier ? "" : `<p class="mo-dim">Sin tier asignado: usa los valores de su archivo MUGEN original.</p>`}</div></aside>`;
}
const stageName = (s) => String(s || "").replace(/^stages\//, "").replace(/\.def$/, "");

function vMatch() {
	const r = R();
	const picks = (r.match && r.match.picks) || {};
	const side = (team) => r.arcade || r.story ? (team === 0 ? occupied(r) : []).map(([s, u]) => `<div>${esc(r.players[u]?.avatar)} ${esc(r.players[u]?.name)} <b>${esc(charName(picks[u]))}</b></div>`).join("") + (team === 1 ? `<div>🤖 <b>${esc(charName(rvA))}</b></div>` : "")
		: occupied(r).filter(([s]) => (team === 0 ? +s < 2 : +s >= 2)).map(([s, u]) => `<div>${esc(r.players[u]?.avatar)} ${esc(r.players[u]?.name)} <b>${esc(charName(picks[u]))}</b></div>`).join("");
	const rvA = arcRival(r);
	const many = r.mode === "2v2";
	const st = NET.np ? (NET.np.bridge.ready() ? (many ? "Conectados los 4 jugadores. Iniciando el combate…" : "Conectado con tu rival. Iniciando el combate…") : (many ? "Conectando con los rivales…" : "Conectando con tu rival…")) : "Preparando conexión…";
	const info = sInfo(r.match?.stage), loaded = r.match?.loaded || {};
	const rows = occupied(r).sort().map(([s, u]) => { const p = r.players[u] || {}; const ok = !!loaded[u]; return `<div class="mo-loader ${ok ? "ok" : ""}" data-testid="loader-${s}"><span class="mo-tag">${SLOT_LABEL[s]}</span>${esc(p.avatar || "")} ${esc(p.name)} <b>${ok ? "Listo ✓" : p.online === false ? "Desconectado" : "Cargando…"}</b></div>`; }).join("");
	return `<section class="mo-panel mo-loading" data-testid="loading"><h2>PREPARANDO LA PARTIDA</h2>
	<div class="mo-load-map">${info.thumb ? `<img src="${esc(info.thumb)}" alt="">` : ""}<span>Mapa: <b data-testid="load-map">${esc(info.name)}</b></span></div>
	<div class="mo-teams small"><div class="mo-team blue">${side(0)}</div><div class="mo-vs">VS</div><div class="mo-team red">${side(1)}</div></div>
	<div class="mo-bar"><i id="load-fill" style="width:0%"></i></div>
	<div class="mo-load-line"><b id="load-pct" data-testid="load-pct">0%</b><span id="load-step" data-testid="load-step">Preparando…</span></div>
	<ul class="mo-lsteps"><li data-lstep="dl">Descargar el mapa y los personajes</li><li data-lstep="net">Conectar con los rivales</li><li data-lstep="all">Esperar a que todos terminen de cargar</li></ul>
	<div class="mo-loaders">${rows}</div>
	<div class="mo-wip ok" data-testid="netplay-status">${NET.error ? `<b>${esc(NET.error)}</b>` : `<div class="mo-spin small"></div> ${esc(st)}`}</div>
	<p class="mo-dim">Cada uno juega con sus teclas del Jugador 1 (Configuración → Cambiar teclas).</p>
	${isHost() ? `<button class="mo-btn ghost" data-act="back-lobby" data-testid="back-lobby">Volver al lobby</button>` : `<p class="mo-dim">El anfitrión puede volver al lobby y la sala se mantiene.</p>`}</section>`;
}

// ---------- votación de mapa y sorteo ----------
function vVote() {
	const r = R(), m = r.match || {}, votes = m.votes || {};
	const stages = S.roster.stages || [];
	const team = (u) => { const sl = Object.entries(r.slots || {}).find(([, x]) => x === u); return sl && +sl[0] >= 2 ? "red" : "blue"; };
	const left = Math.max(0, Math.ceil((m.votingAt + VOTE_MS - now()) / 1000));
	const list = occupied(r).sort();
	const card = (sp) => {
		const info = sInfo(sp), vs = list.filter(([, u]) => votes[u] === sp);
		return `<button class="mo-stage ${votes[S.uid] === sp ? "on" : ""}" data-act="vote" data-id="${esc(sp)}" data-testid="stage-${esc(sp.replace(/^stages\/|\.def$/g, ""))}">
		${info.thumb ? `<img src="${esc(info.thumb)}" alt="" loading="lazy">` : `<div class="mo-noimg"></div>`}<b>${esc(info.name)}</b>${info.serie ? `<small class="mo-home" title="Los personajes de esta serie pelean con +1 tier en este mapa">🏠 ${esc(info.serie)}: +1 tier de local</small>` : ""}
		<span class="mo-voters" data-testid="voters-${esc(sp.replace(/^stages\/|\.def$/g, ""))}">${vs.map(([, u]) => `<i class="${team(u)}" title="${esc(r.players[u]?.name || "")}">${esc(r.players[u]?.avatar || "")} ${esc(r.players[u]?.name || "")}</i>`).join("")}</span></button>`;
	};
	const quien = (mapas) => `<span class="mo-voters">${list.filter(([, u]) => mapas.includes(votes[u])).map(([, u]) => `<i class="${team(u)}" title="${esc(r.players[u]?.name || "")}">${esc(r.players[u]?.avatar || "")} ${esc(r.players[u]?.name || "")}</i>`).join("")}</span>`;
	const grid = mapGrid(stages, "vote-mapas", "", card, quien, votes[S.uid]);
	return `<section class="mo-lobby mo-vote" data-testid="vote"><h2>VOTÁ EL MAPA</h2>
	<p class="mo-dim">Se sortea entre los mapas más votados por los jugadores. Si todos votan el mismo, juegan ese. Tiempo: <b id="vote-count" data-testid="vote-count">${left}</b> s</p>
	${grid}
	<div class="mo-picks">${list.map(([s, u]) => `<div class="mo-pick ${+s < 2 ? "blue" : "red"}" data-testid="voted-${s}"><span class="mo-tag">${SLOT_LABEL[s]}</span>${esc(r.players[u]?.name)} — <b>${votes[u] ? esc(sInfo(votes[u]).name) : "votando…"}</b></div>`).join("")}</div></section>`;
}
function vDraw() {
	const r = R(), plan = drawState(r);
	const first = sInfo(plan.cands[0] || r.match.draw.winner);
	const msg = plan.cands.length > 1 ? "Sorteando entre los mapas votados…" : "Todos votaron el mismo mapa.";
	return `<section class="mo-lobby mo-draw" data-testid="draw"><h2>SORTEO DE MAPA</h2>
	<p class="mo-dim">${esc(msg)}</p>
	<div class="mo-reel" id="draw-reel">${first.thumb ? `<img id="draw-img" src="${esc(first.thumb)}" alt="">` : `<img id="draw-img" alt="">`}<b id="draw-name">${esc(first.name)}</b></div>
	<div class="mo-tiles">${plan.cands.map((c) => { const i = sInfo(c); return `<div class="mo-tile" data-s="${esc(c)}">${i.thumb ? `<img src="${esc(i.thumb)}" alt="">` : ""}<small>${esc(i.name)}</small></div>`; }).join("")}</div>
	<p class="mo-draw-res" id="draw-result" data-testid="draw-result" data-done="0">Sorteando…</p></section>`;
}

// ---------- controles (teclas configurables, web/teclas.js) ----------
function vControls() {
	const T = globalThis.__mugenTeclas;
	if (!T) return `<section class="mo-panel narrow"><p>No disponible.</p><button class="mo-btn ghost" data-go="settings">Volver</button></section>`;
	const p = 1, keys = T.get(p);
	const rows = T.ACCIONES.map(([k, label]) => {
		const wait = S.ctlWait === k;
		return `<div class="mo-row mo-keyrow"><span>${esc(label)}</span><button class="mo-key ${wait ? "wait" : ""}" data-act="ctl-pick" data-id="${k}" data-testid="key-${k}">${wait ? "Apretá una tecla…" : esc(T.nombre(keys[k]))}</button></div>`;
	}).join("");
	return `<section class="mo-panel narrow"><h2>Controles</h2>
	<p class="mo-dim">Hacé clic en una acción y apretá la tecla nueva. Se guarda en este navegador. Esc cancela; Esc, Tab y F1–F12 están reservadas.</p>
	${rows}
	<div class="mo-inline"><button class="mo-btn ghost" data-act="ctl-reset" data-testid="ctl-reset">Restaurar teclas</button>
	<button class="mo-btn primary" data-go="settings" data-testid="ctl-done">Listo</button></div></section>`;
}

// ---------- historia: Las Crónicas del Multiverso (lógica pura en story.js; textos en story.json) ----------
// Libro del Multiverso → VIAJAR (portal) → introducción del enemigo → ELEGIR GUERRERO → combate (motor actual, local contra la IA
// o en equipo con un amigo) → PERSONAJE LIBERADO. El progreso vive en users/<uid>/story. Ojo: el combate se juega en el
// navegador, no hay un servidor que lo juzgue; las reglas de Firebase hacen cumplir el orden de las misiones y que un
// personaje solo se libere junto con su combate registrado, pero no pueden comprobar que la pelea fue real.
const HK = "mugen.hist.fight", HINTRO = "mugen.hist.intro";
const H = { page: null, uni: null, key: null, yo: null, res: null, tok: 0 };
S.histMsg = "";
async function cargarHistoria() {
	try {
		const v = (await get(ref(db, `users/${S.uid}/story`))).val() || {};
		S.story = { hechos: v.hechos || {}, libres: v.libres || {}, visitados: v.visitados || {}, aviso: v.aviso || 0, camp: v.camp || {} };
	} catch { S.story = { hechos: {}, libres: {}, visitados: {}, aviso: 0, camp: {} }; }
}
const uniDe = (id) => S.unis.find((u) => u.id === id);
const peleaDe = (u, key) => u.etapas.flatMap((e) => e.peleas).find((p) => p.key === key);
const nLiberados = () => ST.cuantosLiberados(S.roster.chars, S.story.libres);
const tierTxt = (t) => (String(t) === "S" ? "Tier S" : "Tier " + t);
const nombreRival = (p) => (p.eco ? "Eco de " : "") + charName(p.rival);
// stats del tier de la misión, tomados de un personaje real de ese tier (la tabla vive solo en tiers.json)
const statsTier = (t) => S.roster.chars.find((c) => String(c.tier) === String(t)) || {};

async function guardarHistoria(cambios) {
	await update(ref(db, `users/${S.uid}/story`), cambios);
}
async function visitarUniverso(id) {
	if (S.story.visitados[id]) return;
	S.story = { ...S.story, visitados: { ...S.story.visitados, [id]: true } };
	await guardarHistoria({ [`visitados/${id}`]: true }).catch(() => {});
}
function histViajar(id) {
	const u = uniDe(id);
	if (!u) return;
	const p = ST.proximaPelea(u, S.story.hechos);
	if (!p) { toast("Ya liberaste todo este universo."); return; }
	H.uni = id; H.key = p.pelea.key; H.yo = null; H.res = null;
	const tok = ++H.tok;
	S.screen = "histViaje"; render();
	visitarUniverso(id);
	setTimeout(() => { if (H.tok === tok && S.screen === "histViaje") { S.screen = "histIntro"; render(); } }, 2300);
}

function histMarca(u, p) { return { uid: S.uid, uni: u.id, key: p.key, yo: H.yo, winner: -1 }; }
function histPelear(amigoId = null) {
	const u = uniDe(H.uni), p = u && peleaDe(u, H.key), yo = H.yo;
	if (!u || !p || !yo || !ST.puedeJugar(u, p, S.story.hechos) || !permitido(charInfo(yo), p.tier)) return;
	const plan = ST.planPelea(u, p, { stages: S.roster.stages, stageInfo: S.roster.stageInfo || {}, coop: !!amigoId });
	const argv = ST.argvPelea(plan, { yo, amigo: amigoId });
	if (new URLSearchParams(location.search).has("sinmotor")) { window.__mugenHistArgv = argv; toast("Historia: " + argv.join(" ")); return; }
	const marca = histMarca(u, p);
	try { localStorage.setItem(HK, JSON.stringify(marca)); } catch { /* */ }
	if (window.__mugenPreload) window.__mugenPreload({ chars: [yo, plan.rival], stage: plan.mapa });
	window.__mugenOnEngineExit = () => {
		const r = window.__mugenMatchResult;
		marca.winner = r ? r.winner : -1;
		try { localStorage.setItem(HK, JSON.stringify(marca)); } catch { /* */ }
		location.reload();
	};
	$root.innerHTML = "";
	$root.classList.add("gone");
	document.getElementById("credit").style.display = "none";
	window.__mugenStartEngine(argv);
}

// Aplica el resultado de un combate de historia (también el de la sala cooperativa, ver más abajo).
async function histResultado(uniId, key, winner, nroom = null) {
	const u = uniDe(uniId), p = u && peleaDe(u, key);
	if (!u || !p) return;
	H.uni = uniId; H.key = key; H.tok++;
	// con un amigo (nroom) el resultado se muestra dentro de la sala; solo, en su propia pantalla
	const fin = (res) => {
		H.res = { ...res, uniId, key, nroom };
		if (nroom == null) S.screen = "histRes";
		else { try { sessionStorage.setItem(`mugen-stores:${S.roomId}:${nroom}`, JSON.stringify(H.res)); } catch { /* */ } } // la página se recarga: que el resultado no se pierda
	};
	if (winner !== 0) { fin({ tipo: winner === 1 ? "derrota" : "nofin" }); return; }
	const r = ST.resolverVictoria(u, p, S.story, S.roster.chars);
	if (r.rechazado) { fin({ tipo: "rechazado" }); return; }
	if (r.repetido) { fin({ tipo: "repetido" }); return; }
	const cambios = { [`hechos/${p.key}`]: true, [`visitados/${u.id}`]: true };
	if (r.liberado) cambios[`libres/${r.liberado}`] = true;
	try { await guardarHistoria(cambios); }
	catch (e) { S.error = "No se pudo guardar tu progreso: " + humanError(e); fin({ tipo: "error" }); return; }
	S.story = { ...S.story, hechos: r.hechos, libres: r.libres, visitados: r.visitados };
	const msg = ST.mensajeAntiEspiral(S.data, nLiberados(), S.story.aviso);
	if (msg) { S.story = { ...S.story, aviso: msg.indice }; guardarHistoria({ aviso: msg.indice }).catch(() => {}); }
	fin({ tipo: "victoria", liberado: r.liberado, etapaNueva: r.etapaNueva, completo: !!r.universoCompleto, msg });
}
// al volver de una pelea (la página se recarga al terminar el motor)
async function aplicarResultadoHistoria() {
	let raw = null;
	try { raw = localStorage.getItem(HK); localStorage.removeItem(HK); } catch { /* */ }
	if (!raw) return;
	let f; try { f = JSON.parse(raw); } catch { return; }
	if (!f || f.uid !== S.uid) return;
	H.yo = f.yo || null;
	await histResultado(f.uni, f.key, f.winner);
}
// solo pruebas E2E: registra todas las misiones y liberaciones con las mismas escrituras que hace el juego (las reglas de Firebase las validan)
window.__mugenE2E = {
	async desbloquearTodo() {
		const up = {};
		for (const k of ST.claves(S.unis)) up[`hechos/${k}`] = true;
		for (const c of S.roster.chars) if (c.serie && ST.ordenDe(c.tier) > 0) up[`libres/${c.id}`] = true;
		await guardarHistoria(up);
		await cargarHistoria(); render();
	},
};
window.__mugenE2E.coopTerminar = (w) => stoTerminar(w); // solo pruebas: cierra el combate de la misión con un amigo sin motor
window.__mugenHistAplicar = async (w) => { const u = uniDe(H.uni); if (u) { await histResultado(H.uni, H.key, w); render(); } }; // solo pruebas con ?sinmotor

// ----- pantallas -----
const histTierChip = (u, i) => {
	const e = u.etapas[i], hecha = ST.etapaCompleta(e, S.story.hechos), abierta = ST.etapaAbierta(u, i, S.story.hechos);
	return `<li class="${hecha ? "done" : abierta ? "now" : "off"}" data-testid="hist-etapa-${u.id}-${e.tier}" data-i="${i}"><b>${e.tier === "S" ? "S" : "T" + e.tier}</b><span>${hecha ? "✔" : abierta ? "▶" : "\u{1F512}"}</span></li>`;
};
function histPagina(u) {
	const hechos = S.story.hechos, pr = ST.progreso(u, hechos), sig = ST.proximaPelea(u, hechos);
	const chars = u.chars.map(charInfo).filter(Boolean);
	const arcoDe = (c) => (S.data.personajes && S.data.personajes[c.id] && S.data.personajes[c.id].arco) || "";
	const fichas = chars.map((c, n) => {
		const t5 = String(c.tier) === "5", lib = libre(c);
		return `<li class="${lib ? "free" : "cap"}" data-testid="hist-char-${esc(c.id)}">${c.retrato ? `<img src="${esc(c.retrato)}" alt="">` : ""}<b>${n + 1}. ${esc(c.name)}</b>${arcoDe(c) ? `<small class="mo-dim"> · ${esc(arcoDe(c))}</small>` : ""}${tierBadge(c, true)}<em>${lib ? (t5 ? "libre desde el inicio" : "liberado ✔") : "cautivo \u{1F512}"}</em></li>`;
	}).join("");
	const rv = sig && charInfo(sig.pelea.rival), est = sig ? statsTier(sig.pelea.tier) : {};
	const prox = sig ? `<div class="mo-panel mo-next" data-testid="hist-proximo"><h3>Próximo enfrentamiento</h3><div class="mo-next-in">${rv && rv.retrato ? `<img src="${esc(rv.retrato)}" alt="">` : ""}<div><b>${esc(nombreRival(sig.pelea))}</b><br>${tierBadge({ id: "hp-" + u.id, tier: sig.pelea.tier }, true)} <span class="mo-dim">${sig.pelea.eco ? "Eco dimensional de Anti-Spiral" : String(rv && rv.tier) === "5" ? "Abre la etapa siguiente" : "Recompensa: liberarlo"} · vida ${est.vida} · ataque ${est.ataque} · defensa ${est.defensa}</span></div></div></div>`
		: `<div class="mo-panel" data-testid="hist-completo"><h3>Universo liberado</h3><p class="mo-dim">Completaste todas las etapas de ${esc(u.nombre)}.</p></div>`;
	return `<article class="mo-book-page" data-testid="hist-pagina-${u.id}"><h2>${esc(u.nombre)}</h2><p class="mo-dim">${esc(u.desc)}</p>
	<ul class="mo-tierchips">${u.etapas.map((_, i) => histTierChip(u, i)).join("")}</ul>
	<p class="mo-dim" data-testid="hist-prog">Misiones: ${pr.hechas} de ${pr.total}${pr.tierActual ? ` · etapa actual: ${tierTxt(pr.tierActual)}` : " · completo"}</p>
	<h3>Personajes</h3><ul class="mo-cautivos">${fichas}</ul>${prox}
	<button class="mo-btn primary big" data-act="hist-viajar" data-id="${esc(u.id)}" data-testid="hist-viajar" ${sig ? "" : "disabled"}>VIAJAR</button></article>`;
}
function vHistoria() {
	const unis = S.unis;
	if (!unis.length) return `<section class="mo-panel narrow" data-testid="historia"><h2>Historia</h2><p class="mo-dim">Todavía no hay universos cargados.</p><button class="mo-btn ghost" data-go="jugar">Volver</button></section>`;
	let intro = true;
	try { intro = !localStorage.getItem(HINTRO); } catch { /* */ }
	if (!H.page || !uniDe(H.page)) H.page = (unis.find((u) => !ST.progreso(u, S.story.hechos).completo && S.story.visitados[u.id]) || unis[0]).id;
	const u = uniDe(H.page);
	const n = nLiberados(), fin = ST.estadoFinal(S.data, S.roster.chars, n);
	const cfg = S.data.antiEspiral || {};
	const finTxt = fin.estado === "bloqueado" ? `Núcleo del Laberinto: liberá ${fin.faltan} personaje${fin.faltan === 1 ? "" : "s"} más para descubrirlo.` : fin.estado === "pendiente" ? (cfg.pendiente || "Batalla final pendiente.") : "El núcleo del Laberinto está abierto.";
	return `<section class="mo-lobby mo-historia" data-testid="historia"><h2>LAS CRÓNICAS DEL MULTIVERSO</h2>
	${intro ? `<div class="mo-panel mo-story-intro" data-testid="hist-intro-inicial"><p>Anti-Spiral teme a los guerreros que no dejan de crecer. Por eso construyó el <b>Laberinto de las Conciencias</b> y, con el <b>Sello Anti-Espiral</b>, capturó sus mentes: ahora creen que quienes quieren salvarlos son sus enemigos.</p>
	<p>Un viajero encontró dos artefactos capaces de cruzar sus barreras: el <b>Libro del Multiverso</b> y la <b>Máquina del Tiempo Dimensional</b>. Elegí un universo, viajá, y liberá a los guerreros derrotándolos.</p>
	<button class="mo-btn primary" data-act="hist-intro-ok" data-testid="hist-intro-ok">ABRIR EL LIBRO</button></div>` : ""}
	<div class="mo-book"><nav class="mo-book-tabs" data-testid="hist-libro">${unis.map((x) => { const p = ST.progreso(x, S.story.hechos); return `<button class="mo-book-tab ${x.id === H.page ? "on" : ""} ${p.completo ? "done" : ""}" data-act="hist-page" data-id="${esc(x.id)}" data-testid="hist-tab-${esc(x.id)}"><b>${esc(x.nombre)}</b><small>${p.hechas}/${p.total}</small></button>`; }).join("")}</nav>
	${histPagina(u)}</div>
	<div class="mo-panel" data-testid="hist-estado"><span>Guerreros liberados: <b data-testid="hist-liberados">${n}</b></span> · <span class="mo-dim" data-testid="hist-final">${esc(finTxt)}</span></div>
	<button class="mo-btn ghost" data-go="jugar">Volver</button></section>`;
}
function vHistViaje() {
	const u = uniDe(H.uni) || { nombre: "?" };
	return `<section class="mo-portal" data-testid="hist-viaje"><div class="mo-portal-ring"></div><div class="mo-portal-ring r2"></div><div class="mo-portal-core"></div>
	<p class="mo-portal-t">MÁQUINA DEL TIEMPO DIMENSIONAL</p><h2 class="mo-portal-u" data-testid="hist-viaje-universo">${esc(u.nombre.toUpperCase())}</h2>
	<button class="mo-btn small ghost" data-act="hist-saltar" data-testid="hist-saltar">Saltar</button></section>`;
}
function vHistIntro() {
	const u = uniDe(H.uni), p = u && peleaDe(u, H.key);
	if (!u || !p) return vHistoria();
	const t = ST.textoIntro(u, p, S.roster.chars, S.data), rv = charInfo(p.rival);
	return `<section class="mo-panel mo-misionintro" data-testid="hist-intro"><small class="mo-dim">UNIVERSO: ${esc(t.universo)}</small><h2 data-testid="hist-objetivo">OBJETIVO: ${esc(t.objetivo)}</h2>
	<div class="mo-next-in">${rv && rv.retrato ? `<img class="mo-rivalimg ${p.eco ? "eco" : ""}" src="${esc(rv.retrato)}" alt="">` : ""}<div class="mo-narr">${esc(t.cuerpo).split("\n\n").map((x) => `<p>${x}</p>`).join("")}</div></div>
	<p class="mo-recompensa" data-testid="hist-recompensa">RECOMPENSA: ${esc(t.recompensa)}</p>
	<div class="mo-inline"><button class="mo-btn ghost" data-act="hist-libro">Volver al libro</button><button class="mo-btn primary big" data-act="hist-elegir" data-testid="hist-elegir">ELEGIR GUERRERO</button></div></section>`;
}
function vHistGuerrero() {
	const u = uniDe(H.uni), p = u && peleaDe(u, H.key);
	if (!u || !p) return vHistoria();
	if (!permitido(charInfo(H.yo), p.tier)) H.yo = primeroPermitido(p.tier);
	return `<section class="mo-lobby" data-testid="hist-guerrero"><h2>ELEGIR GUERRERO</h2><p class="mo-dim">Objetivo: <b>${esc(nombreRival(p))}</b> (${esc(tierTxt(p.tier))}). Solo podés usar personajes que ya liberaste y de <b>${esc(tierTxt(p.tier))} o menor</b> (contando sus transformaciones): los bloqueados tienen candado y los demasiado fuertes, un cartel de prohibido.</p>
	<div class="mo-selwrap">${rosterGrid(S.roster.chars, H.yo, "hist-pick", "hist-war-", p.tier)}${charCard(charInfo(H.yo) || S.roster.chars[0])}</div>
	<div class="mo-inline"><button class="mo-btn ghost" data-act="hist-intro-volver">Volver</button><button class="mo-btn primary big" data-act="hist-confirmar" data-testid="hist-confirmar" ${H.yo ? "" : "disabled"}>CONFIRMAR GUERRERO</button></div></section>`;
}
function vHistPrep() {
	const u = uniDe(H.uni), p = u && peleaDe(u, H.key);
	if (!u || !p || !H.yo) return vHistoria();
	const t = ST.textoGuerrero(u, p, charInfo(H.yo) || H.yo, S.roster.chars, S.data);
	const plan = ST.planPelea(u, p, { stages: S.roster.stages, stageInfo: S.roster.stageInfo || {} }), info = sInfo(plan.mapa);
	return `<section class="mo-panel mo-misionintro" data-testid="hist-prep"><small class="mo-dim">Guerrero elegido: <b data-testid="hist-guerrero-nombre">${esc(t.guerrero)}</b></small><h2>Objetivo: ${esc(t.objetivo)}</h2>
	<div class="mo-narr">${esc(t.cuerpo).split("\n\n").map((x) => `<p>${x}</p>`).join("")}</div>
	<p class="mo-dim">Mapa: ${esc(info.name)} · IA nivel ${plan.nivel} (${ST.DIFICULTAD[p.tier]}/100)</p>
	<div class="mo-inline"><button class="mo-btn ghost" data-act="hist-elegir">Cambiar guerrero</button>
	<button class="mo-btn primary big" data-act="hist-pelear" data-testid="hist-pelear">PELEAR SOLO</button>
	<button class="mo-btn big" data-act="hist-amigo" data-testid="hist-amigo">INVITAR A UN AMIGO</button></div></section>`;
}
function vHistRes() {
	return histResHtml(H.res, false) || vHistoria();
}
// frase del rival al terminar la misión: agradece y reconoce si ganás, se burla si perdés (varía de forma fija según la misión)
const FRASES_GANA = [
	"Me ganaste de verdad. Gracias por no rendirte: lo recordaré.",
	"Eres más fuerte de lo que pensé. Te reconozco, viajero.",
	"Fue un gran combate. Gracias por liberarme, te lo debo.",
	"Ya no me cabe duda: tienes lo necesario para cerrar la distorsión.",
];
const FRASES_PIERDE = [
	"¿Eso es todo? Vuelve cuando de verdad quieras pelear.",
	"Jajaja, ¿ya te cansaste? Ni calenté.",
	"Qué lástima... esperaba más del viajero.",
	"Perdiste. Entrena un poco y vuelve a intentarlo.",
];
const FRASES_PIERDE_COOP = [
	"¿Viniste con tu amigo y perdieron? Jajaja, ni juntos pueden.",
	"Dos contra uno y aun así perdieron. Qué papelón.",
	"Cuántos vengan, da igual: no me alcanzan. Vuelvan cuando sepan pelear en equipo.",
	"Jajaja, ¡se ayudaron entre ustedes y todo! Sigan intentando.",
];
const FRASES_GANA_COOP = [
	"Ganaron juntos, lo respeto. Gracias por la pelea, a los dos.",
	"Un buen equipo. Los reconozco a ambos, viajeros.",
];
function fraseRival(r, p, coop) {
	if (!p || p.eco || !p.rival) return "";
	const gana = r.tipo === "victoria" ? true : r.tipo === "derrota" ? false : null;
	if (gana === null) return "";
	// frases propias del personaje (en su estilo, desde story.json); si no tiene, las genéricas
	const propias = ((S.data && S.data.personajes && S.data.personajes[p.rival]) || {}).frases || {};
	const mias = gana ? propias.gana : coop ? propias.pierdeCoop : propias.pierde;
	const lista = mias && mias.length ? mias : gana ? (coop ? FRASES_GANA_COOP : FRASES_GANA) : coop ? FRASES_PIERDE_COOP : FRASES_PIERDE;
	let h = 0;
	for (const ch of `${r.key || ""}${r.tipo}`) h = (h * 31 + ch.charCodeAt(0)) >>> 0;
	const c = charInfo(p.rival);
	return `<blockquote class="mo-rival ${gana ? "gana" : "pierde"}" data-testid="hist-rival-frase">${c && c.retrato ? `<img src="${esc(c.retrato)}" alt="">` : ""}<div><b>${esc(charName(p.rival))}</b><p>«${esc(lista[h % lista.length])}»</p></div></blockquote>`;
}
function histResHtml(r, coop) {
	const u = r && uniDe(r.uniId), p = u && peleaDe(u, r.key);
	if (!r || !u || !p) return "";
	const volver = coop ? "" : `<div class="mo-inline"><button class="mo-btn primary big" data-act="hist-libro" data-testid="hist-volver-libro">VOLVER AL LIBRO</button></div>`;
	if (r.tipo === "victoria" && r.liberado) {
		const c = charInfo(r.liberado) || { name: r.liberado };
		return `<section class="mo-panel mo-champ mo-liberado" data-testid="hist-liberado"><div class="mo-unlock" data-testid="hist-unlock" aria-hidden="true"><span class="mo-unlock-ring"></span><span class="mo-unlock-ring r2"></span><span class="mo-unlock-lock">\u{1F512}</span></div><h2>PERSONAJE LIBERADO</h2>
		${c.retrato ? `<img class="mo-unlock-img" src="${esc(c.retrato)}" alt="">` : ""}<h3 class="mo-unlock-name" data-testid="hist-lib-nombre">${esc(c.name)}</h3><p>${esc(u.nombre)} · ${tierBadge(c, true)}</p>
		${fraseRival(r, p, coop)}<p>El Sello Anti-Espiral se rompió y ${esc(c.name)} recuperó el control. Quedó desbloqueado para siempre: ya podés usarlo en Historia, Torneo y online.</p>${antiMsg(r)}${volver}</section>`;
	}
	let cuerpo = "";
	if (r.tipo === "victoria") cuerpo = `<h2>¡VICTORIA!</h2><p>${p.eco ? "El eco se desvaneció." : `${esc(charName(p.rival))} quedó fuera de combate.`}${r.etapaNueva ? ` Se abrió la etapa ${esc(tierTxt(r.etapaNueva))} de ${esc(u.nombre)}.` : ""}${r.completo ? ` ¡${esc(u.nombre)} quedó completamente liberado!` : ""}</p>${antiMsg(r)}`;
	else if (r.tipo === "derrota") cuerpo = `<h2>DERROTA</h2><p>El sello resistió. Podés reintentar con el mismo guerrero u otro.</p>`;
	else if (r.tipo === "rechazado") cuerpo = `<h2>Todavía no llegaste a esta etapa</h2><p class="mo-dim">Para tu cuenta no se registró: completá antes las etapas anteriores de ${esc(u.nombre)} en tu Libro del Multiverso.</p>`;
	else if (r.tipo === "repetido") cuerpo = `<h2>Combate ya registrado</h2><p class="mo-dim">Ese combate ya estaba ganado o todavía no estaba habilitado.</p>`;
	else if (r.tipo === "error") cuerpo = `<h2>No se guardó el progreso</h2><p class="mo-dim">Revisá tu conexión y repetí el combate.</p>`;
	else cuerpo = `<h2>El combate no terminó</h2><p class="mo-dim">Podés volver a empezarlo.</p>`;
	const reintento = coop || r.tipo === "victoria" || r.tipo === "repetido" ? "" : `<button class="mo-btn" data-act="hist-reintentar" data-testid="hist-reintentar">REINTENTAR</button>`;
	return `<section class="mo-panel mo-misionintro" data-testid="hist-res-${esc(r.tipo)}">${cuerpo}${fraseRival(r, p, coop)}${coop ? "" : `<div class="mo-inline">${reintento}<button class="mo-btn primary big" data-act="hist-libro" data-testid="hist-volver-libro">VOLVER AL LIBRO</button></div>`}</section>`;
}
const antiMsg = (r) => (r.msg ? `<div class="mo-antispiral" data-testid="hist-antispiral"><b>${esc(r.msg.titulo)}</b><p>${esc(r.msg.texto)}</p></div>` : "");



// ---------- campañas: una historia por anime (lógica pura en campana.js; datos en campanas.json) ----------
// El tier no decide nada de la historia: manda la obra original. Cada misión nombra a los personajes que participan.
// Si falta alguno, la misión pide instalarlo (no se reemplaza por otro). Las campañas guardan su avance en users/<uid>/story/camp.
const CKEY = "mugen.camp.fight";
const C = { uni: null, ruta: "principal", mision: null, res: null };
const campHechos = () => (S.story && S.story.camp) || {};
const campUniDe = (id) => S.camps && S.camps.unis.find((u) => u.id === id);
const campRutaActual = () => { const u = campUniDe(C.uni); return u && (u.rutas.find((r) => r.id === C.ruta) || u.rutas[0]); };
const campMisionDe = (key) => { const u = campUniDe(String(key).split("__")[0]); if (!u) return null; for (const r of u.rutas) { const m = r.misiones.find((x) => x.key === key); if (m) return { u, r, m }; } return null; };
const campProgreso = () => { const r = campRutaActual(); return r ? CP.progresoRuta(r, campHechos()) : null; };
const campNombre = (id) => { const c = charInfo(id); return c ? c.name : ((S.camps && S.camps.nombres[id] && S.camps.nombres[id].nombre) || id); };
const campEstadoTxt = { hecha: "✔ hecha", lista: "▶ disponible", espera: "\u{1F512} bloqueada", falta: "requiere instalar" };
function campJugar() {
	const f = campMisionDe(C.mision);
	if (!f) return;
	const { u, r, m } = f;
	if (!CP.puedeJugar(r, m, campHechos())) return;
	if (!m.combates || !m.combates.length) { campResultado(m.key, 0); return; }
	const plan = CP.planCombate(m, m.combates[0], { chars: S.roster.chars, stages: S.roster.stages, stageInfo: S.roster.stageInfo || {}, nombreUniverso: u.nombre });
	const argv = CP.argvCombate(plan);
	if (new URLSearchParams(location.search).has("sinmotor")) { window.__mugenCampArgv = argv; toast("Campaña: " + argv.join(" ")); return; }
	const marca = { uid: S.uid, key: m.key, winner: -1 };
	try { localStorage.setItem(CKEY, JSON.stringify(marca)); } catch { /* */ }
	if (window.__mugenPreload) window.__mugenPreload({ chars: [plan.yo, plan.rival], stage: plan.mapa });
	window.__mugenOnEngineExit = () => {
		const res = window.__mugenMatchResult;
		marca.winner = res ? res.winner : -1;
		try { localStorage.setItem(CKEY, JSON.stringify(marca)); } catch { /* */ }
		location.reload();
	};
	$root.innerHTML = "";
	$root.classList.add("gone");
	document.getElementById("credit").style.display = "none";
	window.__mugenStartEngine(argv);
}
async function campResultado(key, winner) {
	const f = campMisionDe(key);
	if (!f) return;
	const { u, r, m } = f;
	C.uni = u.id; C.ruta = r.id; C.mision = key;
	const fin = (res) => { C.res = { ...res, key }; S.screen = "campRes"; };
	if (winner !== 0) { fin({ tipo: winner === 1 ? "derrota" : "nofin" }); return; }
	const rr = CP.resolverMision(r, m, { hechos: campHechos(), libres: S.story.libres }, S.roster.chars);
	if (rr.rechazado) { fin({ tipo: "rechazado" }); return; }
	if (rr.repetido) { fin({ tipo: "repetido" }); return; }
	const cambios = { [`camp/${key}`]: true, [`visitados/${u.id}`]: true };
	for (const id of rr.liberados) cambios[`libres/${id}`] = true;
	try { await guardarHistoria(cambios); }
	catch (e) { S.error = "No se pudo guardar tu progreso: " + humanError(e); fin({ tipo: "error" }); return; }
	S.story = { ...S.story, camp: rr.hechos, libres: rr.libres, visitados: { ...S.story.visitados, [u.id]: true } };
	fin({ tipo: "victoria", liberados: rr.liberados, completa: rr.completa });
}
async function aplicarResultadoCampana() {
	let raw = null;
	try { raw = localStorage.getItem(CKEY); localStorage.removeItem(CKEY); } catch { /* */ }
	if (!raw) return;
	let f; try { f = JSON.parse(raw); } catch { return; }
	if (!f || f.uid !== S.uid) return;
	await campResultado(f.key, f.winner);
}
window.__mugenCampAplicar = async (w) => { if (C.mision) { await campResultado(C.mision, w); render(); } }; // solo pruebas con ?sinmotor

const campDlg = (l) => (l && l.length ? `<ul class="mo-dialogo">${l.map((d) => `<li><b>${esc(d.quien)}:</b> ${esc(d.texto)}</li>`).join("")}</ul>` : "");
function vCampanas() {
	const camps = (S.camps && S.camps.unis) || [];
	const porId = new Map(camps.map((u) => [u.id, u]));
	const lista = [...camps.map((u) => ({ id: u.id, nombre: u.nombre, u })), ...S.unis.filter((x) => !porId.has(x.id)).map((x) => ({ id: x.id, nombre: x.nombre, u: null }))];
	const tarjetas = lista.map((e) => {
		const pr = e.u && e.u.rutas.length ? CP.progresoRuta(e.u.rutas[0], campHechos()) : null;
		const sub = e.u && pr ? `Historia principal: ${pr.hechas} de ${pr.total}${CP.faltantesRuta(e.u.rutas[0], campHechos()).length ? ` · faltan ${CP.faltantesRuta(e.u.rutas[0], campHechos()).length} personajes` : ""}${e.u.rutas.length > 1 ? ` · ${e.u.rutas.length - 1} historia${e.u.rutas.length > 2 ? "s" : ""} secundaria${e.u.rutas.length > 2 ? "s" : ""}` : ""}` : "Campaña en preparación";
		return `<button class="mo-card" data-act="camp-uni" data-id="${esc(e.id)}" data-testid="camp-uni-${esc(e.id)}"><b>${esc(e.nombre)}</b><span>${esc(sub)}</span></button>`;
	}).join("");
	return `<section class="mo-lobby mo-historia" data-testid="campanas"><h2>LIBRO DEL MULTIVERSO</h2>
	<p class="mo-dim">Cada anime tiene su propia historia, en el orden de la obra original. Los personajes que se necesitan los define la historia, no al revés.</p>
	<div class="mo-cards">${tarjetas}</div>
	<div class="mo-inline"><button class="mo-btn" data-go="historia" data-testid="camp-crossover">Campaña crossover: Anti-Spiral</button><button class="mo-btn ghost" data-go="jugar">Volver</button></div></section>`;
}
function vCampUni() {
	const u = campUniDe(C.uni), base = S.unis.find((x) => x.id === C.uni);
	if (!u) {
		if (!base) return vCampanas();
		return `<section class="mo-panel narrow" data-testid="camp-unipagina"><h2>${esc(base.nombre)}</h2><p class="mo-dim">${esc(base.desc || "")}</p><p>La campaña de este universo todavía está en preparación: se escribe a partir de la historia original de la obra. Mientras tanto sus personajes se liberan en la campaña crossover.</p><div class="mo-inline"><button class="mo-btn" data-go="historia">Campaña crossover</button><button class="mo-btn ghost" data-act="camp-libro">Volver</button></div></section>`;
	}
	const r = campRutaActual();
	if (!r) return `<section class="mo-panel narrow"><h2>${esc(u.nombre)}</h2><p>Campaña en preparación.</p><button class="mo-btn ghost" data-act="camp-libro">Volver</button></section>`;
	const hechos = campHechos(), pr = CP.progresoRuta(r, hechos), falt = CP.faltantesRuta(r, hechos);
	const tabs = u.rutas.map((x) => `<button class="mo-btn small ${x.id === r.id ? "primary" : ""}" data-act="camp-ruta" data-id="${esc(x.id)}" data-testid="camp-ruta-${esc(x.id)}">${x.tipo === "principal" ? "HISTORIA PRINCIPAL" : esc(x.titulo)}</button>`).join("");
	let ultCont = null;
	const sagas = r.sagas.map((sg) => {
		const cab = sg.continuidad && sg.continuidad !== ultCont ? `<h3>${esc(sg.continuidad)}</h3>` : "";
		ultCont = sg.continuidad || ultCont;
		const filas = sg.misiones.map((m) => { const e = CP.estadoMision(r, m, hechos);
			return `<li><button class="mo-btn small ${e === "lista" ? "primary" : "ghost"}" data-act="camp-mision" data-id="${esc(m.key)}" data-testid="camp-m-${esc(m.id)}"><b>${esc(m.titulo)}</b> <span class="mo-dim">${esc(m.capitulo || "")} · ${campEstadoTxt[e]}${m.faltan.length ? ": " + esc(m.faltan.map(campNombre).join(", ")) : ""}</span></button></li>`; }).join("");
		return `${cab}<h4>${esc(sg.nombre)}</h4><ul class="mo-camp-misiones">${filas}</ul>`;
	}).join("");
	return `<section class="mo-lobby mo-historia" data-testid="camp-unipagina"><h2>${esc(u.nombre)}</h2><p class="mo-dim">${esc(u.desc)}</p>
	<div class="mo-inline">${tabs}</div>
	<p class="mo-dim" data-testid="camp-prog">Misiones: ${pr.hechas} de ${pr.total}${pr.completa ? " · campaña completa" : pr.pendientes ? ` · ${pr.pendientes} requieren instalar personajes` : ""}</p>
	${falt.length ? `<div class="mo-panel mo-faltan" data-testid="camp-faltan"><h3>Personajes que faltan para continuar y terminar esta historia</h3><ul>${falt.map((id) => `<li data-testid="camp-falta-${esc(id)}"><b>${esc(campNombre(id))}</b> <span class="mo-dim">· ${r.misiones.filter((m) => !hechos[m.key] && m.faltan.includes(id)).length} misión(es)</span></li>`).join("")}</ul><p class="mo-dim">Al instalarlos, sus misiones se habilitan solas.</p></div>` : ""}
	${pr.siguiente ? `<button class="mo-btn primary big" data-act="camp-seguir" data-testid="camp-seguir">${pr.hechas ? "SEGUIR LA HISTORIA" : "EMPEZAR"}</button>` : ""}
	${sagas}${u.fuentes.length ? `<p class="mo-dim"><small>Fuentes: ${esc(u.fuentes.join(" · "))}</small></p>` : ""}
	<button class="mo-btn ghost" data-act="camp-libro">Volver</button></section>`;
}
function vCampMision() {
	const f = campMisionDe(C.mision);
	if (!f) return vCampanas();
	const { u, r, m } = f, hechos = campHechos(), e = CP.estadoMision(r, m, hechos), hecha = e === "hecha";
	const c0 = m.combates && m.combates[0];
	const nombres = (l) => (l || []).map(campNombre).join(", ");
	const motivo = e === "falta" ? `<div class="mo-panel" data-testid="camp-falta"><b>Requiere instalar:</b> ${esc(m.faltan.map(campNombre).join(", "))}. No se reemplaza por otro personaje.</div>`
		: e === "espera" ? `<div class="mo-panel mo-dim">Antes hay que completar la misión anterior.</div>` : "";
	const btn = e === "lista" ? `<button class="mo-btn primary big" data-act="camp-jugar" data-testid="camp-jugar">${c0 ? "PELEAR" : "CONTINUAR"}</button>` : "";
	return `<section class="mo-panel mo-misionintro" data-testid="camp-mision"><small class="mo-dim">${esc(u.nombre)} · ${esc(m.saga)}</small><h2>${esc(m.titulo)}</h2><p class="mo-dim">${esc(m.capitulo || "")}</p>
	<p>${esc(m.contexto)}</p>
	${c0 ? `<p><b>${esc(nombres([c0.yo]))}</b> contra <b>${esc(nombres([c0.rival]))}</b>${c0.aliado ? ` <span class="mo-dim">(con ${esc(campNombre(c0.aliado))} en la escena)</span>` : ""}. El protagonista lo define la historia.</p>` : ""}
	${campDlg(m.dialogoPrevio)}${m.nota ? `<p class="mo-dim"><small>${esc(m.nota)}</small></p>` : ""}${motivo}
	${hecha ? `${campDlg(m.dialogoPost)}<p><b>Resultado:</b> ${esc(m.resultado || "")}</p><p>${esc(m.consecuencias || "")}</p>` : ""}
	<div class="mo-inline">${btn}<button class="mo-btn ghost" data-act="camp-volver">Volver</button></div></section>`;
}
function vCampRes() {
	const res = C.res, f = res && campMisionDe(res.key);
	if (!f) return vCampanas();
	const { m } = f;
	const volver = `<button class="mo-btn primary big" data-act="camp-seguir" data-testid="camp-res-seguir">SEGUIR LA HISTORIA</button><button class="mo-btn ghost" data-act="camp-volver">Volver a la lista</button>`;
	if (res.tipo === "victoria") {
		const libs = (res.liberados || []).map((id) => `<li data-testid="camp-lib-${esc(id)}">${esc(campNombre(id))}</li>`).join("");
		return `<section class="mo-panel mo-misionintro" data-testid="camp-res-victoria"><h2>${m.combates && m.combates.length ? "¡VICTORIA!" : "MISIÓN COMPLETADA"}</h2>${campDlg(m.dialogoPost)}<p><b>Resultado:</b> ${esc(m.resultado || "")}</p><p>${esc(m.consecuencias || "")}</p>${libs ? `<h3>Personajes liberados</h3><ul>${libs}</ul>` : ""}${res.completa ? "<p><b>¡Campaña completa!</b></p>" : ""}<div class="mo-inline">${volver}</div></section>`;
	}
	const txt = res.tipo === "derrota" ? "DERROTA" : res.tipo === "rechazado" ? "Todavía no llegaste a esta misión" : res.tipo === "repetido" ? "Misión ya registrada" : res.tipo === "error" ? "No se guardó el progreso" : "El combate no terminó";
	return `<section class="mo-panel mo-misionintro" data-testid="camp-res-${esc(res.tipo)}"><h2>${txt}</h2><div class="mo-inline"><button class="mo-btn primary" data-act="camp-jugar">REINTENTAR</button><button class="mo-btn ghost" data-act="camp-volver">Volver a la lista</button></div></section>`;
}

// ----- misión con un amigo (sala marcada `story`; el anfitrión guarda la misión en rooms/<id>/sto) -----
const HC_CHAR = "mugen.hist.coopchar";
function stoInfo(r) {
	if (!r || !r.story || !r.sto) return null;
	const u = uniDe(r.sto.uni), p = u && peleaDe(u, r.sto.key);
	if (!p) return null;
	return { u, p, plan: ST.planPelea(u, p, { stages: S.roster.stages, stageInfo: S.roster.stageInfo || {}, coop: true }) };
}
// guerrero de este jugador en la sala: el que eligió, el último que usó o el primero que tiene libre
function hcChar(tier) {
	let c = H.co;
	if (!permitido(charInfo(c), tier)) { try { c = localStorage.getItem(HC_CHAR); } catch { c = null; } }
	if (!permitido(charInfo(c), tier)) c = H.yo && permitido(charInfo(H.yo), tier) ? H.yo : primeroPermitido(tier);
	H.co = c;
	return c;
}
async function histCoopCrear() {
	const u = uniDe(H.uni), p = u && peleaDe(u, H.key);
	if (!u || !p || !ST.puedeJugar(u, p, S.story.hechos)) fail("Esa misión todavía no está disponible.");
	if (S.roomId) fail("Ya estás en una sala: salí de ella para invitar a un amigo a la misión.");
	if (S.tnId && S.tn && S.tn.estado === "espera") fail("Salí del torneo antes de crear una misión con un amigo.");
	if (H.yo && permitido(charInfo(H.yo), p.tier)) { H.co = H.yo; try { localStorage.setItem(HC_CHAR, H.yo); } catch { /* */ } }
	await createRoom("1v1", { story: true });
	await set(ref(db, `rooms/${S.roomId}/sto`), { uni: H.uni, key: H.key, n: 0 });
}
// Misiones que el anfitrión puede elegir sin cerrar la sala: la próxima sin ganar de cada universo (la actual, si no se ganó, también).
function stoOpciones(r) {
	const out = [];
	for (const u of S.unis) {
		const pr = ST.proximaPelea(u, S.story.hechos);
		if (!pr || !ST.puedeJugar(u, pr.pelea, S.story.hechos)) continue;
		out.push({ u, p: pr.pelea, actual: !!(r.sto && r.sto.uni === u.id && r.sto.key === pr.pelea.key) });
	}
	return out;
}
async function stoElegir(uniId, key) {
	const r = R(), u = uniDe(uniId), p = u && peleaDe(u, key);
	if (!r || !isHost() || !p || !ST.puedeJugar(u, p, S.story.hechos)) fail("Esa misión todavía no está disponible.");
	if (r.status !== "lobby") fail("Esperá a que termine el combate para elegir otra misión.");
	await set(ref(db, `rooms/${S.roomId}/sto`), { uni: uniId, key, n: (r.sto && r.sto.n) || 0 });
	H.res = null;
}
async function stoTerminar(w) {
	const n = ((R() && R().sto && R().sto.n) || 0) + 1;
	await backToLobby({ "sto/res": w === 0 ? "v" : w === 1 ? "d" : "n", "sto/n": n });
}
// automatismos entre combates: listo, personaje y votación del mapa de la misión; el anfitrión registra el resultado
function stoAuto(r) {
	if (!r || !r.story || !me()) return;
	const info = stoInfo(r);
	if (!info) return;
	if (r.sto.res && r.sto.n > 0) { // los dos guardan la misión en su propia cuenta
		const k = `mugen-sto:${S.roomId}`;
		let visto = 0; try { visto = +sessionStorage.getItem(k) || 0; } catch { /* */ }
		if (r.sto.n > visto && !S._stoProc) {
			try { sessionStorage.setItem(k, String(r.sto.n)); } catch { /* */ }
			S._stoProc = true;
			histResultado(r.sto.uni, r.sto.key, r.sto.res === "v" ? 0 : r.sto.res === "d" ? 1 : -1, r.sto.n).finally(() => { S._stoProc = false; render(); });
		}
	}
	const ch = hcChar(info.p.tier);
	if (!ch) return;
	if (r.status === "lobby") {
		if (!me().ready && !S._arReady) { S._arReady = true; setReady(true).catch(() => {}).finally(() => { S._arReady = false; }); }
	} else if (r.status === "select") {
		const m = r.match || {};
		if (!(m.picks && m.picks[S.uid]) && !S._arPick) { S._arPick = true; pick(ch).catch(() => {}).finally(() => { S._arPick = false; }); }
		const todos = occupied(r).every(([, u]) => m.picks && m.picks[u]);
		if (isHost() && todos && !m.votingAt && !S._arVote) { S._arVote = true; startVoting().catch(() => {}).finally(() => { S._arVote = false; }); }
		if (m.votingAt && !m.draw && !(m.votes && m.votes[S.uid]) && !S._arVotando) { S._arVotando = true; vote(info.plan.mapa).catch(() => {}).finally(() => { S._arVotando = false; }); }
	}
}
function vHistSala() {
	const r = R();
	if (!r) return vLoading();
	const info = stoInfo(r), host = isHost(), jug = occupied(r).sort();
	if (!info) return `<section class="mo-panel narrow" data-testid="hist-sala"><h2>Misión con un amigo</h2><p class="mo-dim">Preparando la misión…</p><button class="mo-btn ghost" data-act="leave" data-testid="leave">Salir</button></section>`;
	const { u, p, plan } = info, t = ST.textoIntro(u, p, S.roster.chars, S.data), rv = charInfo(p.rival), probs = startProblems(r);
	const hecha = !!(host && S.story.hechos[p.key]);
	const fila = ([s, uid]) => { const pl = r.players[uid] || { name: "…" }; return `<div class="mo-slot ${pl.ready ? "ready" : ""} ${pl.online ? "" : "offline"} ${uid === S.uid ? "mine" : ""}" data-testid="hist-jug-${s}"><span class="mo-av big">${esc(pl.avatar || "")}</span><div class="mo-pname"><b>${esc(pl.name)}</b>${r.host === uid ? `<i class="mo-crown">ANFITRIÓN</i>` : ""}<small><span class="mo-dot ${pl.online ? "on" : ""}"></span>${pl.online ? "conectado" : "desconectado"}${pl.version !== r.version ? " · otra versión" : ""}</small></div><span class="mo-state">${pl.ready ? "LISTO" : "…"}</span></div>`; };
	let acciones;
	if (r.status === "select") acciones = `<span class="mo-dim" data-testid="hist-preparando"><span class="mo-spin small"></span> Preparando el combate…</span>`;
	else if (host) acciones = `<button class="mo-btn primary big" data-act="start" data-testid="hist-combatir" ${probs.length || hecha ? "disabled" : ""}>COMBATIR</button>${hecha ? `<p class="mo-dim center">Esta misión ya está cumplida: elegí otra misión más abajo (el grupo sigue en la sala).</p>` : probs.length ? `<p class="mo-dim center" data-testid="start-blockers">${esc(probs[0])}</p>` : ""}`;
	else acciones = `<span class="mo-dim" data-testid="hist-espera">Esperando que el anfitrión inicie el combate…</span>`;
	let res = "";
	if (r.sto.res && r.sto.n > 0) {
		const base = r.sto.res === "v" ? "¡Ganaron la misión!" : r.sto.res === "d" ? "Perdieron: pueden reintentar." : "El combate no terminó: pueden reintentarlo.";
		res = `<div class="mo-wip ok" data-testid="hist-sala-res">${esc(base)}</div>`;
		if (!(H.res && H.res.nroom === r.sto.n)) { try { const g = sessionStorage.getItem(`mugen-stores:${S.roomId}:${r.sto.n}`); if (g) H.res = JSON.parse(g); } catch { /* */ } }
		if (H.res && H.res.nroom === r.sto.n) res += histResHtml(H.res, true);
	}
	const me_ = hcChar(p.tier);
	let otras = "";
	if (r.status === "lobby") {
		const ops = stoOpciones(r);
		otras = host
			? `<div class="mo-panel" data-testid="hist-otra"><h3>${r.sto.res ? "Elegir otra misión" : "Cambiar de misión"}</h3><p class="mo-dim">La sala sigue abierta: elegí la próxima misión sin que se cierre el grupo.</p>
			<div class="mo-otras">${ops.map((o) => `<button class="mo-btn small ${o.actual ? "primary" : "ghost"}" data-act="sto-elegir" data-id="${esc(o.u.id)}|${esc(o.p.key)}" data-testid="hist-otra-${esc(o.u.id)}">${esc(o.u.nombre)} · vs ${esc(charName(o.p.rival))} · ${esc(tierTxt(o.p.tier))}${o.actual ? " (actual)" : ""}</button>`).join("") || `<span class="mo-dim">No quedan misiones disponibles.</span>`}</div></div>`
			: (r.sto.res ? `<p class="mo-dim center" data-testid="hist-otra-espera">El anfitrión puede elegir otra misión: el grupo sigue en la sala.</p>` : "");
	}
	return `<section class="mo-lobby mo-arcade" data-testid="hist-sala"><div class="mo-lobbyhead"><div><small>MISIÓN CON UN AMIGO · ${esc(u.nombre.toUpperCase())}</small><h2 class="mo-code" data-testid="room-code">${esc(r.code)}</h2></div>
	<div class="mo-share"><button class="mo-btn small" data-act="copy" data-text="${esc(r.code)}">Copiar código</button><button class="mo-btn small" data-act="copy" data-text="${esc(shareLink(r.code))}">Copiar link</button>
	${navigator.share ? `<button class="mo-btn small" data-act="share">Compartir</button>` : ""}<button class="mo-btn small" data-go="friends" data-testid="hist-invitar">Invitar amigos</button></div></div>
	<div class="mo-panel mo-next" data-testid="hist-sala-mision"><h3>${esc(t.objetivo)}</h3><div class="mo-next-in">${rv && rv.retrato ? `<img src="${esc(rv.retrato)}" alt="">` : ""}<div>${tierBadge({ id: "hs-" + p.key, tier: p.tier }, true)} <span class="mo-dim">Los dos juntos contra un enemigo · IA nivel ${plan.nivel} · Mapa: ${esc(sInfo(plan.mapa).name)}</span><br><span class="mo-recompensa">RECOMPENSA: ${esc(t.recompensa)}</span></div></div></div>
	<div class="mo-arc-jug">${jug.map(fila).join("")}</div>${res}${otras}
	<h3>Tu guerrero</h3><div class="mo-selwrap">${rosterGrid(S.roster.chars, me_, "hco-pick", "hco-char-", p.tier)}${charCard(charInfo(me_))}</div>
	<div class="mo-lobbyfoot"><button class="mo-btn ghost" data-act="leave" data-testid="leave">Salir de la misión</button>${acciones}</div></section>`;
}

// ---------- eventos ----------
$root.addEventListener("click", (e) => {
	const go = e.target.closest("[data-go]");
	if (go) { S.error = ""; S.screen = go.dataset.go === "lobby" && S.room ? salaView(S.room) : go.dataset.go === "tn" ? (S.tduel ? "tnDuelo" : tnScreen()) : go.dataset.go; render(); return; }
	const b = e.target.closest("[data-act], [data-av]");
	if (!b || b.disabled) return;
	if (b.dataset.av) { S._av = b.dataset.av; document.querySelectorAll(".mo-avpick").forEach((x) => x.classList.toggle("on", x === b)); return; }
	const id = b.dataset.id;
	const acts = {
		"save-profile": () => { const name = document.getElementById("pf-name").value; guard(async () => { await saveProfile(name, S._av || S.profile?.avatar || AVATARS[0]); S.screen = S.roomId ? "lobby" : "menu"; if (S.pendingCode) { const c = S.pendingCode; S.pendingCode = null; history.replaceState(null, "", location.pathname); await joinByCode(c); } }); },
		create: () => guard(() => createRoom(b.dataset.mode)),
		join: () => { const v = document.getElementById("join-code").value; guard(() => joinByCode(v)); },
		leave: () => guard(leaveRoom),
		ready: () => guard(() => setReady(!me().ready)),
		mode: () => guard(() => setMode(b.dataset.mode)),
		move: () => guard(() => moveTo(b.dataset.slot)),
		kick: () => guard(() => kick(id)),
		"make-host": () => guard(() => set(ref(db, `rooms/${S.roomId}/host`), id)),
		start: () => guard(startMatch),
		pick: () => { S.grpOpen = null; guard(() => pick(id)); },
		locked: () => toast(ST.MENSAJE_BLOQUEO),
		"camp-uni": () => { C.uni = id; C.ruta = "principal"; S.screen = "campUni"; render(); },
		"camp-ruta": () => { C.ruta = id; render(); },
		"camp-mision": () => { C.mision = id; S.screen = "campMision"; render(); },
		"camp-jugar": () => campJugar(),
		"camp-seguir": () => { const p = campProgreso(); const m = p && p.siguiente; if (m) { C.mision = m.key; S.screen = "campMision"; } else S.screen = "campUni"; render(); },
		"camp-volver": () => { S.screen = "campUni"; render(); },
		"camp-libro": () => { S.screen = "campanas"; render(); },
		"hist-intro-ok": () => { try { localStorage.setItem(HINTRO, "1"); } catch { /* */ } render(); },
		"hist-page": () => { H.page = id; render(); },
		"hist-viajar": () => histViajar(id),
		"hist-saltar": () => { H.tok++; S.screen = "histIntro"; render(); },
		"hist-libro": () => { S.screen = "historia"; render(); },
		"hist-elegir": () => { S.screen = "histGuerrero"; render(); },
		"hist-intro-volver": () => { S.screen = "histIntro"; render(); },
		"hist-pick": () => { S.grpOpen = null; H.yo = id; render(); },
		"fuerte": () => toast("Demasiado fuerte para este rival, contando sus transformaciones: elegí un personaje de su mismo tier o menor."),
		"hist-confirmar": () => { const u_ = uniDe(H.uni), p_ = u_ && peleaDe(u_, H.key); if (H.yo && p_ && permitido(charInfo(H.yo), p_.tier)) { S.screen = "histPrep"; render(); } },
		"hist-pelear": () => histPelear(),
		"hist-amigo": () => guard(histCoopCrear),
		"sto-elegir": () => { const [uni, key] = String(id).split("|"); guard(() => stoElegir(uni, key)); },
		"hco-pick": () => { S.grpOpen = null; H.co = id; try { localStorage.setItem(HC_CHAR, id); } catch { /* */ } render(); },
		"hist-reintentar": () => { S.screen = H.yo ? "histPrep" : "histGuerrero"; render(); },
		pag: () => { const [k, n] = String(id).split(":"); S.pag = S.pag || {}; S.pag[k] = +n || 0; render(); },
		"grp-open": () => { S.grpOpen = id; render(); },
		"grp-close": () => { S.grpOpen = null; render(); },
		"map-open": () => { S.mapSerie = id; render(); },
		"map-close": () => { S.mapSerie = null; render(); },
		"pr-step": () => { PR.step = id; render(); },
		"pr-pick": () => { S.grpOpen = null; PR[PR.step] = id; if (PR.step === "me") PR.step = "rival"; render(); },
		"pr-lvl": () => { PR.mode = "cpu"; PR.lvl = +id; render(); },
		"pr-dummy": () => { PR.mode = "dummy"; render(); },
		"pr-stage": () => { PR.stage = id; render(); },
		"pr-start": () => startPractice(),
		"ar-pick": () => { S.grpOpen = null; arElegir(id); render(); },
		"ar-solo": () => arSoloNuevo(),
		"ar-coop": () => guard(arCoopCrear),
		"ar-open": () => { S.arMsg = ""; S.screen = "arcSolo"; render(); },
		"ar-abandon": () => { S.ar = null; arSave(null); S.arMsg = ""; S.screen = "arcade"; render(); },
		"ar-fight": () => arSoloPelear(),
		"ar-room-start": () => guard(arCoopComenzar),
		"tr-size": () => { TS.size = +id; render(); },
		"tr-new": () => { S.screen = "torneoSel"; render(); },
		"tr-pick": () => { S.grpOpen = null; TS.me = id; render(); },
		"tr-create": () => {
			S.tr = TR.crearTorneo({ chars: S.roster.chars, jugadorId: TS.me, size: TS.size });
			saveTr(S.tr); S.trMsg = ""; S.screen = "cuadro"; render();
		},
		"tr-open": () => { S.trMsg = ""; S.screen = "cuadro"; render(); },
		"tr-abandon": () => { S.tr = null; saveTr(null); S.trMsg = ""; S.screen = "torneo"; render(); },
		"tr-again": () => { S.tr = null; saveTr(null); S.trMsg = ""; S.screen = "torneoSel"; render(); },
		"tr-fight": () => startTorneoFight(),
		"tn-new": () => guard(crearTorneoAmigos),
		"tn-join": () => { const v = document.getElementById("tn-join-code").value; guard(() => unirseTorneo(v)); },
		"tn-size-new": () => { TN.size = +id; render(); },
		"tn-size": () => guard(() => tnTamano(+id)),
		"tn-pick": () => { S.grpOpen = null; guard(() => tnElegirPersonaje(id)); },
		"tn-kick": () => guard(() => tnExpulsar(id)),
		"tn-invite": () => guard(() => tnInvitar(id)),
		"tn-start": () => guard(tnIniciar),
		"tn-fight": () => tnPelear(),
		"tn-leave": () => guard(salirTorneo),
		"tn-win": () => { const [k, w] = id.split(":"); guard(() => set(ref(db, `torneos/${S.tnId}/res/${k}`), { w: +w, by: S.uid })); },
		"tn-duelo-cancel": () => guard(tnCancelarDuelo),
		fight: () => guard(startVoting),
		vote: () => guard(() => vote(id)),
		"back-lobby": () => guard(backToLobby),
		"friend-add": () => { const v = document.getElementById("friend-code").value; guard(async () => { await sendRequest(v); const el = document.getElementById("friend-code"); if (el) el.value = ""; }); },
		"req-accept": () => guard(() => acceptRequest(id)),
		"req-reject": () => guard(() => rejectRequest(id)),
		"friend-remove": () => guard(() => removeFriend(id)),
		invite: () => guard(() => invite(id)),
		"inv-accept": () => guard(() => acceptInvite(id)),
		"inv-reject": () => guard(() => rejectInvite(id)),
		"link-google": () => guard(linkGoogle),
		"link-go": () => guard(linkEntrar),
		"link-cancel": () => { linkCancelar(); },
		"ctl-pick": () => { S.ctlWait = S.ctlWait === id ? null : id; render(); },
		"ctl-reset": () => { globalThis.__mugenTeclas.reset(1); S.ctlWait = null; toast("Teclas restauradas."); render(); },
		copy: () => navigator.clipboard.writeText(b.dataset.text).then(() => toast("Copiado."), () => toast(b.dataset.text)),
		share: () => navigator.share({ title: "Shonen Rivals", text: `Unite a mi sala ${R().code}`, url: shareLink(R().code) }).catch(() => {}),
	};
	if (acts[b.dataset.act]) acts[b.dataset.act]();
});
// Captura de la tecla nueva (fase de captura: que no la use nadie más)
window.addEventListener("keydown", (e) => {
	if (S.screen !== "controls" || !S.ctlWait) return;
	e.preventDefault(); e.stopPropagation();
	const T = globalThis.__mugenTeclas;
	if (e.code === "Escape") { S.ctlWait = null; render(); return; }
	if (T.RESERVADAS.test(e.code)) { toast("Esa tecla está reservada."); return; }
	T.set(1, S.ctlWait, e.code);
	S.ctlWait = null; render();
}, true);
$root.addEventListener("keydown", (e) => {
	if (e.key !== "Enter") return;
	if (e.target.id === "join-code") $root.querySelector('[data-act="join"]').click();
	if (e.target.id === "tn-join-code") $root.querySelector('[data-act="tn-join"]').click();
	if (e.target.id === "friend-code") $root.querySelector('[data-act="friend-add"]').click();
	if (e.target.id === "pf-name") $root.querySelector('[data-act="save-profile"]').click();
});

init().catch((e) => { S.error = humanError(e); render(); });
