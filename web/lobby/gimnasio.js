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
const KEY = "mugen-gimnasio";
const leer = () => { try { return JSON.parse(localStorage.getItem(KEY)) || {}; } catch { return {}; } };
const anotar = () => { try { localStorage.setItem(KEY, JSON.stringify({ sel: [...elegidos], otros })); } catch { /* */ } };

const app = initializeApp(firebaseConfig);
const auth = A.getAuth(app);
const db = D.getDatabase(app);
let chars = [], estado = {}, corriendo = false, candado = null;
// Entre varios (pedido del usuario): cada uno ve con nombre lo que está calificando otro y no se pisan.
let ajenos = {}, desfase = 0, miNombre = "Jugador", desde = 0, enCurso = [], siguiente = null, referencia = null;
const misEnvios = new Set();
const VIVO = 200000; // sin señales en este tiempo, se libera (la pestaña escondida late como mucho una vez por minuto)
const ahora = () => Date.now() + desfase;
// personaje -> nombre de quien lo tiene; si lo pedimos los dos, gana el que empezó antes
function ocupados() {
	const out = new Map();
	for (const [u, x] of Object.entries(ajenos).sort((a, b) => a[1].d - b[1].d)) {
		if (u === auth.currentUser?.uid || ahora() - x.t > VIVO || (corriendo && x.d > desde)) continue;
		for (const k of String(x.k || "").split(",")) if (k && !out.has(k)) out.set(k, x.n || "Otro jugador");
	}
	return out;
}
function avisar() {
	if (PRUEBA || !corriendo) return;
	const k = [...new Set([...enCurso, ...pendientes()])].join(",").slice(0, 20000);
	D.set(D.ref(db, `gimsel/${auth.currentUser.uid}`), { n: miNombre.slice(0, 30), k, d: desde, t: D.serverTimestamp() }).catch((e) => console.error(e));
}
function soltar() {
	if (!PRUEBA && auth.currentUser) D.remove(D.ref(db, `gimsel/${auth.currentUser.uid}`)).catch(() => {});
}
// lo que pelean los demás se ve al momento, sin recargar
function escuchar() {
	const uid = auth.currentUser.uid;
	D.onValue(D.ref(db, ".info/serverTimeOffset"), (s) => { desfase = s.val() || 0; });
	D.onValue(D.ref(db, "gimsel"), (s) => { ajenos = s.val() || {}; pintar(); }, (e) => console.error(e));
	const base = D.ref(db, "gimpc");
	D.onChildAdded(estado.pc ? D.query(base, D.orderByKey(), D.startAfter(estado.pc)) : base, (s) => {
		if (misEnvios.has(s.key) || (estado.pc && s.key <= estado.pc)) return;
		estado = { ...EN.juntar(estado, [s.val()], referencia), pc: estado.pc };
		cargar.tiers(); pintar();
	}, (e) => console.error(e));
	D.get(D.ref(db, `users/${uid}/name`)).then((s) => { if (s.val()) miNombre = String(s.val()); }).catch(() => {});
	setInterval(() => { avisar(); pintar(); }, 30000);
}
// Arma el próximo cruce sin los que está calificando otro.
function planear(base) {
	const no = ocupados(), libres = chars.filter((c) => !no.has(kg(c)));
	const mios = new Set([...elegidos].filter((k) => porClave.has(k) && !base.p?.[k]?.listo && !no.has(k)));
	// de a uno hasta terminarlo (pedido del usuario), pruebe o no a los que no marcó
	return otros ? EN.cruceAbierto(libres, kg, base, mios) : mios.size ? EN.cruces(libres, kg, base, 1, Math.random, new Set([EN.enfocar(mios, base)]))[0] || null : null;
}
// el cruce que se adelantó sirve si nada cambió mientras tanto
function sirve(y) {
	if (!y) return false;
	const no = ocupados(), tier = (id) => NV.tierDe(chars.find((c) => c.id === id));
	return !no.has(y.ka) && !no.has(y.kb) && !estado.p?.[y.ka]?.listo && tier(y.a) === y.ta && tier(y.b) === y.tb
		&& (elegidos.has(y.ka) || !pendientes().some((k) => !no.has(k)));
}
const elegidos = new Set(leer().sel || []);
const porClave = new Map(); // clave de la prueba (una por versión) -> [personaje]
let claves = new Map();
const kg = (c) => claves.get(c.id);
let otros = leer().otros !== false; // probar también los que no eligió (pedido del usuario)
const hayQue = () => pendientes().length || (otros && [...porClave.keys()].some((k) => !estado.p?.[k]?.listo));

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
	claves = NV.clavesGim(chars, RK.clave);
	referencia = EN.referencias(chars, RK.clave, niveles, clasicos);
	estado = EN.conPC(EN.semilla(estado, chars, RK.clave, clasicos, pc), pc, referencia);
	// lo marcado antes por tarjeta pasa a todas sus versiones
	for (const c of chars) if (elegidos.has(RK.clave(c)) && kg(c) !== RK.clave(c)) elegidos.add(kg(c));
	cargar.tiers = () => NV.ajustar(chars, RK.clave, niveles, clasicos, estado.p);
	cargar.tiers();
	for (const c of chars) { const k = kg(c); (porClave.get(k) || porClave.set(k, []).get(k)).push(c); }
	if (!PRUEBA) escuchar();
	return true;
}

const pendientes = () => [...elegidos].filter((k) => porClave.has(k) && !estado.p?.[k]?.listo);

let ver = "todos";
const nombreDe = (k) => {
	const c = porClave.get(k)[0];
	if (!k.includes("--")) return c.grupo || c.name;
	// versiones con el mismo nombre: se numeran
	const igual = chars.filter((y) => RK.clave(y) === RK.clave(c) && y.name === c.name);
	return igual.length > 1 ? `${c.name} ${igual.indexOf(c) + 1}` : c.name;
};
const serieDe = (k) => porClave.get(k)[0].serie || "";
const insignia = (c) => (c.tier ? `<span class="mo-tier sm t-${esc(c.z ? "Z" : c.tier)}">${c.z ? "Z" : c.tier === "S" ? "S" : "T" + esc(c.tier)}</span>` : "");
const foto = (c) => (c?.retrato ? `<img src="${esc(c.retrato)}" alt="" loading="lazy">` : "");
// Pocos datos y distintos a la vista (pedido del usuario): si cambió de tier, la barra de la prueba y ganadas/perdidas.
const avance = (k) => {
	const quien = ocupados().get(k);
	return (quien ? `<i class="gim-de">🔒 ${esc(quien)}</i>` : "") + progreso(k);
};
const progreso = (k) => {
	const x = estado.p?.[k], n = x?.n || 0;
	// calificado: se ve como en PERSONAJES, en verde y con cómo le fue en la prueba que lo confirmó
	if (x?.listo) {
		const u = x.ult || { g: x.g || 0, n: x.pj || 0 };
		return `<i class="mo-calif">✔ CALIFICADO</i><span class="gim-marca"><i class="si">✔ ${u.g}</i><i class="no">✖ ${u.n - u.g}</i></span>`;
	}
	const ganadas = x?.gt ?? (x?.v ? 0 : x?.g); // de la prueba en curso, no de todas
	const cambio = !x?.v ? "" : x.d > 0 ? '<span class="gim-cambio sube">⬆ SUBIÓ</span>' : x.d < 0 ? '<span class="gim-cambio baja">⬇ BAJÓ</span>' : '<span class="gim-cambio">DE NUEVO</span>';
	const marcador = `<span class="gim-marca"><i class="si">✔ ${ganadas || 0}</i><i class="no">✖ ${n - (ganadas || 0)}</i></span>`;
	return `${cambio}<span class="gim-barra"><em style="width:${Math.min(100, (100 * n) / EN.TANDA)}%"></em><u>${Math.min(n, EN.TANDA)} de ${EN.TANDA}</u></span>${marcador}`;
};

// Arma la grilla (al entrar, buscar o cambiar de filtro); tocar una tarjeta solo la marca, sin redibujar todo.
function grilla() {
	const q = $("buscar").value.trim().toLowerCase();
	const claves = [...porClave.keys()].filter((k) => (ver !== "elegidos" || elegidos.has(k))
		&& (!q || `${nombreDe(k)} ${porClave.get(k).map((c) => `${c.name} ${c.grupo || ""}`).join(" ")} ${serieDe(k)}`.toLowerCase().includes(q)))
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
	cargar.tiers?.();
	// los calificados se ven en verde; tocándolos se pueden volver a probar (pedido del usuario)
	const listos = [...porClave.keys()].filter((k) => estado.p?.[k]?.listo);
	for (const k of listos) elegidos.delete(k);
	$("listos").textContent = listos.length ? `✅ ${listos.length} ya calificados (en verde; tocá uno si querés probarlo de nuevo).` : "";
	for (const b of $("lista").querySelectorAll("button[data-k]")) {
		const k = b.dataset.k;
		b.classList.toggle("on", elegidos.has(k));
		b.classList.toggle("calif", !!estado.p?.[k]?.listo);
		b.querySelector("small").innerHTML = avance(k);
		// la etiqueta de tier tiene que seguir a lo que se va peleando (quedaba la del momento de entrar)
		const marca = b.querySelector(".mo-tier");
		if (marca) marca.outerHTML = insignia(porClave.get(k)[0]);
	}
	$("entrenar").hidden = corriendo;
	$("entrenar").textContent = `Entrenar (${pendientes().length}${otros ? " elegidos + otros" : ""})`;
	$("entrenar").disabled = !hayQue();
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

// La pelea va en una ventana aparte (pedido del usuario: se le trababa la página). El motor carga los personajes de
// golpe y ocupa varios segundos todo su proceso; con `noopener` la ventana tiene el suyo. Se hablan por un canal.
const canal = new BroadcastChannel("mugen-gimnasio");
let espera = null, visto = 0; // pelea en curso y último aviso de la ventana
const mandar = () => { if (espera) canal.postMessage({ t: "pelea", id: espera.id, x: espera.x, luego: siguiente ? [siguiente.a, siguiente.b] : [] }); };
canal.onmessage = (e) => {
	const m = e.data;
	visto = Date.now();
	if (m.t === "listo") mandar();
	else if (m.t === "fin" && espera?.id === m.id) espera.listo(m.g);
	else if (m.t === "cerrada" && corriendo) { $("estado").textContent = "Se cerró la ventana de la pelea. Tocá Entrenar para seguir."; parar(); }
};
const abrir = () => window.open("gimnasio-motor.html", "_blank", "noopener,popup,width=760,height=460");

let cortar = null;
function pelear(x) {
	return new Promise((listo) => {
		const fin = (g) => { clearInterval(vigia); cortar = null; espera = null; listo(g); };
		visto = Date.now();
		const vigia = setInterval(() => {
			if (Date.now() - visto < 90000) return;
			$("estado").textContent = "No responde la ventana de la pelea. Permití las ventanas emergentes y tocá Entrenar.";
			parar();
		}, 5000);
		cortar = () => fin(null);
		espera = { id: `${Date.now()}-${Math.random()}`, x, listo: fin };
		mandar();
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
	corriendo = true; desde = ahora(); anotar(); pintar(); despierta();
	if (!PRUEBA) D.onDisconnect(D.ref(db, `gimsel/${auth.currentUser.uid}`)).remove().catch(() => {});
	let fallidas = 0;
	while (corriendo) {
		cargar.tiers();
		const x = sirve(siguiente) ? siguiente : planear(estado);
		if (!x) { $("estado").textContent = pendientes().some((k) => ocupados().has(k)) ? "Lo que elegiste lo está calificando otro jugador." : otros ? "Listo: ya quedaron todos calificados." : "Listo: los elegidos ya quedaron calificados."; break; }
		enCurso = [x.ka, x.kb]; avisar();
		siguiente = planear(EN.juntar(estado, [{ ...x, g: 1 }])); // para ir bajando sus personajes mientras pelean estos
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
				const nuevo = D.push(D.ref(db, "gimpc"));
				misEnvios.add(nuevo.key);
				const tarjeta = (id) => RK.clave(chars.find((c) => c.id === id));
				try { await D.set(nuevo, { a: x.a, b: x.b, ka: tarjeta(x.a), kb: tarjeta(x.b), ta: x.ta, tb: x.tb, g, u: auth.currentUser.uid }); }
				catch (e) { console.error(e); $("estado").textContent = "No se pudo guardar la pelea. Revisá la conexión y probá de nuevo."; break; }
			}
			registrar(g ? `${nombre(g === 1 ? x.a : x.b)} le ganó a ${nombre(g === 1 ? x.b : x.a)}` : `${nombre(x.a)} y ${nombre(x.b)} empataron`);
		}
		pintar();
	}
	parar();
}
function parar() {
	corriendo = false; anotar();
	cortar?.();
	soltar(); enCurso = []; siguiente = null;
	canal.postMessage({ t: "cerrar" });
	enfrente(null);
	candado?.release().catch(() => {});
	pintar();
}

// la ventana solo se puede abrir desde el toque; antes se cierra cualquiera que haya quedado de otra vez
$("entrenar").onclick = () => { canal.postMessage({ t: "cerrar" }); abrir(); entrenar(); };
addEventListener("pagehide", () => canal.postMessage({ t: "cerrar" }));
$("parar").onclick = () => { $("estado").textContent = "Parado. Lo que ya peleó quedó guardado."; parar(); };
$("buscar").oninput = grilla;
$("otros").checked = otros;
$("otros").onchange = () => { otros = $("otros").checked; anotar(); pintar(); };
for (const b of document.querySelectorAll("[data-ver]")) b.onclick = () => {
	ver = b.dataset.ver;
	for (const x of document.querySelectorAll("[data-ver]")) x.classList.toggle("primary", x === b);
	grilla();
};
// Volver a probar un calificado (pedido del usuario, por si ve un resultado raro). Queda anotado en gimpc/.
async function repetir(k) {
	if (!confirm(`¿Probar de nuevo a ${nombreDe(k)}? Pierde la marca de calificado hasta terminar otras ${EN.TANDA} peleas.`)) return;
	const c = porClave.get(k)[0];
	const x = { a: c.id, b: c.id, ka: RK.clave(c), kb: RK.clave(c), ta: NV.tierDe(c), tb: NV.tierDe(c), g: 1, o: 1 };
	if (!PRUEBA) {
		const nuevo = D.push(D.ref(db, "gimpc"));
		misEnvios.add(nuevo.key);
		try { await D.set(nuevo, { ...x, u: auth.currentUser.uid }); }
		catch (e) { console.error(e); $("estado").textContent = "No se pudo guardar. Revisá la conexión y probá de nuevo."; return; }
	}
	estado = EN.juntar(estado, [{ ...x, ka: k, kb: k }]);
	elegidos.add(k); anotar(); grilla();
}
$("lista").onclick = (e) => {
	const k = e.target.closest("button")?.dataset.k;
	if (!k) return;
	if (estado.p?.[k]?.listo) return void repetir(k);
	elegidos.has(k) ? elegidos.delete(k) : elegidos.add(k);
	anotar(); pintar();
};
$("todos").onclick = () => { for (const b of $("lista").querySelectorAll("button[data-k]:not(.calif)")) elegidos.add(b.dataset.k); anotar(); pintar(); };
$("nada").onclick = () => { elegidos.clear(); anotar(); ver === "elegidos" ? grilla() : pintar(); };

try {
	if (await cargar()) {
		$("elegir").hidden = false;
		$("estado").textContent = "Elegí personajes abajo y tocá Entrenar.";
		grilla();
	}
} catch (e) { console.error(e); $("estado").textContent = "No se pudo cargar. Revisá la conexión y recargá la página."; }
