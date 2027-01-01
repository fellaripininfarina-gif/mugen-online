// SHONEN RIVALS — interfaz del juego: torneos simulados (IA contra IA) y ranking global de personajes.
// Los combates los pelea el motor solo (se pueden ver) o se simulan rápido; nadie controla a un personaje.
import { noticias } from "./noticias.js";
import * as AR from "./arcade.js";
import * as SU from "./super.js";
import * as RG from "./regional.js";
import * as LG from "./liga.js";
import * as NV from "./niveles.js";
import * as EN from "./entreno.js";
import { sinQuitados } from "./quitados.js";
import { capitanDe } from "./capitanes.js";
import * as MU from "./mundial.js";
import { agrupar } from "./grupos.js";
import { firebaseConfig, SDK } from "./firebase-config.js";
import * as CA from "./campeonato.js";
import * as RK from "./ranking.js";
import * as CL from "./clasicos.js";
import { dialogo, mezcla } from "./dialogos.js";
import * as PD from "./poder.js";
import "./actualizacion.js";
import * as ET from "./etiquetas.js";
import { mostrarCambios } from "./cambios.js";
import { animarSorteo } from "./sorteo.js";
import { animarCombate, animarEquipos } from "./combate.js";
import * as DUO from "./duo.js";
import { parchar } from "./parche.js";
import { animarCeremonia } from "./ceremonia.js";

const [{ initializeApp }, A, D] = await Promise.all([
	import(`${SDK}/firebase-app.js`),
	import(`${SDK}/firebase-auth.js`),
	import(`${SDK}/firebase-database.js`),
]);
const { getAuth, initializeAuth, signInAnonymously, onAuthStateChanged, browserPopupRedirectResolver, setPersistence, browserLocalPersistence, inMemoryPersistence, GoogleAuthProvider, linkWithPopup, signInWithPopup, signInWithCredential } = A;
const { getDatabase, ref, get, set, update, query, orderByChild, limitToLast, serverTimestamp, increment, runTransaction, onValue } = D;

// ?motor=1: la página solo presta el motor (la usa gimnasio.html para pelear adentro de un recuadro)
if (new URLSearchParams(location.search).has("motor")) await new Promise(() => {});

const app = initializeApp(firebaseConfig);
// ?invitado=1: sesión temporal independiente (para probar con otro perfil en una misma PC)
const TEMP_SESSION = new URLSearchParams(location.search).has("invitado");
const SIN_MOTOR = new URLSearchParams(location.search).has("sinmotor"); // pruebas: no arranca el motor
const SIN_SUBIR = new URLSearchParams(location.search).has("nosubir"); // pruebas: no escribe en el ranking global
const auth = TEMP_SESSION ? initializeAuth(app, { persistence: inMemoryPersistence, popupRedirectResolver: browserPopupRedirectResolver }) : getAuth(app);
const db = getDatabase(app);
const $root = document.getElementById("lobby-root");
// El invitado a una liga de a dos tiene su propio ranking, torneos y campeones (pedido del usuario): van bajo mundos/<uid>.
const ruta = (p) => (S.profile?.mundo ? `mundos/${S.uid}${p ? "/" + p : ""}` : p);
const rref = (p) => (p || S.profile?.mundo ? ref(db, ruta(p)) : ref(db));

const AVATARS = ["🔥", "⚡", "🌀", "🐉", "🦊", "🗡️", "👊", "🌙", "💀", "🛡️", "🎯", "🌪️"];
const KEY_TORNEO = "mugen-torneo-sim";
const KEY_PELEA = "mugen-torneo-sim-pelea";
const KEY_PELEA_DUO = "mugen-liga-duo-pelea";
const KEY_ENTRAR = "mugen-entrar-google";
const NIVEL_IA = 8; // el máximo de MUGEN; los dos pelean con la misma IA; la vida es igual para todos; cada tier suma 5 de ataque y defensa, y jugar de local sube un tier y suma +10
const ESPERA_AUTO = 6; // segundos entre un combate y el siguiente en "ver todos seguidos"
const ESPERA_RAPIDA = 3; // lo mismo al simular: da tiempo a leer el resultado o parar
const TIEMPO_ROUND = 180; // tope por round (segundos de juego): si algo se traba, gana el de más vida
const VELOCIDAD_SIMULAR = 8; // "simular" = la pelea real del motor, 8 veces más rápida y sin sonido

const S = {
	uid: null, profile: null, version: "dev", roster: { chars: [], stages: [] },
	screen: "loading", toast: null, busy: false, error: "",
	t: null, tab: "grupos", auto: 0, ranking: null, ultimos: null, rkError: "", rkTab: "personajes", oro: null,
};
window.__mugenLobby = S; // para pruebas E2E

// ---------- utilidades ----------
const esc = (s) => String(s ?? "").replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" }[c]));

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
	if (/PERMISSION_DENIED|permission/i.test(m)) return "El servidor rechazó la acción. Probá de nuevo.";
	if (/network|offline|disconnected/i.test(m)) return "Sin conexión con el servidor.";
	return e && e.userMsg ? e.userMsg : m;
}
const fail = (msg) => { const e = new Error(msg); e.userMsg = msg; throw e; };
const charDe = (id) => S.roster.chars.find((c) => c.id === id);
// una clave de la Liga puede traer la versión (`goku--gokussj`)
const porClave = (k) => { const [base, v] = String(k).split("--"); return (v && S.roster.chars.find((c) => String(c.id).toLowerCase() === v)) || S.roster.chars.find((c) => RK.clave(c) === base); };
// Un torneo guardado conserva los datos de cuando se sorteó: se actualizan tier y estadísticas con los de ahora.
const ponerAlDia = (t) => {
	const limpio = t && S.roster.chars.length ? sinQuitados(t, S.roster.chars) : t;
	if (limpio !== t) { for (const k of Object.keys(t)) delete t[k]; Object.assign(t, limpio); }
	if (S.roster.chars.length) CA.reemplazarQuitados(t, S.roster.chars); // se quitó un personaje del juego
	for (const p of (t && t.part) || []) {
		let c = charDe(p.id);
		if (!c && p.clave && (c = porClave(p.clave))) Object.assign(p, { id: c.id, nombre: c.name }); // se sacó esa versión: pelea otra del mismo personaje
		if (c) { Object.assign(p, { tier: c.tier ?? null, z: !!c.z, aj: c.ajuste || 0, vida: c.vida, ataque: c.ataque, defensa: c.defensa }); if (p.pena) CA.cansar(p, p.pena); }
	}
	return t;
};

// ---------- arranque ----------
async function init() {
	render();
	try { S.version = (await (await fetch("version.txt", { cache: "no-store" })).text()).trim() || "dev"; } catch { /* local */ }
	try { S.roster = await (await fetch("roster.json", { cache: "no-store" })).json(); } catch { S.roster = { chars: [], stages: ["stages/stage0-720.def"] }; }
	LG.registrarZ(S.roster.chars.filter((c) => c.z).map((c) => c.id));
	if (!TEMP_SESSION) await setPersistence(auth, browserLocalPersistence).catch(() => {});
	onAuthStateChanged(auth, async (user) => {
		if (!user) { await signInAnonymously(auth).catch((e) => { S.error = humanError(e); render(); }); return; }
		S.uid = user.uid;
		try { S.profile = (await get(ref(db, `users/${user.uid}`))).val(); } catch (e) { S.error = humanError(e); }
		const quise = sessionStorage.getItem(KEY_ENTRAR);
		if (quise) {
			sessionStorage.removeItem(KEY_ENTRAR);
			S.cuentaMsg = quise !== user.uid ? "El navegador no guardó el ingreso con Google. Probá en Chrome normal (sin incógnito) y con las cookies permitidas."
				: S.profile ? "✔ Entraste a tu cuenta de Google." : "Entraste con Google. Esa cuenta todavía no tenía nombre: elegilo una sola vez y queda guardada.";
		}
		if (!S.profile) { S.screen = "profile"; render(); return; }
		await restaurar();
		S.t = CA.revisarDesempates(ponerAlDia(CA.sinClubPropio(cargarTorneo())));
		borrarTerminado();
		if (S.t) S.tab = pestana();
		S.screen = "menu";
		entrarPorLink();
		seguirAmigos();
		aplicarResultadoMotor(); // si volvemos de un combate visto en el motor, registra el resultado
		render();
		autoSiguiente();
		if (S.t && S.t.fase === "fin" && !S.t.enviado) subirRanking(); // si la página se recargó antes de sumar los puntos
	});
}

// ---------- cuenta: guardarla con Google (pedido del usuario: no perder ningún dato) ----------
// Sin Google la cuenta vive solo en este navegador. Vincularla NO cambia la cuenta: conserva nombre, ranking y amigos.
const conGoogle = () => auth.currentUser?.providerData?.find((p) => p.providerId === "google.com") || null;
// El torneo en curso y la liga con amigos vivían solo en el navegador: ahora además se copian en la cuenta.
const KEY_RESPALDO = "mugen-respaldo-t";
let respaldoTimer;
function respaldar() {
	if (!S.uid || SIN_SUBIR || TEMP_SESSION) return;
	const t = Date.now();
	try { localStorage.setItem(KEY_RESPALDO, String(t)); } catch { return; }
	clearTimeout(respaldoTimer);
	respaldoTimer = setTimeout(() => {
		set(ref(db, `respaldo/${S.uid}`), { t, torneo: localStorage.getItem(KEY_TORNEO), sala: localStorage.getItem(KEY_SALA), ligas: localStorage.getItem(KEY_LIGAS) }).catch((e) => console.error(e));
	}, 1500);
}
// Al entrar: si la copia de la cuenta es más nueva que lo de este navegador (otro celu), se usa la copia.
async function restaurar() {
	if (SIN_SUBIR || TEMP_SESSION) return;
	try {
		const r = (await get(ref(db, `respaldo/${S.uid}`))).val(), local = +localStorage.getItem(KEY_RESPALDO) || 0;
		if (!r || r.t <= local) return respaldar();
		for (const [k, v] of [[KEY_TORNEO, r.torneo], [KEY_SALA, r.sala]]) if (v) localStorage.setItem(k, v); else localStorage.removeItem(k);
		if (r.ligas) localStorage.setItem(KEY_LIGAS, r.ligas);
		localStorage.setItem(KEY_RESPALDO, String(r.t));
	} catch (e) { console.error(e); }
}
// que siempre pregunte qué cuenta usar
const proveedorGoogle = () => { const p = new GoogleAuthProvider(); p.setCustomParameters({ prompt: "select_account" }); return p; };
const errorGoogle = (e) => (/popup-closed|cancelled-popup/.test(e.code || "") ? "" : /popup-blocked|disallowed|web-storage|operation-not-supported/.test(`${e.code} ${e.message}`) ? "No se pudo abrir Google. Abrí el juego directamente en Chrome o Safari." : humanError(e));
// La ventana de Google tiene que abrirse en el mismo toque: nada de esperas antes.
async function guardarCuenta() {
	S.cuentaMsg = "";
	try {
		await linkWithPopup(auth.currentUser, proveedorGoogle());
		respaldar();
		S.cuentaMsg = "✔ Cuenta guardada. Ya la podés recuperar en cualquier celu.";
	} catch (e) {
		console.error(e);
		if (e.code === "auth/credential-already-in-use") S.otraCuenta = GoogleAuthProvider.credentialFromError(e);
		else S.cuentaMsg = errorGoogle(e);
	}
	render();
}
// Entrar a una cuenta ya guardada. No se borra nada de este navegador: si la otra cuenta tiene su copia, la reemplaza
// (restaurar); si no tiene, el torneo en curso sigue y pasa a esa cuenta.
async function entrarConGoogle(credencial) {
	try {
		const r = credencial ? await signInWithCredential(auth, credencial) : await signInWithPopup(auth, proveedorGoogle());
		sessionStorage.setItem(KEY_ENTRAR, r.user.uid);
		for (const k of [KEY_RESPALDO, KEY_PELEA, KEY_PELEA_DUO]) localStorage.removeItem(k);
		location.reload();
	} catch (e) { console.error(e); S.otraCuenta = null; S.cuentaMsg = errorGoogle(e); render(); }
}
function vCuenta() {
	const g = conGoogle(), msg = S.cuentaMsg ? `<div class="mo-wip ok" data-testid="cuenta-msg">${esc(S.cuentaMsg)}</div>` : "";
	if (g) return `${msg}<p class="mo-dim">✔ Guardada con Google (${esc(g.email || "")}).</p>`;
	if (S.otraCuenta) return `${msg}<p>Ese Google ya tiene otra cuenta del juego.</p><p class="mo-dim">Si entrás a esa, este celu deja la cuenta actual y no vas a poder volver a ella. Para guardar la actual, elegí otro Google.</p><button class="mo-btn" data-act="cuenta-otra">Entrar a esa cuenta</button><button class="mo-btn primary" data-act="cuenta-guardar">Elegir otro Google</button>`;
	return `${msg}<p class="mo-dim">Hoy tu cuenta vive solo en este navegador. Guardala y no perdés nada aunque cambies de celu.</p><button class="mo-btn primary" data-act="cuenta-guardar" data-testid="cuenta-guardar">🔒 Guardar con Google</button>`;
}

// ---------- perfil ----------
async function saveProfile(name, avatar) {
	name = name.trim().slice(0, 20);
	if (!name) fail("Elegí un nombre visible.");
	if (S.profile) { await update(ref(db, `users/${S.uid}`), { name, avatar }); S.profile = { ...S.profile, name, avatar }; return; }
	const profile = { name, avatar, createdAt: serverTimestamp() };
	await set(ref(db, `users/${S.uid}`), profile);
	S.profile = { ...profile, createdAt: Date.now() };
}

// ---------- torneo: estado guardado en este navegador ----------
const cargarTorneo = () => { try { const t = JSON.parse(localStorage.getItem(KEY_TORNEO)); return t && t.v === 2 ? t : null; } catch { return null; } };
const borrarTerminado = () => { if (S.t && S.t.fase === "fin" && S.t.enviado) { S.t = null; guardarTorneo(null); } };
const btnCancelar = (testid) => `<button class="mo-btn ghost" data-act="tr-abandon" data-testid="${testid}">Cancelar torneo</button>`;
const guardarTorneo = (t) => { try { if (t) localStorage.setItem(KEY_TORNEO, JSON.stringify(t)); else localStorage.removeItem(KEY_TORNEO); } catch { /* sin almacenamiento */ } respaldar(); };

// Los tiers de hoy (según rendimiento). Valen para todos: se leen de la raíz, también los invitados.
async function cargarNiveles() {
	try {
		const [n, c] = await Promise.all([get(ref(db, "niveles")), get(ref(db, "clasicos"))]);
		// el gimnasio es un extra: si no se puede leer, el juego sigue igual
		try {
			const estado = await (await fetch(EN.URL_ENTRENO, { signal: AbortSignal.timeout(4000) })).json();
			// lo peleado en la compu que todavía no juntó el servidor
			const pc = await get(estado.pc ? query(ref(db, "gimpc"), D.orderByKey(), D.startAfter(estado.pc)) : ref(db, "gimpc")).then((x) => x.val()).catch(() => null);
			S.gimnasio = EN.conPC(EN.semilla(estado, S.roster.chars, RK.clave, c.val(), pc), pc, EN.referencias(S.roster.chars, RK.clave, n.val(), c.val())).p;
		} catch { /* sin datos */ }
		NV.ajustar(S.roster.chars, RK.clave, n.val(), c.val(), S.gimnasio);
		LG.registrarZ(S.roster.chars.filter((c) => c.z).map((c) => c.id));
		ponerAlDia(S.t);
	} catch (e) { console.error(e); }
}
// Anota cómo rindieron en este torneo: cada pelea va a la misma cuenta que las del gimnasio (pedido del usuario).
// `antes` = el historial sin estas peleas.
async function subirNiveles(t, cl, antes) {
	const base = NV.tiersBase(S.roster.chars, RK.clave), hoy = new Map(), ids = new Map();
	for (const c of S.roster.chars) if (!hoy.has(RK.clave(c))) { hoy.set(RK.clave(c), NV.tierDe(c)); ids.set(RK.clave(c), c.id); }
	// lo que venía de antes queda fijo en niveles/ (si no, el historial que sigue creciendo se contaría dos veces)
	for (const k of Object.keys(cl)) {
		const partida = NV.estadoDe(k, null, antes, base);
		try { await runTransaction(ref(db, `niveles/${k}`), (x) => (x ? undefined : { ...partida, ult: t.id })); } catch (e) { console.error(e); }
	}
	// pelea por pelea, para saber qué versión fue; la última fecha de la Regional suma todo junto y no lo trae
	for (const p of t.part) ids.set(p.clave, p.id);
	const junto = t.tipo === "regional" && t.mitad && !t.partidos.some((p) => p.sim);
	const tierId = new Map(S.roster.chars.map((c) => [c.id, NV.tierDe(c)]));
	const peleas = junto ? EN.peleasJuego(cl, (k) => hoy.get(k), (k) => ids.get(k) || k, auth.currentUser.uid) : EN.peleasPartidos(t, (id) => tierId.get(id), auth.currentUser.uid);
	for (const x of peleas) {
		try { await D.set(D.push(ref(db, "gimpc")), x); } catch (e) { console.error(e); break; }
	}
}

// Campeones que esperan el Shonen de Oro (se vuelve a leer cada vez que se entra al menú).
async function cargarOro() {
	if (S._oroCargando) return;
	S._oroCargando = true;
	await cargarNiveles();
	try { S.oro = CA.campeonesPendientes((await get(rref("oro"))).val()); } catch (e) { console.error(e); S.oro = S.oro || []; }
	try { const todos = sinQuitados((await get(rref("torneos"))).val(), S.roster.chars); S.premios = calcular(todos); S.arcade = AR.arcadePendiente(todos, (c) => !!CA.buscarCampeon(S.roster.chars, c)); S.super = SU.jornadaPendiente(todos); S.regional = RG.estadoRegional(todos); S.liga = LG.estadoLiga(todos); S.liga.estrellas = LG.bombas(todos, S.premios, tierDe); S.mundial = MU.estadoMundial(todos, S.regional); } catch (e) { console.error(e); }
	S._oroCargando = false;
	if (S.screen === "menu" || S.screen === "nuevo") { S._oroLeido = true; render(); }
}

const calcular = (torneos) => PD.calcularPremios(torneos, serieDeClave);
// Los premios de una tanda, en el orden en que se entregan: series, participaciones, victorias y Poder Dorado.
function verCeremonia() {
	const t = S.premios?.tandas.at(-1);
	if (!t) return;
	const premio = (titulo, k, grande) => { const c = porClave(k); return { titulo, grande, retrato: c?.retrato, serie: serieDeClave(k), nombre: c?.grupo || c?.name || k }; };
	// de menor a mayor valor: el Poder Dorado cierra la entrega
	animarCeremonia([
		...t.series.map((x) => premio(`Mejor de ${x.serie} · +${RK.PESOS.pser}`, x.clave)),
		...(t.part ? [premio(`🎟️ Más participaciones · +${RK.PESOS.maxp}`, t.part, true)] : []),
		...(t.vict ? [premio(`⚔️ Más victorias · +${RK.PESOS.maxv}`, t.vict, true)] : []),
		...(t.poder ? [premio(`🏅 PODER DORADO · +${RK.PESOS.poder}`, t.poder, true)] : []),
	], t.n);
}

const empatesPendientes = () => (S.premios?.pendientes || []).filter((p) => p.premio !== "copa");
// No se juega un torneo arriba de otro: mientras haya uno sin terminar (o sin sumar sus puntos) no se abre otro.
const ocupado = () => !!S.t && (S.t.fase !== "fin" || !S.t.enviado);
// El torneo normal va último: mientras haya otro torneo listo para jugar, primero se juega ese.
// (`libre=1` es solo para las pruebas, y solo vale con `nosubir`.)
const SIN_ORDEN = SIN_SUBIR && new URLSearchParams(location.search).has("libre");
function otrosPendientes() {
	if (SIN_ORDEN) return [];
	return [
		(S.oro || []).length >= CA.TAMANO && "Shonen de Oro",
		S.arcade && AR.NOMBRE_ARCADE,
		S.premios?.classics.length && CA.NOMBRE_CLASSIC,
		S.premios?.pendientes.length && (empatesPendientes().length ? "el desempate de premios" : "Corona Shonen"),
		S.super?.habilitada && SU.NOMBRE_SUPER,
		S.regional?.habilitada && S.regional.fecha !== "mundial" && RG.NOMBRE_REGIONAL,
		S.mundial?.habilitada && MU.NOMBRE_MUNDIAL,
	].filter(Boolean);
}
const nombreCampeon = (k) => porClave(k)?.grupo || porClave(k)?.name || "El campeón";
const tarjeta = (act, testid, titulo, texto, listo) => `<button class="mo-card oro ${listo ? "listo" : ""}" data-act="${act}" data-testid="${testid}" ${listo ? "" : "disabled"}><b>${titulo}</b><span>${texto}</span></button>`;

// Pantalla "Nuevo torneo": están todos y cada uno se habilita solo cuando le toca.
function vNuevo() {
	if (S._screenDrawn !== "nuevo" || S.oro === null) cargarOro();
	const libre = !ocupado(), P = S.premios, s = S.super, g = S.regional, otros = otrosPendientes();
	const n = (S.oro || []).length, faltanCiclo = P ? PD.TORNEOS_POR_PREMIO - P.jugados : null;
	const empate = (P?.pendientes || []).find((x) => x.premio !== "copa"), copa = (P?.pendientes || []).find((x) => x.premio === "copa");
	const enTorneos = faltanCiclo === null ? "…" : `Faltan ${faltanCiclo} torneo${faltanCiclo > 1 ? "s" : ""}`;
	return `<section class="mo-menu" data-testid="nuevo">
	<div class="mo-hero"><h1>NUEVO<br><span>TORNEO</span></h1><p class="mo-dim">${libre ? "Cada torneo se habilita cuando se puede jugar." : "Hay un torneo en curso: terminalo o cancelalo para abrir otro."}</p></div>
	<div class="mo-cards">
	${tarjeta("tr-new", "menu-normal", "⚔️ TORNEO NORMAL", S.oro === null && !SIN_ORDEN ? "Revisando qué torneos hay pendientes…" : otros.length ? `Antes hay que jugar: ${otros.map(esc).join(", ")}` : "16 al azar: grupos y eliminación hasta la final", libre && !otros.length && (S.oro !== null || SIN_ORDEN))}
	${tarjeta("tr-oro", "menu-oro", "🏆 SHONEN DE ORO", n >= CA.TAMANO ? "Juegan los 16 campeones" : `Se habilita con 16 campeones distintos · ${S.oro ? n : "…"} de ${CA.TAMANO}`, libre && n >= CA.TAMANO)}
	${tarjeta("tr-arcade", "menu-arcade-dorado", `🕹️ ${AR.NOMBRE_ARCADE}`, S.arcade ? `${esc(nombreCampeon(S.arcade.protagonista.clave))} contra los 6 campeones anteriores` : "Se habilita cuando sale un campeón de un torneo normal", libre && !!S.arcade)}
	${tarjeta("tr-classic", "menu-classic", `⚔️ ${CA.NOMBRE_CLASSIC}`, P?.classics.length ? "8 clásicos al azar, eliminación directa" : `Uno cada 10 torneos · ${enTorneos}`, libre && !!P?.classics.length)}
	${tarjeta("tr-poder", "menu-copa", "👑 CORONA SHONEN", copa && !empate ? `${copa.empatados.length} mejores de su serie juegan la ${PD.COPA}` : empate ? "Primero hay que definir el empate de los premios" : `${PD.COPA} · ${enTorneos}`, libre && !!copa && !empate)}
	${s ? tarjeta("tr-super", "menu-super", `🌟 ${SU.NOMBRE_SUPER}`, `Edición ${s.edicion} · jornada ${s.jornada} de ${SU.CALENDARIO.length}: ${SU.RONDAS[s.jornada - 1].toLowerCase()}${s.habilitada ? "" : ` · faltan ${s.faltan} torneo${s.faltan > 1 ? "s" : ""}`}`, libre && s.habilitada) : ""}
	${g && g.fecha !== "mundial" ? tarjeta("tr-regional", "menu-regional", `🗺️ ${RG.NOMBRE_REGIONAL}`, `Clasificación al Mundial · edición ${g.edicion} · fecha ${g.fecha} de ${RG.FECHAS}, parte ${g.mitad} de 2${g.habilitada ? `: ${(g.eq ? RG.regionesDe(g.eq) : RG.REGIONES).length / 2} regiones, ${(g.eq ? RG.regionesDe(g.eq) : RG.REGIONES).length * 3 / 2} combates` : ` · faltan ${g.faltan} torneo${g.faltan > 1 ? "s" : ""}`}`, libre && g.habilitada) : ""}
	${S.mundial ? tarjeta("tr-mundial", "menu-mundial", `🌍 ${MU.NOMBRE_MUNDIAL}`, `${MU.nombreJornada(S.mundial.jornada).toLowerCase()} · ${MU.PARTIDOS_POR_JORNADA[S.mundial.jornada - 1]} partidos${S.mundial.habilitada ? "" : ` · faltan ${S.mundial.faltan} torneo${S.mundial.faltan > 1 ? "s" : ""}`}`, libre && S.mundial.habilitada) : ""}
	${tarjeta("tr-miclub", "menu-miclub", "👕 LIGA CON MI CLUB", "Elegí un club de Primera y manejalo vos", true)}
	${S.liga ? tarjeta("tr-liga", "menu-liga", `🏆 ${LG.NOMBRE_LIGA} · PRESIDENTE`, `Edición ${S.liga.edicion} · ${LG.FECHAS_MERCADO.includes(S.liga.fecha) ? `mercado de pases y fecha ${S.liga.fecha}` : LG.nombreFecha(S.liga.fecha).toLowerCase()}`, libre) : ""}
	${empate ? tarjeta("tr-poder", "menu-poder", `🏅 DEFINIR: ${PD.DESEMPATES[empate.premio]}`, `${empate.empatados.length} empatados: mata-mata`, libre) : ""}
	</div>
	<button class="mo-btn ghost" data-go="menu">Volver</button></section>`;
}

async function nuevoPoder() {
	await cargarOro();
	const p = S.premios?.pendientes[0];
	if (!p) fail("No hay ningún premio por definir.");
	S.t = CA.crearPoder({ chars: S.roster.chars, ...p, nombre: p.premio === "copa" ? PD.COPA : PD.DESEMPATES[p.premio] });
	S.tab = "llave"; S.auto = 0;
	guardarTorneo(S.t);
	S.screen = "torneo";
	render();
}

async function nuevoArcade() {
	await cargarOro();
	if (!S.arcade) fail("El Arcade Dorado se habilita cuando sale un campeón de un torneo normal.");
	S.t = CA.crearArcade({ chars: S.roster.chars, ...S.arcade });
	S.tab = "llave"; S.auto = 0; S.msg = "";
	guardarTorneo(S.t);
	S.screen = "torneo";
	render();
}

async function nuevaJornada() {
	await cargarOro();
	if (!S.super?.habilitada) fail("Todavía no toca jornada del Súper Torneo.");
	S.t = CA.crearJornada({ chars: S.roster.chars, ...S.super });
	S.tab = "llave"; S.auto = 0; S.msg = "";
	guardarTorneo(S.t);
	S.screen = "torneo";
	render();
}
async function nuevoRegional() {
	await cargarOro();
	if (!S.regional?.habilitada) fail("Todavía no toca fecha de la Liga Regional.");
	S.t = CA.crearRegional({ chars: S.roster.chars, estado: S.regional });
	S.tab = S.t.jornada === "oro" ? "llave" : "tablas"; S.auto = 0; S.msg = "";
	guardarTorneo(S.t);
	S.screen = "torneo";
	render();
}
async function nuevoClassic() {
	await cargarOro();
	const n = S.premios?.classics[0];
	if (!n) fail("El Torneo Classic se habilita cada 10 torneos.");
	nuevoTorneo(null, n);
}

async function nuevoOro() {
	await cargarOro();
	if ((S.oro || []).length < CA.TAMANO) fail("Todavía no hay 16 campeones para el Shonen de Oro.");
	nuevoTorneo(S.oro);
}

function nuevoTorneo(oro = null, classic = null) {
	if (S.roster.chars.length < 16) fail("No hay suficientes personajes para armar un torneo.");
	S.t = CA.crearTorneo({ chars: S.roster.chars, oro, classic });
	S.tab = classic ? "llave" : "grupos"; S.auto = 0;
	guardarTorneo(S.t);
	S.screen = "torneo";
	animarSorteo(S.t, S.roster.chars);
}

// Mapa de cada combate: se sortea, pero siempre el mismo para un combate (así se precarga el que se va a usar).
function escenarioDe(t, pc) {
	const lista = S.roster.stages && S.roster.stages.length ? S.roster.stages : ["stages/stage0-720.def"];
	// un clásico se pelea en un mapa de su serie, si hay
	const a = t.part[pc.a], b = t.part[pc.b];
	// en la Liga Regional, en un mapa del anime del local, si hay
	const propios = CA.esLigaRegional(t) || CL.esClasico(a.clave, b.clave) ? lista.filter((s) => (S.roster.stageInfo || {})[s]?.serie === a.serie) : [];
	const mapas = propios.length ? propios : lista;
	let h = 2166136261;
	for (const ch of `${t.id}:${pc.tipo}:${pc.i ?? ""}:${pc.r ?? ""}:${pc.m ?? ""}`) h = Math.imul(h ^ ch.charCodeAt(0), 16777619);
	return mapas[(h >>> 0) % mapas.length];
}

// ---------- Mundial de Animes ----------
async function nuevoMundial() {
	await cargarOro();
	if (!S.mundial?.habilitada) fail("Todavía no toca jornada del Mundial.");
	S.t = CA.crearMundial({ chars: S.roster.chars, estado: S.mundial });
	S.tab = "cruces"; S.auto = 0; S.msg = "";
	guardarTorneo(S.t);
	S.screen = "torneo";
	render();
}
const anime = (s) => `<b>${esc(s)}</b>`;
function vCruces(t) {
	const juegos = [...new Set(t.partidos.map((p) => p.g))];
	return `<div class="mo-grupos" data-testid="mundial-cruces">${juegos.map((g) => {
		const ps = t.partidos.filter((p) => p.g === g), gan = (p, lado) => p.gan !== null && p.gan === p[lado];
		const titulo = t.jornada === 9 ? `<small class="mo-dim">${g ? "FINAL" : "Tercer puesto"}</small><br>` : "";
		return `<div class="mo-panel"><h3>${titulo}${anime(ps[0].sa)} ${ps.filter((p) => gan(p, "a")).length} - ${ps.filter((p) => gan(p, "b")).length} ${anime(ps[0].sb)}</h3>${ps.map((p) => `<div class="mo-row"><span>${gan(p, "a") ? "✅ " : ""}${esc(t.part[p.a].nombre)} <b>${p.gan === null ? "vs" : `${p.wa}-${p.wb}`}</b> ${esc(t.part[p.b].nombre)}${gan(p, "b") ? " ✅" : ""}${p.gan === null ? "" : [[p.a, p.la], [p.b, p.lb]].filter(([, g]) => g).map(([x, g]) => `<br><small class="mo-mal">🚑 ${esc(t.part[x].nombre)}: lesión grado ${g}, afuera ${LG.fechasFuera(g)} fechas</small>`).join("")}</span></div>`).join("")}</div>`;
	}).join("")}</div>`;
}
function vZonasMundial(t) {
	const peleas = [...t.previas, ...CA.peleasMundial(t)];
	const zonas = (lista, titulo, desde, hasta, pasan) => `<div class="mo-grupos">${lista.map((z, g) => `<div class="mo-panel mo-tabla"><h3>${titulo} ${String.fromCharCode(65 + g)}</h3><table><thead><tr><th></th><th>Anime</th><th>PJ</th><th>G</th><th>P</th><th>Peleas</th><th>PTS</th></tr></thead><tbody>${MU.tabla(z, peleas, desde, hasta).map((x, i) => `<tr class="${i < pasan ? "pasa" : ""}"><td>${i + 1}</td><td>${anime(x.s)}</td><td>${x.pj}</td><td>${x.g}</td><td>${x.p}</td><td>${x.gf}-${x.gc}</td><td><b>${x.pts}</b></td></tr>`).join("")}</tbody></table></div>`).join("")}</div>`;
	const llave = MU.partidosJugados(peleas).filter((m) => m.f >= 5).reverse();
	const eliminatoria = llave.length ? `<div class="mo-panel"><h3>Eliminatoria</h3>${llave.map((m) => `<div class="mo-row"><span><small class="mo-dim">${m.f === 9 ? (m.g ? "FINAL" : "Tercer puesto") : MU.nombreJornada(m.f)}</small><br>${anime(m.a)} <b>${m.wa} - ${m.wb}</b> ${anime(m.b)}</span></div>`).join("")}</div>` : "";
	return `<div data-testid="mundial-tablas">${eliminatoria}${t.md.gr ? zonas(t.md.gr, "GRUPO", 2, 4, 2) : ""}${zonas(t.md.rep, "REPECHAJE", 1, 1, 2)}</div>`;
}

// ---------- Liga Shonen ----------
async function nuevaLiga() {
	await cargarOro();
	if (!S.liga) fail("No se pudo leer la Liga Shonen. Probá de nuevo.");
	// el precio sale del rendimiento y el puesto en el ranking de hoy
	await cargarRanking();
	const stats = Object.fromEntries((S.ranking || []).map((f, i) => [f.clave, { indice: RK.indice(f), pos: i + 1, grados: RK.GRADOS.map((g) => f[g] || 0) }]));
	S.t = CA.crearLiga({ chars: S.roster.chars, estado: S.liga, stats, porDias: true });
	S.tab = S.t.mk ? "mercado" : "fecha"; S.auto = 0; S.msg = "";
	guardarTorneo(S.t);
	S.screen = "torneo";
	render();
}
// En la tienda, los planteles y los otros clubes se avisa quién todavía no terminó su prueba (pedido del usuario). Sin los datos del gimnasio no se dice nada.
const avisoNoCalif = (c) => (c && S.gimnasio && !S.gimnasio[claveGim(c)]?.listo ? `<small class="mo-nocalif" data-testid="no-calificado">⚠️ No calificado, puede no estar en su tier.</small>` : "");
// La tienda del día: los 30 libres a la venta y lo que contesta cada presidente por cada uno.
function vTienda(t, mio = null) {
	const libres = CA.libresLiga(t, S.roster.chars), hoy = new Set(LG.tiendaDe(t.mk, libres)[t.mk.dia - 1]);
	const con = new Set(t.mk.eq.flatMap((e) => e.c.map((j) => j.k)));
	const lista = libres.filter((j) => hoy.has(j.k) && !con.has(j.k)).sort((a, b) => b.p - a.p);
	const dice = (o) => `<p class="mo-dim">${o.si ? "👍" : "👎"} ${chip(t, o.i)} · ${esc(club(t, o.i).presi)}: «${o.si ? "Sí" : "No"}. ${esc(o.texto)}»</p>`;
	return `<div class="mo-panel" data-testid="mer-tienda"><h3>🛒 Tienda · día ${t.mk.dia} de ${LG.DIAS}</h3><p class="mo-dim">${mio != null ? LG.TIENDA_DUO : LG.TIENDA} libres al azar; mañana cambian. Tocá uno para ver qué contesta cada presidente.</p>${lista.map((j) => {
		const op = LG.opiniones(t.mk, j).sort((a, b) => b.si - a.si), si = op.filter((o) => o.si).length;
		return `<details data-testid="tienda-jugador"><summary class="mo-row">${cara(j.k, j.id)}<span>${tierJug(j, jugadorLiga(j.k, j.id))}<br>${coin(j.p)}<br><small>${si ? `👍 le conviene a ${si} club${si > 1 ? "es" : ""}` : "👎 no le conviene a nadie"}</small>${avisoNoCalif(jugadorLiga(j.k, j.id))}</span></summary>${mio != null ? `<div class="mo-inline"><button class="mo-btn primary" data-act="duo-fichar" data-id="libre:${esc(j.k)}" data-testid="duo-fichar">Fichar por ${j.p} 🪙</button></div>` : ""}${op.map(dice).join("")}</details>`;
	}).join("")}</div>`;
}
// Pasar de día o, el último, cerrar el mercado.
const botonDia = (t) => !t.mk.porDias || t.mk.pend ? "" : (t.mk.dia || 1) < LG.DIAS
	? `<button class="mo-btn primary" data-act="mer-dia" data-testid="mer-dia">📅 Pasar al día ${(t.mk.dia || 1) + 1}</button>`
	: `<button class="mo-btn primary" data-act="mer-cerrar" data-testid="mer-cerrar">🔒 Cerrar el mercado</button>`;
const mercadoAbierto = (t) => t.tipo === "liga" && !!t.mk;
const equiposLiga = (t) => t.mk?.eq || t.eq;
const club = (t, i) => { const n = equiposLiga(t)[i].n, [nombre, icono, color, perfil] = LG.CLUBES[n]; return { nombre, icono: ESCUDOS.has(n) ? escudo(n) : icono, color, perfil: LG.PERFILES[perfil], presi: LG.PRESIDENTES[n] }; };
const jugadorLiga = (k, id) => S.roster.chars.find((c) => c.id === id) || porClave(k);
// Escudos que pasó el usuario (web/escudos/<número de club>.png); los demás clubes usan su ícono.
const ESCUDOS = new Set(Array.from({ length: 40 }, (_, n) => n));
const escudo = (n) => (ESCUDOS.has(n) ? `<img class="mo-escudo" src="escudos/${n}.png" alt="">` : LG.CLUBES[n][1]);
// en la liga con amigos se marca de quién es cada club (pedido del usuario)
const duenos = (n) => { const s = S.screen === "duo" ? S.sala : null; return s ? DUO.enSala(s).filter((r) => s.jug[r].club === n) : []; };
const quienEs = (n) => { const rs = duenos(n); if (!rs.length) return ""; const yo = DUO.rolDe(S.sala, S.uid); return rs.map((r) => ` <small class="mo-quien ${r === yo ? "yo" : ""}" data-testid="duo-quien">${r === yo ? "VOS" : esc(S.sala.jug[r].nombre)}</small>`).join(""); };
const chip = (t, i) => { const c = club(t, i); return `<b class="mo-club" style="--reg:${c.color}">${c.icono} ${esc(c.nombre)}</b>${quienEs(equiposLiga(t)[i].n)}`; };
const cara = (k, id) => { const c = jugadorLiga(k, id); return `<span class="mo-fichado">${foto(c)}<span>${esc(c?.name || k)}</span></span>`; };
const coin = (n) => `<b class="mo-coin">${n} 🪙</b>`;
const TIPOS_OP = { consulta: "🔎 Consulta", libre: "✍️ Fichaje de un jugador libre", compra: "🤝 Compra", prestamo: "🔁 Préstamo", ejercer: "📝 Opción de compra", rescision: "✂️ Rescisión de contrato" };
const tipoOp = (m) => m.tipo === "prestamo" && m.opc ? "🔁 Préstamo con opción de compra" : m.tipo === "compra" && m.pct ? `🤝 Compra del ${100 - m.pct}% del pase` : TIPOS_OP[m.tipo];
// Lo que se firma, en palabras.
function detalle(t, m) {
	const nombre = (k, id) => esc(jugadorLiga(k, id)?.name || k);
	if (m.tipo === "rescision") return `<p>${chip(t, m.e)} le rescinde el contrato pagando ${LG.SUELDOS_RESCISION} sueldos</p>`;
	const l = [m.tipo === "libre" ? `Se paga ${coin(m.m)}` : m.tipo === "compra" ? `${chip(t, m.e)} le paga ${coin(m.m)} a ${chip(t, m.o)}` : m.tipo === "ejercer" ? `${chip(t, m.e)} quiere quedárselo pagando ${coin(m.m)} a ${chip(t, m.o)}` : `Cedido por ${chip(t, m.o)} por una temporada · cargo ${coin(m.m)}`];
	if (m.pct) l.push(`${chip(t, m.o)} se queda con el ${m.pct}% de la próxima venta`);
	if (m.tipo === "prestamo" && m.opc) l.push(`Opción de compra al terminar: ${coin(m.opc)}`);
	if (m.baja) l.push(`Para hacer lugar libera a ${nombre(m.baja, m.bajaId)}`);
	return l.map((x) => `<p>${x}</p>`).join("");
}
const vNota = (n) => (n == null ? "" : ` · gana con nota ${LG.LETRAS[Math.round(n)]}`);
const vBomba = (b) => b?.length ? `<p class="mo-bomba" data-testid="bomba">💣 ¡BOMBA DEL MERCADO! <small>${b.map(esc).join(" · ")}</small></p>` : "";
// La charla entre presidentes, mensaje por mensaje.
const vCharla = (t, m, animar) => m.charla ? `<div class="mo-charla">${m.charla.map((x, i) => `<div class="mo-globo ${x.q === m.e ? "izq" : "der"}" ${animar ? `style="animation-delay:${i * 0.45}s"` : ""}><small>${esc(club(t, x.q).presi)} · ${esc(club(t, x.q).nombre)}</small>${esc(x.t)}</div>`).join("")}</div>` : "";
function vPedido(t) {
	const m = t.mk.pend, c = club(t, m.e), j = m.j || t.mk.eq[m.tipo === "ejercer" || m.tipo === "rescision" ? m.e : m.o].c.find((x) => x.k === m.k);
	const reglas = LG.normas(t.mk, m), ok = reglas.every((x) => x.ok);
	const pedido = m.tipo === "rescision" ? "quiero rescindirle el contrato" : m.tipo === "ejercer" ? "quiero usar la opción de compra" : m.tipo === "prestamo" ? "quiero pedirlo prestado" : "quiero ficharlo";
	if (m.tuyo === "vende") return `<div class="mo-panel mo-mov mo-pedido" data-testid="liga-pedido" style="--reg:${c.color}"><p class="mo-dim">Día ${m.d} de ${LG.DIAS} · ${tipoOp(m)}</p>
	<p>${chip(t, m.e)} quiere a uno de tu club. ¿Lo dejás ir?</p>${vBomba(m.bomba)}${cara(m.k, m.id)}${vCharla(t, m)}${detalle(t, m)}
	<ul class="mo-normas">${reglas.map((x) => `<li class="${x.ok ? "" : "mal"}">${x.ok ? "✅" : "❌"} ${esc(x.texto)}</li>`).join("")}</ul>
	<div class="mo-inline"><button class="mo-btn primary big" data-act="mer-si" data-testid="mer-si" ${ok ? "" : "disabled"}>✔ Vender por ${m.m} 🪙</button>${S.pidiendo === m.k ? `<input class="mo-input mo-oferta" type="number" inputmode="numeric" data-testid="mer-monto" aria-label="Cuánto pedís" value="${Math.max(m.m + 1, Math.round(m.m * 1.2))}"><button class="mo-btn" data-act="mer-mas-ok" data-testid="mer-mas-ok">Pedir esto</button>` : `<button class="mo-btn" data-act="mer-mas" data-testid="mer-mas">💰 Pedir más</button>`}<button class="mo-btn" data-act="mer-no" data-testid="mer-no">✖ No se va</button></div></div>`;
	return `<div class="mo-panel mo-mov mo-pedido" data-testid="liga-pedido" style="--reg:${c.color}"><p class="mo-dim">Día ${m.d} de ${LG.DIAS} · ${tipoOp(m)}</p>
	<p>👔 <b>${esc(c.presi)}</b>, presidente de ${chip(t, m.e)}:</p><p>«Jefe, ${pedido}. ¿Me autoriza?»</p>
	${vBomba(m.bomba)}${cara(m.k, m.id)}${vCharla(t, m, true)}<p class="mo-dim">«${esc(m.por || "")}»</p><p class="mo-dim">Tier ${esc(j.t)}${vNota(j.n)} · vale ${coin(j.p)} · contrato ${coin(j.sal)} cada ${LG.CADA_SUELDO} fechas</p>
	${detalle(t, m)}
	<ul class="mo-normas">${reglas.map((x) => `<li class="${x.ok ? "" : "mal"}">${x.ok ? "✅" : "❌"} ${esc(x.texto)}</li>`).join("")}</ul>
	${ok ? "" : `<p class="mo-mal">No está en norma: solo se puede rechazar.</p>`}
	<div class="mo-inline"><button class="mo-btn primary big" data-act="mer-si" data-testid="mer-si" ${ok ? "" : "disabled"}>✔ Autorizar</button><button class="mo-btn" data-act="mer-no" data-testid="mer-no">✖ Rechazar</button></div></div>`;
}
function vMovimiento(t, m) {
	if (m.tipo === "inyeccion") return `<div class="mo-panel mo-mov"><p>💉 ${chip(t, m.e)} recibió una inyección de ${coin(m.m)}</p></div>`;
	if (m.tipo === "tope") return `<div class="mo-panel mo-mov"><p>💸 ${chip(t, m.e)} se pasó del tope de salarios y lo vendió${m.m ? ` por ${coin(m.m)}` : ""}</p>${cara(m.k, m.id)}</div>`;
	const estado = m.res === "ok" ? "✅ Autorizado" : m.res === "no" ? "❌ No hubo acuerdo" : "⛔ Rechazado por vos";
	return `<div class="mo-panel mo-mov ${m.res === "ok" ? "" : "no"}"><p>${tipoOp(m)} · ${chip(t, m.e)}</p>${vBomba(m.bomba)}${cara(m.k, m.id)}${vCharla(t, m)}${m.res === "ok" ? detalle(t, m) : ""}<p class="mo-dim">${estado}</p></div>`;
}
function vMercado(t) {
	const mov = t.mk?.mov || t.mov;
	const lista = mov.slice().reverse().map((m, i, a) => `${i === 0 || a[i - 1].d !== m.d ? `<h4 class="mo-dia">DÍA ${m.d}</h4>` : ""}${vMovimiento(t, m)}`).join("");
	return `<div data-testid="liga-mercado"><p class="mo-dim">Juego de ficción: las charlas y decisiones de los presidentes son inventadas.</p><h3>${t.mk ? "📅 Mercado de pases" : "Mercado cerrado"} · ${mov.filter((m) => m.res === "ok" || !m.res).length} autorizados</h3>${t.mk ? `<div class="mo-inline"><button class="mo-btn" data-act="mer-auto" data-testid="mer-auto">${S.mercadoAuto ? "⏸ Parar: decido yo" : "▶ Que resuelvan solos"}</button>${botonDia(t)}</div>` : ""}${t.mk?.pend ? vPedido(t) : ""}${t.mk ? vTienda(t) : ""}<div class="mo-movs">${lista}</div></div>`;
}
function vZonas(t) {
	const peleas = [...t.previas, ...CA.peleasLiga(t)], conB = equiposLiga(t).length > 20;
	// en Primera bajan los 2 últimos; en la B suben los 2 primeros
	const marca = (d, i) => (i === 0 ? "🏆" : "") + (conB && d === 1 && i < LG.DESCENSOS ? " ⬆️" : conB && d === 0 && i >= 20 - LG.DESCENSOS ? " ⬇️" : "");
	return `<div class="mo-grupos" data-testid="liga-zonas">${(conB ? [0, 1] : [0]).map((d) => `<div class="mo-panel mo-tabla"><h3>${conB ? LG.NOMBRE_DIVISION[d] : "TABLA"}</h3><table><thead><tr><th></th><th>Equipo</th><th>PJ</th><th>G</th><th>P</th><th>Peleas</th><th>PTS</th></tr></thead><tbody>
		${LG.tabla(peleas, d).map((x, i) => `<tr class="${i === 0 ? "pasa" : ""} ${duenos(equiposLiga(t)[x.e].n).length ? (duenos(equiposLiga(t)[x.e].n).includes(DUO.rolDe(S.sala, S.uid)) ? "mia" : "amigo") : ""}"><td>${i + 1}${marca(d, i)}</td><td>${chip(t, x.e)}</td><td>${x.pj}</td><td>${x.g}</td><td>${x.p}</td><td>${x.gf}-${x.gc}</td><td><b>${x.pts}</b></td></tr>`).join("")}</tbody></table><p class="mo-dim">Cada partido paga ${LG.GANA[d]} 🪙 al que gana y ${LG.PIERDE[d]} 🪙 al que pierde.${conB ? (d ? " ⬆️ Suben 2." : " ⬇️ Bajan 2.") : ""}</p></div>`).join("")}</div>`;
}
// Lo que cobra cada club al terminar la Liga (se usa en el mercado de la edición siguiente).
function vPremios(t) {
	const premios = LG.premiosLiga(t.eq, [...t.previas, ...CA.peleasLiga(t)]);
	const filas = t.eq.map((e, i) => [premios[e.n] || 0, i]).filter(([m]) => m).sort((a, b) => b[0] - a[0]);
	return filas.length ? `<div class="mo-panel" data-testid="liga-premios"><h3>💰 Premios en ShonenCoin</h3><p class="mo-dim">Se suman al presupuesto del próximo mercado.</p>${filas.map(([m, i]) => `<div class="mo-row"><span>${chip(t, i)}</span><b class="mo-coin">+${m} 🪙</b></div>`).join("")}</div>` : "";
}
// ---- premios de la Liga Shonen ----
const tierDe = (k) => porClave(k)?.tier ?? null;
function galardonesDe(t) {
	const peleas = [...t.previas, ...CA.peleasLiga(t)];
	return LG.galardones(peleas, !t.mk && t.fase === "fin" ? t.jornada : t.jornada - 1, tierDe);
}
function premiado(t, titulo, s, dato, grande = false) {
	if (!s) return "";
	const j = equiposLiga(t).flatMap((e) => e.c).find((x) => x.k === s.k), c = jugadorLiga(s.k, j?.id);
	return `<div class="${grande ? "mo-panel mo-pr-grande" : "mo-pr-fila"}">${c ? foto(c) : ""}<div><small class="mo-dim">${esc(titulo)}</small><b>${esc(c?.name || s.k)}</b><small>${chip(t, s.e)}</small><small class="mo-pr-dato">${esc(dato)}</small></div></div>`;
}
const marcaDe = (s) => (s ? `ganó ${s.g} de ${s.pj} · rounds ${s.rg}-${s.rp}` : "");
function vUltimoPremio(t) {
	const g = galardonesDe(t), f = g.fechas.at(-1), m = g.meses.at(-1);
	if (!f) return "";
	return `<div class="mo-panel" data-testid="liga-premiado"><h3>🌟 Premios de la fecha ${f.f}</h3>${premiado(t, "Personaje de la fecha", f.mejor, marcaDe(f.mejor))}${m.cerrado && m.hasta === f.f ? premiado(t, `Personaje del mes ${m.m}`, m.mejor, marcaDe(m.mejor)) : ""}</div>${g.final ? vBeast(t, g) : ""}`;
}
function vBeast(t, g) {
	const F = g.final;
	if (!F) return `<div class="mo-panel"><h3>🦍 THE BEAST</h3><p class="mo-dim">Se entrega cuando termine la segunda vuelta (fecha ${LG.FECHAS}): el mejor de la temporada, el que más rounds ganó, el que más jugó y el equipo que menos rounds perdió.</p></div>`;
	return `<div class="mo-panel mo-champ" data-testid="liga-beast"><h2>🦍 THE BEAST</h2>${premiado(t, "The Beast: el mejor de la temporada", F.beast, marcaDe(F.beast))}${premiado(t, "Más rounds ganados", F.rounds, `${F.rounds.rg} rounds`)}${premiado(t, "El que más participó", F.participa, `${F.participa.pj} peleas`)}<div class="mo-row"><span><small class="mo-dim">Equipo con menos rounds perdidos</small><br>${chip(t, F.defensa.e)} · ${F.defensa.rp}</span></div></div>`;
}
function vGalardones(t) {
	const g = galardonesDe(t), f = g.fechas.at(-1), m = g.meses.at(-1);
	if (!f) return `<div data-testid="liga-galardones"><p class="mo-dim">Todavía no terminó ninguna fecha.</p>${vBeast(t, g)}</div>`;
	// arriba los dos premios del momento, grandes; abajo el historial en filas cortas
	const antes = g.fechas.slice(0, -1).reverse().map((x) => premiado(t, `Fecha ${x.f}`, x.mejor, marcaDe(x.mejor))).join("");
	const meses = g.meses.slice(0, -1).reverse().map((x) => premiado(t, `Mes ${x.m}`, x.mejor, marcaDe(x.mejor))).join("");
	return `<div data-testid="liga-galardones">${g.final ? vBeast(t, g) : ""}<div class="mo-grupos">${premiado(t, `⭐ Personaje de la fecha ${f.f}`, f.mejor, marcaDe(f.mejor), true)}${premiado(t, `📅 Mes ${m.m} (fechas ${m.desde} a ${m.hasta})${m.cerrado ? "" : " · va puntero"}`, m.mejor, marcaDe(m.mejor), true)}</div>
		${antes ? `<div class="mo-panel mo-pr-lista"><h3>⭐ Fechas anteriores</h3>${antes}</div>` : ""}${meses ? `<div class="mo-panel mo-pr-lista"><h3>📅 Meses anteriores</h3>${meses}</div>` : ""}${g.final ? "" : vBeast(t, g)}</div>`;
}
// Las noticias de la última fecha jugada (se ven entre fecha y fecha).
function vNoticias(t) {
	const peleas = t.mk ? t.previas || [] : [...t.previas, ...CA.peleasLiga(t)];
	const tiers = new Map((t.mk?.eq || t.eq).flatMap((e) => e.c.map((j) => [j.k, j.t])));
	const lista = noticias(peleas, {
		nombre: (k) => (S.screen === "duo" && apodoDe(k)) || porClave(k)?.name || k,
		club: (i) => LG.CLUBES[(t.eq || t.mk.eq)[i].n][0],
		tier: (k) => tiers.get(k),
		puntero: (p) => (p.length ? LG.tabla(p)[0]?.e : null),
	});
	if (!lista.length) return "";
	return `<div class="mo-panel" data-testid="liga-noticias"><h3>📰 Noticias de la fecha ${Math.max(...peleas.map((x) => x.f))}</h3>${lista.map((n) => `<div class="mo-row"><span>${n.icono} ${esc(n.texto)}</span></div>`).join("")}</div>`;
}
// La fecha: un marcador por partido (el tuyo primero) con la figura; duelo por duelo se abre aparte.
function vFecha(t) {
	const yo = S.screen === "duo" ? DUO.rolDe(S.sala, S.uid) : null;
	const mio = (i) => !!yo && duenos(equiposLiga(t)[i].n).includes(yo);
	const partidos = [...new Set(t.partidos.map((p) => p.g))].map((g) => ({ g, ps: t.partidos.filter((p) => p.g === g) }));
	const conB = equiposLiga(t).length > 20;
	const tarjeta = ({ ps }) => {
		const { ea, eb } = ps[0], gan = (p, lado) => p.gan !== null && p.gan === p[lado];
		const a = ps.filter((p) => gan(p, "a")).length, b = ps.filter((p) => gan(p, "b")).length, jugado = a + b > 0;
		const propio = mio(ea) || mio(eb);
		// la figura: el que más duelos ganó en el partido
		const cuenta = new Map();
		for (const p of ps) if (p.gan !== null) cuenta.set(p.gan, (cuenta.get(p.gan) || 0) + 1);
		const [fig, n] = [...cuenta].sort((x, y) => y[1] - x[1])[0] || [];
		const lado = (i, pts, otro) => `<span class="mo-pa-club ${jugado && pts > otro ? "gano" : ""}">${chip(t, i)}</span>`;
		return `<div class="mo-panel mo-pa ${propio ? "mio" : ""}" data-testid="liga-partido"><div class="mo-pa-marcador">${lado(ea, a, b)}<b>${jugado ? `${a} - ${b}` : "vs"}</b>${lado(eb, b, a)}</div>
			${fig != null ? `<p class="mo-pa-figura">🌟 Figura: <b>${esc(t.part[fig].nombre)}</b> (ganó ${n})</p>` : ""}
			<details ${propio ? "open" : ""}><summary>Ver duelo por duelo</summary>${vDuelos(t, ps, "a", "b")}</details></div>`;
	};
	const bloque = (lista) => `<div class="mo-grupos">${[...lista].sort((x, y) => Number(mio(y.ps[0].ea) || mio(y.ps[0].eb)) - Number(mio(x.ps[0].ea) || mio(x.ps[0].eb))).map(tarjeta).join("")}</div>`;
	const primera = partidos.filter((x) => !conB || x.g < 10), segunda = conB ? partidos.filter((x) => x.g >= 10) : [];
	return `<div data-testid="liga-fecha">${bloque(primera)}${segunda.length ? `<h3 class="mo-dim">SEGUNDA DIVISIÓN</h3>${bloque(segunda)}` : ""}</div>`;
}
function vEquipos(t, mio = 0) {
	const peleas = [...t.previas, ...CA.peleasLiga(t)];
	// cómo llegan: con la fecha terminada, para la próxima; si no, para la que se está jugando
	const hasta = t.fase === "fin" ? t.jornada : t.jornada - 1, st = LG.estadoJugadores(peleas, hasta);
	// un club por vez (pedido del usuario: no tener que bajar tanto): se elige arriba; arranca en el propio
	const todos = equiposLiga(t), ver = S.verClub != null && todos[S.verClub] ? S.verClub : todos[mio] ? mio : 0;
	const boton = (e, i) => `<button class="mo-page ${i === ver ? "on" : ""} ${duenos(e.n).length ? "gente" : ""}" data-act="ver-club" data-id="${i}" data-testid="ver-club">${club(t, i).icono} ${esc(club(t, i).nombre)}${quienEs(e.n)}</button>`;
	const conB = todos.length > 20;
	const selector = (conB ? [0, 1] : [0]).map((d) => `${conB ? `<p class="mo-eq-div">${esc(LG.NOMBRE_DIVISION[d])}</p>` : ""}<div class="mo-clubes">${todos.map((e, i) => (!conB || LG.divisionDe(i) === d ? boton(e, i) : "")).join("")}</div>`).join("");
	const e = todos[ver], c = club(t, ver), i = ver;
	const d = conB ? LG.divisionDe(i) : 0, tabla = LG.tabla(peleas, d), lugar = tabla.findIndex((x) => x.e === i), fila = tabla[lugar];
	const caja = t.mk ? e.din : LG.saldo(e, t.jornada), masa = LG.masaSalarial(e);
	const dato = (titulo, valor, pie = "") => `<div class="mo-eq-dato"><small>${titulo}</small><b>${valor}</b>${pie ? `<small>${pie}</small>` : ""}</div>`;
	const carta = (j) => {
		const k = j.k, s = st.get(k), pena = LG.penaDe(s), p = jugadorLiga(k, j.id), juega = LG.tierCon(j.t, pena);
		const estado = s?.susp ? ["mal", `🟥 Suspendido: afuera ${s.susp} fecha${s.susp > 1 ? "s" : ""}`] : LG.sinDescanso(j, s) ? ["mal", "⚠️ Tiene que descansar"] : s?.fuera ? ["mal", `🚑 Lesionado: afuera ${s.fuera} fecha${s.fuera > 1 ? "s" : ""}`] : s?.c ? ["ojo", `😮‍💨 Cansado: ${s.c} partido${s.c > 1 ? "s" : ""} seguido${s.c > 1 ? "s" : ""}`] : ["bien", "💪 Descansado"];
		const marcas = [e.cap === k ? "Ⓒ Capitán" : "", LG.esIdolo(e, k) ? "⭐ Intransferible" : "", s?.bien ? "📈 En alza" : "", s?.mal ? "📉 Mal momento" : "", j.prest ? `🔁 A préstamo de ${esc(LG.CLUBES[j.prest.de][0])}` : "", j.pct ? `${j.pct.v}% es de ${esc(LG.CLUBES[j.pct.n][0])}` : "", ...(j.b || []).map((x) => "💣 " + esc(x))].filter(Boolean);
		return `<div class="mo-mc-carta mo-eq-carta" data-testid="eq-jugador">${tierBadge({ tier: j.t, z: p?.z }, true)}<div class="mo-mc-foto">${foto(p)}</div><b class="mo-mc-nombre">${esc(p?.name || k)}</b><small class="mo-mc-serie">${esc(j.s || p?.serie || "")}</small>${avisoNoCalif(p)}
			<span class="mo-eq-estado ${estado[0]}">${estado[1]}</span>${juega !== j.t ? `<small class="mo-eq-juega">Hoy pelea como ${tierBadge({ tier: juega }, true)}</small>` : ""}
			<small>${s?.pj ? `Ganó <b>${s.pg}</b> de ${s.pj} peleas` : "Todavía no peleó"}${vNota(j.n)}</small>
			${marcas.length ? `<small class="mo-eq-marcas">${marcas.map((m) => `<i>${m}</i>`).join("")}</small>` : ""}
			<div class="mo-eq-plata"><span><small>Vale</small>${coin(j.p)}</span><span><small>Sueldo</small>${coin(LG.salarioDe(j))}</span></div></div>`;
	};
	return `${selector}<div data-testid="liga-equipos"><div class="mo-panel mo-equipo" style="--reg:${c.color}"><h3>${c.icono} ${esc(c.nombre)}${quienEs(e.n)}</h3><p class="mo-dim">👔 ${esc(c.presi)} · ${c.perfil.nombre}: ${c.perfil.lema}.</p>
		<div class="mo-eq-datos">${dato("En la tabla", fila?.pj ? `${lugar + 1}º` : "—", fila?.pj ? `${fila.pts} puntos · ${fila.g} G ${fila.p} P` : "sin partidos")}${dato("Caja", coin(caja), e.pre ? `cobró ${e.pre} de premio` : "para fichar")}${dato("Sueldos", `${masa} / ${LG.TOPE_SALARIOS}${LG.excedido(e) ? " ⚠️" : ""}`, `se pagan cada ${LG.CADA_SUELDO} fechas`)}${dato("Plantel", `${e.c.length} / ${LG.CUPO}`, "jugadores")}</div>
		<div class="mo-mc-grid">${e.c.map(carta).join("")}</div></div></div>`;
}

// "Que resuelvan solos": se autoriza solo lo que está en norma, despacio, para mirar.
const ESPERA_MERCADO = 4500;
function seguirSolos() {
	clearTimeout(S.mercadoTimer);
	S.mercadoTimer = setTimeout(() => {
		if (!S.mercadoAuto || !S.t?.mk || S.screen !== "torneo" || S.tab !== "mercado") { S.mercadoAuto = false; return; }
		if (!S.t.mk.pend) {
			if (!S.t.mk.porDias || S.t.mk.dia >= LG.DIAS) { S.mercadoAuto = false; S.msg = "No quedan pedidos: cerrá el mercado cuando quieras."; render(); return; }
			CA.pasarDiaLiga(S.t, S.roster.chars); guardarTorneo(S.t); render(); seguirSolos(); return;
		}
		decidir(true);
		if (S.t.mk) seguirSolos(); else S.mercadoAuto = false;
	}, ESPERA_MERCADO);
}
function decidir(aprobar) {
	if (!S.t?.mk) return;
	CA.resolverLiga(S.t, aprobar, S.roster.chars);
	S.msg = S.t.mk ? "" : "Se cerró el mercado. ¡Arranca la fecha!";
	if (!S.t.mk) S.tab = "fecha";
	guardarTorneo(S.t);
	render();
}

// ---------- torneo: jugar un combate ----------
function registrar(pc, wa, wb, ganador = null, grados = null) {
	CA.registrarCombate(S.t, pc, { wa, wb, ganador, grados });
	guardarTorneo(S.t);
	if (S.t.fase === "fin") { S.tab = "final"; S.auto = 0; subirRanking(); }
}

function registrarPartido(pc, duelos) {
	CA.registrarEquipos(S.t, pc, duelos);
	guardarTorneo(S.t);
	if (S.t.fase === "fin") { S.tab = "final"; S.auto = 0; subirRanking(); }
}

// Los argumentos del motor para el 5 contra 5: -p1 -p3 -p5… un equipo y -p2 -p4 -p6… el otro, por turnos.
function argvEquipos(t, pc) {
	const argv = ["-tmode1", "2", "-tmode2", "2"], clasicos = [];
	[pc.equipos.a, pc.equipos.b].forEach((lista, lado) => lista.forEach((idx, m) => {
		const p = t.part[idx], n = 2 * m + lado + 1;
		argv.push(`-p${n}`, p.id, `-p${n}.ai`, String(NIVEL_IA));
		if (p.pena || p.aj) argv.push(`-tier${n}`, p.tier);
	}));
	pc.equipos.a.forEach((a, m) => pc.equipos.b.forEach((b, k) => {
		const c = CA.peleadores(t, { a, b });
		if (c.clasico) clasicos.push(`${2 * m + 1}-${2 * k + 2}:${c.lider === null ? 0 : c.lider + 1}`);
	}));
	if (clasicos.length) argv.push("-clasicos", clasicos.join(","));
	return argv;
}

function textoFinArcade(t) {
	return t.puesto ? `${t.part[0].nombre}: ${AR.PUESTOS[t.puesto]}.` : `${t.part[0].nombre} no llegó al podio del Arcade: sigue siendo campeón del torneo.`;
}

function textoFinLiga(t) {
	if (t.jornada < LG.FECHAS) return "¡Terminó la fecha!";
	const primero = LG.tabla([...t.previas, ...CA.peleasLiga(t)])[0].e;
	return `¡${LG.CLUBES[t.eq[primero].n][0]} es campeón de la ${LG.NOMBRE_LIGA}!`;
}

function textoFinMundial(t) {
	const c = CA.campeonMundial(t);
	return c ? `🌍 ¡${c} es campeón del mundo!` : "¡Terminó la jornada del Mundial!";
}

// Simular = pelea de verdad (IA contra IA) a alta velocidad. El cálculo sin motor queda solo para las pruebas (?sinmotor).
function simularUno() {
	if (!SIN_MOTOR) { clearTimeout(S.autoTimer); S.t.auto = false; guardarTorneo(S.t); verCombate(true); return; }
	const pc = CA.proximoCombate(S.t);
	if (!pc) return;
	if (pc.equipos) {
		const t = S.t, duelos = CA.simularEquipos(t, pc);
		const vista = duelos.map((d) => ({ ...d, a: t.part[pc.equipos.a[d.m1]], b: t.part[pc.equipos.b[d.m2]] }));
		registrarPartido(pc, duelos);
		S.msg = "";
		animarEquipos(vista, pc.etiqueta, () => { render(); autoSiguiente(); });
		return;
	}
	const { a, b } = CA.peleadores(S.t, pc);
	const r = CA.simularCombate(a, b);
	registrar(pc, r.wa, r.wb, null, r.grados);
	S.msg = "";
	animarCombate(a, b, r.rounds, CL.esClasico(a.clave, b.clave) ? `🔥 CLÁSICO · ${pc.etiqueta}` : pc.etiqueta, () => { render(); autoSiguiente(); });
}
function simularTodo() {
	if (!SIN_MOTOR) { S.t.auto = true; S.t.rapido = true; guardarTorneo(S.t); verCombate(true); return; }
	let pc;
	while ((pc = CA.proximoCombate(S.t))) { if (pc.equipos) { CA.registrarEquipos(S.t, pc, CA.simularEquipos(S.t, pc)); continue; } const p = CA.peleadores(S.t, pc), r = CA.simularCombate(p.a, p.b); CA.registrarCombate(S.t, pc, { wa: r.wa, wb: r.wb, grados: r.grados }); }
	guardarTorneo(S.t);
	S.tab = "final"; S.auto = 0;
	subirRanking();
}

function verCombate(rapido = false) {
	const t = S.t, pc = CA.proximoCombate(t);
	if (!pc) return;
	const a = t.part[pc.a], b = t.part[pc.b];
	const stage = escenarioDe(t, pc);
	const uno = !pc.equipos;
	const argv = uno ? ["-p1", a.id, "-p1.ai", String(NIVEL_IA), "-p2", b.id, "-p2.ai", String(NIVEL_IA)] : argvEquipos(t, pc);
	argv.push("-s", stage, "-time", String(TIEMPO_ROUND));
	const clasico = uno ? CA.peleadores(t, pc) : { clasico: false };
	if (clasico.clasico) argv.push("-clasico", String(clasico.lider === null ? 0 : clasico.lider + 1));
	if (CA.esLigaRegional(t)) argv.push("-local", "1");
	// el que llega cansado o en mal momento pelea con el tier bajado
	if (uno && (a.pena || a.aj)) argv.push("-tier1", a.tier);
	if (uno && (b.pena || b.aj)) argv.push("-tier2", b.tier);
	// la velocidad se indica siempre, así "ver combate" no hereda la de "simular"
	argv.push(...argvVelocidad(rapido));
	if (SIN_MOTOR) { window.__mugenTorneoArgv = argv; toast("Combate: " + argv.join(" ")); return; }
	const marca = { id: t.id, tipo: pc.tipo, i: pc.i ?? null, r: pc.r ?? null, m: pc.m ?? null, res: null, tab: S.tab };
	lanzarMotor(t, pc, argv, rapido, KEY_PELEA, marca);
}
const argvVelocidad = (rapido) => (rapido ? ["-speedtest", String(VELOCIDAD_SIMULAR), "-nosound"] : ["-speed", "0"]);

// Arranca el motor. Al terminar deja el resultado en `marca` (guardada en `key`) y recarga la página.
function lanzarMotor(t, pc, argv, rapido, key, marca, banco = [[], []]) {
	const uno = !pc.equipos, stage = argv[argv.indexOf("-s") + 1];
	try { localStorage.setItem(key, JSON.stringify(marca)); } catch { /* */ }
	const enPelea = uno ? [t.part[pc.a], t.part[pc.b]] : [...pc.equipos.a, ...pc.equipos.b].map((i) => t.part[i]);
	const suplentes = argv.filter((_, i) => /^-p\d+$/.test(argv[i - 1]) && +argv[i - 1].slice(2) > 2 * LG.TITULARES);
	if (window.__mugenPreload) window.__mugenPreload({ chars: [...enPelea.map((p) => p.id), ...suplentes], stage });
	window.__mugenOnEngineExit = () => {
		const r = window.__mugenMatchResult;
		marca.res = r ? { winner: r.winner, w1: r.wins1, w2: r.wins2, l1: r.life1, l2: r.life2, gr: [r.grades1 || [], r.grades2 || []], duelos: uno ? null : Array.from(r.duels || [], (d) => ({ m1: d.m1, m2: d.m2, g1: !!d.g1, g2: !!d.g2, v1: d.v1, v2: d.v2, o1: d.o1 ?? d.m1, o2: d.o2 ?? d.m2 })), cambios: r.cambios || "" } : null;
		try { localStorage.setItem(key, JSON.stringify(marca)); } catch { /* */ }
		location.reload();
	};
	clearTimeout(S.autoTimer);
	$root.innerHTML = "";
	$root.classList.add("gone");
	document.getElementById("credit").style.display = "none";
	// en la liga con amigos, el apodo que le puso su dueño va al lado del nombre (pedido del usuario)
	const apodo = (p) => (key === KEY_PELEA_DUO && apodoDe(p.clave) ? ` (${apodoDe(p.clave)})` : "");
	const ficha = (p) => ({ nombre: p.nombre + apodo(p), serie: p.serie, z: p.z });
	window.__mugenPeleadores = uno ? { 1: ficha(enPelea[0]), 2: ficha(enPelea[1]) } : { 1: [...pc.equipos.a.map((i) => t.part[i]), ...banco[0]].map(ficha), 2: [...pc.equipos.b.map((i) => t.part[i]), ...banco[1]].map(ficha) };
	const campo = (S.roster.stageInfo || {})[stage];
	window.__mugenCampo = campo ? { nombre: campo.name, serie: campo.serie || null } : null;
	window.__mugenStartEngine(argv);
	if (!rapido) window.__mugenVelocidadMostrar?.();
}

// La pestaña en la que estaba; en la eliminatoria nunca se vuelve a la de grupos sola.
const pestana = (antes) => (S.t.fase === "fin" ? "final" : S.t.tipo === "mundial" ? (antes || "cruces") : S.t.tipo === "liga" ? (S.t.mk ? "mercado" : antes || "tablas") : CA.esLigaRegional(S.t) ? (antes === "partidos" || antes === "planteles" ? antes : "tablas") : S.t.fase === "llave" && (!antes || antes === "grupos") ? "llave" : antes || "grupos");

// Al volver de la pelea (la página se recarga al terminar el motor): registra el resultado.
function aplicarResultadoMotor() {
	let raw = null;
	try { raw = localStorage.getItem(KEY_PELEA); localStorage.removeItem(KEY_PELEA); } catch { /* */ }
	if (!raw || !S.t) return;
	let f; try { f = JSON.parse(raw); } catch { return; }
	const pc = CA.proximoCombate(S.t);
	const igual = pc && S.t.id === f.id && pc.tipo === f.tipo && (pc.i ?? null) === f.i && (pc.r ?? null) === f.r && (pc.m ?? null) === f.m;
	S.screen = "torneo";
	S.tab = pestana(f.tab);
	if (!igual) return; // peleas viejas no afectan a otro torneo
	const r = f.res;
	if (pc.equipos) {
		try {
			const filas = CA.registrarEquipos(S.t, pc, r?.duelos || []);
			guardarTorneo(S.t);
			const ga = filas.filter((x) => x.gan === x.a).length, gb = filas.length - ga;
			S.msg = `Resultado: ${LG.CLUBES[S.t.eq[filas[0].ea].n][0]} ${ga} - ${gb} ${LG.CLUBES[S.t.eq[filas[0].eb].n][0]}.`;
			if (S.t.fase === "fin") { S.tab = "final"; S.auto = 0; S.msg = textoFinLiga(S.t); subirRanking(); } else S.tab = pestana(f.tab);
		} catch { S.msg = "El combate no terminó: no se contó. Podés volver a verlo o simularlo."; S.auto = 0; }
		return;
	}
	if (!r || (r.winner !== 0 && r.winner !== 1)) { S.msg = "El combate no terminó: no se contó. Podés volver a verlo o simularlo."; S.auto = 0; return; }
	let ganador = null;
	if (r.w1 === r.w2) ganador = r.l1 !== r.l2 && r.l1 != null && r.l2 != null ? (r.l1 > r.l2 ? 0 : 1) : r.winner; // empate de rounds: define la vida restante
	registrar(pc, r.w1, r.w2, ganador, r.gr);
	if (S.t.fase !== "fin") S.tab = pestana(f.tab);
	const resultado = `${S.t.part[pc.a].nombre} ${r.w1} - ${r.w2} ${S.t.part[pc.b].nombre}`;
	const p = S.t.part[S.t.fase === "fin" ? S.t.campeon : 0];
	S.msg = S.t.fase === "fin" ? (S.t.tipo === "arcade" ? textoFinArcade(S.t) : S.t.tipo === "regional" ? (S.t.jornada === "oro" ? `¡${p.nombre} ganó el Regional Dorado!` : "¡Terminó la fecha!") : S.t.tipo === "liga" ? textoFinLiga(S.t) : S.t.tipo === "mundial" ? textoFinMundial(S.t) : S.t.tipo === "super" ? (S.t.sig.length === 1 ? `¡${p.nombre} ganó el Súper Torneo!` : "¡Terminó la jornada!") : `¡Terminó el torneo! Campeón: ${p.nombre}.`) : `Resultado: ${resultado}.`;
}
window.__mugenTorneoAplicar = (wa, wb) => { const pc = CA.proximoCombate(S.t); if (pc) registrar(pc, wa, wb, wa === wb ? 0 : null); render(); }; // solo pruebas con ?sinmotor

// "Ver todos seguidos": después de cada combate arranca el siguiente solo (con cuenta regresiva y botón para parar).
function autoSiguiente() {
	clearTimeout(S.autoTimer);
	if (!S.t || !S.t.auto || S.t.fase === "fin" || !CA.proximoCombate(S.t) || S.screen !== "torneo") return;
	S.auto = S.t.rapido ? ESPERA_RAPIDA : ESPERA_AUTO;
	const tick = () => {
		if (!S.t || !S.t.auto || S.screen !== "torneo") { S.auto = 0; render(); return; }
		S.auto--;
		if (S.auto <= 0) { S.auto = 0; verCombate(!!S.t.rapido); return; }
		render();
		S.autoTimer = setTimeout(tick, 1000);
	};
	render();
	S.autoTimer = setTimeout(tick, 1000);
}
function pararAuto() { clearTimeout(S.autoTimer); S.auto = 0; if (S.t) { S.t.auto = false; guardarTorneo(S.t); } }

// ---------- ranking global ----------
async function subirRanking() {
	const t = S.t;
	if (!t || t.fase !== "fin" || t.enviado) return;
	if (SIN_SUBIR) { window.__mugenDeltas = CA.deltasRanking(t); t.enviado = true; guardarTorneo(t); render(); return; }
	S.subiendo = true; S.subirError = ""; render();
	try {
		const { d, cl, nombres, pend } = CA.cuentaRanking(t), r = CA.resumenFinal(t);
		const cam = t.part[t.campeon], sub = t.part[t.sub];
		const up = {};
		up[`torneos/${t.id}`] = {
			fecha: serverTimestamp(), por: S.uid, porNombre: S.profile.name, size: t.size, total: r.total, tipo: t.tipo,
			campeon: { clave: cam.clave, nombre: cam.ent, id: cam.id }, sub: { clave: sub.clave, nombre: sub.ent },
			part: Object.fromEntries([...t.part.map((p) => p.clave), ...Object.keys(d)].map((k) => [k, true])),
			...(pend ? { pend } : {}),
			...(t.tipo === "arcade" ? { puesto: t.puesto } : {}),
			...(t.tipo === "super" ? { sig: t.sig } : {}),
			...(t.tipo === "mundial" ? { mj: JSON.stringify(CA.peleasMundial(t)), ...(t.nuevo ? { md: JSON.stringify(t.nuevo) } : {}), ...(CA.campeonMundial(t) ? { camp: CA.campeonMundial(t) } : {}) } : {}),
			...(t.tipo === "liga" ? { lp: JSON.stringify(CA.peleasLiga(t)), ...(LG.FECHAS_MERCADO.includes(t.jornada) ? { mer: JSON.stringify({ eq: t.eq, mov: t.mov, pg: t.pg }) } : {}) } : {}),
			...(t.tipo === "regional" ? { pel: CA.peleasRegional(t), ...(t.mitad ? { mitad: t.mitad } : {}), ...(t.jornada === 1 && t.mitad !== 2 ? { eq: t.eq, ver: t.ver } : {}), ...(t.lid ? { lid: t.lid } : {}) } : {}),
			...(t.tipo === "poder" || t.tipo === "classic" || t.tipo === "arcade" || t.tipo === "super" || t.tipo === "regional" || t.tipo === "liga" || t.tipo === "mundial" ? {} : { // el Classic no entra en la cuenta de los 10
				res: Object.fromEntries(Object.entries(d).map(([k, x]) => [k, PD.puntajeTorneo(x)])),
				vic: Object.fromEntries(Object.entries(d).map(([k, x]) => [k, x.v])),
				ver: Object.fromEntries(t.part.map((p) => [p.clave, p.id])),
			}),
		};
		for (const [k, x] of Object.entries(d)) {
			up[`ranking/${k}/nombre`] = nombres[k];
			up[`ranking/${k}/ult`] = t.id;
			for (const c of RK.CAMPOS) if (!(RK.OPCIONALES.includes(c) || RK.GRADOS.includes(c)) || x[c]) up[`ranking/${k}/${c}`] = increment(x[c]);
		}
		// el campeón normal queda anotado para el Shonen de Oro; los que juegan el de Oro salen de la lista
		if (r.oro) for (const p of t.part) up[`oro/${p.clave}/usado`] = t.id;
		else if (t.tipo === "normal") up[`oro/${cam.clave}`] = { id: cam.id, nombre: cam.ent, torneo: t.id };
		await update(rref(""), up);
		S.oro = null;
		t.enviado = true; guardarTorneo(t);
		S.ranking = null; // se vuelve a leer
		await subirClasicos(t, cl);
		S.historial = null;
		await cargarRanking(); // si se llegó a un corte, las etiquetas salen con este torneo
	} catch (e) {
		console.error(e);
		S.subirError = /PERMISSION/i.test(String(e)) ? "El servidor rechazó el resultado (puede que este torneo ya se haya sumado)." : humanError(e);
	}
	S.subiendo = false; render();
}

// Va en una escritura aparte: si fallara, el torneo y el ranking ya quedaron guardados.
async function subirClasicos(t, cl) {
	const up = {};
	for (const [k, rivales] of Object.entries(cl))
		for (const [r, x] of Object.entries(rivales)) {
			up[`clasicos/${k}/${r}/ult`] = t.id;
			up[`clasicos/${k}/${r}/v`] = increment(x.v);
			up[`clasicos/${k}/${r}/d`] = increment(x.d);
		}
	if (!Object.keys(up).length) return;
	try {
		const antes = S.profile?.mundo ? null : (await get(ref(db, "clasicos"))).val();
		await update(rref(""), up);
		// los tiers solo se mueven con peleas jugadas en el motor; lo de un mundo aparte no cambia los tiers de todos
		if (!S.profile?.mundo) await subirNiveles(t, t.partidos?.some((p) => p.sim) ? CA.peleasReales(t) : cl, antes);
	} catch (e) { console.error(e); }
}

// Las etiquetas de las series se calculan una vez por corte (16, 36, 56… torneos) y quedan guardadas.
async function cargarEtiquetas(todos) {
	const n = ET.corte(ET.contarTorneos(todos));
	S.etiquetas = {};
	if (!n) return;
	try {
		let lista = (await get(rref(`etiquetas/t${n}`))).val();
		if (!lista) {
			let anterior = null;
			for (let m = n - ET.CADA; m >= ET.PRIMER_CORTE && !anterior; m -= ET.CADA) anterior = (await get(rref(`etiquetas/t${m}`))).val()?.series || null;
			lista = { fecha: serverTimestamp(), series: ET.calcularEtiquetas(RK.armarRankingSeries(S.ranking, S.roster.chars, S.ligas, S.mundiales), anterior) };
			if (!SIN_SUBIR) await set(rref(`etiquetas/t${n}`), lista);
		}
		S.etiquetas = Object.fromEntries(Object.values(lista.series || {}).map((x) => [x.s, x]));
	} catch (e) { console.error(e); }
}
const etiquetaFija = (serie) => {
	const x = S.etiquetas?.[serie], t = ET.ETIQUETAS[x?.t], c = ET.CAMBIOS[x?.c];
	return (t ? `<span class="mo-etq e-${x.t}" data-testid="rk-etiqueta">${t.icono} ${t.nombre}</span>` : "") + (c ? `<small class="mo-etq-cambio">${c}</small>` : "");
};
// Además de la etiqueta del corte, las que se ven al momento: gigante, diminuto, eterno segundo y mejor de su región.
const marca = (clase, texto) => `<span class="mo-etq e-${clase}" data-testid="rk-insignia">${texto}</span>`;
const etiqueta = (serie, fila) => etiquetaFija(serie)
	+ (fila ? ET.insignias(fila).map((id) => marca(id, `${ET.INSIGNIAS[id].icono} ${ET.INSIGNIAS[id].nombre}`)).join("") : "")
	+ (S.mejores?.[serie] ? marca("region", `${RG.ESTILOS[S.mejores[serie] - 1]?.[0] || "🗺️"} El mejor de la ${S.mejores[serie]}.ª región`) : "");

async function cargarRanking() {
	if (S.ranking || S._rkCargando) return;
	S._rkCargando = true; S.rkError = "";
	try {
		// el Poder Dorado sale de todos los torneos guardados
		const todos = (await get(rref("torneos"))).val() || {};
		S.premios = calcular(todos); S.ligas = RG.ligasGanadas(todos); S.mundiales = MU.mundialesGanados(todos); S.mejores = RG.mejoresDeRegion(todos);
		// los clásicos ganados pesan en el índice: se leen antes de armar el ranking
		try { S.clasicos = (await get(rref("clasicos"))).val() || {}; } catch (e) { console.error(e); S.clasicos = {}; }
		const premios = { ...S.premios.porClave };
		for (const [k, x] of Object.entries(LG.premiosRanking(todos, tierDe))) premios[k] = { ...premios[k], ...x };
		S.ranking = RK.armarRanking((await get(rref("ranking"))).val(), premios, S.clasicos);
		await cargarEtiquetas(todos);
		const u = (await get(query(rref("torneos"), orderByChild("fecha"), limitToLast(8)))).val() || {};
		S.ultimos = Object.entries(u).map(([id, x]) => ({ id, ...x })).sort((a, b) => b.fecha - a.fecha);
	} catch (e) { S.ranking = []; S.rkError = "No se pudo cargar el ranking: " + humanError(e); }
	S._rkCargando = false;
	if (S.screen === "ranking") render();
}

// ---------- vistas ----------
function render() {
	if ($root.classList.contains("gone")) return;
	preloadSiguiente();
	const v = { miclub: vMiClub, duo: vDuo, amigos: vAmigos, loading: vLoading, profile: vProfile, menu: vMenu, nuevo: vNuevo, torneo: vTorneo, ranking: vRanking, personajes: vPersonajes, novedades: vNovedades, settings: vSettings }[S.screen] || vMenu;
	const focus = document.activeElement && document.activeElement.id;
	const vals = {};
	$root.querySelectorAll("input[id]").forEach((i) => { vals[i.id] = i.value; });
	const misma = S._screenDrawn === S.screen;
	if (!misma) { for (const k in vals) delete vals[k]; S._screenDrawn = S.screen; }
	const html = `<div class="mo-bg"></div>${topbar()}<main class="mo-main" data-screen="${S.screen}">${conVolverArriba(v())}</main>${S.error ? `<div class="mo-error" data-testid="error">${esc(S.error)}</div>` : ""}${S.toast ? `<div class="mo-toast" data-testid="toast">${esc(S.toast.msg)}</div>` : ""}`;
	// las pantallas que cambian solas (cuando el otro hace algo) se actualizan en el lugar
	if (misma && ["duo", "amigos", "menu"].includes(S.screen)) { const nuevo = document.createElement("div"); nuevo.innerHTML = html; parchar($root, nuevo); }
	else $root.innerHTML = html;
	if (S.screen === "ranking" && S.rkQ) ubicar();
	for (const [k, val] of Object.entries(vals)) { const el = document.getElementById(k); if (el) el.value = val; }
	if (focus) { const el = document.getElementById(focus); if (el) el.focus(); }
}
// Mientras se mira el torneo se adelanta la descarga del motor y de los dos próximos combatientes.
function preloadSiguiente() {
	if (S.screen !== "torneo" || !window.__mugenPreload || !S.t) return;
	const pc = CA.proximoCombate(S.t);
	if (!pc) return;
	if (!SIN_MOTOR && window.__mugenPrecache && S._adelanto !== S.t.id) {
		S._adelanto = S.t.id;
		// primero los que pelean antes; en la eliminatoria, solo los que siguen en carrera
		const orden = S.t.fase === "grupos" ? S.t.partidos.filter((p) => p.gan === null).flatMap((p) => [p.a, p.b]) : [pc.a, pc.b, ...S.t.llave.flat().filter((m) => m.gan == null).flatMap((m) => [m.a, m.b])];
		window.__mugenPrecache([...new Set(orden)].map((i) => S.t.part[i]?.id).filter(Boolean), [escenarioDe(S.t, pc)]);
	}
	const sig = `${S.t.id}:${pc.a}:${pc.b}`;
	if (S._preSig === sig) return;
	S._preSig = sig;
	window.__mugenPreload({ chars: [S.t.part[pc.a].id, S.t.part[pc.b].id], stage: escenarioDe(S.t, pc) });
}
// Botón "Volver" también arriba: toma el destino del "Volver" que ya trae cada pantalla abajo.
function conVolverArriba(html) {
	const m = /<button[^>]*data-go="([^"]+)"[^>]*>\s*Volver/.exec(html);
	return m ? `<button class="mo-back" data-go="${m[1]}" data-testid="back-top">\u2190 Volver</button>${html}` : html;
}
function topbar() {
	if (!S.profile) return `<header class="mo-top"><div class="mo-logo">SHONEN<b>RIVALS</b></div></header>`;
	const en = S.t && S.t.fase !== "fin";
	return `<header class="mo-top"><div class="mo-logo" data-go="menu">SHONEN<b>RIVALS</b></div>
	<nav>${en ? `<button class="mo-pill live" data-go="torneo" data-testid="nav-torneo">TORNEO EN CURSO</button>` : ""}<button class="mo-pill" data-go="ranking" data-testid="nav-ranking">RANKING</button></nav>
	<div class="mo-me"><span class="mo-av">${esc(S.profile.avatar || "")}</span><span>${esc(S.profile.name)}</span></div></header>`;
}
const vLoading = () => `<div class="mo-center"><div class="mo-spin"></div><p>Conectando…</p></div>`;

function vProfile() {
	const p = S.profile || {};
	return `<section class="mo-panel narrow"><h2>${S.profile ? "Perfil" : "Creá tu perfil"}</h2>
	<p class="mo-dim">Tu nombre aparece en los torneos que organizás.</p>
	<label>Nombre visible<input id="pf-name" maxlength="20" value="${esc(p.name || "")}" data-testid="profile-name" placeholder="Tu nombre"></label>
	<div class="mo-avatars">${AVATARS.map((a) => `<button class="mo-avpick ${a === (p.avatar || S._av || AVATARS[0]) ? "on" : ""}" data-av="${a}">${a}</button>`).join("")}</div>
	<button class="mo-btn primary" data-act="save-profile" data-testid="profile-save">${S.profile ? "Guardar" : "Continuar"}</button>
	${S.profile ? "" : `${S.cuentaMsg ? `<div class="mo-wip ok">${esc(S.cuentaMsg)}</div>` : ""}<button class="mo-btn ghost" data-act="cuenta-entrar" data-testid="cuenta-entrar">Ya guardé mi cuenta: entrar con Google</button>`}
	${S.profile ? `<button class="mo-btn ghost" data-go="settings">Volver</button>` : ""}</section>`;
}

function vMenu() {
	const t = S.t, enCurso = t && t.fase !== "fin", sinSumar = t && t.fase === "fin" && !t.enviado;
	if (S._screenDrawn !== "menu" || S.oro === null) cargarOro();
	return `<section class="mo-menu">
	<div class="mo-hero"><h1>TORNEOS<br><span>SIMULADOS</span></h1><p class="mo-dim">16 personajes al azar pelean solos. Cada combate suma al ranking global.</p></div>
	<div class="mo-cards">
	${conGoogle() ? "" : `<div class="mo-card hot" data-testid="menu-cuenta"><b>🔒 GUARDAR MI CUENTA</b>${vCuenta()}</div>`}
	${enCurso ? `<button class="mo-card hot" data-go="torneo" data-testid="menu-continuar"><b>CONTINUAR TORNEO</b><span>${CA.combatesRestantes(t)} combates por jugar</span></button>${btnCancelar("menu-cancelar")}` : ""}
	${sinSumar ? `<button class="mo-card hot" data-go="torneo" data-testid="menu-sumar"><b>SUMAR PUNTOS</b><span>El último torneo todavía no entró al ranking</span></button>${btnCancelar("menu-cancelar")}` : ""}
	<button class="mo-card" data-go="nuevo" data-testid="menu-torneo"><b>NUEVO TORNEO</b><span>Normal, Oro, Arcade, Classic, Corona, Súper y Regional</span></button>
	${tarjeta("cer-ver", "menu-premios", "🏅 ENTREGA DE PREMIOS", S.premios?.tandas.length ? "Ver la ceremonia de los últimos 10 torneos" : S.premios ? `Faltan ${PD.TORNEOS_POR_PREMIO - S.premios.jugados} torneos normales` : "Cada 10 torneos", !!S.premios?.tandas.length)}
	${vInvitaciones()}
	<button class="mo-card" data-go="amigos" data-testid="menu-amigos"><b>🤝 AMIGOS</b><span>${S.amigos && Object.keys(S.amigos).length ? `${Object.keys(S.amigos).length} en tu lista` : "Agregalos para invitarlos a tu liga"}</span></button>
	<button class="mo-card" data-go="duo" data-testid="menu-duo"><b>👥 LIGA CON AMIGOS</b><span>${S.salaCode ? "Seguir la liga con amigos" : "De 2 a 8 jugadores en la misma Liga Shonen"}</span></button>
	<button class="mo-card" data-go="personajes" data-testid="menu-personajes"><b>PERSONAJES</b><span>Los ${S.roster.chars.length} personajes, por serie y tier</span></button>
	<a class="mo-card" href="gimnasio.html" data-testid="menu-gimnasio" style="text-decoration:none;color:inherit"><b>🏋️ GIMNASIO</b><span>Para la compu: dejá personajes entrenando solos</span></a>
	<button class="mo-card" data-go="ranking" data-testid="menu-ranking"><b>RANKING</b><span>Los mejores personajes de todos los torneos</span></button>
	<button class="mo-card" data-go="novedades" data-testid="menu-novedades"><b>NOVEDADES</b><span>Qué se actualizó y cuándo</span></button>
	<button class="mo-card" data-go="settings" data-testid="menu-settings"><b>CONFIGURACIÓN</b><span>Perfil y sonido</span></button>
	</div></section>`;
}

const letraTier = (c) => (c.z ? "Z" : c.tier); // Z: etiqueta del usuario, las estadísticas son las de su tier
const tierBadge = (c, small) => !c || !c.tier ? "" : `<span class="mo-tier t-${esc(letraTier(c))} ${small ? "sm" : ""}">${c.z || c.tier === "S" ? letraTier(c) : "T" + esc(c.tier)}</span>`;
// Insignia de color del tier de un jugador de la Liga; con `pena`, también el tier con el que pelea hoy.
const tierJug = (j, c, pena = 0) => `${tierBadge({ tier: j.t, z: c?.z }, true)}${pena && LG.tierCon(j.t, pena) !== j.t ? ` → ${tierBadge({ tier: LG.tierCon(j.t, pena) }, true)}` : ""}`;
// Si el personaje se transforma, y hasta qué tier llega (dato para elegir en el mercado).
const transforma = (c) => (c?.formas?.length
	? `<small class="mo-mc-forma" title="${esc(c.formas.map((f) => f.nombre).join(" → "))}">🔄 Se transforma: ${c.formas.map((f) => (f.tier === "S" ? "S" : "T" + f.tier)).join(" → ")}</small>`
	: `<small class="mo-dim">Sin transformación</small>`);
const foto = (p) => (p && p.retrato ? `<img src="${esc(p.retrato)}" alt="" loading="lazy">` : "");
const marcador = (m) => (m.gan === null || m.gan === undefined ? "" : ` <em>${m.wa}-${m.wb}</em>`);

// ---------- Personajes: la grilla del antiguo selector, solo para mirar ----------
// ---------- páginas: grillas de hasta 5x5 (25 por página) con pestañas ----------
const POR_PAGINA = 25;
const sinPaginas = () => new URLSearchParams(location.search).has("sinpaginas"); // solo pruebas E2E: todo en una página
// Devuelve los elementos de la página actual de la grilla `clave` y la botonera (vacía si entra todo en una).
function paginar(items, clave, serieDe) {
	if (sinPaginas() || items.length <= POR_PAGINA) return { items, nav: "" };
	// Con `serieDe`, una serie nunca se parte entre dos páginas y si sola tiene más de 25
	// ocupa una página entera para ella, más larga.
	const paginas = [];
	if (serieDe) {
		// primer hueco: cada serie va a la primera página donde entra completa (así no quedan páginas casi vacías)
		for (let i = 0; i < items.length; ) {
			const sr = serieDe(items[i]);
			let j = i + 1;
			while (j < items.length && serieDe(items[j]) === sr) j++;
			const bloque = items.slice(i, j);
			let pg = paginas.find((q) => q.length + bloque.length <= POR_PAGINA);
			if (!pg) paginas.push(pg = []);
			pg.push(...bloque);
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

function charCard(c) {
	if (!c) return "";
	const bar = (v, max) => `<i style="width:${Math.min(100, Math.round(100 * v / max))}%"></i>`;
	return `<aside class="mo-charcard" data-testid="char-card">
	<div class="mo-cc-img">${c.retrato ? `<img src="${esc(c.retrato)}" alt="${esc(c.name)}">` : ""}</div>
	<div class="mo-cc-body"><h3>${esc(c.name)}</h3>
	<div class="mo-cc-tier">${tierBadge(c)} <span>${c.tier ? "Tier " + esc(letraTier(c)) : "Tier pendiente de configuración"}</span></div>
	<dl><dt>Vida</dt><dd data-testid="stat-vida"><b>${c.vida}</b><span class="mo-statbar">${bar(c.vida, 1500)}</span></dd>
	<dt>Ataque</dt><dd data-testid="stat-ataque"><b>${c.ataque}</b><span class="mo-statbar">${bar(c.ataque, 200)}</span></dd>
	<dt>Defensa</dt><dd data-testid="stat-defensa"><b>${c.defensa}</b><span class="mo-statbar">${bar(c.defensa, 200)}</span></dd></dl>
	${(c.formas || []).length ? `<div class="mo-cc-forms" data-testid="char-forms">Transformaciones: ${c.formas.map((f) => `${esc(f.nombre)} ${tierBadge({ id: c.id + "-" + f.tier, tier: f.tier }, true)}`).join(" → ")}</div>` : ""}
	${S.gimnasio?.[claveGim(c)]?.pj ? `<p data-testid="char-gimnasio">🏋️ Prueba de tier (gimnasio, torneos y ligas): ${S.gimnasio[RK.clave(c)].pj} peleas, ${S.gimnasio[RK.clave(c)].g} ganadas.${S.gimnasio[RK.clave(c)].listo ? " ✅ Tier de pelea confirmado." : ""}</p>` : ""}
	${c.ajuste ? `<p data-testid="char-ajuste">${c.ajuste > 0 ? "⬆️ Subió" : "⬇️ Bajó"} por su rendimiento (antes era tier ${esc(c.base.tier)}).</p>` : ""}
	${c.tier ? "" : `<p class="mo-dim">Sin tier asignado: usa los valores de su archivo MUGEN original.</p>`}</div>
	${c.sprite ? `<div class="mo-cc-sprite" data-testid="char-sprite"><img src="${esc(c.sprite)}" alt="Sprite de ${esc(c.name)}"></div>` : ""}</aside>`;
}
// sin mayúsculas, tildes ni signos: "gojo" encuentra "Gojo (Shinjuku)"
const llano = (s) => String(s || "").normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase().replace(/[^a-z0-9]+/g, " ").trim();

// Marca de los que ya terminaron la prueba del gimnasio (pedido del usuario)
const claveGim = (c) => (S._kg?.de === S.roster.chars ? S._kg : (S._kg = { de: S.roster.chars, m: NV.clavesGim(S.roster.chars, RK.clave) })).m.get(c.id);
const calificado = (c) => !!S.gimnasio?.[claveGim(c)]?.listo;
const marcaCalif = (si) => (si ? `<i class="mo-calif" data-testid="calificado" title="Su tier de pelea ya está confirmado">✔ CALIFICADO</i>` : "");

function vPersonajes() {
	const califs = new Set(S.roster.chars.filter(calificado).map(claveGim)).size;
	return `<section class="mo-panel mo-pjs" data-testid="personajes"><h2>Personajes <em data-testid="pj-cuenta">${S.roster.chars.length}</em></h2>
	${califs ? `<p class="mo-dim"><i class="mo-calif">✔ CALIFICADO</i> = ya terminó su prueba en el gimnasio (${califs} por ahora).</p>` : ""}
	<input type="search" class="mo-buscar" data-buscar="pj" data-testid="pj-buscar" placeholder="Buscar personaje o serie…" autocomplete="off" value="${esc(S.pjQ || "")}">
	<div class="mo-selwrap"><div data-pjg style="display:contents">${pjGrilla()}</div>${charCard(charDe(S.pjSel))}</div>
	<button class="mo-btn ghost" data-go="menu">Volver</button></section>`;
}

function pjGrilla() {
	const img = (c) => (c.retrato ? `<img src="${esc(c.retrato)}" alt="" loading="lazy">` : "");
	const card = (c) => `<button class="mo-char ${S.pjSel === c.id ? "on" : ""} ${calificado(c) ? "calif" : ""}" data-act="pj-ver" data-id="${esc(c.id)}" data-testid="pj-${esc(c.id)}">${img(c)}${tierBadge(c)}${marcaCalif(calificado(c))}<b>${esc(c.name)}</b></button>`;
	const items = agrupar(S.roster.chars);
	// el grupo abierto se despliega en su mismo lugar, así la página no se mueve
	const tarjeta = (it) => (it.grupo && it.grupo === S.grpOpen
		? `<div class="mo-grp" data-testid="grp-panel"><div class="mo-grp-top"><button class="mo-back" data-act="grp-close" data-testid="grp-close">\u2715 Cerrar</button><span>Versiones de ${esc(it.grupo)}</span></div>
		<div class="mo-roster">${it.miembros.map(card).join("")}</div></div>`
		: it.grupo
		? `<button class="mo-char ${it.miembros.every(calificado) ? "calif" : ""}" data-act="grp-open" data-id="${esc(it.grupo)}" data-testid="pj-grupo-${esc(it.grupo)}">${img(it.miembros[0])}${tierBadge(it.miembros[0])}<i class="mo-count">${it.miembros.length} personajes</i>${marcaCalif(it.miembros.every(calificado))}<b>${esc(it.grupo)}</b></button>`
		: card(it.c));
	let grilla;
	const q = llano(S.pjQ);
	if (q) {
		// buscando: las versiones del mismo personaje siguen juntas en una tarjeta
		const coincide = (c) => { const t = llano(`${c.name} ${c.grupo || ""} ${c.serie || ""}`); return q.split(" ").every((p) => t.includes(p)); };
		const hallados = items.filter((it) => (it.grupo ? it.miembros : [it.c]).some(coincide));
		grilla = `<div class="mo-rwrap" data-testid="pj-resultados">${hallados.length ? `<div class="mo-roster">${hallados.map(tarjeta).join("")}</div>` : `<p class="mo-dim" data-testid="pj-sin">No hay ningún personaje con ese nombre.</p>`}</div>`;
	} else {
		const serieDe = (it) => (it.grupo ? it.miembros[0] : it.c).serie || "";
		const pg = paginar(items, "pj", serieDe);
		let antes = null;
		const sep = (it) => {
			const sr = serieDe(it);
			const poner = sr && sr !== antes;
			antes = sr;
			return poner ? `<div class="mo-serie" data-testid="serie-${esc(sr)}"><small>SERIE</small><b>${esc(sr)}</b></div>` : "";
		};
		grilla = `<div class="mo-rwrap">${pg.nav}<div class="mo-roster">${pg.items.map((it) => sep(it) + tarjeta(it)).join("")}</div></div>`;
	}
	return grilla;
}

function vTorneo() {
	const t = S.t;
	if (!t) return vMenu();
	const pc = CA.proximoCombate(t);
	// en la Liga se cuentan partidos (5 contra 5), no peleas
	const porPartido = t.tipo === "liga" ? [...new Set(t.partidos.map((p) => p.g))] : null;
	const jugados = porPartido ? porPartido.filter((g) => t.partidos.every((p) => p.g !== g || p.gan !== null)).length : t.partidos.filter((p) => p.gan !== null).length + t.llave.reduce((s, r) => s + r.filter((m) => m.gan !== null).length, 0);
	const total = porPartido ? porPartido.length : CA.esLigaRegional(t) || t.tipo === "liga" || t.tipo === "mundial" ? t.partidos.length : t.tipo === "super" ? t.llave[0].length : t.grupos.length ? t.partidos.length + t.size / 2 - 1 : t.size - 1;
	const tabs = t.tipo === "mundial" ? [["cruces", "PARTIDOS"], ["tablas", "TABLAS"], ...(t.fase === "fin" ? [["final", "RESULTADO"]] : [])] : t.tipo === "liga" ? [["mercado", "MERCADO"], ["tablas", "TABLAS"], ["fecha", "FECHA"], ["equipos", "EQUIPOS"], ["galardones", "PREMIOS"], ...(t.fase === "fin" ? [["final", "RESULTADO"]] : [])] : [...(CA.esLigaRegional(t) ? [["tablas", "TABLAS"], ["planteles", "PLANTELES"]] : []), ...(CA.esLigaRegional(t) ? [] : t.grupos.length ? [["grupos", "GRUPOS"], ["llave", "LLAVE"]] : [["llave", "LLAVE"]]), ["partidos", "COMBATES"], ...(t.fase === "fin" ? [["final", "RESULTADO"]] : [])];
	if (t.fase === "fin" && !tabs.some(([k]) => k === S.tab)) S.tab = "final";
	if (S.tab === "miclub") S.tab = t.mk ? "mercado" : "fecha";
	let cuerpo = t.tipo === "mundial" && S.tab !== "final" ? (S.tab === "tablas" ? vZonasMundial(t) : vCruces(t)) : t.tipo === "liga" && S.tab !== "final" ? (S.tab === "mercado" ? vMercado(t) : S.tab === "fecha" ? vFecha(t) : S.tab === "equipos" ? vEquipos(t) : S.tab === "galardones" ? vGalardones(t) : vNoticias(t) + vZonas(t)) : S.tab === "llave" ? vLlave(t) : S.tab === "partidos" ? vPartidos(t) : S.tab === "final" && t.fase === "fin" ? vFinal(t) : CA.esLigaRegional(t) ? (S.tab === "planteles" ? vPlanteles(t) : vRegional(t)) : vGrupos(t);
	return `<section class="mo-lobby mo-cuadro" data-testid="torneo"><h2>${esc(t.nombre)}</h2>
	<div class="mo-bar"><i style="width:${Math.round((100 * jugados) / (total || 1))}%"></i></div>
	<p class="mo-dim" data-testid="tr-progreso">${jugados} de ${total} ${porPartido ? "partidos" : "combates"} · ${t.fase === "grupos" ? (t.tipo === "regional" ? "todos los partidos" : t.tipo === "liga" ? LG.nombreFecha(t.jornada).toLowerCase() : t.tipo === "mundial" ? MU.nombreJornada(t.jornada).toLowerCase() : "fase de grupos") : t.fase === "llave" ? "eliminatoria" : "terminado"}</p>
	${S.msg ? `<div class="mo-wip ok" data-testid="tr-msg">${esc(S.msg)}</div>` : ""}
	${pc && !mercadoAbierto(t) ? vProximo(t, pc) : ""}
	<div class="mo-pages" role="tablist">${tabs.map(([k, n]) => `<button class="mo-page ${S.tab === k ? "on" : ""}" data-act="tab" data-id="${k}" data-testid="tab-${k}">${n}</button>`).join("")}</div>
	${cuerpo}
	<div class="mo-inline">${t.fase === "fin" && t.tipo === "normal" && t.enviado ? `<button class="mo-btn primary" data-act="tr-arcade" data-testid="tr-arcade">🕹️ Jugar Arcade Dorado</button>` : ""}${t.fase === "fin" ? `<button class="mo-btn primary" data-go="nuevo" data-testid="tr-otro">Nuevo torneo</button>` : `<button class="mo-btn ghost" data-act="tr-abandon" data-testid="tr-abandon">Cancelar torneo</button>`}
	<button class="mo-btn ghost" data-go="menu">Volver al menú${t.fase === "fin" ? "" : " (el torneo se guarda)"}</button></div></section>`;
}

// Historial entre personajes: se baja una vez y se le suma lo del torneo en curso (todavía sin subir).
let pidiendoHistorial = false;
async function cargarHistorial() {
	if (pidiendoHistorial || S.historial) return;
	pidiendoHistorial = true;
	try { S.historial = (await get(rref("clasicos"))).val() || {}; if (S.screen === "torneo" && !$root.classList.contains("gone")) render(); }
	catch (e) { console.error(e); }
	pidiendoHistorial = false;
}
function historialEntre(t, a, b) {
	const h = { v: 0, d: 0, ...(S.historial?.[a.clave]?.[b.clave] || {}) };
	const hoy = t.enviado ? null : CL.deltasClasicos(t)[a.clave]?.[b.clave];
	return { v: h.v + (hoy?.v || 0), d: h.d + (hoy?.d || 0) };
}
// El cara a cara y lo que se dicen antes de pelear.
function vCruce(t, pc, a, b) {
	if (!S.historial) { cargarHistorial(); }
	const h = historialEntre(t, a, b);
	const marcador = h.v + h.d ? `Historial: ${esc(a.ent)} <b>${h.v} - ${h.d}</b> ${esc(b.ent)}` : "Primera vez que se cruzan";
	const semilla = mezcla(`${t.id}|${JSON.stringify(pc)}|${h.v}-${h.d}`) || 1;
	return `<div class="mo-cruce" data-testid="tr-cruce"><p class="mo-historial" data-testid="tr-historial">${marcador}</p>${dialogo(a, b, h, semilla)
		.map((x) => `<div class="mo-globo ${x.q ? "der" : "izq"}"><small>${esc([a, b][x.q].ent)}</small>${esc(x.texto)}</div>`).join("")}</div>`;
}

function vProximo(t, pc) {
	const equipo = (lista) => `<div>${lista.map((i, n) => `<div class="mo-row">${foto(t.part[i])}<span>${n + 1}. <b>${esc(t.part[i].nombre)}</b> ${tierBadge(t.part[i], true)}</span></div>`).join("")}</div>`;
	const { a, b, clasico, lider, local } = CA.peleadores(t, pc);
	const lado = (p) => `<div class="mo-next-in">${foto(p)}<div><b>${esc(p.nombre)}</b><br>${p.serie ? `<span class="mo-serie" data-testid="tr-serie">${esc(p.serie)}</span><br>` : ""}${tierBadge(p, true)} <span class="mo-dim">vida ${p.vida} · ataque ${p.ataque} · defensa ${p.defensa}</span></div></div>`;
	const auto = t.auto && S.auto > 0 ? `<p class="mo-dim" data-testid="tr-auto-cuenta">Próximo combate en ${S.auto} s…</p>` : "";
	const botones = `<div class="mo-inline"><button class="mo-btn primary big" data-act="tr-ver" data-testid="tr-ver">VER COMBATE</button>
	<button class="mo-btn" data-act="tr-sim" data-testid="tr-sim">Simular combate</button>
	${t.auto ? `<button class="mo-btn" data-act="tr-auto-stop" data-testid="tr-auto-stop">Parar</button>` : `<button class="mo-btn" data-act="tr-auto" data-testid="tr-auto">Ver todos seguidos</button>`}
	<button class="mo-btn ghost" data-act="tr-sim-todo" data-testid="tr-sim-todo">Simular lo que falta</button></div>`;
	if (pc.equipos) return `<div class="mo-panel mo-next" data-testid="tr-next"><h3>${esc(pc.etiqueta)}</h3><p class="mo-dim">Una sola pelea: el que gana sigue con la vida que le quedó.</p><div class="mo-teams small">${equipo(pc.equipos.a)}<div class="mo-vs">VS</div>${equipo(pc.equipos.b)}</div>${auto}${botones}</div>`;
	return `<div class="mo-panel mo-next" data-testid="tr-next"><h3>${esc(pc.etiqueta)} · próximo combate</h3>${local === 0 ? `<p class="mo-dim" data-testid="tr-local">🏠 Local: ${esc(a.nombre)} (sube un tier y suma +10)</p>` : ""}${clasico ? `<p class="mo-clasico" data-testid="tr-clasico">🔥 CLÁSICO 🔥</p><p class="mo-dim">Los dos juegan de local${lider === null ? "" : ` · ${esc([a, b][lider].nombre)} suma +5 por llevar más puntos`}</p>` : ""}
	<div class="mo-teams small">${lado(a)}<div class="mo-vs">VS</div>${lado(b)}</div>${vCruce(t, pc, a, b)}${auto}
	${botones}
	<p class="mo-dim">Simular = la misma pelea, a alta velocidad y sin sonido.</p></div>`;
}

function vGrupos(t) {
	return `<div class="mo-grupos" data-testid="grupos">${t.grupos.map((_, g) => {
		const tabla = CA.tablaGrupo(t, g);
		const jugado = t.partidos.some((p) => p.g === g && p.gan !== null);
		return `<div class="mo-panel mo-tabla" data-testid="grupo-${String.fromCharCode(65 + g)}"><h3>GRUPO ${String.fromCharCode(65 + g)}</h3>
		<table><thead><tr><th></th><th>Personaje</th><th title="Jugados">PJ</th><th title="Victorias">V</th><th title="Derrotas">D</th><th title="Rounds a favor / en contra">R</th><th title="Puntos de ranking">PTS</th></tr></thead><tbody>
		${tabla.map((x, i) => `<tr class="${jugado && i < 2 && t.partidos.every((p) => p.g !== g || p.gan !== null) ? "pasa" : ""}"><td>${i + 1}</td><td>${foto(t.part[x.i])}<span>${esc(t.part[x.i].nombre)}</span> ${tierBadge(t.part[x.i], true)}</td><td>${x.pj}</td><td>${x.v}</td><td>${x.d}</td><td>${x.rg}-${x.rp}</td><td><b>${x.pts}</b></td></tr>`).join("")}
		</tbody></table>${t.partidos.some((p) => p.g === g && p.des) ? `<p class="mo-dim" data-testid="grp-desempate">⚔️ Hay empate en puntos: desempate todos contra todos entre los empatados.</p>` : ""}</div>`;
	}).join("")}</div>`;
}

// Planteles de la Liga: los peleadores designados de cada anime y a quién le toca en esta fecha.
function vPlanteles(t) {
	const n = RG.POR_REGION;
	t.eq.forEach((e) => { e.cap ||= capitanDe(e.s, e.c, S.roster.chars, RK.clave); });
	return `<div class="mo-grupos" data-testid="regiones">${RG.regionesDe(t.eq).map((reg, r) => `<div class="mo-panel" style="--reg:${RG.ESTILOS[r][1]}"><h3><i>${RG.ESTILOS[r][0]}</i> ${r + 1}.ª · ${esc(reg)}</h3>
		${t.eq.slice(r * n, (r + 1) * n).map((e) => { const toca = RG.turno(e.c, t.jornada); return `<div class="mo-plantel"><b>${esc(e.s)}</b><div>${e.c.map((k) => { const c = CA.versionRegional(S.roster.chars, k, t.ver, t.edicion); return c ? `<span class="${k === toca ? "toca" : ""}">${foto(c)}<small>${e.cap === k ? "Ⓒ " : ""}${S.alza?.includes(k) ? "📈 " : ""}${esc(c.name)}</small></span>` : ""; }).join("")}</div></div>`; }).join("")}</div>`).join("")}</div>`;
}

// Tablas de la Liga Regional (por anime) o la llave del Regional Dorado.
function vRegional(t) {
	if (t.jornada === "oro") return vLlave(t);
	return `<div class="mo-grupos" data-testid="regiones">${CA.tablasRegionales(t).map((tabla, r) => `<div class="mo-panel mo-tabla" data-testid="region-${r + 1}" style="--reg:${RG.ESTILOS[r][1]}"><h3><i>${RG.ESTILOS[r][0]}</i> ${r + 1}.ª · ${esc(RG.REGIONES[r])}</h3>
		<table><thead><tr><th></th><th>Anime</th><th>PJ</th><th>G</th><th>P</th><th>PTS</th></tr></thead><tbody>
		${tabla.map((x, i) => `<tr class="${t.lid && i === 0 ? "pasa" : ""}"><td>${i + 1}</td><td><span>${esc(x.serie)}</span></td><td>${x.pj}</td><td>${x.g}</td><td>${x.p}</td><td><b>${x.pts}</b></td></tr>`).join("")}</tbody></table></div>`).join("")}</div>`;
}

function vLlave(t) {
	if (!t.llave.length) return `<div class="mo-panel"><p class="mo-dim">La eliminatoria empieza cuando termine la fase de grupos: pasan los 2 primeros de cada grupo.</p></div>`;
	const fila = (idx, m) => {
		if (idx === null || idx === undefined) return `<div class="mo-br-p tbd">${m.pasa ? "Pasa directo" : "Por definir"}</div>`;
		const p = t.part[idx];
		const cls = m.gan === idx ? "win" : m.gan !== null ? "lose" : "";
		return `<div class="mo-br-p ${cls}">${foto(p)}<span>${esc(p.nombre)}</span>${m.gan !== null ? `<em>${idx === m.a ? m.wa : m.wb}</em>` : ""}</div>`;
	};
	const pc = CA.proximoCombate(t);
	return `<div class="mo-bracket" data-testid="llave">${t.llave.map((r, ri) => `<div class="mo-br-col"><h4>${esc(CA.nombreEtapa(t, ri))}</h4>${r.map((m, mi) => `<div class="mo-br-m ${pc && pc.tipo === "llave" && pc.r === ri && pc.m === mi ? "now" : ""}">${fila(m.a, m)}${fila(m.b, m)}</div>`).join("")}</div>`).join("")}</div>`;
}

function vPartidos(t) {
	const filas = [];
	const lin = (etq, m) => `<div class="mo-row"><span><small class="mo-dim">${esc(etq)}</small><br>${esc(t.part[m.a].nombre)} <b>vs</b> ${esc(t.part[m.b].nombre)}</span><span>${m.gan === null ? `<span class="mo-dim">pendiente</span>` : `<b>${m.wa}-${m.wb}</b> · ganó ${esc(t.part[m.gan].nombre)}`}</span></div>`;
	for (const p of t.partidos) filas.push(lin(t.tipo === "regional" ? `${t.jornada === "oro" ? "Regional Dorado" : `${RG.ESTILOS[p.g][0]} ${RG.REGIONES[p.g]}`}${p.des ? " · desempate" : ""}` : `Grupo ${String.fromCharCode(65 + p.g)} · ${p.des ? "desempate" : "jornada " + (p.j + 1)}`, p));
	t.llave.forEach((r, ri) => r.forEach((m) => { if (m.a !== null && m.b !== null) filas.push(lin(CA.nombreEtapa(t, ri), m)); }));
	return `<div class="mo-panel" data-testid="partidos">${filas.join("")}</div>`;
}

function vFinal(t) {
	const r = CA.resumenFinal(t);
	const cam = t.part[t.campeon], sub = t.part[t.sub];
	const f = (i) => r.filas[i];
	const orden = r.filas.slice().sort((x, y) => y.pts + y.premio - (x.pts + x.premio));
	const estado = S.subiendo ? `<div class="mo-wip" data-testid="tr-subir-estado"><div class="mo-spin small"></div> Sumando los puntos al ranking global…</div>`
		: t.enviado ? `<div class="mo-wip ok" data-testid="tr-subir-estado">${t.tipo === "regional" && t.mitad && (t.jornada !== RG.FECHAS || t.mitad === 1) ? "✔ Guardado. Los puntos se suman al ranking cuando termine el Regional." : "✔ Puntos sumados al ranking global"}</div>`
		: `<div class="mo-wip" data-testid="tr-subir-estado">${esc(S.subirError || "Todavía no se sumaron los puntos al ranking global.")} <button class="mo-btn small primary" data-act="tr-subir" data-testid="tr-subir">Reintentar</button></div>`;
	if (t.tipo === "regional") {
		if (t.jornada === "oro") return `<div data-testid="tr-final"><div class="mo-panel mo-champ"><h2>🥇 CAMPEÓN DEL ${esc(t.nombre)}</h2>${foto(cam)}<h3>${esc(cam.nombre)}</h3><p>Suma <b>+${RK.PESOS.regc}</b> al ranking.</p></div>${estado}${vRegional(t)}</div>`;
		const campeones = t.lid ? `<div class="mo-panel" data-testid="regional-campeones"><h3>Campeones de región · +${RK.PESOS.lreg} para cada anime</h3>${t.lid.map((x, r) => `<div class="mo-row"><span>${RG.ESTILOS[r][0]} ${esc(RG.REGIONES[r])}: <b>${esc(x.s)}</b></span><small>su figura: ${esc(porClave(x.clave)?.grupo || porClave(x.clave)?.name || x.clave)}</small></div>`).join("")}</div>` : "";
		return `<div data-testid="tr-final">${estado}${campeones}${vRegional(t)}</div>`;
	}
	if (t.tipo === "mundial") return `<div data-testid="tr-final"><div class="mo-panel mo-champ"><h2>${esc(textoFinMundial(t))}</h2>${CA.campeonMundial(t) ? `<p>Suma <b>+${RK.PESOS.mundial}</b> en el ranking de series.</p>` : ""}</div>${estado}${vCruces(t)}${vZonasMundial(t)}</div>`;
	if (t.tipo === "liga") return `<div data-testid="tr-final"><div class="mo-panel mo-champ"><h2>${esc(textoFinLiga(t))}</h2></div>${estado}${vNoticias(t)}${vUltimoPremio(t)}${vPremios(t)}${vFecha(t)}${vZonas(t)}</div>`;
	if (t.tipo === "super") {
		if (t.sig.length === 1) return `<div data-testid="tr-final"><div class="mo-panel mo-champ"><h2>🌟 CAMPEÓN DEL ${esc(t.nombre)}</h2>${foto(cam)}<h3>${esc(cam.nombre)}</h3><p>Suma <b>+${RK.PESOS.supc}</b> al ranking.</p></div>${estado}</div>`;
		const nombre = (x) => (S.roster.chars.find((c) => c.id === x.id) || porClave(x.clave))?.name || x.clave;
		return `<div data-testid="tr-final"><div class="mo-panel"><h3>Pasan a ${esc(SU.RONDAS[t.jornada].toLowerCase())}: ${t.sig.length}</h3><p>${t.sig.map((x) => esc(nombre(x))).join(" · ")}</p></div>${estado}</div>`;
	}
	if (t.tipo === "arcade") {
		const ganadas = t.llave.filter((x) => x[0].gan === 0).length;
		return `<div data-testid="tr-final"><div class="mo-panel mo-champ"><h2>🕹️ ${esc(t.puesto ? AR.PUESTOS[t.puesto] : "Fin del Arcade")}</h2>${foto(cam)}<h3>${esc(cam.nombre)}</h3><p>Ganó ${ganadas} de ${AR.RIVALES} peleas.${t.puesto ? ` Suma <b>+${RK.PESOS["arc" + t.puesto]}</b> al ranking.` : ""} Cada pelea ganada vale +${RK.PESOS.v + RK.PESOS.arv}.</p></div>${estado}</div>`;
	}
	if (t.tipo === "poder") return `<div data-testid="tr-final"><div class="mo-panel mo-champ"><h2>🏅 ${esc(t.nombre)}</h2>${foto(cam)}<h3>${esc(cam.nombre)}</h3><p>${t.id.startsWith("copa") ? `Ganó la copa y se lleva <b>👑 ${PD.CORONA}</b>.` : "Ganó el desempate y se lleva el premio."}</p></div>${estado}</div>`;
	return `<div data-testid="tr-final">
	<div class="mo-teams small"><div class="mo-panel mo-champ"><h2>CAMPEÓN ★</h2>${foto(cam)}<h3>${esc(cam.nombre)}</h3><p>${f(t.campeon).pts} pts en sus combates + <b>${r.premioCampeon}</b> de premio (el doble de lo que hizo)</p></div>
	<div class="mo-vs"></div><div class="mo-panel mo-champ" style="border-color:#c0c7d1"><h2>SUBCAMPEÓN ☆</h2>${foto(sub)}<h3>${esc(sub.nombre)}</h3><p>${f(t.sub).pts} pts en sus combates + <b>${r.premioSub}</b> de premio (la mitad de lo que hizo)</p></div></div>
	${estado}
	<div class="mo-panel mo-tabla mo-final"><h3>Puntos que suma cada personaje al ranking</h3><table><thead><tr><th>Personaje</th><th>V</th><th>D</th><th>Combates</th><th>Premio</th><th>Total</th></tr></thead><tbody>
	${orden.map((x) => `<tr><td>${foto(t.part[x.i])}<span>${esc(t.part[x.i].ent)}</span></td><td>${x.v}</td><td>${x.d}</td><td>${x.pts}</td><td>${x.premio || "—"}</td><td><b>${x.pts + x.premio}</b></td></tr>`).join("")}</tbody></table></div></div>`;
}

// Nombre, versiones y serie de una fila del ranking, para el buscador.
const textoRk = (x) => [x.nombre, ...S.roster.chars.filter((c) => RK.clave(c) === x.clave).map((c) => `${c.name} ${c.serie || ""}`)].join(" ");

// Buscador del ranking: no esconde filas (se ve el puesto), resalta las que coinciden y lleva hasta una.
function ubicar() {
	const box = document.querySelector(".mo-rk-scroll"), aviso = document.querySelector('[data-testid="rk-hallado"]');
	if (!box || !aviso) return;
	const q = llano(S.rkQ), filas = [...box.querySelectorAll("tbody tr")];
	filas.forEach((f) => f.classList.remove("mo-hit", "mo-hit-on"));
	const hallados = q ? filas.filter((f) => q.split(" ").every((p) => f.dataset.q.includes(p))) : [];
	// primero las filas cuyo nombre empieza como lo escrito
	hallados.sort((a, b) => b.dataset.q.startsWith(q) - a.dataset.q.startsWith(q));
	hallados.forEach((f) => f.classList.add("mo-hit"));
	const fila = hallados[(S.rkN || 0) % (hallados.length || 1)];
	aviso.textContent = !q || !filas.length ? "" : !fila ? "No está en el ranking (todavía no jugó ningún torneo)." : hallados.length > 1 ? `${hallados.length} coincidencias: Enter para pasar a la siguiente.` : "";
	if (!fila) return;
	fila.classList.add("mo-hit-on");
	document.querySelector('[data-testid="rk-buscar"]').scrollIntoView({ block: "start" });
	box.scrollTop += fila.getBoundingClientRect().top - box.getBoundingClientRect().top - 2 * fila.offsetHeight; // queda arriba: el teclado tapa la mitad de abajo
}

// Podio: los 3 primeros en grande (el 1º al centro).
function podio(filas, series) {
	const uno = (x, n) => {
		const c = porClave(series ? x.mejor.clave : x.clave);
		return `<div class="mo-pod p${n}" data-act="${series ? "rk-serie" : "rk-ver"}" data-id="${esc(series ? x.nombre : x.clave)}" role="button" tabindex="0"><i class="mo-pod-medalla">${["👑", "🥈", "🥉"][n - 1]}</i><div class="mo-pod-foto">${c ? foto(c) : ""}</div>
		<b>${esc(x.nombre)}</b>${series ? "" : `<span class="mo-pod-serie">${esc(serieDeClave(x.clave))}</span>`}<span class="mo-pod-pts">${x.pts}<small> pts</small></span><span class="mo-pod-sub">★ ${x.cam + x.camo} · ${RK.porcentaje(x)}% victorias</span><em>${n}</em></div>`;
	};
	return `<div class="mo-podio" data-testid="rk-podio">${filas.slice(0, 3).map((x, i) => uno(x, i + 1)).join("")}</div>`;
}
const barraV = (x) => `<span class="mo-wr"><b>${RK.porcentaje(x)}%</b><i><u style="width:${RK.porcentaje(x)}%"></u></i></span>`;

// Ficha con todas las estadísticas de un personaje o de una serie. Se abre encima del ranking, sin redibujarlo (no se mueve la lista).
// Quien jugó una final también jugó semis y cuartos (los torneos viejos solo guardaron las finales).
const semisDe = (x) => Math.max(x.semi, x.fin), cuartosDe = (x) => Math.max(x.cua, semisDe(x));
const serieDeClave = (k) => (S.roster.chars.find((c) => c.serie && RK.clave(c) === k) || {}).serie || "";
const bloque = (titulo, datos) => `<h4>${titulo}</h4><dl>${datos.map(([n, v]) => `<div><dt>${n}</dt><dd>${v}</dd></div>`).join("")}</dl>`;
const estadisticasFicha = (x, cuartos, semis) => `${bloque("Torneos", [["Participaciones", x.tor], ["Cuartos de final", cuartos], ["Semifinales", semis], ["Finales", x.fin], ["★ Campeón", x.cam], ["☆ Subcampeón", x.sub], ["★ Shonen de Oro", x.camo], ["☆ Final de Oro", x.subo], ["⚔️ Campeón Classic", x.camc || 0], ["⚔️ Final Classic perdida", x.subc || 0], ["👑 La Corona Shonen", x.corona || 0], ["🏅 Poder Dorado", x.poder || 0], ["⚔️ Más victorias", x.maxv || 0], ["🎟️ Más participaciones", x.maxp || 0], ["🎖️ Premios de serie", x.pser || 0], ["🦍 The Beast", x.beast || 0], ["🥊 Liga: más rounds", x.lrounds || 0], ["📋 Liga: más partidos", x.lpart || 0], ["📅 Personaje del mes", x.lmes || 0], ["⭐ Personaje de la fecha", x.lfecha || 0], ["🕹️ Campeón Arcade Dorado", x.arc1 || 0], ["🕹️ Subcampeón Arcade", x.arc2 || 0], ["🕹️ Tercero Arcade", x.arc3 || 0], ["🕹️ Peleas ganadas en Arcade", x.arv || 0], ["🌟 Campeón Súper Torneo", x.supc || 0], ["🥇 Campeón Regional Dorado", x.regc || 0], ["🥇 Peleas ganadas en el Dorado", x.regv || 0], ...(x.lreg === undefined ? [] : [["🗺️ Ligas Regionales ganadas", x.lreg]])])}
	${bloque("Combates", [["Jugados", x.pj], ["Victorias", x.v], ["Derrotas", x.d], ["% de victorias", RK.porcentaje(x) + "%"], ["🔥 Clásicos ganados", x.clv || 0], ["Rounds ganados", x.rg], ["Rounds perdidos", x.rp], ["Puntos por torneo", x.tor ? (x.pts / x.tor).toFixed(1) : 0], ["Índice del ranking", x.indice]])}
	${bloque("Rounds ganados por nota", RK.GRADOS.map((c) => [`Rounds ganados con ${c[1].toUpperCase()}`, x[c] || 0]))}`;
// Clásicos: el total y el historial contra cada rival.
function clasicosFicha(k) {
	const rivales = CL.rivalesDe(k).map((r) => ({ r, c: porClave(r), v: 0, d: 0, ...(S.clasicos?.[k]?.[r] || {}) })).filter((x) => x.c);
	if (!rivales.length) return "";
	const v = rivales.reduce((s, x) => s + x.v, 0), d = rivales.reduce((s, x) => s + x.d, 0);
	return `<div data-testid="rk-clasicos">${bloque("🔥 Clásicos", [["Jugados", v + d], ["Ganados", v], ["Perdidos", d]])}
	<div class="mo-ficha-clasicos">${rivales.map((x) => `<div>${foto(x.c)}<b>vs ${esc((S.ranking || []).find((f) => f.clave === x.r)?.nombre || x.c.grupo || x.c.name)}</b><span>${x.v + x.d ? `${x.v} ganados · ${x.d} perdidos` : "sin jugar"}</span></div>`).join("")}</div></div>`;
}
const NOTA_FICHA = `<p class="mo-dim">Los cuartos y las semifinales se empezaron a anotar el 26/12; de antes solo se saben los de quienes llegaron a la final. Las notas de los rounds se anotan desde el 29/12 a la noche.</p>`;

function abrirFicha(cuerpo) {
	const el = document.createElement("div");
	el.className = "mo-ficha"; el.dataset.testid = "rk-ficha"; el.dataset.act = "rk-cerrar";
	el.innerHTML = `<div class="mo-ficha-caja" role="dialog" aria-modal="true">
	<button class="mo-back" data-act="rk-cerrar" data-testid="rk-ficha-cerrar">\u2715 Cerrar</button>
	${cuerpo}</div>`;
	cerrarFicha();
	$root.appendChild(el);
}
const cabecera = (c, nombre, detalle, x, tier) => `<div class="mo-ficha-top">${c ? foto(c) : ""}<div><b>${esc(nombre)}</b><span>${esc(detalle)}</span><span>Puesto <strong>#${x.pos}</strong> ${tier} · <strong>${x.pts}</strong> puntos</span></div></div>`;

function fichaRk(k) {
	const x = (S.ranking || []).find((f) => f.clave === k);
	if (!x) return;
	const t = RK.tierRanking(x.pos);
	abrirFicha(`${cabecera(porClave(k), x.nombre, serieDeClave(k), x, `<i class="mo-rt r-${t}">${t}</i>`)}
	${estadisticasFicha(x, cuartosDe(x), semisDe(x))}
	${clasicosFicha(k)}
	${NOTA_FICHA}`);
}

function fichaSerie(nombre) {
	const x = RK.armarRankingSeries(S.ranking || [], S.roster.chars, S.ligas, S.mundiales).find((f) => f.nombre === nombre);
	if (!x) return;
	const suyos = (S.ranking || []).filter((f) => serieDeClave(f.clave) === nombre);
	const suma = (fn) => suyos.reduce((s, f) => s + fn(f), 0);
	abrirFicha(`${cabecera(porClave(x.mejor.clave), x.nombre, `${x.personajes} personajes jugaron`, x, "")}
	${etiqueta(nombre, x) ? `<p>${etiqueta(nombre, x)}</p>` : ""}${[ET.ETIQUETAS[S.etiquetas?.[nombre]?.t], ...ET.insignias(x).map((id) => ET.INSIGNIAS[id])].filter(Boolean).map((e) => `<p class="mo-dim">${e.icono} ${e.texto}</p>`).join("")}
	${estadisticasFicha(x, suma(cuartosDe), suma(semisDe))}
	<p class="mo-dim">Suma lo de todos sus personajes: si en un torneo jugaron dos, cuenta dos participaciones.</p>
	<h4>Sus personajes</h4>
	<div class="mo-ficha-lista">${suyos.map((f) => { const c = porClave(f.clave); return `<button data-act="rk-ver" data-id="${esc(f.clave)}">${c ? foto(c) : ""}<b>${esc(f.nombre)}</b><small>#${f.pos} · ${f.pts} pts · ${f.tor} torneos · ★ ${f.cam + f.camo}</small></button>`; }).join("")}</div>
	${NOTA_FICHA}`);
}
const cerrarFicha = () => $root.querySelector(".mo-ficha")?.remove();

// Columnas del ranking: icono y nombre completo, para que se entienda de un vistazo.
const COLUMNAS = [["💎", "Puntos", "pts"], ["🎟️", "Participa\u00ADciones", "part"], ["✅", "Ganadas", "v"], ["❌", "Perdidas", "d"], ["📊", "% ganadas", "pct"], ["⚔️", "Finales", "fin"], ["🏆", "Campeón", "cam"], ["🥈", "Sub campeón", "sub"], ["🌟", "Campeón de Oro", "oro"], ["✨", "Sub de Oro", "subo"], ["🏅", "Poder Dorado", "poder"]];
const cabeceraTabla = (quien, extra) => `<tr><th>Puesto</th><th>${quien}</th>${[...COLUMNAS, ...(extra ? [extra] : [])].map(([i, n, c]) => `<th class="mo-c-${c}"><i aria-hidden="true">${i}</i>${n.replace(" ", "<br>")}</th>`).join("")}</tr>`;
// un cero se ve apagado, para que salte lo que cada uno logró
const dato = (clase, n) => `<td class="mo-c-${clase}${n ? "" : " cero"}">${n ? `<span>${n}</span>` : "—"}</td>`;
const celdas = (x, peleadores) => `<td class="mo-c-pts"><b>${x.pts}</b></td>${dato("part", x.tor)}${dato("v", x.v)}${dato("d", x.d)}<td class="mo-c-pct">${barraV(x)}</td>${dato("fin", x.fin)}${dato("cam", x.cam)}${dato("sub", x.sub)}${dato("oro", x.camo)}${dato("subo", x.subo)}${dato("poder", x.poder)}${peleadores === undefined ? "" : dato("tor", peleadores)}`;

// Quién juega cada copa y cómo se gana (pedido del usuario), en el ranking global.
const COPAS = [
 [
  "⚔️ Torneo normal",
  "16 personajes distintos al azar.",
  "4 grupos de 4, todos contra todos; pasan 2 por grupo a cuartos, semifinal y final.",
  "Ganando la final. El campeón duplica sus puntos y el subcampeón suma la mitad de los suyos."],
 [
  "🏆 Shonen de Oro",
  "Los 16 campeones distintos más antiguos de torneos normales.",
  "Mismo formato que el torneo normal.",
  "Se habilita al juntar 16 campeones distintos. Vale el doble en el ranking."],
 [
  "🕹️ Arcade Dorado",
  "El campeón de un torneo normal contra los 6 campeones anteriores.",
  "Uno atrás de otro, del más viejo al más nuevo; si pierde, se termina.",
  "6 ganadas: campeón. 4: subcampeón. 2: tercero."],
 [
  "🗡️ Torneo Classic",
  "8 clásicos al azar (16 personajes).",
  "Eliminación directa: los octavos son los clásicos.",
  "Uno cada 10 torneos. Lo gana el que queda en pie."],
 [
  "🌟 Súper Torneo Shonen",
  "100 personajes al azar.",
  "Eliminación directa en 7 jornadas, que se abren después de los torneos 1, 3, 4, 6, 7, 9 y 10. En la primera, algunos pasan libres.",
  "El último que queda."],
 [
  "🏅 Premios cada 10 torneos",
  "Los que participaron en esos 10 torneos.",
  "Poder Dorado (el que mejor rindió), Más victorias, Más participaciones y el mejor de cada serie. Los empates de los tres primeros se pelean.",
  "Por lo hecho en los 10 torneos."],
 [
  "👑 Copa de Leyendas · La Corona Shonen",
  "Los ganadores del premio de serie (hasta 64).",
  "Eliminación directa, después de la entrega.",
  "El campeón se lleva La Corona Shonen."],
 [
  "🗺️ Liga Regional",
  "18 regiones de 6 series, con 5 peleadores por serie.",
  "Ida y vuelta, 10 fechas, contra las otras series de su región. Cada serie pelea con sus personajes por turno.",
  "La serie que termina primera es campeona de su región."],
 [
  "🌍 Mundial de Animes",
  "48 series: las 2 primeras de cada región y 12 que salen de un repechaje entre los 18 terceros.",
  "12 grupos; pasan 2 y los 8 mejores terceros, y sigue eliminación directa hasta la final. 9 jornadas, una por torneo normal.",
  "La serie que gana la final es campeona del mundo."],
 [
  "⚽ Liga Shonen",
  "Primera y Segunda División, 20 clubes cada una.",
  "Todos contra todos ida y vuelta (38 fechas). Cada partido es una pelea de 5 contra 5 en cadena.",
  "El primero de cada tabla. Los 2 últimos de Primera bajan y los 2 primeros de la B suben. THE BEAST es para el mejor de Primera."]
];
const vCopas = () => `<details class="mo-como" data-testid="rk-copas"><summary>¿Quién juega y cómo se ganan las copas?</summary>${COPAS.map(([n, quien, como, gana]) => `<p class="mo-dim"><b>${n}</b><br><b>Juegan:</b> ${quien}<br><b>Formato:</b> ${como}<br><b>Se gana:</b> ${gana}</p>`).join("")}</details>`;

function vRanking() {
	cargarRanking();
	const lista = S.ranking;
	const medalla = (n) => (n === 1 ? "🥇" : n === 2 ? "🥈" : n === 3 ? "🥉" : n);
	const tabla = !lista ? `<p class="mo-dim">Cargando…</p>` : !lista.length ? `<p class="mo-dim" data-testid="rk-vacio">${esc(S.rkError || "Todavía no hay resultados: jugá un torneo para abrir el ranking.")}</p>`
		: `<table class="mo-rk" data-testid="ranking-table"><thead>${cabeceraTabla("Personaje")}</thead><tbody>
		${lista.map((x) => { const c = porClave(x.clave); return `<tr data-testid="rk-${esc(x.clave)}" data-act="rk-ver" data-id="${esc(x.clave)}" tabindex="0" data-q="${esc(llano(textoRk(x)))}" class="${x.pos <= 3 ? "mo-top" + x.pos : ""}"><td class="mo-rk-pos">${medalla(x.pos)} <span class="mo-rt r-${RK.tierRanking(x.pos)}" data-testid="rk-tier">${RK.tierRanking(x.pos)}</span></td><td>${c ? foto(c) : ""}<span class="mo-rk-nom">${esc(x.nombre)}<small class="mo-dim">${esc(serieDeClave(x.clave))}</small></span></td>${celdas(x)}</tr>`; }).join("")}</tbody></table>`;
	const porSeries = S.rkTab === "series";
	const series = porSeries && lista && lista.length ? RK.armarRankingSeries(lista, S.roster.chars, S.ligas, S.mundiales) : null;
	const tablaSeries = series && `<table class="mo-rk" data-testid="ranking-series"><thead>${cabeceraTabla("Serie", ["👥", "Peleadores", "tor"])}</thead><tbody>
		${series.map((x) => { const c = porClave(x.mejor.clave); return `<tr data-act="rk-serie" data-id="${esc(x.nombre)}" tabindex="0" data-q="${esc(llano(x.nombre))}" class="${x.pos <= 3 ? "mo-top" + x.pos : ""}"><td>${medalla(x.pos)}</td><td>${c ? foto(c) : ""}<span>${esc(x.nombre)}<br><small class="mo-dim">mejor: ${esc(x.mejor.nombre)}</small>${etiqueta(x.nombre, x)}</span></td>${celdas(x, x.personajes)}</tr>`; }).join("")}</tbody></table>`;
	const ult = S.ultimos && S.ultimos.length ? `<div class="mo-panel"><h3>Últimos torneos</h3>${S.ultimos.filter((x) => x && x.campeon && x.sub).map((x) => `<div class="mo-row"><span>${x.tipo === "mundial" ? (x.camp ? `🌍 <b>${esc(x.camp)}</b> · campeón del mundo` : `🌍 Mundial · ${esc(MU.nombreJornada(+x.id.split("j")[1]).toLowerCase())}`) : x.tipo === "duo" ? "👥 Liga con amigos" : x.tipo === "liga" ? `🏆 Liga Shonen · ${esc(LG.nombreFecha(+x.id.split("f")[1]).toLowerCase())}` : x.tipo === "regional" ? (x.id.endsWith("oro") ? `🥇 <b>${esc(x.campeon.nombre)}</b> · campeón del Regional Dorado` : `🗺️ Liga Regional · fecha ${esc(x.id.split("f")[1].replace("b", " (2.ª parte)"))}`) : x.tipo === "super" ? (x.id.endsWith(`j${SU.CALENDARIO.length}`) ? `🌟 <b>${esc(x.campeon.nombre)}</b> · campeón del Súper Torneo` : `🌟 Súper Torneo · jornada ${esc(x.id.split("j")[1])}`) : x.tipo === "arcade" ? `🕹️ <b>${esc(x.campeon.nombre)}</b> · ${esc(AR.PUESTOS[x.puesto] || "sin podio")}` : `${x.tipo === "oro" ? "🏆 " : x.tipo === "classic" ? "⚔️ " : ""}★ <b>${esc(x.campeon.nombre)}</b> · ☆ ${esc(x.sub.nombre)}`}</span><small>${esc(x.porNombre || "")}</small></div>`).join("")}</div>` : "";
	const nombreRk = (k) => (lista || []).find((f) => f.clave === k)?.nombre || porClave(k)?.name || k;
	const P = S.premios, tanda = P?.tandas.at(-1);
	const poder = P ? `<div class="mo-panel mo-poder" data-testid="rk-poder"><h3>🏅 Premios</h3><p>${tanda?.poder ? `Último Poder Dorado: <b>${esc(nombreRk(tanda.poder))}</b> · ` : ""}${empatesPendientes().length ? "Hay un empate por definir (desde Nuevo torneo)." : P.pendientes.length ? "La Copa de Leyendas está lista para jugarse (desde Nuevo torneo)." : `La próxima entrega es en ${PD.TORNEOS_POR_PREMIO - P.jugados} torneos.`}</p>${tanda && !empatesPendientes().length ? `<button class="mo-btn small" data-act="cer-ver" data-testid="rk-ceremonia">Ver la entrega</button>` : ""}</div>` : "";
	return `<section class="mo-panel mo-rkp" data-testid="ranking"><div class="mo-rk-lado"><h2>🏆 Ranking global</h2>
	${poder}
	${series ? podio(series, true) : !porSeries && lista && lista.length ? podio(lista, false) : ""}
	${vCopas()}
	<details class="mo-como"><summary>¿Cómo se ordena el ranking?</summary>
	<p class="mo-dim">${porSeries ? "Cada fila es una serie: suma lo de todos sus personajes." : "Cada fila es un personaje: todas sus versiones suman juntas."} El orden sale de un índice que pesa lo más difícil: <b>Shonen de Oro +${RK.PESOS.camo}</b>, <b>final de Oro perdida +${RK.PESOS.subo}</b>, <b>título +${RK.PESOS.cam}</b>, <b>final perdida +${RK.PESOS.sub}</b>, <b>título Classic +${RK.PESOS.cam + RK.PESOS.camc}</b>, <b>final Classic perdida +${RK.PESOS.sub + RK.PESOS.subc}</b>, <b>Súper Torneo +${RK.PESOS.supc}</b> (ahí ganar +3, perder 2-1 +2 y 2-0 +1), <b>Regional Dorado +${RK.PESOS.regc}</b> (ahí ganar +${RK.PESOS.v + RK.PESOS.regv}), <b>THE BEAST +${RK.PESOS.beast}</b> (Liga Shonen: más rounds +${RK.PESOS.lrounds}, más partidos +${RK.PESOS.lpart}, personaje del mes +${RK.PESOS.lmes} y de la fecha +${RK.PESOS.lfecha}), <b>Liga Regional</b> ganar +3, perder 2-1 +2 y 2-0 +1 (y +${RK.PESOS.lreg} a la serie campeona de cada región), <b>Arcade Dorado +${RK.PESOS.arc1} / +${RK.PESOS.arc2} / +${RK.PESOS.arc3}</b>, <b>victoria en el Arcade +${RK.PESOS.v + RK.PESOS.arv}</b>, <b>victoria +${RK.PESOS.v}</b>, <b>clásico ganado +${RK.PESOS.clv} extra</b>, <b>derrota ${RK.PESOS.d}</b>. Si empatan, definen los puntos, las victorias y las menos derrotas.</p>
	${porSeries ? "" : `<p class="mo-dim">Tier por puesto: <b>S</b> 1-30 · <b>A</b> 31-70 · <b>B</b> 71-120 · <b>C</b> 121-180 · <b>D</b> 181-250 · <b>E</b> del 251 en adelante.</p>`}
	</details>
	${ult}
	<button class="mo-btn ghost" data-go="menu">Volver</button></div>
	<div class="mo-rk-principal"><div class="mo-rk-barra"><div class="mo-pages" role="tablist">${[["personajes", "PERSONAJES"], ["series", "SERIES"]].map(([k, n]) => `<button class="mo-page ${S.rkTab === k ? "on" : ""}" data-act="rk-tab" data-id="${k}" data-testid="rk-tab-${k}">${n}</button>`).join("")}</div>
	<input type="search" class="mo-buscar" data-buscar="rk" data-testid="rk-buscar" placeholder="${porSeries ? "Buscar serie…" : "Buscar personaje o serie…"}" autocomplete="off" enterkeyhint="search" value="${esc(S.rkQ || "")}"></div>
	<p class="mo-dim" data-testid="rk-hallado" aria-live="polite"></p>
	<div class="mo-rk-scroll">${tablaSeries || tabla}</div></div></section>`;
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
function vNovedades() {
	cargarNovedades();
	const lista = S.novedades;
	return `<section class="mo-panel narrow"><h2>Novedades</h2>
	${!lista ? `<p class="mo-dim">Cargando…</p>` : lista.length ? lista.map((n) => `<div class="mo-news" data-testid="news-item"><div class="mo-news-date">${fechaAR(n.fecha)}</div><b>${esc(n.titulo)}</b>
	<ul>${(n.items || []).map((i) => `<li>${esc(i)}</li>`).join("")}</ul></div>`).join("") : `<p class="mo-dim">${esc(S.novError || "Todavía no hay novedades.")}</p>`}
	<button class="mo-btn ghost" data-go="menu">Volver</button></section>`;
}

function vSettings() {
	return `<section class="mo-panel narrow"><h2>Configuración</h2>
	<div class="mo-row"><span>Perfil: <b>${esc(S.profile.avatar)} ${esc(S.profile.name)}</b></span><button class="mo-btn small" data-go="profile">Editar</button></div>
	<h3>Cuenta</h3>
	${vCuenta()}
	<h3>Sonido</h3>
	${globalThis.__mugenAudio ? globalThis.__mugenAudio.panelHTML() : ""}
	<p class="mo-dim">Versión: ${esc(S.version)}</p>
	<button class="mo-btn ghost" data-go="menu">Volver</button></section>`;
}

// ---------- Liga Shonen de a dos (pedido del usuario) ----------
const KEY_SALA = "mugen-liga-duo";
const salaRef = (code) => ref(db, `salas/${code}`);
// Todas las ligas en las que está (pedido del usuario: empezar otra sin perder la que tiene).
const KEY_LIGAS = "mugen-ligas-duo";
const misLigas = () => { try { return JSON.parse(localStorage.getItem(KEY_LIGAS)) || []; } catch { return []; } };
function anotarLiga(c, txt) {
	const lista = misLigas(), antes = lista.find((x) => x.c === c);
	if (antes && (txt == null || antes.txt === txt)) return;
	if (antes) antes.txt = txt; else lista.unshift({ c, txt: txt || "" });
	try { localStorage.setItem(KEY_LIGAS, JSON.stringify(lista.slice(0, 10))); } catch { /* */ }
	respaldar();
}
function olvidarLiga(c) { try { localStorage.setItem(KEY_LIGAS, JSON.stringify(misLigas().filter((x) => x.c !== c))); } catch { /* */ } }
const resumenLiga = (s) => `${DUO.enSala(s).map((r) => `${s.jug[r].nombre}${s.jug[r].club == null ? "" : ` (${LG.CLUBES[s.jug[r].club][0]})`}`).join(", ")}${s.t ? ` · temporada ${s.t.edicion}, fecha ${s.t.jornada}` : " · sin empezar"}`.slice(0, 120);
function guardarSala(code) { if (code) anotarLiga(code); S.salaCode = code; S.sala = null; S.salaErr = ""; try { if (code) localStorage.setItem(KEY_SALA, code); else localStorage.removeItem(KEY_SALA); } catch { /* */ } respaldar(); }
function seguirSala() {
	if (S.salaCode === undefined) { try { S.salaCode = localStorage.getItem(KEY_SALA) || null; } catch { S.salaCode = null; } }
	S.salaOff?.(); S.salaOff = null;
	const code = S.salaCode;
	if (!code) return;
	anotarLiga(code);
	S.salaOff = onValue(salaRef(code), (snap) => {
		const v = snap.val();
		if (!v) { S.sala = null; S.salaErr = "Esa liga no existe (revisá el link)."; }
		else {
			const antes = S.sala;
			try { S.sala = DUO.marcarInyecciones(DUO.pagarAtrasados(sinQuitados(JSON.parse(v.estado), S.roster.chars))); S.salaErr = ""; } catch { S.salaErr = "No se pudo leer la liga."; }
			if (S.screen === "duo") avisarPaso(antes, S.sala);
		}
		if (S.sala && DUO.rolDe(S.sala, S.uid)) anotarLiga(code, resumenLiga(S.sala));
		if (S.screen === "duo") render();
		anotarPeleaDuo();
		sumarDuo();
	}, (e) => { S.salaErr = humanError(e); if (S.screen === "duo") render(); });
}
// Cuando la liga avanza (porque apretaron todos) se avisa qué pasó, así nadie queda sin saber.
function avisarPaso(a, s) {
	if (!a?.t || !s?.t || a.codigo !== s.codigo) return;
	const dia = s.t.mk?.dia || 1;
	if (a.fase === s.fase && a.t.jornada === s.t.jornada && (a.t.mk?.dia || 1) === dia) return;
	toast(s.fase === "mercado" ? (a.fase === "mercado" ? `¡Todos listos! Día ${dia} del mercado.` : "¡Se abrió el mercado de pases!") : s.fase === "previa" ? `¡Todos listos! Armá tu equipo para la fecha ${s.t.jornada}.` : s.fase === "pelea" ? "¡Todos listos! A jugar los partidos." : "Fecha terminada: mirá los resultados.");
}
// Al entrar: el link de invitación (?liga=código) o la liga en la que ya estaba.
function entrarPorLink() {
	const invita = new URLSearchParams(location.search).get("liga");
	if (invita && /^[a-z0-9]{6}$/.test(invita)) { guardarSala(invita); S.screen = "duo"; }
	if (leerPeleaDuo()) S.screen = "duo"; // volvemos de ver una pelea de la liga con amigos
	seguirSala();
}
// Cambia la sala sin pisar lo que hizo el otro: la transacción vuelve a aplicar la jugada sobre lo último.
// lo que te contestan queda anotado en la liga (pedido del usuario: el cartel flotante se va y no se recuerda)
function anotarRespuesta(s, k, texto) {
	if (!texto) return;
	const lista = ((s.resp ||= {})[S.uid] ||= []);
	lista.unshift({ k: k || null, x: texto, d: s.t?.mk?.dia ?? null });
	lista.length = Math.min(lista.length, 12);
}
const respuestas = () => S.sala?.resp?.[S.uid] || [];
const vRespuestas = () => { const l = respuestas().slice(0, 6); return l.length ? `<details class="mo-panel mo-mov" open data-testid="duo-respuestas"><summary><b>💬 Lo que te contestaron</b></summary>${l.map((r) => `<p>${r.d != null ? `<small>Día ${r.d}</small> · ` : ""}${esc(r.x)}</p>`).join("")}</details>` : ""; };
async function jugadaDuo(hacer, k) {
	if (!S.salaCode || S.busyDuo) return;
	S.busyDuo = true; S.msg = ""; render();
	let r = null;
	try {
		await runTransaction(salaRef(S.salaCode), (v) => {
			if (!v) return v;
			const s = DUO.marcarInyecciones(DUO.pagarAtrasados(sinQuitados(JSON.parse(v.estado), S.roster.chars)));
			r = hacer(s, DUO.rolDe(s, S.uid));
			anotarRespuesta(s, k, r?.texto);
			return { ...Object.fromEntries(DUO.enSala(s).map((r) => [r, s.jug[r].uid])), estado: JSON.stringify(s) };
		}, { applyLocally: false });
		S.msg = r?.texto || "";
	} catch (e) { console.error(e); S.msg = humanError(e); }
	S.busyDuo = false;
	// la respuesta se muestra flotando: el cartel de arriba no se ve si estás más abajo
	if (S.msg) toast(S.msg); else render();
	return !!r;
}
async function crearDuo() {
	await cargarOro();
	await cargarRanking();
	const stats = Object.fromEntries((S.ranking || []).map((f, i) => [f.clave, { indice: RK.indice(f), pos: i + 1, grados: RK.GRADOS.map((g) => f[g] || 0) }]));
	const codigo = DUO.nuevoCodigo(), s = DUO.crearSala({ codigo, uid: S.uid, nombre: S.profile.name, stats });
	await set(salaRef(codigo), { h: S.uid, estado: JSON.stringify(s) });
	guardarSala(codigo); seguirSala();
}
// En solitario (pedido del usuario): se elige un club de Primera y se juega como la liga con amigos, pero uno solo.
async function crearSolo(club) {
	await cargarOro();
	await cargarRanking();
	const stats = Object.fromEntries((S.ranking || []).map((f, i) => [f.clave, { indice: RK.indice(f), pos: i + 1, grados: RK.GRADOS.map((g) => f[g] || 0) }]));
	const codigo = DUO.nuevoCodigo(), s = DUO.crearSala({ codigo, uid: S.uid, nombre: S.profile.name, stats, solo: true, club });
	DUO.listo(s, "h", S.roster.chars);
	await set(salaRef(codigo), { h: S.uid, estado: JSON.stringify(s) });
	guardarSala(codigo); seguirSala(); S.duoTab = "partido"; S.screen = "duo"; render();
}
const vMiClub = () => `<section class="mo-lobby mo-cuadro" data-testid="miclub"><h2>👕 Elegí tu club</h2><p class="mo-dim">Lo manejás vos: fichás, vendés y armás el equipo. Los demás clubes los maneja el juego.</p><div class="mo-panel">${LG.CLUBES.map(([nombre], n) => (LG.divisionDe(n) ? "" : `<button class="mo-row mo-elegir" data-act="solo-club" data-id="${n}" data-testid="solo-club"><span>${escudo(n)} ${esc(nombre)}</span><b>Elegir</b></button>`)).join("")}</div><button class="mo-btn ghost" data-go="nuevo">Volver</button></section>`;
async function unirseDuo() {
	// el invitado pasa a tener su propio ranking, que arranca de cero
	// quien ya armó torneos sigue con sus datos: entrar a la liga de un amigo no se los esconde
	const conHistoria = !S.profile.mundo && Object.values((await get(ref(db, "torneos"))).val() || {}).some((x) => x?.por === S.uid);
	if (!S.profile.mundo && !conHistoria) {
		await update(ref(db, `users/${S.uid}`), { mundo: true });
		S.profile = { ...S.profile, mundo: true };
		S.t = null; guardarTorneo(null); S.ranking = S.oro = S.premios = S.arcade = S.super = S.regional = S.mundial = S.liga = null; S.historial = null;
	}
	await jugadaDuo((s) => (DUO.unirse(s, S.uid, S.profile.name) ? { ok: true, texto: "" } : { ok: false, texto: "Esa liga ya no tiene lugar." }));
}
const linkDuo = () => `${location.origin}${location.pathname}?liga=${S.salaCode}`;
// Cada uno anota la fecha jugada en SU ranking (la liga de a dos suma en los dos).
async function sumarDuo() {
	const s = S.sala, t = s?.t;
	if (!s || s.fase !== "fecha" || !DUO.rolDe(s, S.uid) || t?.fase !== "fin") return;
	const id = `duo${s.codigo}e${t.edicion}f${t.jornada}`;
	if (S.sumandoDuo === id) return;
	S.sumandoDuo = id;
	if (SIN_SUBIR) { window.__mugenDeltas = CA.deltasRanking(t); return; }
	try {
		if ((await get(rref(`torneos/${id}`))).exists()) return;
		const { d, cl, nombres } = CA.cuentaRanking(t), r = CA.resumenFinal(t), cam = t.part[t.campeon], sub = t.part[t.sub], up = {};
		up[`torneos/${id}`] = {
			fecha: serverTimestamp(), por: S.uid, porNombre: S.profile.name, size: t.size, total: r.total, tipo: "duo",
			campeon: { clave: cam.clave, nombre: cam.ent, id: cam.id }, sub: { clave: sub.clave, nombre: sub.ent },
			part: Object.fromEntries([...t.part.map((p) => p.clave), ...Object.keys(d)].map((k) => [k, true])),
		};
		for (const [k, x] of Object.entries(d)) {
			up[`ranking/${k}/nombre`] = nombres[k];
			up[`ranking/${k}/ult`] = id;
			for (const c of RK.CAMPOS) if (!(RK.OPCIONALES.includes(c) || RK.GRADOS.includes(c)) || x[c]) up[`ranking/${k}/${c}`] = increment(x[c]);
		}
		await update(rref(""), up);
		S.ranking = null;
		await subirClasicos({ ...t, id }, cl);
		S.historial = null;
	} catch (e) { console.error(e); S.sumandoDuo = null; S.msg = "No se pudieron sumar los puntos: " + humanError(e); render(); }
}
const mioYRival = (t, i) => { const filas = t.partidos.filter((p) => p.ea === i || p.eb === i); return { filas, lado: filas[0]?.ea === i ? "a" : "b" }; };
// La pelea de un partido en el motor: igual que en los otros modos, "ver" (normal) o "simular" (máxima, sin sonido).
// Si el partido todavía no tiene resultado, la que termine primero lo anota; si ya lo tiene, es la repetición.
function peleaDuo(g, rapido) {
	const s = S.sala, t = s.t, hecho = s.res?.[g];
	const pc = hecho ? repeticion(t, hecho.argv) : DUO.combateDe(t, g);
	if (!pc) return;
	// Botón CAMBIO: solo mirando la pelea de tu club, la primera vez. Los suplentes van como -p11, -p13…
	const mio = DUO.indiceClub(s, DUO.rolDe(s, S.uid)), lado = t.partidos[pc.i ?? -1]?.ea === mio ? 0 : t.partidos[pc.i ?? -1]?.eb === mio ? 1 : -1;
	const banco = [[], []];
	if (!hecho && !rapido && lado >= 0) banco[lado] = CA.bancoDe(t, pc.i, lado ? "b" : "a", S.roster.chars);
	let base = pc;
	let conBanco = t;
	if (lado >= 0 && banco[lado].length) {
		const desde = t.part.length, lista = lado ? "b" : "a";
		conBanco = { ...t, part: [...t.part, ...banco[lado]] };
		base = { ...pc, equipos: { ...pc.equipos, [lista]: [...pc.equipos[lista], ...banco[lado].map((_, k) => desde + k)] } };
	}
	const argv = hecho ? hecho.argv : [...argvEquipos(conBanco, base), ...(base !== pc ? ["-titulares", String(LG.TITULARES)] : []), "-s", escenarioDe(t, pc), "-time", String(TIEMPO_ROUND), "-seed", String(s.semilla + g)];
	if (SIN_MOTOR) {
		window.__mugenTorneoArgv = [...argv, ...argvVelocidad(rapido)];
		if (!hecho) { const duelos = CA.simularEquipos(t, pc); jugadaDuo((x) => DUO.resultado(x, g, duelos, argv, S.roster.chars)); }
		return;
	}
	lanzarMotor(t, pc, [...argv, ...argvVelocidad(rapido)], rapido, KEY_PELEA_DUO, { code: s.codigo, g, argv, semilla: s.semilla, grabar: !hecho, res: null }, banco);
	if (base !== pc) {
		const lista = lado ? base.equipos.b : base.equipos.a;
		mostrarCambios({ lado, max: CA.cambiosDe(t), jugadores: lista.map((i) => { const p = conBanco.part[i]; return { nombre: apodoDe(p.lk || p.clave) || p.nombre, tier: letraTier(p), foto: porClave(p.clave) && jugadorLiga(p.lk || p.clave, p.id)?.retrato }; }) });
	}
}
// Los dos equipos de una pelea ya jugada, sacados de sus argumentos (-p1 -p3… y -p2 -p4…).
function repeticion(t, argv) {
	const equipos = { a: [], b: [] };
	for (let n = 1; n <= 2 * LG.TITULARES && argv.includes(`-p${n}`); n++) {
		const id = argv[argv.indexOf(`-p${n}`) + 1], i = t.part.findIndex((p) => p.id === id);
		if (i < 0) return null;
		equipos[n % 2 ? "a" : "b"].push(i);
	}
	return { equipos };
}
// Al volver de la pelea (la página se recarga): manda el resultado a la sala. Queda guardado hasta que se pueda mandar.
const leerPeleaDuo = () => { try { return JSON.parse(localStorage.getItem(KEY_PELEA_DUO)); } catch { return null; } };
async function anotarPeleaDuo() {
	const m = leerPeleaDuo(), s = S.sala;
	if (!m || !s || s.codigo !== m.code || S.busyDuo) return;
	const borrar = () => { try { localStorage.removeItem(KEY_PELEA_DUO); } catch { /* */ } };
	if (!m.grabar || s.semilla !== m.semilla) return borrar();
	if (!m.res?.duelos?.length) { borrar(); S.msg = "La pelea no terminó: no se contó."; return render(); }
	if (await jugadaDuo((x) => DUO.resultado(x, m.g, m.res.duelos, m.res.cambios ? [...m.argv, "-cambios", m.res.cambios] : m.argv, S.roster.chars))) return borrar();
	// no llegó (se cortó la conexión o falló): se reintenta solo, sin esperar a que cambie la sala
	clearTimeout(S.reintentoDuo);
	S.reintentoDuo = setTimeout(anotarPeleaDuo, 3000);
}
// ---------- amigos: lista propia, para invitarlos a la liga ----------
function seguirAmigos() {
	if (S.amigosOff) return;
	const redibujar = () => { if (["menu", "amigos", "duo"].includes(S.screen)) render(); };
	const a = onValue(ref(db, `amigos/${S.uid}`), (x) => { S.amigos = x.val() || {}; redibujar(); }, () => {});
	const b = onValue(ref(db, `invitaciones/${S.uid}`), (x) => { S.invitaciones = x.val() || {}; redibujar(); }, () => {});
	S.amigosOff = () => { a?.(); b?.(); };
}
// El código con el que te agregan: se pide una sola vez y queda en tu perfil.
async function miCodigo() {
	if (S.profile.codigo || S.pidiendoCodigo) return;
	S.pidiendoCodigo = true;
	try {
		for (let n = 0; n < 5 && !S.profile.codigo; n++) {
			const c = DUO.nuevoCodigo();
			if ((await get(ref(db, `codigos/${c}`))).exists()) continue;
			await set(ref(db, `codigos/${c}`), S.uid);
			await update(ref(db, `users/${S.uid}`), { codigo: c });
			S.profile = { ...S.profile, codigo: c };
		}
	} catch (e) { console.error(e); S.msg = humanError(e); }
	S.pidiendoCodigo = false; render();
}
async function agregarAmigo() {
	const c = (S.pase?.amigo || "").trim().toLowerCase();
	if (!/^[a-z0-9]{6}$/.test(c)) fail("El código tiene 6 letras o números.");
	const uid = (await get(ref(db, `codigos/${c}`))).val();
	if (!uid) fail("No hay nadie con ese código.");
	if (uid === S.uid) fail("Ese es tu propio código.");
	const nombre = (await get(ref(db, `users/${uid}`))).val()?.name || "Amigo";
	// queda en las dos listas
	await update(ref(db), { [`amigos/${S.uid}/${uid}`]: nombre, [`amigos/${uid}/${S.uid}`]: S.profile.name });
	S.pase = { ...S.pase, amigo: "" };
	S.msg = `${nombre} ya está en tu lista.`;
	render();
}
function vAmigos() {
	miCodigo();
	const lista = Object.entries(S.amigos || {}).map(([uid, n]) => `<div class="mo-row" data-testid="amigo"><span><b>${esc(n)}</b></span><button class="mo-btn ghost" data-act="amigo-quitar" data-id="${esc(uid)}">Quitar</button></div>`).join("");
	return `<section class="mo-lobby mo-cuadro"><h2>🤝 Amigos</h2>${S.msg ? `<div class="mo-wip ok">${esc(S.msg)}</div>` : ""}
	<div class="mo-panel"><h3>Tu código</h3><p><b data-testid="mi-codigo">${esc(S.profile.codigo || "…")}</b></p><p class="mo-dim">Pasáselo a tu amigo para que te agregue.</p></div>
	<div class="mo-panel"><h3>Agregar un amigo</h3><input class="mo-input" maxlength="6" autocapitalize="none" autocomplete="off" placeholder="Código de tu amigo" data-testid="amigo-codigo" ${campo("amigo")}><button class="mo-btn primary" data-act="amigo-agregar" data-testid="amigo-agregar">Agregar</button></div>
	<div class="mo-panel"><h3>Tu lista</h3>${lista || `<p class="mo-dim">Todavía no agregaste a nadie.</p>`}</div>
	<button class="mo-btn ghost" data-go="menu">Volver</button></section>`;
}
function vInvitarAmigos(s) {
	const adentro = new Set(DUO.enSala(s).map((r) => s.jug[r].uid));
	const fuera = Object.entries(S.amigos || {}).filter(([uid]) => !adentro.has(uid));
	return fuera.map(([uid, n]) => `<div class="mo-row"><span><b>${esc(n)}</b></span><button class="mo-btn primary" data-act="amigo-invitar" data-id="${esc(uid)}" data-testid="amigo-invitar">${S.invitados?.[uid + S.salaCode] ? "✔ Invitado" : "Invitar"}</button></div>`).join("") || (adentro.size > 1 ? "" : `<p class="mo-dim">Agregá amigos en el menú AMIGOS para invitarlos desde acá.</p>`);
}
const vInvitaciones = () => Object.entries(S.invitaciones || {}).filter(([code]) => code !== S.salaCode).map(([code, x]) => `<div class="mo-card hot" data-testid="invitacion"><b>📩 ${esc(x.nombre)} te invita a su liga</b><span class="mo-inline"><button class="mo-btn primary" data-act="inv-entrar" data-id="${esc(code)}" data-testid="inv-entrar">Entrar</button><button class="mo-btn ghost" data-act="inv-no" data-id="${esc(code)}">No, gracias</button></span></div>`).join("");
const accionesAmigos = (id) => ({
	"amigo-agregar": () => guard(agregarAmigo),
	"amigo-quitar": () => guard(async () => { await update(ref(db), { [`amigos/${S.uid}/${id}`]: null, [`amigos/${id}/${S.uid}`]: null }); render(); }),
	"amigo-invitar": () => guard(async () => { await set(ref(db, `invitaciones/${id}/${S.salaCode}`), { de: S.uid, nombre: S.profile.name }); (S.invitados ||= {})[id + S.salaCode] = true; render(); }),
	"inv-entrar": () => guard(async () => { guardarSala(id); seguirSala(); S.screen = "duo"; await set(ref(db, `invitaciones/${S.uid}/${id}`), null); render(); }),
	"inv-no": () => guard(async () => { await set(ref(db, `invitaciones/${S.uid}/${id}`), null); render(); }),
});

// Borra una liga de "Tus ligas". El que la creó la borra para todos; los demás solo la sacan de su lista.
async function borrarLiga(code) {
	try {
		const snap = await get(salaRef(code));
		if (snap.val()?.h === S.uid) await set(salaRef(code), null);
	} catch (e) { console.error(e); S.msg = "No se pudo borrar. Probá de nuevo."; return render(); }
	olvidarLiga(code);
	respaldar();
	render();
}
// Con la mitad o más lista, seguir sin los que faltan (la IA juega por ellos). Pide un segundo toque.
function vSeguirSin(s, rol) {
	const faltan = DUO.faltantes(s, rol);
	if (!faltan.length) return "";
	return `<button class="mo-btn ${S.seguirSin ? "primary" : "ghost"}" data-act="duo-seguir-sin" data-testid="duo-seguir-sin">${S.seguirSin ? "¿Seguro? " : "🤖 "}Seguir sin ${esc(DUO.nombres(s, faltan))}</button>`;
}
function vMisLigas() {
	const lista = misLigas();
	if (!lista.length) return "";
	return `<div class="mo-panel" data-testid="duo-mis-ligas"><h3>📂 Tus ligas</h3>${lista.map((x) => `<div class="mo-inline mo-liga-fila"><button class="mo-row mo-elegir" data-act="duo-abrir" data-id="${esc(x.c)}" data-testid="duo-abrir">${esc(x.txt || "Liga " + x.c)}<b>Entrar</b></button><button class="mo-btn small ${S.borrarLiga === x.c ? "primary" : "ghost"}" data-act="duo-borrar" data-id="${esc(x.c)}" data-testid="duo-borrar">${S.borrarLiga === x.c ? "¿Seguro? Borrar" : "🗑️"}</button></div>`).join("")}</div>`;
}
const vPanelInvitar = (s, juntos, ayuda) => `<div class="mo-panel"><h3>Invitá amigos (${juntos.length} de ${DUO.ROLES.length})</h3><p class="mo-dim">${esc(ayuda)}</p><p data-testid="duo-link" style="word-break:break-all">${esc(linkDuo())}</p><button class="mo-btn" data-act="duo-copiar">📋 Copiar link</button>${vInvitarAmigos(s)}</div>`;
// Me invitaron a una liga que ya está en juego: el club sale sorteado entre los de Primera.
const vEntrarEmpezada = (s) => `<div class="mo-panel" data-testid="duo-entrar"><p><b>${esc(s.jug.h.nombre)}</b> te invita a su Liga Shonen, que ya empezó.</p><p class="mo-dim">Tu club sale sorteado entre los de Primera. Vas a tener tu propio ranking, que arranca de cero.</p><button class="mo-btn primary big" data-act="duo-unirse" data-testid="duo-entrar-club">🎲 Entrar a la liga</button></div>`;
function vDuo() {
	const s = S.sala, atras = `<button class="mo-btn ghost" data-go="menu">Volver</button>`;
	const caja = (x) => `<section class="mo-lobby mo-cuadro" data-testid="duo"><h2>${s?.solo && DUO.enSala(s).length === 1 ? "👕 Mi club" : "👥 Liga con amigos"}</h2>${x}${atras}</section>`;
	if (!S.salaCode) return caja(`<div class="mo-panel"><p>De 2 a 8 jugadores en la misma Liga Shonen, cada uno con un club sorteado. Cada paso sale cuando aprietan todos.</p><p class="mo-dim">Las fechas de esta liga suman en el ranking de todos. Lo demás queda separado: cada invitado empieza su ranking de cero.</p><button class="mo-btn primary big" data-act="duo-crear" data-testid="duo-crear">Crear liga e invitar amigos</button></div>${vMisLigas()}`);
	const salir = `<button class="mo-btn ghost" data-act="duo-salir" data-testid="duo-salir">Salir de esta liga</button>`;
	const otra = `<button class="mo-btn" data-act="duo-lista" data-testid="duo-lista">📂 Mis ligas · crear otra</button>`;
	if (!s) return caja(`<div class="mo-panel"><p>${esc(S.salaErr || "Conectando…")}</p>${S.salaErr ? salir : ""}</div>`);
	const rol = DUO.rolDe(s, S.uid);
	if (!rol && s.fase !== "sala" && DUO.enSala(s).length < DUO.ROLES.length) return caja(vEntrarEmpezada(s) + salir);
	if (!rol) return caja(s.fase !== "sala" || DUO.enSala(s).length >= DUO.ROLES.length ? `<div class="mo-panel"><p>Esa liga está completa.</p>${salir}</div>` : `<div class="mo-panel"><p><b>${esc(s.jug.h.nombre)}</b> te invita a su Liga Shonen.</p><p class="mo-dim">Vas a tener tu propio ranking, que arranca de cero. Las fechas de esta liga suman en el de todos.</p><button class="mo-btn primary big" data-act="duo-unirse" data-testid="duo-unirse">Entrar a la liga</button></div>`);
	const el = (r) => s.jug[r], juntos = DUO.enSala(s), faltan = juntos.filter((r) => !s.listo[r]);
	const quien = `<div class="mo-duo-quien">${juntos.map((r) => `<div class="mo-duo-jug ${s.listo[r] ? "listo" : ""}"><span>${el(r).club == null ? "" : escudo(el(r).club)} <b>${esc(el(r).nombre)}</b>${r === rol ? " (vos)" : ""}</span><small>${el(r).club == null ? "sin club" : esc(LG.CLUBES[el(r).club][0])}</small><em data-testid="duo-listo-${r}">${s.listo[r] ? "✔ Listo" : "⏳ Falta"}</em></div>`).join("")}</div>`;
	const traba = DUO.traba(s), dia = s.t?.mk?.dia || 1;
	const dias = s.t?.mk?.dias || LG.DIAS;
	// qué pasa cuando estén todos (pedido del usuario: que se entienda)
	const pasa = s.fase === "sala" ? "arranca la liga" : s.fase === "previa" ? "se juegan los partidos de la fecha" : s.fase === "fecha" ? "se pasa a la fecha siguiente" : dia < dias ? `pasa el día: llegan las respuestas del día ${dia + 1}` : "se cierra el mercado y vienen los partidos";
	const listos = juntos.length - faltan.length;
	const texto = s.fase === "sala" ? "JUGAR" : s.fase === "previa" ? "▶ JUGAR LA FECHA" : s.fase === "fecha" ? "SIGUIENTE FECHA" : s.fase === "pelea" ? "⚔️ Hay peleas por jugar" : dia < dias ? `⏭ Siguiente día (${dia + 1})` : "🔒 Cerrar el mercado";
	const uno = s.solo && juntos.length === 1;
	const boton = `<div class="mo-panel mo-duo-barra">${s.fase === "pelea" || uno ? "" : `<p class="mo-duo-cuenta" data-testid="duo-cuenta"><b>${listos} de ${juntos.length} listos</b> · cuando estén todos, ${pasa}.</p>`}${uno ? "" : quien}<div class="mo-inline"><button class="mo-btn primary" data-act="duo-listo" data-testid="duo-listo" ${!DUO.puedeApretar(s, rol, S.roster.chars) || S.busyDuo || (s.fase === "previa" && S.sel && S.sel.length < LG.TITULARES) ? "disabled" : ""}>${s.listo[rol] ? "✔ Estás listo (tocá para cancelar)" : texto}</button>${vSeguirSin(s, rol)}</div>${traba ? `<p class="mo-dim">${esc(traba)}</p>` : uno ? "" : `<p class="mo-dim">${s.listo[rol] ? `Ahora se espera a <b>${esc(DUO.nombres(s, faltan))}</b>.` : "Apretá el botón para avisar que estás listo."}</p>`}</div>`;
	const msg = S.msg ? `<div class="mo-wip ok" data-testid="duo-msg">${esc(S.msg)}</div>` : "";
	if (s.fase === "sala") {
		const invitar = juntos.length >= DUO.ROLES.length ? "" : vPanelInvitar(s, juntos, "Mandales este link. Apretá JUGAR recién cuando estén todos.");
		const nom = (n) => `${escudo(n)} ${esc(LG.CLUBES[n][0])} <small class="mo-dim">(${n < 20 ? "Primera" : "Segunda"})</small>`;
		const clubes = `<div class="mo-panel" data-testid="duo-sorteo"><h3>🎲 Tu club salió sorteado</h3><p><b>${nom(el(rol).club)}</b></p></div>`;
		return caja(msg + boton + invitar + clubes + otra + salir);
	}
	const t = s.t, mio = DUO.indiceClub(s, rol), tab = S.duoTab || "partido";
	const tabs = [["partido", s.fase === "mercado" ? "MERCADO" : "PARTIDO"], ["movs", "MOVIMIENTOS DEL MERCADO"], ["tablas", "TABLA"], ["equipos", "EQUIPOS"], ["etq", "🏷️ ETIQUETAS"], ...(juntos.length < DUO.ROLES.length ? [["invitar", "➕ INVITAR"]] : []), ...(s.fase !== "mercado" ? [["ac", "🤝 ACUERDOS"]] : []), ...(s.fase === "fecha" ? [["fecha", "FECHA"], ["premios", "PREMIOS"]] : [])];
	const barra = `<div class="mo-pages" role="tablist">${tabs.map(([k, n]) => `<button class="mo-page ${tab === k ? "on" : ""}" data-act="duo-tab" data-id="${k}" data-testid="duo-tab-${k}">${n}</button>`).join("")}</div>`;
	const cuerpo = tab === "invitar" && juntos.length < DUO.ROLES.length ? vPanelInvitar(s, juntos, "Puede entrar con la liga empezada: le toca un club de Primera al azar.") : tab === "ac" && s.fase !== "mercado" ? vAcuerdos(s, t, mio) : tab === "etq" ? vEtiquetas(t, mio) : tab === "movs" ? vMovimientos(t, mio) : tab === "tablas" ? vZonas(t) : tab === "equipos" ? vEquipos(t, mio) : tab === "fecha" && s.fase === "fecha" ? vFecha(t) : tab === "premios" && s.fase === "fecha" ? vGalardones(t)
		: s.fase === "mercado" ? vDuoMercado(s, rol, mio) : vImpagos(t, mio) + vDuoPartido(s, rol, mio) + (s.fase !== "pelea" ? vNoticias(t) : "");
	return caja(`<p class="mo-dim" data-testid="duo-fase">Temporada ${t.edicion} · ${s.fase === "mercado" ? `mercado, día ${dia} de ${dias}` : esc(LG.nombreFecha(t.jornada))}</p>${msg}${boton}${barra}${cuerpo}${otra}${salir}`);
}
const etiquetaDe = (k) => Object.values(S.sala?.etiq || {}).map((m) => m[k]).find(Boolean);
const apodoDe = (k) => Object.values(S.sala?.apodos || {}).map((m) => m[k]).find(Boolean);
const infoDuo = (j, st) => { const x = st.get(j.k), et = etiquetaDe(j.k); return `<span><b>${esc(apodoDe(j.k) || jugadorLiga(j.k, j.id)?.name || j.k)}</b>${apodoDe(j.k) ? ` <small class="mo-dim">(${esc(jugadorLiga(j.k, j.id)?.name || j.k)})</small>` : ""}${et ? ` <span class="mo-etq">${DUO.ETIQUETAS[et]}</span>` : ""}<br><small class="mo-dim">${tierJug(j, jugadorLiga(j.k, j.id), LG.penaDe(x))}${x?.pj ? ` · ganó ${x.pg} de ${x.pj}` : ""}</small><br>${transforma(jugadorLiga(j.k, j.id))}<br><small>${x?.fuera ? `🚑 afuera ${x.fuera} fecha${x.fuera > 1 ? "s" : ""}` : x?.c ? `😮‍💨 ${x.c} partido${x.c > 1 ? "s" : ""} encima${x.c >= LG.MAX_SEGUIDOS ? " · ⚠️ si juega se lesiona" : ""}` : "💪 descansado"}</small></span>`; };
const nombreJ = (k, id) => esc(jugadorLiga(k, id)?.name || k);
const campo = (id, extra = "") => `data-pase="${esc(id)}" value="${esc(S.pase?.[id] ?? extra)}"`;
// Qué parte del pase se compra; con `total`, muestra lo que sale cada una.
const selParte = (k, total) => `<label class="mo-dim">Cuánto del pase comprás<select class="mo-input" data-pase="${esc("qu" + k)}" data-testid="duo-parte">${LG.QUEDA.map((q) => `<option value="${q}" ${String(q) === String(S.pase?.["qu" + k] ?? 0) ? "selected" : ""}>${100 - q}%${total ? ` · ${LG.precioParte(total, q)} 🪙` : ""}${q ? ` (el vendedor se queda ${q}%)` : ""}</option>`).join("")}</select></label>`;
// En qué está una negociación: el cartel de la tarjeta y si le toca hacer algo a la persona.
function estadoNeg(mk, n, inf = LG.informe(mk, n)) {
	if (n.estado === "roto") return { c: "mal", txt: "❌ Se cayó" };
	if (inf.fuera) return { c: "mal", txt: "🚫 Se lo llevaron" };
	if (n.estado === "contrato" || (n.o == null && inf.listo)) return { c: "toca", txt: "✍️ Falta el contrato" };
	if (inf.dias < 1) return { c: "espera", txt: "⏳ Averiguando" };
	if ((inf.idolo && inf.listo) || inf.pide != null) return { c: "toca", txt: "💬 Te toca ofertar" };
	if (inf.transferible === false) return { c: "mal", txt: "🔒 No se vende" };
	return { c: "espera", txt: "⏳ Mañana el precio" };
}
// Primero las que esperan algo tuyo, después las que esperan respuesta y al final las caídas.
function vNegocios(t, negs) {
	if (!negs.length) return `<p class="mo-dim">No tenés negocios abiertos. Tocá 🔎 Investigar en un jugador para empezar uno.</p>`;
	const orden = { toca: 0, espera: 1, mal: 2 }, con = negs.map((n) => ({ n, e: estadoNeg(t.mk, n) })).sort((a, b) => orden[a.e.c] - orden[b.e.c]);
	const cuantos = (c) => con.filter((x) => x.e.c === c).length;
	return `<p class="mo-neg-resumen"><b>${cuantos("toca")}</b> para resolver · <b>${cuantos("espera")}</b> esperando respuesta${cuantos("mal") ? ` · <b>${cuantos("mal")}</b> sin trato` : ""}</p><div class="mo-negs">${con.map((x) => vNegociacion(t, x.n, x.e)).join("")}</div>`;
}
// Una negociación abierta: quién es, en qué está y, si toca, el paso que sigue.
// Lo que se sabe de cómo viene jugando (pedido del usuario): en esta temporada de la Liga y en el ranking.
function rendimiento(t, k) {
	const liga = LG.estadoJugadores([...(t.previas || []), ...CA.peleasLiga(t)], LG.FECHAS).get(k);
	const out = [liga?.pj ? `📊 En esta temporada: peleó ${liga.pj}, ganó ${liga.pg} y perdió ${liga.pj - liga.pg}.` : "📊 En esta temporada todavía no peleó."];
	if (!S.ranking) {
		if (!S.pidiendoRanking) { S.pidiendoRanking = true; cargarRanking().then(() => { S.pidiendoRanking = false; render(); }); }
		return [...out, "🏅 Buscando su historial…"];
	}
	const i = S.ranking.findIndex((f) => f.clave === LG.baseClave(k)), f = S.ranking[i];
	if (!f?.pj) return [...out, "🏅 En el ranking todavía no tiene combates."];
	const titulos = [f.cam ? `${f.cam} título${f.cam > 1 ? "s" : ""}` : "", f.sub ? `${f.sub} subcampeonato${f.sub > 1 ? "s" : ""}` : ""].filter(Boolean).join(" y ");
	return [...out, `🏅 En total: ${f.pj} combates, ganó ${f.v} y perdió ${f.d} (${Math.round((f.v / f.pj) * 100)} % ganados) · rounds ${f.rg || 0}-${f.rp || 0} · puesto ${i + 1} del ranking${titulos ? ` · ${titulos}` : ""}.`];
}
function vNegociacion(t, n, est) {
	const mk = t.mk, inf = LG.informe(mk, n), e = mk.eq[n.yo], c = jugadorLiga(n.k, n.id);
	const ficha = n.ficha || mk.eq[n.o]?.c.find((x) => x.k === n.k);
	const de = n.o == null ? "Jugador libre" : `${escudo(mk.eq[n.o].n)} ${esc(club(t, n.o).nombre)}`;
	// cómo le fue se ve siempre, también mientras se negocia o se espera el informe (pedido del usuario)
	const datos = [...(est.c === "espera" && inf.dias < 1 ? [] : inf.lineas), ...(inf.fuera ? [] : rendimiento(t, n.k)), ...(c?.formas?.length ? [transforma(c)] : [])];
	if (n.palabra) datos.unshift(`🤝 Te dio su palabra: ${n.palabra.sueldo} 🪙 de contrato`);
	const ultima = respuestas().find((r) => r.k === n.k);
	if (ultima) datos.unshift(`💬 ${ultima.x}`);
	const oferta = (id, valor, accion, texto, clase = "primary", testid = accion) => `<div class="mo-neg-ofe"><input class="mo-input" type="number" inputmode="numeric" aria-label="Tu oferta" placeholder="Tu oferta" ${campo(id + n.k, valor)}><button class="mo-btn ${clase}" data-act="${accion}" data-id="${esc(n.k)}" data-testid="${testid}">${texto}</button></div>`;
	const opcionCompra = (sugerida) => `<label class="mo-dim">Opción de compra que ofrecés (para quedártelo al terminar)<input class="mo-input" type="number" inputmode="numeric" data-testid="duo-opcion" ${campo("oc" + n.k, sugerida)}></label>`;
	let paso = "";
	const rival = mk.pujas?.[n.k] && mk.pujas[n.k].yo !== n.yo ? mk.pujas[n.k] : null, mia = mk.pujas?.[n.k]?.yo === n.yo;
	if (rival) datos.unshift(`⚔️ ${club(t, rival.yo).nombre} ya ofreció ${rival.precio} de pase y ${rival.sueldo} de sueldo`);
	if (mia) datos.unshift("⚔️ Tu oferta está presentada: firma al pasar el día si nadie la supera");
	const piden = rival ? Math.max(n.acordado || 0, rival.precio) : n.acordado;
	if (est.txt.startsWith("✍️")) {
		const rolSel = S.pase?.["rol" + n.k] ?? n.palabra?.rol ?? "rotacion", anios = S.pase?.["an" + n.k] ?? String(n.palabra?.anios ?? 2);
		paso = `<p class="mo-dim">Te quedan ${LG.TOPE_SALARIOS - LG.masaSalarial(e)} 🪙 para sueldos.</p>${n.o == null || rival ? `<p>${rival ? "Ofrecé más que el otro (pase o sueldo)." : `Piden ${coin(n.acordado)} por el pase: podés ofrecer otra cifra.`}</p><label class="mo-dim">Tu oferta por el pase<input class="mo-input" type="number" inputmode="numeric" data-testid="duo-pase-libre" ${campo("pa" + n.k, piden)}></label>` : `<p>El pase sale ${coin(n.acordado)}</p>`}
		<div class="mo-neg-form"><label>Sueldo<input class="mo-input" type="number" inputmode="numeric" ${campo("su" + n.k, n.palabra?.sueldo ?? sueldoSugerido(n, mk))}></label>
		<label>Lugar<select class="mo-input" data-pase="${esc("rol" + n.k)}">${Object.entries(LG.ROLES_CONTRATO).map(([k, [nom]]) => `<option value="${k}" ${k === rolSel ? "selected" : ""}>${nom}</option>`).join("")}</select></label>
		<label>Temporadas<select class="mo-input" data-pase="${esc("an" + n.k)}">${[1, 2, 3].map((a) => `<option ${String(a) === String(anios) ? "selected" : ""}>${a}</option>`).join("")}</select></label></div>
		${e.c.length >= LG.CUPO ? `<p class="mo-mal" data-testid="duo-traba">⚠️ Tenés el plantel completo (${e.c.length}/${LG.CUPO}). Para firmarlo primero rescindí o vendé a uno.</p><button class="mo-btn" data-act="duo-mc-sub" data-id="plantel">👕 Ir a mi plantel</button>` : ""}
		${n.o != null && e.din < n.acordado ? `<p class="mo-mal">⚠️ No te alcanza para el pase: sale ${n.acordado} 🪙 y tenés ${e.din}.</p>` : ""}
		<button class="mo-btn primary mo-neg-ancho" data-act="duo-contrato" data-id="${esc(n.k)}" data-testid="duo-contrato" ${e.c.length >= LG.CUPO || (n.o != null && e.din < n.acordado) ? "disabled" : ""}>✍️ Ofrecer contrato</button>`;
	} else if (est.c === "toca" && inf.idolo) paso = `<p>⭐ Es ídolo: no ponen precio</p>${selParte(n.k)}${oferta("pr", "", "duo-precio", "Ofrecer")}${inf.ciego ? `<div class="mo-neg-bloque"><p>🔁 O pedilo a préstamo por una temporada</p>${opcionCompra(Math.round(n.precio * 3))}${oferta("pt", "", "duo-prestamo", "Pedir préstamo", "")}</div>` : ""}`;
	else if (est.c === "toca") paso = `<div class="mo-neg-bloque"><p>Comprarlo: piden ${coin(inf.pide)}</p>${selParte(n.k, inf.pide)}${oferta("pr", inf.pide, "duo-precio", "Comprar")}</div>
		${inf.prestamo == null ? "" : `<div class="mo-neg-bloque"><p>🔁 Préstamo por una temporada: piden ${coin(inf.prestamo)}</p>${opcionCompra(inf.opcion)}${oferta("pt", inf.prestamo, "duo-prestamo", "Pedir préstamo", "")}</div>`}`;
	const cerrar = n.estado === "roto" ? "" : `<button class="mo-neg-x" data-act="duo-cancelar" data-id="${esc(n.k)}" data-testid="duo-cancelar">✖ Cancelar operación</button>`;
	return `<div class="mo-panel mo-neg ${est.c}" data-testid="duo-neg"><div class="mo-neg-cab">${foto(c)}<span class="mo-neg-quien"><b>${esc(c?.name || n.k)}</b> ${ficha ? tierJug(ficha, c) : ""}<small>${de}</small></span><span class="mo-neg-estado">${est.txt}</span></div>
	${datos.length ? `<ul class="mo-neg-datos">${datos.map((l) => `<li>${l.startsWith("<small") ? l : esc(l)}</li>`).join("")}</ul>` : ""}${paso}${cerrar}</div>`;
}
const sueldoSugerido = (n, mk) => { const j = n.ficha || mk.eq[n.o]?.c.find((x) => x.k === n.k); return j?.sal ?? ""; };
// El mercado de la liga con amigos: arriba lo que pide una respuesta y la plata; abajo, por pestañas,
// los libres, los jugadores de otros clubes, tus negocios y tu plantel.
const FILTROS_TIER = [["", "Todos"], ["Z", "Z"], ["S", "S"], ["1", "T1"], ["2", "T2"], ["3", "T3"], ["4", "T4 o menos"]];
const ORDENES_MERCADO = { caros: "Más caros primero", baratos: "Más baratos primero", nombre: "Por nombre" };
const MC_PAGINA = 24;
const zDe = (j) => !!jugadorLiga(j.k, j.id)?.z;
const pasaTier = (j, f) => !f || (f === "Z" ? zDe(j) : zDe(j) ? false : f === "4" ? !["S", "1", "2", "3"].includes(j.t) : j.t === f);
const negociosDe = (mk, mio) => Object.values(mk.neg || {}).filter((n) => n.yo === mio && n.estado !== "hecho" && n.estado !== "cancelado" && !(n.estado === "roto" && n.d < mk.dia)).reverse();
// Una oferta entre amigos: la contesta `para` (aceptar, rechazar o pedir otra cifra); el otro espera.
function vOferta(t, o, n, mio) {
	if (o.o !== mio && o.e !== mio) return "";
	const vendo = o.o === mio, otro = chip(t, vendo ? o.e : o.o), por = o.tipo === "prestamo" ? "el préstamo de" : o.pct ? `el ${100 - o.pct}% del pase de` : "";
	const caja = `<div class="mo-panel mo-mov mo-pedido" data-testid="duo-trato" style="--reg:${club(t, vendo ? o.e : o.o).color}">`, charla = o.charla.length > 1 ? vCharla(t, o) : "";
	if ((o.para ?? o.o) !== mio) return `${caja}<p class="mo-dim">⏳ Esperando que ${otro} conteste por ${coin(o.m)}:</p>${cara(o.k, o.id)}${charla}<button class="mo-btn ghost" data-act="duo-retirar" data-id="${n}" data-testid="duo-retirar">✖ Cancelar operación</button></div>`;
	const texto = vendo ? `${otro} te ofrece ${coin(o.m)} por ${por}:` : `${otro} pide ${coin(o.m)} por ${por}:`;
	return `${caja}<p>${texto}</p>${cara(o.k, o.id)}${o.opc ? `<p class="mo-dim">Con opción de compra de ${coin(o.opc)} al terminar la temporada.</p>` : ""}${charla}<div class="mo-inline"><button class="mo-btn primary" data-act="duo-oferta" data-id="si:${n}" data-testid="duo-oferta-si">✔ Aceptar</button><button class="mo-btn" data-act="duo-oferta" data-id="no:${n}">✖ Rechazar</button></div>
	<div class="mo-inline"><input class="mo-input mo-oferta" type="number" inputmode="numeric" aria-label="Tu contraoferta" placeholder="Otra cifra" ${campo("co" + o.k)}><button class="mo-btn" data-act="duo-contra" data-id="${n}" data-testid="duo-contra">💰 ${vendo ? "Pedir esto" : "Ofrecer esto"}</button></div></div>`;
}
function vDuoMercado(s, rol, mio) {
	const t = s.t, mk = t.mk, e = mk.eq[mio], p = mk.pend;
	const autoriza = (s.prop || []).map((x, n) => x.club !== s.jug[rol].club ? "" : `<div class="mo-panel mo-mov mo-pedido" data-testid="duo-prop"><p><b>${esc(s.jug[x.por].nombre)}</b> quiere: ${esc(x.texto)}</p>${x.por === rol || x.si.includes(rol) ? `<p class="mo-dim">⏳ Falta que autorice: ${esc(DUO.nombres(s, DUO.socios(s, x.por).filter((r) => !x.si.includes(r))))}.</p>` : `<div class="mo-inline"><button class="mo-btn primary" data-act="duo-autorizar" data-id="si:${n}" data-testid="duo-autorizar">✔ Autorizar</button><button class="mo-btn" data-act="duo-autorizar" data-id="no:${n}">✖ No</button></div>`}</div>`).join("");
	const pedido = p && p.para === mio ? vPedido(t) : "";
	const ofertas = (mk.ofertas || []).map((o, n) => vOferta(t, o, n, mio)).join("");
	const negs = negociosDe(mk, mio), sub = S.mcSub || "libres";
	const resumen = `<div class="mo-mc-resumen" style="--reg:${club(t, mio).color}" data-testid="duo-resumen">${chip(t, mio)}<span><small>Caja</small>${coin(e.din)}</span><span><small>Plantel</small><b>${e.c.length}/${LG.CUPO}</b></span><span><small>Libre para sueldos</small><b class="${LG.TOPE_SALARIOS - LG.masaSalarial(e) < 0 ? "mo-mal" : ""}">${LG.TOPE_SALARIOS - LG.masaSalarial(e)}</b></span></div>`;
	const tabs = [["libres", "🛒 Libres de hoy"], ["otros", "🔎 Otros clubes"], ["negs", `🤝 Mis negocios${negs.length ? ` (${negs.length})` : ""}`], ["plantel", "👕 Mi plantel"]];
	const barra = `<div class="mo-mc-tabs" role="tablist">${tabs.map(([k, n]) => `<button class="mo-page ${sub === k ? "on" : ""}" data-act="duo-mc-sub" data-id="${k}" data-testid="duo-mc-${k}">${n}</button>`).join("")}</div>`;
	let cuerpo;
	if (sub === "negs") cuerpo = vNegocios(t, negs);
	else if (sub === "plantel") {
		cuerpo = vMiPlantel(t, mio);
	} else {
		const filtro = S.mcTier || "", orden = S.mcOrden || "caros";
		cuerpo = `<div class="mo-mc-filtros"><input class="mo-input" data-buscar="mc" placeholder="Buscar personaje o serie" value="${esc(S.mcQ || "")}">
		<select class="mo-input" data-mc-orden aria-label="Orden">${Object.entries(ORDENES_MERCADO).map(([k, n]) => `<option value="${k}" ${k === orden ? "selected" : ""}>${n}</option>`).join("")}</select></div>
		<div class="mo-mc-chips">${FILTROS_TIER.map(([k, n]) => `<button class="mo-page ${filtro === k ? "on" : ""}" data-act="duo-mc-tier" data-id="${k}">${n}</button>`).join("")}${sub === "libres" ? `<button class="mo-page ${S.mcAlcanza ? "on" : ""}" data-act="duo-mc-alcanza">💰 Me alcanza</button>` : `<button class="mo-page ${S.mcVenta ? "on" : ""}" data-act="duo-mc-venta" data-testid="duo-mc-venta">🟢 Solo en venta</button>`}</div>
		<div data-mc>${vListaDuo(t, mio)}</div>`;
	}
	const pujas = Object.entries(mk.pujas || {}).map(([k, x]) => {
		const mia = x.yo === mio, abierto = negociosDe(mk, mio).some((n) => n.k === k && n.estado !== "roto");
		return `<div class="mo-panel mo-mov mo-pedido" data-testid="duo-puja" style="--reg:${club(t, x.yo).color}"><p>⚔️ ${mia ? "Tu oferta por" : `${chip(t, x.yo)} ofertó por`}:</p>${cara(k, x.id)}<p>${coin(x.precio)} de pase y ${coin(x.sueldo)} de sueldo</p><p class="mo-dim">${mia ? "Si nadie la supera, firma al pasar el día." : `Para quedártelo, pase + sueldo tienen que sumar más de ${x.total}.`}</p>${mia ? "" : abierto ? `<button class="mo-btn" data-act="duo-mc-sub" data-id="negs">🤝 Ir a mis negocios</button>` : `<button class="mo-btn primary" data-act="duo-investigar" data-id="${esc(k)}" data-testid="duo-superar">💰 Quiero superarla</button>`}</div>`;
	}).join("");
	const inyeccion = DUO.pidioInyeccion(s, mio) ? `<p class="mo-dim" data-testid="duo-inyeccion-usada">💉 Ya usaste la inyección de esta temporada: se devuelve en cuotas junto con los sueldos.</p>`
		: `<button class="mo-btn mo-neg-ancho" data-act="duo-inyeccion" data-testid="duo-inyeccion">💉 Pedir inyección de ${DUO.INYECCION} 🪙 (1 por temporada)</button><p class="mo-dim">Se devuelve sin interés en ${LG.cuotasDe(s.t.jornada)} cuotas de unas ${Math.round(DUO.INYECCION / LG.cuotasDe(s.t.jornada))} 🪙, con los sueldos.</p>`;
	return `${autoriza}${pedido}${pujas}${ofertas}${vRespuestas()}${resumen}${inyeccion}${barra}${cuerpo}`;
}
// Mi plantel en el mercado: cuánto queda para sueldos y una tarjeta por jugador, del que más cobra al que menos.
function vMiPlantel(t, mio) {
	const mk = t.mk, e = mk.eq[mio], st = LG.estadoJugadores([...t.previas], t.jornada - 1);
	const masa = LG.masaSalarial(e), libre = LG.TOPE_SALARIOS - masa;
	const tope = `<div class="mo-panel mo-sueldos ${libre < 0 ? "mal" : ""}" data-testid="duo-sueldos">
		<p>${libre < 0 ? `⚠️ Te pasaste del tope por <b>${-libre}</b>` : `Te quedan <b>${libre}</b> para sueldos`}</p>
		<div class="mo-barra"><i style="width:${Math.min(100, Math.round((masa / LG.TOPE_SALARIOS) * 100))}%"></i></div>
		<small>Pagás ${masa} de ${LG.TOPE_SALARIOS} 🪙 · se cobra cada ${LG.CADA_SUELDO} fechas</small></div>`;
	const vRenovar = (j) => {
		const rolSel = S.pase?.["rr" + j.k] ?? j.rol ?? "rotacion", anios = String(S.pase?.["ra" + j.k] ?? 1);
		return `<div class="mo-neg-bloque" data-testid="duo-renovar-caja"><p>📝 Se le termina el contrato: si no lo renovás queda libre al final de la temporada.</p>
		<div class="mo-neg-form"><label>Sueldo<input class="mo-input" type="number" inputmode="numeric" ${campo("rs" + j.k, LG.salarioDe(j))}></label>
		<label>Lugar<select class="mo-input" data-pase="${esc("rr" + j.k)}">${Object.entries(LG.ROLES_CONTRATO).map(([k, [nom]]) => `<option value="${k}" ${k === rolSel ? "selected" : ""}>${nom}</option>`).join("")}</select></label>
		<label>Temporadas más<select class="mo-input" data-pase="${esc("ra" + j.k)}">${[1, 2, 3].map((a) => `<option ${String(a) === anios ? "selected" : ""}>${a}</option>`).join("")}</select></label></div>
		<button class="mo-btn primary mo-neg-ancho" data-act="duo-renovar" data-id="${esc(j.k)}" data-testid="duo-renovar">✍️ Renovar contrato</button></div>`;
	};
	const tarjeta = (j) => {
		const c = jugadorLiga(j.k, j.id), x = st.get(j.k), quedan = j.hasta != null ? j.hasta - mk.edicion + 1 : 0;
		const fisico = x?.susp ? `🟥 suspendido ${x.susp} fecha${x.susp > 1 ? "s" : ""}` : LG.sinDescanso(j, x) ? "⚠️ tiene que descansar" : x?.fuera ? `🚑 afuera ${x.fuera} fecha${x.fuera > 1 ? "s" : ""}` : x?.c ? `😮‍💨 ${x.c} partido${x.c > 1 ? "s" : ""} encima${x.c >= LG.MAX_SEGUIDOS ? " · ⚠️ si juega se lesiona" : ""}` : "💪 descansado";
		const datos = [fisico, ...(x?.pj ? [`Ganó ${x.pg} de ${x.pj}`] : []), ...(LG.ROLES_CONTRATO[j.rol] ? [LG.ROLES_CONTRATO[j.rol][0]] : []), ...(quedan > 1 ? [`${quedan} temporadas de contrato`] : quedan === 1 ? ["⏰ Última temporada de contrato"] : [])];
		return `<div class="mo-panel mo-neg"><div class="mo-neg-cab">${foto(c)}<span class="mo-neg-quien"><b>${esc(apodoDe(j.k) || c?.name || j.k)}</b> ${tierJug(j, c, LG.penaDe(x))}<small>${apodoDe(j.k) ? esc(c?.name || j.k) : ""}</small></span><span class="mo-sueldo"><b>${LG.salarioDe(j)} 🪙</b><small>sueldo</small></span></div>
			<p class="mo-neg-datos">${datos.map(esc).join(" · ")}</p>${avisoNoCalif(c)}${c?.formas?.length ? `<p class="mo-neg-datos">${transforma(c)}</p>` : ""}
			${LG.porVencer(mk, j) ? vRenovar(j) : ""}
			${j.prest ? "" : `<button class="mo-btn mo-neg-ancho ${LG.enVenta(mk, mio, j.k) ? "mo-enventa" : ""}" data-act="duo-en-venta" data-id="${esc(j.k)}" data-testid="duo-en-venta">${LG.enVenta(mk, mio, j.k) ? "🟢 En venta · tocá para sacarlo" : "Poner en venta"}</button>`}
			${LG.recienLlegado(mk, j.k) ? `<p class="mo-neg-datos">🔒 Llegó en este mercado: no se transfiere hasta el próximo.</p>` : j.prest ? "" : vPrecioPropio(mk, mio, j)}
			<button class="${S.rescindir === j.k ? "mo-btn primary mo-neg-ancho" : "mo-neg-x"}" data-act="duo-liberar" data-id="${esc(j.k)}" data-testid="duo-liberar">${S.rescindir === j.k ? "¿Seguro? Pagar" : "✂️ Rescindir por"} ${LG.rescision(j)} 🪙</button></div>`;
	};
	return `${tope}<p class="mo-neg-resumen">Marcá a quiénes vendés: tus amigos lo ven y los clubes ofrecen por esos.</p><div class="mo-negs">${[...e.c].sort((a, b) => LG.salarioDe(b) - LG.salarioDe(a)).map(tarjeta).join("")}</div>`;
}
// El precio que le ponés a uno tuyo.
function vPrecioPropio(mk, mio, j) {
	const m = LG.precioFijado(mk, mio, j.k);
	return `<div class="mo-mc-precio"><small class="mo-dim">${m ? `Tu precio: ${coin(m)}` : `Precio del juego: ${coin(j.p)}`}</small><input class="mo-input mo-oferta" type="number" inputmode="numeric" aria-label="Tu precio" placeholder="Tu precio" ${campo("pp" + j.k, m || "")}><button class="mo-btn" data-act="duo-mi-precio" data-id="${esc(j.k)}" data-testid="duo-mi-precio">🏷️ Fijar</button></div>`;
}
// Mi plantel con las etiquetas de cada uno (se puede en cualquier momento de la liga): una tarjeta por jugador.
function vEtiquetas(t, mio) {
	const e = (t.mk?.eq || t.eq)[mio], st = t.fase === "fin" && !t.mk ? LG.estadoJugadores([...t.previas, ...CA.peleasLiga(t)], t.jornada) : LG.estadoJugadores(t.previas, t.jornada - 1);
	const nombre = (j) => apodoDe(j.k) || jugadorLiga(j.k, j.id)?.name || j.k;
	const orden = [...e.c].sort((a, b) => LG.salarioDe(b) - LG.salarioDe(a));
	const resumen = Object.entries(DUO.ETIQUETAS).map(([k, n]) => { const quienes = orden.filter((j) => etiquetaDe(j.k) === k); return `<div class="mo-row"><b>${n}</b><span>${quienes.map((j) => esc(nombre(j))).join(", ") || `<small class="mo-dim">nadie</small>`}</span></div>`; }).join("");
	const tarjeta = (j) => {
		const c = jugadorLiga(j.k, j.id), x = st.get(j.k), et = etiquetaDe(j.k);
		const fisico = x?.susp ? `🟥 suspendido ${x.susp} fecha${x.susp > 1 ? "s" : ""}` : LG.sinDescanso(j, x) ? "⚠️ tiene que descansar" : x?.fuera ? `🚑 afuera ${x.fuera} fecha${x.fuera > 1 ? "s" : ""}` : x?.c ? `😮‍💨 ${x.c} partido${x.c > 1 ? "s" : ""} encima` : "💪 descansado";
		return `<div class="mo-panel mo-et ${et || ""}" data-testid="duo-et-jugador"><div class="mo-et-cab">${foto(c)}<div><b>${esc(nombre(j))}</b>${apodoDe(j.k) ? `<small class="mo-dim">${esc(c?.name || j.k)}</small>` : ""}<span>${tierJug(j, c, LG.penaDe(x))}</span><small class="mo-dim">${fisico}${x?.pj ? ` · ganó ${x.pg} de ${x.pj}` : ""}</small></div></div>
			<div class="mo-et-bots">${Object.entries(DUO.ETIQUETAS).map(([k, n]) => `<button class="mo-page ${et === k ? "on" : ""}" data-act="duo-etq" data-id="${esc(j.k)}:${k}" data-testid="duo-etq-${k}">${n}</button>`).join("")}</div>
			<div class="mo-et-apodo"><input class="mo-input" maxlength="24" aria-label="Apodo" placeholder="Ponerle un apodo" ${campo("ap" + j.k, apodoDe(j.k) || "")}><button class="mo-btn" data-act="duo-apodo" data-id="${esc(j.k)}" data-testid="duo-apodo" aria-label="Guardar apodo">✏️ Guardar</button></div></div>`;
	};
	return `<div data-testid="duo-etiquetas"><div class="mo-panel mo-et-resumen" style="--reg:${club(t, mio).color}"><h3>🏷️ Así está tu plantel</h3>${resumen}<p class="mo-dim">Tocá una etiqueta para ponerla y de nuevo para sacarla. El capitán vale de verdad.</p></div><div class="mo-negs">${orden.map(tarjeta).join("")}</div></div>`;
}
// Acuerdos de palabra: fuera del mercado se contacta a cualquier jugador para el próximo.
function vAcuerdos(s, t, mio) {
	const n = t.eq[mio].n, mios = Object.entries(s.acuerdos || {}).filter(([, a]) => a.n === n);
	const nom = (k, id) => jugadorLiga(k, id)?.name || k;
	const hechos = mios.map(([k, a]) => `<div class="mo-row">${cara(k, a.id)}<span><b>${esc(nom(k, a.id))}</b><br><small class="mo-dim">${coin(a.sueldo)} · ${LG.ROLES_CONTRATO[a.rol][0]} · ${a.anios} temporada${a.anios > 1 ? "s" : ""}</small></span><button class="mo-btn ghost" data-act="duo-soltar" data-id="${esc(k)}">✖ Deshacer</button></div>`).join("");
	const idos = Object.entries(s.acuerdos || {}).filter(([, a]) => a.perdio?.includes(n)).map(([k, a]) => `<p>🔁 <b>${esc(nom(k, a.id))}</b> eligió un contrato mejor de ${esc(LG.CLUBES[a.n][0])}.</p>`).join("");
	return `<div class="mo-panel" data-testid="duo-acuerdos"><h3>🤝 Acuerdos de palabra (${mios.length}/${LG.MAX_PALABRAS})</h3><p class="mo-dim">Si varios lo quieren, se queda con el que mejor le paga (si pagan igual, mejor lugar y más temporadas). Al abrir el mercado firma por lo acordado. Si es de otro club, igual hay que arreglar el pase.</p>${hechos}${idos}
	<input class="mo-input" data-buscar="ac" placeholder="Buscar personaje o serie para contactar" value="${esc(S.acQ || "")}"><div data-ac>${vBuscados(s, t, mio)}</div></div>`;
}
function vBuscados(s, t, mio) {
	const q = llano(S.acQ || "");
	if (q.length < 2) return `<p class="mo-dim">Escribí al menos 2 letras.</p>`;
	const de = new Map(t.eq.flatMap((e, i) => e.c.map((j) => [j.k, { j, o: i }])));
	const todos = [...de.values(), ...CA.libresLiga({ ...t, stats: s.stats }, S.roster.chars).filter((j) => !de.has(j.k)).map((j) => ({ j, o: null }))];
	const lista = todos.filter(({ j, o }) => o !== mio && llano(`${jugadorLiga(j.k, j.id)?.name || j.k} ${j.s}`).includes(q)).slice(0, 12);
	return lista.map(({ j, o }) => {
		const c = jugadorLiga(j.k, j.id), dado = s.acuerdos?.[j.k], abierto = S.acSel === j.k;
		const form = `<div class="mo-mc-precio"><label class="mo-dim">Cuánto cobra<input class="mo-input mo-oferta" type="number" inputmode="numeric" ${campo("acs" + j.k, j.sal ?? "")}></label>
		<label class="mo-dim">Lugar<select class="mo-input" data-pase="${esc("acr" + j.k)}">${Object.entries(LG.ROLES_CONTRATO).map(([k, [nombre]]) => `<option value="${k}" ${k === (S.pase?.["acr" + j.k] ?? "titular") ? "selected" : ""}>${nombre}</option>`).join("")}</select></label>
		<label class="mo-dim">Temporadas<select class="mo-input" data-pase="${esc("aca" + j.k)}">${[1, 2, 3].map((a) => `<option ${String(a) === String(S.pase?.["aca" + j.k] ?? 2) ? "selected" : ""}>${a}</option>`).join("")}</select></label>
		<button class="mo-btn primary" data-act="duo-palabra" data-id="${esc(j.k)}" data-testid="duo-palabra">🤝 Proponerle</button></div>`;
		return `<div class="mo-row">${cara(j.k, j.id)}<span><b>${esc(c?.name || j.k)}</b><br><small class="mo-dim">${tierJug(j, c)} · ${esc(j.s || "")} · ${o == null ? "libre" : esc(club(t, o).nombre)}</small><br>${transforma(c)}</span>${dado?.n === t.eq[mio].n ? `<small>🤝 Apalabrado</small>` : `<button class="mo-btn" data-act="duo-contactar" data-id="${esc(j.k)}" data-testid="duo-contactar">${dado ? "💰 Mejorar la oferta de otro" : "📞 Contactar"}</button>`}${abierto && dado?.n !== t.eq[mio].n ? form : ""}</div>`;
	}).join("") || `<p class="mo-dim">No hay ninguno con ese nombre.</p>`;
}
// Las tarjetas de jugadores (libres de hoy o de otros clubes), ya filtradas y ordenadas.
function vListaDuo(t, mio) {
	const mk = t.mk, caja = mk.eq[mio].din, libre = (S.mcSub || "libres") === "libres", q = llano(S.mcQ || "");
	let todos;
	if (libre) {
		const libres = CA.libresLiga(t, S.roster.chars), hoy = new Set(LG.tiendaDe(mk, libres)[mk.dia - 1]), con = new Set(mk.eq.flatMap((x) => x.c.map((j) => j.k)));
		todos = libres.filter((j) => hoy.has(j.k) && !con.has(j.k)).map((j) => ({ j, o: null }));
	} else todos = mk.eq.flatMap((x, o) => (o === mio ? [] : x.c.map((j) => ({ j, o }))));
	const nombre = (x) => jugadorLiga(x.j.k, x.j.id)?.name || x.j.k;
	const orden = { caros: (a, b) => b.j.p - a.j.p, baratos: (a, b) => a.j.p - b.j.p, nombre: (a, b) => nombre(a).localeCompare(nombre(b), "es") }[S.mcOrden || "caros"];
	const lista = todos.filter((x) => pasaTier(x.j, S.mcTier) && (!libre || !S.mcAlcanza || x.j.p <= caja) && (libre || !S.mcVenta || LG.enVenta(mk, x.o, x.j.k)) && (!q || llano(`${nombre(x)} ${x.j.s} ${x.o == null ? "" : club(t, x.o).nombre}`).includes(q))).sort(orden);
	const boton = ({ j, o }) => {
		if (o != null && LG.recienLlegado(mk, j.k)) return `<button class="mo-btn" disabled>🔒 Recién llegado</button>`;
		if (o != null && mk.mios.includes(o)) return `<div class="mo-mc-oferta">${selParte(j.k)}<input class="mo-input mo-oferta" type="number" inputmode="numeric" aria-label="Tu oferta" ${campo("of" + j.k, LG.precioFijado(mk, o, j.k) || j.p)}><button class="mo-btn" data-act="duo-ofertar" data-id="${esc(j.k)}">Comprar</button><input class="mo-input mo-oferta" type="number" inputmode="numeric" aria-label="Oferta por el préstamo" ${campo("op" + j.k, Math.max(1, Math.round(j.p * LG.PARTE_PRESTAMO)))}><small class="mo-dim">Opción de compra</small><input class="mo-input mo-oferta" type="number" inputmode="numeric" aria-label="Opción de compra" ${campo("oc" + j.k, Math.round(j.p * LG.OPCION_PRESTAMO))}><button class="mo-btn" data-act="duo-ofertar-prestamo" data-id="${esc(j.k)}" data-testid="duo-ofertar-prestamo">🔁 Préstamo</button></div>`;
		const n = mk.neg?.[LG.clavePase(mio, j.k)];
		if (o != null && !mk.mios.includes(o) && !LG.enVenta(mk, o, j.k) && !LG.esIdolo(mk.eq[o], j.k) && !n) return `<button class="mo-btn" disabled>🔒 No se vende</button>`;
		if (n && !["hecho", "roto", "cancelado"].includes(n.estado)) return `<button class="mo-btn primary" data-act="duo-mc-sub" data-id="negs">🤝 En negocios</button>`;
		if (n?.estado === "roto" && n.d === mk.dia) return `<button class="mo-btn" disabled>❌ Se cayó hoy</button>`;
		if (n?.estado === "cancelado" && n.d === mk.dia) return `<button class="mo-btn" disabled>✖ Cancelado hoy</button>`;
		return `<button class="mo-btn" data-act="duo-investigar" data-id="${esc(j.k)}" data-testid="duo-investigar">🔎 Investigar</button>`;
	};
	const tarjetas = lista.slice(0, S.mcN || MC_PAGINA).map((x) => {
		const { j, o } = x, c = jugadorLiga(j.k, j.id), pide = o == null ? 0 : LG.precioFijado(mk, o, j.k);
		return `<div class="mo-mc-carta" data-testid="duo-carta">${tierJug(j, c)}<div class="mo-mc-foto">${foto(c)}</div><b class="mo-mc-nombre">${esc(nombre(x))}</b><small class="mo-mc-serie">${esc(j.s || c?.serie || "")}</small>${transforma(c)}${avisoNoCalif(c)}${o == null ? "" : `<small class="mo-venta ${LG.enVenta(mk, o, j.k) ? "si" : ""}">${LG.enVenta(mk, o, j.k) ? "🟢 En venta" : !mk.mios.includes(o) && LG.esIdolo(mk.eq[o], j.k) ? "⭐ Ídolo: solo por una fortuna" : "🔒 No está en venta"}</small>`}${o == null ? `<span class="${j.p > caja ? "mo-mc-caro" : ""}">${coin(j.p)}</span>` : `<small>${chip(t, o)}</small>${pide ? `<small>Pide ${coin(pide)}</small>` : ""}`}${boton(x)}</div>`;
	}).join("");
	const mas = lista.length > (S.mcN || MC_PAGINA) ? `<button class="mo-btn mo-mc-mas" data-act="duo-mc-mas">Ver más (${lista.length - (S.mcN || MC_PAGINA)})</button>` : "";
	return tarjetas ? `<div class="mo-mc-grid">${tarjetas}</div>${mas}` : `<p class="mo-dim">No hay ninguno con esos filtros.</p>`;
}
// Todo lo que pasa en el mercado, de todos los clubes: una fila por movimiento, en palabras.
const MOV_FILTROS = [["todo", "Todo", () => true], ["ok", "✅ Hechos", (m) => m.res === "ok"], ["no", "❌ No se hicieron", (m) => ["no", "rechazado", "nofue", "superado"].includes(m.res)], ["info", "👀 Consultas", (m) => m.tipo === "consulta"], ["mio", "⭐ Los míos", (m, mio) => m.e === mio || m.o === mio]];
function fraseMov(t, m) {
	const e = chip(t, m.e), o = m.o == null ? "" : chip(t, m.o), j = `<b class="mo-mv-jug">${nombreJ(m.k, m.id)}</b>`, ok = m.res === "ok";
	if (m.tipo === "consulta") return `${e} preguntó por ${j}${o ? `, de ${o}` : ", que está libre"}`;
	if (m.tipo === "tope") return `${e} vendió a ${j} porque se pasaba del tope de salarios`;
	if (m.tipo === "rescision") return ok ? `${e} le rescindió el contrato a ${j}` : `${e} quiso rescindirle el contrato a ${j}`;
	if (m.tipo === "ejercer") return ok ? `${e} se quedó con ${j}, que tenía a préstamo` : `${e} quiso usar la opción de compra por ${j}`;
	if (m.tipo === "prestamo") return ok ? `${o} le prestó ${j} a ${e}` : `${e} quiso que ${o} le preste ${j}`;
	if (m.tipo === "libre") return ok ? `${e} fichó a ${j}, que estaba libre` : `${e} quiso fichar a ${j}, que está libre`;
	const que = m.pct ? `el ${100 - m.pct}% del pase de ${j}` : j;
	return ok ? `${e} le compró ${que} a ${o}` : `${e} quiso comprarle ${que} a ${o}`;
}
function filaMov(t, m) {
	if (m.tipo === "inyeccion") return `<div class="mo-mv ok" data-testid="duo-mov"><div class="mo-mv-texto"><p>💉 ${chip(t, m.e)} recibió una inyección de ${coin(m.m)}</p></div></div>`;
	const [clase, estado] = m.tipo === "consulta" ? ["info", "👀 Solo preguntó"] : m.res === "ok" ? ["ok", "✅ Hecho"] : m.res === "no" ? ["no", "❌ Sin acuerdo"] : m.res === "puja" ? ["info", "⚔️ Ofertó"] : m.res === "superado" ? ["no", "⬆️ Lo superaron"] : ["no", "✖ No se hizo"];
	const monto = m.m ? `${m.res === "ok" ? "Por" : "Ofrecían"} ${coin(m.m)}${m.opc ? ` · opción de compra: ${coin(m.opc)}` : ""}` : "";
	return `<div class="mo-mv ${clase}" data-testid="duo-mov">${foto(jugadorLiga(m.k, m.id))}<div class="mo-mv-texto">${vBomba(m.bomba)}<p>${fraseMov(t, m)}</p>${monto ? `<small>${monto}</small>` : ""}${m.charla ? `<details><summary>Ver la charla</summary>${vCharla(t, m)}</details>` : ""}</div><span class="mo-mv-estado">${estado}</span></div>`;
}
function vMovimientos(t, mio) {
	const todos = (t.mk?.mov || t.mov || []).slice(-150).reverse();
	const [id, , pasa] = MOV_FILTROS.find((f) => f[0] === S.movF) || MOV_FILTROS[0];
	const mov = todos.filter((m) => pasa(m, mio));
	const filtros = `<div class="mo-pages">${MOV_FILTROS.map(([k, n, f]) => `<button class="mo-page ${id === k ? "on" : ""}" data-act="duo-mov-f" data-id="${k}">${n} (${todos.filter((m) => f(m, mio)).length})</button>`).join("")}</div>`;
	return `<div data-testid="duo-movimientos">${filtros}${mov.map((m, i) => `${i === 0 || mov[i - 1].d !== m.d ? `<h4 class="mo-dia">DÍA ${m.d} DEL MERCADO</h4>` : ""}${filaMov(t, m)}`).join("") || `<p class="mo-dim">No hay movimientos de este tipo.</p>`}</div>`;
}
// Los 5 contra 5 en dos tiras, sin bajar: foto, orden y tier. `toca`: tocar uno propio lo saca.
function tira(lista, toca) {
	return `<div class="mo-vs">${Array.from({ length: LG.TITULARES }, (_, n) => { const x = lista[n]; if (!x) return `<span class="mo-slot vacio"><i>${n + 1}</i><b>❓</b></span>`; const c = jugadorLiga(x.k, x.id), dentro = `<i>${x.marca || n + 1}</i>${foto(c)}<small>${esc(apodoDe(x.k) || c?.name || x.k)}</small>${x.badge}`; return toca ? `<button class="mo-slot" data-act="duo-sel" data-id="${esc(x.k)}">${dentro}</button>` : `<span class="mo-slot">${dentro}</span>`; }).join("")}</div>`;
}
// Una tarjeta chica del plantel para armar los 5.
function cartaDuo(j, st, n) {
	const x = st.get(j.k), c = jugadorLiga(j.k, j.id), et = etiquetaDe(j.k);
	const estado = x?.impago ? "⛔ no entrena" : x?.susp ? `🟥 ${x.susp} fecha${x.susp > 1 ? "s" : ""}` : LG.sinDescanso(j, x) ? "⚠️ si juega, 🟥" : x?.fuera ? `🚑 ${x.fuera} fecha${x.fuera > 1 ? "s" : ""}` : x?.c ? `😮‍💨 ${x.c}${x.c >= LG.MAX_SEGUIDOS ? " ⚠️ se lesiona" : ""}` : "💪";
	return `<button class="mo-carta ${n >= 0 ? "on" : ""}" data-act="duo-sel" data-id="${esc(j.k)}" data-testid="duo-sel">${n >= 0 ? `<i>${n + 1}</i>` : ""}${foto(c)}<b>${esc(apodoDe(j.k) || c?.name || j.k)}</b><span>${tierJug(j, c, LG.penaDe(x))}</span><small>${estado}${x?.pj ? ` · ${x.pg}/${x.pj}` : ""}${c?.formas?.length ? " · 🔄" : ""}</small>${et ? `<span class="mo-etq">${DUO.ETIQUETAS[et]}</span>` : ""}</button>`;
}
// A quién se le deben sueldos y quién dejó de ir a entrenar.
function vImpagos(t, mio) {
	const e = t.eq[mio], lista = LG.deudas(e, t.jornada);
	if (!lista.length) return "";
	const filas = lista.sort((a, b) => b.n - a.n).map(({ j, n }) => `<div class="mo-row">${cara(j.k, j.id)}<span><b>${esc(apodoDe(j.k) || jugadorLiga(j.k, j.id)?.name || j.k)}</b><br><small class="mo-dim">le debés ${n} sueldo${n > 1 ? "s" : ""} de ${coin(LG.salarioDe(j))}${n > LG.MAX_ADEUDADOS ? " · ⛔ no va a entrenar" : ""}</small></span></div>`).join("");
	return `<div class="mo-panel" data-testid="duo-impagos"><h3>💸 Sueldos atrasados (caja: ${coin(LG.saldo(e, t.jornada))})</h3><p class="mo-dim">A cada personaje le podés deber hasta ${LG.MAX_ADEUDADOS} sueldos. Con más, no juega hasta que entre plata y se le pague. Si no te alcanzan para 5, juegan a desgano: 3 tiers menos.</p>${filas}</div>`;
}
// La previa (pedido del usuario): cómo llega cada equipo, dato por dato.
function vFicha(t, mio, rival, jugado) {
	const peleas = [...t.previas, ...CA.peleasLiga(t)], partidos = LG.partidosJugados(peleas);
	const st = LG.estadoJugadores(peleas, jugado ? t.jornada : t.jornada - 1);
	const conB = t.eq.length > 20;
	const nombre = (j) => esc(apodoDe(j.k) || jugadorLiga(j.k, j.id)?.name || j.k);
	const datos = (i) => {
		const e = t.eq[i], d = conB ? LG.divisionDe(i) : 0, tabla = LG.tabla(peleas, d), lugar = tabla.findIndex((x) => x.e === i), f = tabla[lugar];
		const ultimos = partidos.filter((m) => m.a === i || m.b === i).slice(-5).map((m) => ((m.a === i ? m.wa > m.wb : m.wb > m.wa) ? '<i class="mo-racha g">G</i>' : '<i class="mo-racha p">P</i>')).join("");
		const sanos = e.c.filter((j) => !st.get(j.k)?.fuera);
		const figura = e.c.filter((j) => st.get(j.k)?.pg).sort((a, b) => st.get(b.k).pg - st.get(a.k).pg)[0];
		const cap = e.c.find((j) => j.k === e.cap), poder = LG.poderDe(e, st);
		return { e, f, poder,
			puesto: f?.pj ? `${lugar + 1}º de ${tabla.length}` : "—", puntos: f?.pts ?? 0, record: f?.pj ? `${f.g} ganados · ${f.p} perdidos` : "todavía no jugó", peleas: f?.pj ? `${f.gf} a favor · ${f.gc} en contra` : "—",
			ultimos: ultimos || "—", fuerza: tierBadge({ tier: LG.TIER_ORDEN[Math.round(poder)] }, true),
			disponibles: `${sanos.length} de ${e.c.length}`, cansados: sanos.filter((j) => st.get(j.k)?.c).length, lesionados: e.c.filter((j) => st.get(j.k)?.fuera && !st.get(j.k).susp).map((j) => `${nombre(j)} (${st.get(j.k).fuera})`).join(", ") || "ninguno",
			suspendidos: e.c.filter((j) => st.get(j.k)?.susp).map((j) => `${nombre(j)} (${st.get(j.k).susp})`).join(", ") || "ninguno",
			figura: figura ? `${nombre(figura)} <small class="mo-dim">(ganó ${st.get(figura.k).pg})</small>` : "—", capitan: cap ? nombre(cap) : "—" };
	};
	const a = datos(mio), b = datos(rival);
	const clasico = LG.esClasicoClub(a.e.n, b.e.n), importante = LG.importancia(t.jornada, mio, rival, t.eq, t.previas), dif = b.poder - a.poder;
	const aviso = clasico ? "🔥 Es el clásico" : importante ? "❗ Partido importante" : "Partido de rutina";
	const pronostico = dif >= 1 ? "Sos favorito: podés guardar alguna figura" : dif <= -1 ? "El rival llega más fuerte" : "Llegan parejos";
	const h = partidos.filter((m) => (m.a === mio && m.b === rival) || (m.a === rival && m.b === mio)).map((m) => `Fecha ${m.f}: ${m.a === mio ? `${m.wa}-${m.wb}` : `${m.wb}-${m.wa}`}`).join(" · ");
	const filas = [["En la tabla", "puesto"], ["Puntos", "puntos"], ["Partidos", "record"], ["Peleas", "peleas"], ["Últimos partidos", "ultimos"], ["Nivel de sus 5 mejores", "fuerza"], ["Disponibles", "disponibles"], ["Cansados", "cansados"], ["Lesionados (fechas que faltan)", "lesionados"], ["🟥 Suspendidos", "suspendidos"], ["Su figura", "figura"], ["Capitán", "capitan"]];
	const top = (i) => [...t.eq[i].c].sort((x, y) => LG.TIER_ORDEN.indexOf(LG.tierCon(x.t, LG.penaDe(st.get(x.k)))) - LG.TIER_ORDEN.indexOf(LG.tierCon(y.t, LG.penaDe(st.get(y.k)))) || LG.fuerza(y) - LG.fuerza(x))
		.slice(0, 8).map((j) => { const x = st.get(j.k), c = jugadorLiga(j.k, j.id); return `<div class="mo-fi-jug">${foto(c)}<span>${nombre(j)}<br><small class="mo-dim">${x?.susp ? `🟥 suspendido ${x.susp}` : LG.sinDescanso(j, x) ? "⚠️ debe descansar" : x?.fuera ? `🚑 afuera ${x.fuera}` : x?.c ? `😮‍💨 ${x.c} seguido${x.c > 1 ? "s" : ""}` : "💪 fresco"}${x?.pj ? ` · ganó ${x.pg}/${x.pj}` : ""}</small></span><span class="mo-fi-tier">${tierJug(j, c, LG.penaDe(x))}</span></div>`; }).join("");
	return `<div class="mo-panel mo-previa" data-testid="duo-ficha"><h3>📋 ${jugado ? "Cómo quedaron" : "La previa"}</h3><p class="mo-fi-aviso"><b>${aviso}</b> · ${pronostico}</p>
		<div class="mo-fi-fila mo-fi-cab"><span>${chip(t, mio)}</span><small></small><span>${chip(t, rival)}</span></div>
		${filas.map(([titulo, c]) => `<div class="mo-fi-fila"><span>${a[c]}</span><small>${titulo}</small><span>${b[c]}</span></div>`).join("")}
		<p class="mo-dim">${h ? `Entre ellos esta temporada: ${h}` : "Todavía no se cruzaron esta temporada."}</p></div>
		<div class="mo-grupos">${[mio, rival].map((i) => `<div class="mo-panel"><h3>Sus mejores · ${chip(t, i)}</h3>${top(i)}</div>`).join("")}</div>`;
}
// El partido jugado, duelo por duelo: el que gana sigue en cancha.
function vDuelos(t, filas, lado, el) {
	const quien = (p, l) => { const x = t.part[p[l]], c = jugadorLiga(x.lk || x.clave, x.id); return `<span class="mo-du-quien ${p.gan === null ? "" : p.gan === p[l] ? "gano" : "perdio"}">${foto(c)}<b>${esc(apodoDe(x.lk || x.clave) || c?.name || x.clave)}</b>${tierBadge(x, true)}</span>`; };
	return filas.map((p, n) => `<div class="mo-duelo" data-testid="duelo">${quien(p, lado)}<span class="mo-du-medio"><small>Duelo ${n + 1}</small>${p.gan === null ? "vs" : p.gan === p[lado] ? "✅ ◀" : "▶ ✅"}</span>${quien(p, el)}</div>`).join("");
}
function vDuoPartido(s, rol, mio) {
	const t = s.t, { filas, lado } = mioYRival(t, mio), el = lado === "a" ? "b" : "a";
	if (!filas.length) return "";
	const rival = lado === "a" ? filas[0].eb : filas[0].ea, jugado = s.fase === "fecha";
	const botones = (g) => `<div class="mo-inline"><button class="mo-btn" data-act="duo-pelea" data-id="${g}:0" data-testid="duo-ver">👀 Ver combate</button><button class="mo-btn primary" data-act="duo-pelea" data-id="${g}:1" data-testid="duo-sim">⚡ Simular combate</button></div>`;
	const de = (p, l, marca) => { const x = t.part[p[l]]; return { k: x.lk || x.clave, id: x.id, marca, badge: tierBadge(x, true) }; };
	const mios = filas.map((p) => de(p, lado, ""));
	if (jugado) return `<div class="mo-panel"><h3>${chip(t, mio)} ${filas.filter((p) => p.gan === p[lado]).length} - ${filas.filter((p) => p.gan === p[el]).length} ${chip(t, rival)}</h3>${vDuelos(t, filas, lado, el)}${s.res?.[filas[0].g] ? botones(filas[0].g) : ""}</div>${vFicha(t, mio, rival, true)}${vUltimoPremio(t)}`;
	if (s.fase === "pelea") {
		const mia = filas[0].g, falta = DUO.pendientes(s);
		// recién vuelto de la pelea: el resultado todavía viaja a la sala
		const m = leerPeleaDuo();
		if (m?.grabar && m.res?.duelos?.length && m.code === s.codigo && m.semilla === s.semilla && falta.includes(m.g)) return `<div class="mo-panel" data-testid="duo-anotando"><h3>⏳ Anotando el resultado…</h3><p class="mo-dim">Ya terminó la pelea: en unos segundos sigue solo.</p></div>`;
		// cada uno juega solo el suyo (pedido del usuario): de los ajenos se avisa a quién se espera
		const esperan = DUO.enSala(s).filter((r) => falta.some((g) => g !== mia && t.partidos.some((p) => p.g === g && [p.ea, p.eb].includes(DUO.indiceClub(s, r))))).map((r) => esc(s.jug[r].nombre));
		const otras = esperan.length ? `<div class="mo-panel"><p class="mo-dim" data-testid="duo-esperan">⏳ Falta que juegue su partido: <b>${esperan.join(", ")}</b></p></div>` : "";
		return `<div class="mo-panel mo-equipo" style="--reg:${club(t, mio).color}"><h3>Partido contra ${chip(t, rival)}</h3>${botones(mia)}${tira(mios)}<p class="mo-contra">contra</p>${tira([])}${falta.includes(mia) ? "" : `<p class="mo-dim">Tu partido ya está anotado; podés ver la pelea igual.</p>`}</div>${otras}${vFicha(t, mio, rival, false)}`;
	}
	const st = CA.estadoFecha(t), e = t.eq[mio], sel = S.sel || filas.map((p) => t.part[p[lado]].lk || t.part[p[lado]].clave);
	const elegidos = sel.map((k) => e.c.find((j) => j.k === k)).filter(Boolean).map((j) => ({ k: j.k, id: j.id, badge: tierJug(j, jugadorLiga(j.k, j.id), LG.penaDe(st.get(j.k))) }));
	// primero los sanos y los de más tier
	const orden = (j) => (st.get(j.k)?.fuera ? 100 : 0) + (j.t === "S" ? 0 : +j.t) + LG.penaDe(st.get(j.k));
	const plantel = [...e.c].sort((a, b) => orden(a) - orden(b)).map((j) => cartaDuo(j, st, sel.indexOf(j.k))).join("");
	const riesgo = sel.map((k) => e.c.find((j) => j.k === k)).filter((j) => j && LG.sinDescanso(j, st.get(j.k))).map((j) => esc(apodoDe(j.k) || jugadorLiga(j.k, j.id)?.name || j.k));
	const alerta = riesgo.length ? `<p class="mo-contra" data-testid="duo-alerta">🟥 ${riesgo.join(", ")} no descansó: si pelea, queda suspendido 3 fechas por cada rival que voltee.</p>` : "";
	return `<div class="mo-panel mo-equipo" style="--reg:${club(t, mio).color}"><h3>Partido contra ${chip(t, rival)}</h3>${tira(elegidos, true)}${alerta}<p data-testid="duo-cinco">${sel.length === LG.TITULARES ? "✔ Estos 5 juegan." : `⚠️ Elegiste ${sel.length} de ${LG.TITULARES}: completalos para que se guarden.`}</p><p class="mo-dim">Tocá un personaje para ponerlo o sacarlo. El número es el orden de entrada. Máximo 3 fechas seguidas (tier Z: nunca 2).</p><div class="mo-plantel">${plantel}</div></div>${t.banco3 ? vBanco(t, e, sel, st) : ""}${vFicha(t, mio, rival, false)}`;
}
const nombreDe = (s, k) => (k ? jugadorLiga(k, s.t.mk.eq.flatMap((e) => e.c).find((j) => j.k === k)?.id)?.name || k : "");
const valorPase = (id) => document.querySelector(`[data-pase="${CSS.escape(id)}"]`)?.value;
// El banco de suplentes: 3 que pueden entrar con el botón CAMBIO.
function vBanco(t, e, sel, st) {
	const banco = S.banco || t.bancos?.[e.n] || [];
	const pueden = e.c.filter((j) => { const x = st.get(j.k); return !sel.includes(j.k) && !x?.fuera && !LG.sinDescanso(j, x) && (x?.c || 0) < LG.MAX_SEGUIDOS; });
	const cartas = pueden.map((j) => cartaDuo(j, st, banco.indexOf(j.k)).replaceAll("duo-sel", "duo-banco")).join("");
	const n = banco.filter((k) => pueden.some((j) => j.k === k)).length, tres = CA.suplentesDe(t);
	return `<div class="mo-panel" data-testid="duo-banco-panel"><h3>🪑 Banco de suplentes: ${n} de ${tres}</h3><p class="mo-dim">Elegí hasta ${tres}. Durante tu partido podés hacer hasta ${CA.cambiosDe(t)} cambios. Si no elegís ninguno, van los mejores que te queden.</p><div class="mo-plantel">${cartas}</div></div>`;
}
async function guardarBanco(banco) {
	while (S.busyDuo) await new Promise((r) => setTimeout(r, 200));
	if (S.banco !== banco) return; // ya cambió: se guarda el último
	let ok = false;
	await jugadaDuo((x, rol) => { const r = DUO.banco(x, rol, banco); ok = r.ok; return r; });
	if (ok && S.banco === banco) { S.banco = null; render(); }
}
// Si no se pudo guardar, la selección queda en pantalla con el motivo.
async function guardarCinco(sel) {
	while (S.busyDuo) await new Promise((r) => setTimeout(r, 200));
	if (S.sel !== sel) return; // ya cambió: se guarda la última
	let ok = false;
	await jugadaDuo((x, rol) => { const r = DUO.cinco(x, rol, sel, S.roster.chars); ok = r.ok; return r; });
	if (ok && S.sel === sel) { S.sel = null; render(); }
}
const accionesDuo = (id) => ({
	...accionesAmigos(id),
	"duo-crear": () => guard(crearDuo),
		"tr-miclub": () => { S.screen = "miclub"; render(); },
		"solo-club": () => guard(() => crearSolo(+id)),
	"duo-unirse": () => guard(unirseDuo),
	"duo-salir": () => { S.salaOff?.(); S.salaOff = null; olvidarLiga(S.salaCode); guardarSala(null); render(); },
	"duo-lista": () => { S.salaOff?.(); S.salaOff = null; S.duoTab = "partido"; S.sel = S.banco = null; S.msg = ""; guardarSala(null); render(); },
	"duo-borrar": () => {
		if (S.borrarLiga !== id) { S.borrarLiga = id; return render(); }
		S.borrarLiga = null;
		borrarLiga(id);
	},
	"duo-abrir": () => { S.duoTab = "partido"; S.sel = S.banco = null; S.msg = ""; guardarSala(id); seguirSala(); render(); },
	"duo-copiar": () => { const l = linkDuo(); (navigator.share ? navigator.share({ title: "Shonen Rivals", url: l }) : navigator.clipboard.writeText(l)).then(() => toast("Link listo")).catch(() => {}); },
	"duo-club": () => jugadaDuo((s, rol) => { DUO.elegirClub(s, rol, +id); }),
	"duo-listo": () => jugadaDuo((s, rol) => { DUO.listo(s, rol, S.roster.chars); }),
	"duo-seguir-sin": () => {
		if (!S.seguirSin) { S.seguirSin = true; return render(); }
		S.seguirSin = false;
		jugadaDuo((s, rol) => DUO.seguirSin(s, rol, S.roster.chars));
	},
	"duo-tab": () => { S.duoTab = id; render(); },
	"duo-apodo": () => { const texto = S.pase?.["ap" + id]; if (texto === undefined) return; delete S.pase["ap" + id]; jugadaDuo((s, rol) => DUO.apodar(s, rol, id, texto)); },
	"duo-contactar": () => { S.acSel = S.acSel === id ? null : id; render(); },
	"duo-palabra": () => { const sueldo = valorPase("acs" + id), lugar = valorPase("acr" + id), anios = valorPase("aca" + id); jugadaDuo((s, rol) => DUO.contactar(s, rol, id, { sueldo, lugar, anios }, S.roster.chars)); },
	"duo-soltar": () => jugadaDuo((s, rol) => DUO.soltarPalabra(s, rol, id)),
	"ver-club": () => { S.verClub = +id; render(); },
	"duo-etq": () => { const i = id.lastIndexOf(":"), k = id.slice(0, i), et = id.slice(i + 1); jugadaDuo((s, rol) => DUO.etiquetar(s, rol, k, et)); },
	"duo-mc-sub": () => { S.mcSub = id; S.mcN = 0; S.rescindir = null; render(); },
	"duo-mc-tier": () => { S.mcTier = id; S.mcN = 0; render(); },
	"duo-mc-alcanza": () => { S.mcAlcanza = !S.mcAlcanza; S.mcN = 0; render(); },
	"duo-mc-venta": () => { S.mcVenta = !S.mcVenta; S.mcN = 0; render(); },
	"duo-mov-f": () => { S.movF = id; render(); },
	"duo-mc-mas": () => { S.mcN = (S.mcN || MC_PAGINA) + MC_PAGINA; render(); },
	"duo-investigar": () => jugadaDuo((s, rol) => DUO.investigar(s, rol, id, S.roster.chars), id),
	"duo-precio": () => { const monto = valorPase("pr" + id), queda = +valorPase("qu" + id) || 0; jugadaDuo((s, rol) => DUO.jugada(s, rol, "precio", { k: id, monto, queda }, `ofrecer ${monto} 🪙 por ${nombreDe(s, id)}`, S.roster.chars), id); },
	"duo-contrato": () => { const sueldo = valorPase("su" + id), lugar = valorPase("rol" + id), anios = valorPase("an" + id), pase = valorPase("pa" + id); jugadaDuo((s, r) => DUO.jugada(s, r, "contrato", { k: id, sueldo, rol: lugar, anios, pase }, `contratar a ${nombreDe(s, id)}: ${pase ? `${pase} 🪙 por el pase, ` : ""}${sueldo} 🪙 de sueldo, ${LG.ROLES_CONTRATO[lugar]?.[0]}, ${anios} temporada(s)`, S.roster.chars), id); },
	"duo-ofertar": () => { const monto = valorPase("of" + id), queda = +valorPase("qu" + id) || 0; jugadaDuo((s, rol) => DUO.jugada(s, rol, "ofertar", { k: id, tipo: "compra", monto, queda }, `ofertar ${monto} 🪙 por ${nombreDe(s, id)}`, S.roster.chars), id); },
	"duo-inyeccion": () => jugadaDuo((s, rol) => DUO.jugada(s, rol, "inyeccion", {}, `pedir la inyección de ${DUO.INYECCION} monedas`, S.roster.chars)),
	"duo-cancelar": () => jugadaDuo((s, rol) => DUO.jugada(s, rol, "cancelar", { k: id }, `cancelar lo de ${nombreDe(s, id)}`, S.roster.chars), id),
	"duo-retirar": () => { const o = S.sala.t.mk.ofertas?.[+id]; if (o) jugadaDuo((s, rol) => DUO.jugada(s, rol, "retirar", { n: +id, k: "oferta" + id }, `cancelar la oferta por ${nombreDe(s, o.k)}`, S.roster.chars)); },
	"duo-prestamo": () => { const monto = valorPase("pt" + id), opcion = valorPase("oc" + id); jugadaDuo((s, rol) => DUO.jugada(s, rol, "prestamo", { k: id, monto, opcion }, `pedir a préstamo a ${nombreDe(s, id)} por ${monto} 🪙`, S.roster.chars)); },
	"duo-ofertar-prestamo": () => { const monto = valorPase("op" + id), opcion = valorPase("oc" + id); jugadaDuo((s, rol) => DUO.jugada(s, rol, "ofertar", { k: id, tipo: "prestamo", monto, opcion }, `pedir prestado a ${nombreDe(s, id)} por ${monto} 🪙`, S.roster.chars)); },
	"duo-renovar": () => { const sueldo = valorPase("rs" + id), lugar = valorPase("rr" + id), anios = valorPase("ra" + id); jugadaDuo((s, rol) => DUO.jugada(s, rol, "renovar", { k: id, sueldo, rol: lugar, anios }, `renovar a ${nombreDe(s, id)}: ${sueldo} 🪙 de sueldo, ${anios} temporada(s) más`, S.roster.chars)); },
	"duo-en-venta": () => jugadaDuo((s, rol) => DUO.jugada(s, rol, "enVenta", { k: id }, `cambiar si ${nombreDe(s, id)} está en venta`, S.roster.chars)),
	"duo-mi-precio": () => { const monto = valorPase("pp" + id); delete S.pase?.["pp" + id]; jugadaDuo((s, rol) => DUO.jugada(s, rol, "precioPropio", { k: id, monto }, `ponerle precio ${monto || "del juego"} a ${nombreDe(s, id)}`, S.roster.chars)); },
	"duo-liberar": () => {
		if (S.rescindir !== id) { S.rescindir = id; return render(); }
		S.rescindir = null;
		jugadaDuo((s, rol) => DUO.jugada(s, rol, "liberar", { k: id }, `rescindirle el contrato a ${nombreDe(s, id)}`, S.roster.chars));
	},
	"duo-contra": () => { const o = S.sala.t.mk.ofertas?.[+id]; if (!o) return; const monto = valorPase("co" + o.k); delete S.pase?.["co" + o.k]; jugadaDuo((s, rol) => DUO.jugada(s, rol, "contraofertar", { n: +id, k: "oferta" + id, monto }, `contraofertar ${monto} 🪙 por ${nombreDe(s, o.k)}`, S.roster.chars)); },
	"duo-oferta": () => { const [si, n] = id.split(":"); jugadaDuo((s, rol) => DUO.jugada(s, rol, "contestarOferta", { n: +n, k: "oferta" + n, si: si === "si" }, `${si === "si" ? "aceptar" : "rechazar"} la oferta por ${nombreDe(s, s.t.mk.ofertas?.[+n]?.k)}`, S.roster.chars)); },
	"duo-autorizar": () => { const [si, n] = id.split(":"); jugadaDuo((s, rol) => DUO.autorizar(s, rol, +n, si === "si", S.roster.chars)); },
	"duo-banco": () => {
		const s = S.sala, mio = DUO.indiceClub(s, DUO.rolDe(s, S.uid)), e = s.t.eq[mio];
		const usados = new Set(S.sel || mioYRival(s.t, mio).filas.map((p) => s.t.part[p[mioYRival(s.t, mio).lado]]).map((p) => p.lk || p.clave));
		const banco = (S.banco || s.t.bancos?.[e.n] || []).filter((k) => !usados.has(k)), n = banco.indexOf(id);
		if (n >= 0) banco.splice(n, 1); else if (banco.length < CA.suplentesDe(s.t)) banco.push(id);
		S.banco = banco; render();
		guardarBanco(banco);
	},
	"duo-sel": () => {
		const s = S.sala, { filas, lado } = mioYRival(s.t, DUO.indiceClub(s, DUO.rolDe(s, S.uid)));
		const sel = [...(S.sel || filas.map((p) => s.t.part[p[lado]].lk || s.t.part[p[lado]].clave))], n = sel.indexOf(id);
		if (n >= 0) sel.splice(n, 1); else if (sel.length < LG.TITULARES) sel.push(id);
		S.sel = sel; render();
		// con los 5 puestos se guarda solo: que no quede sin confirmar y juegue otro
		if (sel.length === LG.TITULARES) guardarCinco(sel);
	},
	"duo-pelea": () => { const [g, rapido] = id.split(":").map(Number); peleaDuo(g, !!rapido); },
	// los botones del pedido del mercado son los mismos que jugando solo
	...(S.screen === "duo" ? {
		"mer-si": () => jugadaDuo((s, rol) => DUO.jugada(s, rol, "responder", { k: s.t.mk.pend?.k, si: true }, `${s.t.mk.pend?.tuyo === "vende" ? "vender" : "autorizar lo de"} ${nombreDe(s, s.t.mk.pend?.k)}`, S.roster.chars)),
		"mer-no": () => jugadaDuo((s, rol) => DUO.jugada(s, rol, "responder", { k: s.t.mk.pend?.k, si: false }, `rechazar lo de ${nombreDe(s, s.t.mk.pend?.k)}`, S.roster.chars)),
		"mer-mas-ok": () => { const monto = document.querySelector("[data-testid=mer-monto]")?.value || 0; S.pidiendo = null; jugadaDuo((s, rol) => DUO.jugada(s, rol, "pedirMas", { k: s.t.mk.pend?.k, monto }, `pedir ${monto} 🪙 por ${nombreDe(s, s.t.mk.pend?.k)}`, S.roster.chars)); },
		"mer-mas": () => { S.pidiendo = S.sala.t.mk.pend?.k; render(); document.querySelector("[data-testid=mer-monto]")?.select(); },
	} : {}),
});

// ---------- eventos ----------
const redibujarMercado = () => { const g = document.querySelector("[data-mc]"), s = S.sala; if (g && s?.t?.mk) g.innerHTML = vListaDuo(s.t, DUO.indiceClub(s, DUO.rolDe(s, S.uid))); };
// el buscador redibuja solo la lista, para no perder el teclado mientras se escribe
$root.addEventListener("input", (e) => {
	if (e.target.dataset?.buscar === "rk") { S.rkQ = e.target.value; S.rkN = 0; ubicar(); return; }
	if (e.target.dataset?.pase) { (S.pase ||= {})[e.target.dataset.pase] = e.target.value; return; }
	if (e.target.dataset?.buscar === "ac") {
		S.acQ = e.target.value;
		const caja = document.querySelector("[data-ac]"), s = S.sala;
		if (caja && s?.t?.eq) caja.innerHTML = vBuscados(s, s.t, DUO.indiceClub(s, DUO.rolDe(s, S.uid)));
		return;
	}
	if (e.target.dataset?.buscar === "mc") { S.mcQ = e.target.value; S.mcN = 0; redibujarMercado(); return; }
	if (e.target.dataset?.mcOrden != null) { S.mcOrden = e.target.value; redibujarMercado(); return; }
	if (e.target.dataset?.buscar !== "pj") return;
	S.grpOpen = null;
	S.pjQ = e.target.value;
	const g = document.querySelector("[data-pjg]");
	if (g) g.innerHTML = pjGrilla();
});
$root.addEventListener("keydown", (e) => {
	if (e.key !== "Enter" || e.target.dataset?.buscar !== "rk") return;
	S.rkN = (S.rkN || 0) + 1;
	ubicar();
});
$root.addEventListener("click", (e) => {
	const go = e.target.closest("[data-go]");
	if (go) { S.error = ""; S.msg = ""; S.screen = go.dataset.go; if (S.screen === "menu" || S.screen === "nuevo") borrarTerminado(); if (S.screen !== "torneo") clearTimeout(S.autoTimer); render(); if (S.screen === "torneo") autoSiguiente(); return; }
	const b = e.target.closest("[data-act], [data-av]");
	if (!b || b.disabled) return;
	if (b.dataset.av) { S._av = b.dataset.av; document.querySelectorAll(".mo-avpick").forEach((x) => x.classList.toggle("on", x === b)); return; }
	const id = b.dataset.id;
	const acts = {
		"cuenta-guardar": () => { S.otraCuenta = null; guardarCuenta(); },
		"cuenta-otra": () => entrarConGoogle(S.otraCuenta),
		"cuenta-entrar": () => entrarConGoogle(null),
		"save-profile": () => { const name = document.getElementById("pf-name").value; guard(async () => { await saveProfile(name, S._av || S.profile?.avatar || AVATARS[0]); S.screen = "menu"; if (!S.salaOff) entrarPorLink(); seguirAmigos(); }); },
		"tr-new": () => guard(async () => {
			clearTimeout(S.autoTimer); S.msg = "";
			await cargarOro();
			const otros = otrosPendientes();
			if (otros.length) fail(`Antes del torneo normal hay que jugar: ${otros.join(", ")}.`);
			nuevoTorneo();
		}),
		"cer-ver": () => verCeremonia(),
		"tr-poder": () => guard(async () => { clearTimeout(S.autoTimer); S.msg = ""; await nuevoPoder(); }),
		"tr-regional": () => guard(nuevoRegional),
		"tr-liga": () => guard(nuevaLiga),
		"tr-mundial": () => guard(nuevoMundial),
		"mer-auto": () => { S.mercadoAuto = !S.mercadoAuto; clearTimeout(S.mercadoTimer); if (S.mercadoAuto) seguirSolos(); render(); },
		"mer-si": () => decidir(true),
		"mer-dia": () => { CA.pasarDiaLiga(S.t, S.roster.chars); S.msg = ""; guardarTorneo(S.t); if (S.mercadoAuto) seguirSolos(); render(); },
		"mer-cerrar": () => { CA.cerrarLiga(S.t, S.roster.chars); S.mercadoAuto = false; S.tab = "fecha"; S.msg = "Se cerró el mercado. ¡Arranca la fecha!"; guardarTorneo(S.t); render(); },
		"mer-no": () => decidir(false),
		...accionesDuo(id),
		"tr-super": () => guard(async () => { clearTimeout(S.autoTimer); S.msg = ""; await nuevaJornada(); }),
		"tr-arcade": () => guard(async () => { clearTimeout(S.autoTimer); S.msg = ""; await nuevoArcade(); }),
		"tr-classic": () => guard(async () => { clearTimeout(S.autoTimer); S.msg = ""; await nuevoClassic(); }),
		"tr-oro": () => guard(async () => { clearTimeout(S.autoTimer); S.msg = ""; await nuevoOro(); }),
		tab: () => { S.tab = id; render(); },
		"rk-ver": () => fichaRk(id),
		"rk-serie": () => fichaSerie(id),
		"rk-cerrar": () => { if (e.target.closest(".mo-ficha-caja") && !e.target.closest("button")) return; cerrarFicha(); },
		"rk-tab": () => { S.rkTab = id; S.rkQ = ""; render(); },
		pag: () => { const [k, n] = id.split(":"); S.pag = { ...(S.pag || {}), [k]: +n }; render(); },
		"grp-open": () => { S.grpOpen = id; render(); },
		"grp-close": () => { S.grpOpen = null; render(); },
		"pj-ver": () => { S.pjSel = id; render(); $root.querySelector("[data-testid=char-card]")?.scrollIntoView({ block: "nearest", behavior: "smooth" }); },
		"tr-ver": () => verCombate(),
		"tr-sim": () => { simularUno(); render(); },
		"tr-sim-todo": () => { simularTodo(); render(); },
		"tr-auto": () => { S.t.auto = true; S.t.rapido = false; guardarTorneo(S.t); verCombate(); },
		"tr-auto-stop": () => { pararAuto(); render(); },
		"tr-abandon": () => {
			if (!b.dataset.seguro) { b.dataset.seguro = "1"; b.textContent = "¿Seguro? Tocá otra vez para borrarlo"; pararAuto(); return; }
			clearTimeout(S.autoTimer); try { localStorage.removeItem(KEY_PELEA); } catch { /* */ } S.t = null; guardarTorneo(null); S.msg = ""; S.screen = "menu"; render(); },
		"tr-subir": () => subirRanking(),
	};
	const abre = ["tr-new", "tr-oro", "tr-arcade", "tr-classic", "tr-poder", "tr-super", "tr-regional", "tr-liga", "tr-mundial"].includes(b.dataset.act);
	if (abre && ocupado()) { S.error = "Hay un torneo en curso: terminalo o cancelalo primero."; render(); return; }
	if (acts[b.dataset.act]) acts[b.dataset.act]();
});
$root.addEventListener("keydown", (e) => {
	if (e.key === "Enter" && e.target.id === "pf-name") $root.querySelector('[data-act="save-profile"]').click();
	if (e.key === "Escape") cerrarFicha();
	if (e.key === "Enter" && e.target.dataset?.act === "rk-ver") fichaRk(e.target.dataset.id);
	if (e.key === "Enter" && e.target.dataset?.act === "rk-serie") fichaSerie(e.target.dataset.id);
});

init().catch((e) => { S.error = humanError(e); render(); });
