// Modo gimnasio en la compu (pedido del usuario): elige personajes y los deja peleando solos. Cada pelea corre en
// un recuadro aparte con el motor (/?motor=1) y el resultado se guarda en gimpc/; el juego y el servidor lo suman.
import { firebaseConfig, SDK } from "./firebase-config.js";
import * as EN from "./entreno.js";
import * as NV from "./niveles.js";
import * as RK from "./ranking.js";

const [{ initializeApp }, A, D] = await Promise.all([import(`${SDK}/firebase-app.js`), import(`${SDK}/firebase-auth.js`), import(`${SDK}/firebase-database.js`)]);
const $ = (id) => document.getElementById(id);
const esc = (s) => String(s ?? "").replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" }[c]));
const PRUEBA = new URLSearchParams(location.search).has("nosubir"); // pruebas automáticas: no guarda nada
const KEY = "mugen-gimnasio", CADA_RECARGA = 20, TOPE_PELEA = 420000;
const leer = () => { try { return JSON.parse(localStorage.getItem(KEY)) || {}; } catch { return {}; } };
const anotar = () => { try { localStorage.setItem(KEY, JSON.stringify({ sel: [...elegidos], sigue: corriendo })); } catch { /* */ } };

const app = initializeApp(firebaseConfig);
const auth = A.getAuth(app);
const db = D.getDatabase(app);
let chars = [], estado = {}, corriendo = false, candado = null;
const elegidos = new Set(leer().sel || []);
const porClave = new Map(); // clave -> versiones

async function cargar() {
	// se usa la misma sesión del juego, sin crear ni cambiar cuentas
	await A.setPersistence(auth, A.browserLocalPersistence).catch(() => {});
	await auth.authStateReady();
	if (!auth.currentUser) {
		if (!PRUEBA) { $("estado").innerHTML = 'Primero entrá al <a href="./">juego</a> en este navegador y volvé.'; return false; }
		await A.signInAnonymously(auth);
	}
	chars = (await (await fetch("roster.json", { cache: "no-store" })).json()).chars;
	const get = async (n) => (await D.get(D.ref(db, n))).val();
	const [niveles, clasicos, pc] = await Promise.all([get("niveles"), get("clasicos"), get("gimpc").catch(() => null)]);
	try { estado = await (await fetch(EN.URL_ENTRENO, { cache: "no-store", signal: AbortSignal.timeout(8000) })).json(); } catch { estado = {}; }
	estado = EN.conPC(estado, pc);
	cargar.tiers = () => NV.ajustar(chars, RK.clave, niveles, clasicos, estado.p);
	cargar.tiers();
	for (const c of chars) { const k = RK.clave(c); (porClave.get(k) || porClave.set(k, []).get(k)).push(c); }
	return true;
}

const pendientes = () => [...elegidos].filter((k) => porClave.has(k) && !estado.p?.[k]?.listo);

function pintar() {
	const q = $("buscar").value.trim().toLowerCase();
	const filas = [...porClave].map(([k, v]) => ({ k, c: v[0] })).filter(({ c }) => !q || `${c.name} ${c.series || c.serie || ""}`.toLowerCase().includes(q))
		.sort((a, b) => (elegidos.has(b.k) - elegidos.has(a.k)) || a.c.name.localeCompare(b.c.name, "es"));
	$("lista").innerHTML = filas.map(({ k, c }) => {
		const x = estado.p?.[k];
		return `<button data-k="${esc(k)}" class="${elegidos.has(k) ? "on" : ""}">${esc(c.name)}<small>Tier ${esc(c.tier)} · ${x?.listo ? "✅ confirmado" : `${x?.n || 0} de 10`}${x?.pj ? ` · ganó ${x.g} de ${x.pj}` : ""}</small></button>`;
	}).join("");
	$("entrenar").hidden = corriendo;
	$("entrenar").textContent = `Entrenar (${pendientes().length})`;
	$("entrenar").disabled = !pendientes().length;
	$("parar").hidden = !corriendo;
}

async function despierta() {
	try { if (corriendo && !document.hidden) candado = await navigator.wakeLock.request("screen"); } catch { /* sin permiso: se avisa en el texto */ }
}
document.addEventListener("visibilitychange", despierta);

// Una pelea en un recuadro nuevo (el motor no se puede reiniciar sin recargar). Devuelve 1, 2, 0 o null.
let cortar = null;
function pelear(x) {
	return new Promise((listo) => {
		const f = document.createElement("iframe");
		let reloj = 0, espera = 0;
		const fin = (g) => { clearTimeout(reloj); clearInterval(espera); cortar = null; f.remove(); listo(g); };
		cortar = () => fin(null);
		reloj = setTimeout(() => fin(null), TOPE_PELEA);
		f.onload = () => {
			espera = setInterval(() => {
				const w = f.contentWindow;
				if (!w?.__mugenStartEngine) return;
				clearInterval(espera);
				w.__mugenOnEngineExit = () => { const r = w.__mugenMatchResult; const g = r ? r.winner : null; setTimeout(() => fin(g === 0 ? 1 : g === 1 ? 2 : g === null ? null : 0), 0); };
				w.__mugenStartEngine(["-p1", x.a, "-p1.ai", "8", "-p2", x.b, "-p2.ai", "8", "-s", "stages/stage0-720.def", "-time", "180", "-rounds", "1", "-tier1", x.ta, "-tier2", x.tb, "-speedtest", "8", "-nosound"]);
			}, 500);
		};
		f.src = "./?motor=1";
		$("ring").replaceChildren(f);
	});
}

const nombre = (id) => chars.find((c) => c.id === id)?.name || id;
function registrar(texto) {
	const li = document.createElement("li");
	li.textContent = texto;
	$("registro").prepend(li);
	while ($("registro").children.length > 30) $("registro").lastChild.remove();
}

async function entrenar() {
	corriendo = true; anotar(); pintar(); despierta();
	let hechas = 0, fallidas = 0;
	while (corriendo) {
		cargar.tiers();
		const [x] = EN.cruces(chars, RK.clave, estado, 1, Math.random, new Set(pendientes()));
		if (!x) { $("estado").textContent = "Listo: los elegidos ya tienen su tier confirmado."; break; }
		$("estado").textContent = `Peleando: ${nombre(x.a)} contra ${nombre(x.b)}. Faltan confirmar ${pendientes().length} elegidos.`;
		const g = await pelear(x);
		if (!corriendo) break;
		estado = EN.juntar(estado, [{ ...x, g }]);
		if (g === null) {
			registrar(`${nombre(x.a)} contra ${nombre(x.b)}: no terminó, no cuenta.`);
			if (++fallidas >= 5) { $("estado").textContent = "Fallaron 5 peleas seguidas: recargá la página y probá de nuevo."; break; }
		} else {
			fallidas = 0;
			if (g && !PRUEBA) {
				try { await D.set(D.push(D.ref(db, "gimpc")), { a: x.a, b: x.b, ka: x.ka, kb: x.kb, ta: x.ta, tb: x.tb, g, u: auth.currentUser.uid }); }
				catch (e) { console.error(e); $("estado").textContent = "No se pudo guardar la pelea. Revisá la conexión y probá de nuevo."; break; }
			}
			registrar(g ? `${nombre(g === 1 ? x.a : x.b)} le ganó a ${nombre(g === 1 ? x.b : x.a)}` : `${nombre(x.a)} y ${nombre(x.b)} empataron`);
		}
		pintar();
		// recargar cada tanto para soltar memoria; sigue solo
		if (++hechas >= CADA_RECARGA) { location.reload(); return; }
	}
	parar();
}
function parar() {
	corriendo = false; anotar();
	cortar?.();
	$("ring").replaceChildren();
	candado?.release().catch(() => {});
	pintar();
}

$("entrenar").onclick = () => entrenar();
$("parar").onclick = () => { $("estado").textContent = "Parado. Lo que ya peleó quedó guardado."; parar(); };
$("buscar").oninput = pintar;
$("lista").onclick = (e) => {
	const k = e.target.closest("button")?.dataset.k;
	if (!k) return;
	elegidos.has(k) ? elegidos.delete(k) : elegidos.add(k);
	anotar(); pintar();
};
$("todos").onclick = () => { for (const b of $("lista").children) elegidos.add(b.dataset.k); anotar(); pintar(); };
$("nada").onclick = () => { elegidos.clear(); anotar(); pintar(); };

try {
	if (await cargar()) {
		$("elegir").hidden = false;
		$("estado").textContent = "Elegí personajes abajo y tocá Entrenar.";
		pintar();
		if (leer().sigue && pendientes().length) entrenar();
	}
} catch (e) { console.error(e); $("estado").textContent = "No se pudo cargar. Revisá la conexión y recargá la página."; }
