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
const KEY = "mugen-gimnasio", CADA_RECARGA = 20, TOPE_PELEA = 900000;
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

let ver = "todos";
const nombreDe = (k) => porClave.get(k)[0].grupo || porClave.get(k)[0].name;
const serieDe = (k) => porClave.get(k)[0].serie || "";
const insignia = (c) => (c.tier ? `<span class="mo-tier sm t-${esc(c.z ? "Z" : c.tier)}">${c.z ? "Z" : c.tier === "S" ? "S" : "T" + esc(c.tier)}</span>` : "");
const foto = (c) => (c?.retrato ? `<img src="${esc(c.retrato)}" alt="" loading="lazy">` : "");
const avance = (k) => {
	const x = estado.p?.[k];
	// si la tanda anterior le cambió el tier, se dice: si no, parece que ya tendría que haber salido
	const otra = x?.v ? `${x.d > 0 ? "⬆ Subió" : x.d < 0 ? "⬇ Bajó" : "Cambió"}, ${x.v + 1}ª prueba: ` : "";
	return `${otra}${x?.n || 0} de ${EN.TANDA}${x?.pj ? ` · ganó ${x.g}/${x.pj}` : ""}`;
};

// Arma la grilla (al entrar, buscar o cambiar de filtro); tocar una tarjeta solo la marca, sin redibujar todo.
function grilla() {
	const q = $("buscar").value.trim().toLowerCase();
	const claves = [...porClave.keys()].filter((k) => !estado.p?.[k]?.listo && (ver !== "elegidos" || elegidos.has(k))
		&& (!q || `${nombreDe(k)} ${porClave.get(k).map((c) => c.name).join(" ")} ${serieDe(k)}`.toLowerCase().includes(q)))
		.sort((a, b) => (serieDe(a) || "~").localeCompare(serieDe(b) || "~", "es") || nombreDe(a).localeCompare(nombreDe(b), "es"));
	let antes = null;
	$("lista").innerHTML = claves.map((k) => {
		const sr = serieDe(k) || "Otros", titulo = sr !== antes ? `<div class="mo-serie"><small>SERIE</small><b>${esc(sr)}</b></div>` : "";
		antes = sr;
		const c = porClave.get(k)[0];
		return `${titulo}<button class="mo-char" data-k="${esc(k)}" title="${esc(nombreDe(k))}">${foto(c)}${insignia(c)}<b>${esc(nombreDe(k))}</b><small></small></button>`;
	}).join("") || '<p class="mo-dim">No hay personajes para mostrar.</p>';
	pintar();
}
function pintar() {
	// los calificados salen de la lista y de los elegidos (pedido del usuario)
	const listos = [...porClave.keys()].filter((k) => estado.p?.[k]?.listo);
	for (const k of listos) elegidos.delete(k);
	$("listos").textContent = listos.length ? `✅ ${listos.length} ya calificados (no aparecen; se ven en PERSONAJES).` : "";
	for (const b of $("lista").querySelectorAll("button[data-k]")) {
		const k = b.dataset.k;
		b.classList.toggle("on", elegidos.has(k));
		if (estado.p?.[k]?.listo) { b.remove(); continue; }
		b.querySelector("small").textContent = avance(k);
	}
	$("entrenar").hidden = corriendo;
	$("entrenar").textContent = `Entrenar (${pendientes().length})`;
	$("entrenar").disabled = !pendientes().length;
	$("parar").hidden = !corriendo;
}
function enfrente(x) {
	const lado = (id, k) => { const c = chars.find((y) => y.id === id); return `<figure>${foto(c)}<figcaption>${insignia(c)} ${esc(c?.name || id)}<br><small class="mo-dim">${avance(k)}</small></figcaption></figure>`; };
	$("vs").innerHTML = x ? `<div class="gim-vs">${lado(x.a, x.ka)}<strong>VS</strong>${lado(x.b, x.kb)}</div>` : "";
}

async function despierta() {
	try { if (corriendo && !document.hidden) candado = await navigator.wakeLock.request("screen"); } catch { /* sin permiso: se avisa en el texto */ }
}
document.addEventListener("visibilitychange", despierta);

// Pelear en segundo plano (pedido del usuario): con la pestaña oculta el navegador frena los temporizadores y no da
// fotogramas. Los de un Worker no se frenan: el recuadro del motor usa esos.
const reloj = new Worker(URL.createObjectURL(new Blob(["onmessage = (e) => setTimeout(() => postMessage(e.data.id), e.data.ms);"], { type: "text/javascript" })));
const pendiente = new Map();
let turno = 0;
reloj.onmessage = (e) => { const x = pendiente.get(e.data); pendiente.delete(e.data); x?.f(); };
const enWorker = (f, ms, de) => { const id = ++turno + 1e9; pendiente.set(id, { f, de }); reloj.postMessage({ id, ms: ms || 0 }); return id; };
function sinFrenos(w) {
	const raf = w.requestAnimationFrame.bind(w), caf = w.cancelAnimationFrame.bind(w), ct = w.clearTimeout.bind(w);
	w.setTimeout = (f, ms, ...a) => enWorker(() => f(...a), ms, w);
	w.clearTimeout = (id) => { if (!pendiente.delete(id)) ct(id); };
	w.requestAnimationFrame = (f) => (w.document.hidden ? enWorker(() => f(w.performance.now()), 4, w) : raf(f));
	w.cancelAnimationFrame = (id) => { if (!pendiente.delete(id)) caf(id); };
}

// al sacar un recuadro, sus temporizadores se tiran (si no, despiertan un motor que ya salió y ocupan memoria)
const olvidar = (w) => { for (const [id, x] of pendiente) if (x.de === w) pendiente.delete(id); };

// Una pelea en un recuadro nuevo (el motor no se puede reiniciar sin recargar). Devuelve 1, 2, 0 o null.
let cortar = null;
function pelear(x) {
	return new Promise((listo) => {
		const f = document.createElement("iframe");
		let tope = 0;
		const fin = (g) => { clearTimeout(tope); cortar = null; olvidar(f.contentWindow); f.remove(); listo(g); };
		const mio = () => fin(null);
		cortar = mio;
		tope = setTimeout(() => fin(null), TOPE_PELEA);
		f.onload = () => {
			const mirar = () => {
				if (cortar !== mio) return;
				const w = f.contentWindow;
				if (!w?.__mugenStartEngine) return enWorker(mirar, 500);
				sinFrenos(w);
				w.__mugenOnEngineExit = () => { const r = w.__mugenMatchResult; const g = r ? r.winner : null; enWorker(() => fin(g === 0 ? 1 : g === 1 ? 2 : g === null ? null : 0), 0); };
				w.__mugenStartEngine(["-p1", x.a, "-p1.ai", "8", "-p2", x.b, "-p2.ai", "8", "-s", "stages/stage0-720.def", "-time", "180", "-rounds", "2", "-tier1", x.ta, "-tier2", x.tb, "-speedtest", "8", "-nosound"]);
			};
			enWorker(mirar, 500);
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
		if (!x) { $("estado").textContent = "Listo: los elegidos ya quedaron calificados."; break; }
		$("estado").textContent = `Peleando: ${nombre(x.a)} contra ${nombre(x.b)}. Faltan confirmar ${pendientes().length} elegidos.`;
		enfrente(x);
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
	enfrente(null);
	candado?.release().catch(() => {});
	pintar();
}

$("entrenar").onclick = () => entrenar();
$("parar").onclick = () => { $("estado").textContent = "Parado. Lo que ya peleó quedó guardado."; parar(); };
$("buscar").oninput = grilla;
for (const b of document.querySelectorAll("[data-ver]")) b.onclick = () => {
	ver = b.dataset.ver;
	for (const x of document.querySelectorAll("[data-ver]")) x.classList.toggle("primary", x === b);
	grilla();
};
$("lista").onclick = (e) => {
	const k = e.target.closest("button")?.dataset.k;
	if (!k) return;
	elegidos.has(k) ? elegidos.delete(k) : elegidos.add(k);
	anotar(); pintar();
};
$("todos").onclick = () => { for (const b of $("lista").querySelectorAll("button[data-k]")) elegidos.add(b.dataset.k); anotar(); pintar(); };
$("nada").onclick = () => { elegidos.clear(); anotar(); ver === "elegidos" ? grilla() : pintar(); };

try {
	if (await cargar()) {
		$("elegir").hidden = false;
		$("estado").textContent = "Elegí personajes abajo y tocá Entrenar.";
		grilla();
		if (leer().sigue && pendientes().length) entrenar();
	}
} catch (e) { console.error(e); $("estado").textContent = "No se pudo cargar. Revisá la conexión y recargá la página."; }
