// Aviso de actualización dentro del juego: cuenta regresiva mientras se publica una versión nueva
// y botón para recargar cuando ya está lista.
// La publicación se lee de GitHub (repo público, sin clave: 60 consultas por hora, por eso se consulta poco)
// y la versión publicada, de version.txt.
const API = "https://api.github.com/repos/fellaripininfarina-gif/mugen-online/actions";
const MIN = 60000;
export const DURACION = 36 * MIN; // lo que tarda el armado y publicación
export const RAPIDA = 1 * MIN;    // cambios solo de la página: no se rearma el juego
export const PERSONAJES = 3 * MIN; // solo se arman los personajes que cambiaron
// la corrida va por el camino corto si su paso "Publicación rápida" está en marcha o ya salió bien
const corta = (b) => b?.steps?.some((s) => s.name === "Publicación rápida" && (s.status === "in_progress" || s.conclusion === "success"));
const deNuevos = (b) => b?.steps?.some((s) => s.name === "Publicación de personajes nuevos" && (s.status === "in_progress" || s.conclusion === "success"));
export const ANTES = 12 * MIN;    // lo que tarda en empezar una publicación recién pedida

// corridas = [{ created_at, build: { status, started_at } | null }] sin terminar.
// Devuelve la hora estimada (ms) de la próxima versión, o null si no hay ninguna en camino.
export function llegada(corridas, ahora) {
	const enCurso = corridas.filter((c) => c.build?.status === "in_progress").map((c) => Date.parse(c.build.started_at) + (corta(c.build) ? RAPIDA : deNuevos(c.build) ? PERSONAJES : DURACION));
	if (enCurso.length) return Math.min(...enCurso);
	const enEspera = corridas.filter((c) => c.build && c.build.status !== "completed").map((c) => Math.max(ahora, Date.parse(c.created_at) + ANTES) + DURACION);
	return enEspera.length ? Math.min(...enEspera) : null;
}

export function reloj(ms) {
	const s = Math.max(0, Math.round(ms / 1000)), h = Math.floor(s / 3600), dos = (n) => String(n).padStart(2, "0");
	return (h ? h + ":" : "") + dos(Math.floor(s / 60) % 60) + ":" + dos(s % 60);
}

async function json(url) {
	const r = await fetch(url);
	if (!r.ok) throw new Error(r.status);
	return r.json();
}

async function consultar() {
	const runs = (await json(`${API}/workflows/deploy-web.yml/runs?branch=main&per_page=10`)).workflow_runs
		.filter((r) => r.status !== "completed").sort((a, b) => Date.parse(a.created_at) - Date.parse(b.created_at));
	// la más nueva (la que queda en espera) y las más viejas, hasta dar con la que se está armando
	const ver = runs.length ? [runs[runs.length - 1], ...runs.slice(0, -1).slice(0, 3)] : [], corridas = [];
	for (const r of ver) {
		const build = (await json(`${API}/runs/${r.id}/jobs`)).jobs.find((j) => j.name === "build-and-deploy") || null;
		corridas.push({ created_at: r.created_at, build });
		if (build?.status === "in_progress") break;
	}
	return llegada(corridas, Date.now());
}

const version = async () => {
	const r = await fetch("version.txt?" + Date.now(), { cache: "no-store" });
	return r.ok ? (await r.text()).trim() : "";
};

function iniciar() {
	const barra = document.createElement("div");
	barra.id = "mo-actu";
	barra.dataset.testid = "actualizacion";
	barra.hidden = true;
	barra.innerHTML = `<span aria-live="polite"></span><button type="button" hidden>Recargar</button>`;
	document.body.append(barra);
	const texto = barra.querySelector("span"), boton = barra.querySelector("button");
	boton.onclick = () => location.reload();
	let mia = "", lista = false, hora = null;
	const pintar = () => {
		barra.hidden = !lista && !hora;
		document.body.classList.toggle("con-actu", !barra.hidden);
		boton.hidden = !lista;
		const falta = hora - Date.now();
		const t = lista ? "✨ ¡Actualización lista!" : !hora ? "" : falta > 0 ? `⏳ Actualización en camino: ${reloj(falta)} aprox.` : "⏳ La actualización está por llegar…";
		if (texto.textContent !== t) texto.textContent = t;
	};
	const mirarVersion = async () => {
		try {
			const v = await version();
			if (!mia) mia = v; else if (v && v !== mia) lista = true;
		} catch { /* sin conexión: se vuelve a intentar */ }
		pintar();
	};
	const mirarPublicacion = async () => {
		// lo consultado se guarda unos minutos para no gastar consultas al recargar
		let guardado = null;
		try { guardado = JSON.parse(localStorage.getItem("mo-actu")); } catch { /* sin almacenamiento */ }
		if (guardado && Date.now() - guardado.cuando < (guardado.hora ? 4 : 2) * MIN) hora = guardado.hora;
		else {
			try { hora = await consultar(); } catch { return; }
			try { localStorage.setItem("mo-actu", JSON.stringify({ cuando: Date.now(), hora })); } catch { /* idem */ }
		}
		pintar();
	};
	mirarVersion();
	mirarPublicacion();
	setInterval(mirarVersion, MIN);
	// lo guardado marca cada cuánto se consulta de verdad: 2 min sin nada en camino (así el contador aparece
	// enseguida) y 4 min con una publicación en marcha
	setInterval(mirarPublicacion, MIN);
	document.addEventListener("visibilitychange", () => { if (!document.hidden) { mirarVersion(); mirarPublicacion(); } });
	setInterval(pintar, 1000);
}

if (typeof document !== "undefined" && !new URLSearchParams(location.search).has("nosubir")) iniciar();
