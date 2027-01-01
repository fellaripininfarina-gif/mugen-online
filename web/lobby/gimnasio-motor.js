// La ventana de pelea del gimnasio: recibe una pelea por el canal, la corre con el motor (/?motor=1) y devuelve
// quién ganó (1, 2, 0 empate o null si no terminó).
const $ = (id) => document.getElementById(id);
const CADA_RECARGA = 20, TOPE_PELEA = 360000 /* una pelea normal dura 1 o 2 min: pasado esto está trabada y se sigue */;
let candado = null;
const despierta = async () => { try { if (!document.hidden) candado = await navigator.wakeLock.request("screen"); } catch { /* */ } };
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
function pelear(x, luego = []) {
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
				w.__mugenStartEngine(["-p1", x.a, "-p1.ai", "8", "-p2", x.b, "-p2.ai", "8", "-s", "stages/stage0-720.def", "-time", "180", "-rounds", "2", "-tier1", x.ta === "Z" ? "S" : x.ta, "-tier2", x.tb === "Z" ? "S" : x.tb, "-speedtest", "8", "-nosound"]);
				// mientras pelean estos, se van bajando los personajes de la pelea que sigue (pedido del usuario: menos espera)
				if (luego.length) w.__mugenPrecache?.(luego);
			};
			enWorker(mirar, 500);
		};
		f.src = "./?motor=1";
		$("ring").replaceChildren(f);
	});
}

const canal = new BroadcastChannel("mugen-gimnasio");
let actual = null, hechas = 0, recargando = false;
canal.onmessage = async (e) => {
	const m = e.data;
	if (recargando) return;
	if (m.t === "cerrar") { recargando = true; cortar?.(); window.close(); $("aviso").textContent = "Entrenamiento parado: podés cerrar esta ventana."; return; }
	if (m.t !== "pelea" || m.id === actual) return;
	cortar?.();
	actual = m.id;
	$("aviso").hidden = true;
	const g = await pelear(m.x, m.luego);
	if (actual !== m.id || recargando) return;
	// recargar cada tanto para soltar memoria; la que sigue se vuelve a pedir sola con "listo"
	if (++hechas >= CADA_RECARGA) recargando = true;
	canal.postMessage({ t: "fin", id: m.id, g });
	if (recargando) location.reload();
};
// un Worker late aunque la ventana esté tapada; mientras el motor carga no llega, por eso el margen es largo
const latido = new Worker(URL.createObjectURL(new Blob(["setInterval(() => postMessage(0), 2000);"], { type: "text/javascript" })));
latido.onmessage = () => canal.postMessage({ t: "vivo" });
addEventListener("pagehide", () => { if (!recargando) canal.postMessage({ t: "cerrada" }); });
despierta();
canal.postMessage({ t: "listo" });
