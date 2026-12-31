// Botón CAMBIO durante el 5 contra 5 de la Liga (pedido del usuario): mientras se mira la pelea se puede
// cambiar el orden de los que todavía no entraron y meter del banco (1 cambio, o hasta 2 en las fechas con banco elegido). Se aplica cuando termina la
// pelea en curso (el motor lee window.__mugenCambio y avisa el orden en window.__mugenTurnos).
const esc = (s) => String(s ?? "").replace(/[&<>"]/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;" }[c]));
export const TITULARES = 5;

// ---- lógica (sin pantalla) ----
export const subir = (orden, puesto, pos) => {
	if (puesto <= pos + 1 || puesto >= TITULARES) return orden;
	const o = [...orden];
	[o[puesto - 1], o[puesto]] = [o[puesto], o[puesto - 1]];
	return o;
};
// El del banco `quien` ocupa `puesto`; el que sale va al banco. Entre los 5 puede haber hasta `max` del banco.
export const entrar = (orden, quien, puesto, pos, max = 1) => {
	const de = orden.indexOf(quien);
	if (puesto <= pos || puesto >= TITULARES || de < TITULARES) return orden;
	const o = [...orden];
	[o[puesto], o[de]] = [o[de], o[puesto]];
	return o.slice(0, TITULARES).filter((x) => x >= TITULARES).length > max ? orden : o;
};

// ---- botón y panel ----
// `jugadores[i]` = { nombre, tier, foto } en el orden de sus -p (los 5 y después el banco). `lado` 0 o 1.
export function mostrarCambios({ lado, jugadores, max = 1 }) {
	if (jugadores.length < 2 || document.getElementById("mugen-cambio")) return;
	const caja = document.createElement("div");
	caja.id = "mugen-cambio";
	let abierto = false, pedido = null, elegido = null, visto = "";
	const estado = () => {
		const t = window.__mugenTurnos;
		const real = t?.orden?.[lado]?.length === jugadores.length ? Array.from(t.orden[lado]) : jugadores.map((_, i) => i);
		return { real, pos: t?.pos?.[lado] || 0 };
	};
	const fila = (i, extra) => { const j = jugadores[i]; return `<div class="mo-cb-fila">${j.foto ? `<img src="${esc(j.foto)}" alt="">` : "<span></span>"}<b>${esc(j.nombre)}</b><em>${j.tier === "S" || j.tier === "Z" ? esc(j.tier) : "T" + esc(j.tier)}</em>${extra || "<span></span>"}</div>`; };
	const pintar = () => {
		const { real, pos } = estado(), orden = pedido || real;
		const afuera = pos >= TITULARES;
		const vienen = orden.slice(pos + 1, TITULARES).map((i, n) => {
			const puesto = pos + 1 + n;
			return fila(i, elegido != null ? `<button type="button" data-sale="${puesto}" data-testid="cambio-sale">Sale</button>` : n ? `<button type="button" data-sube="${puesto}" data-testid="cambio-sube" aria-label="Adelantarlo">▲</button>` : "");
		}).join("");
		const banco = orden.slice(TITULARES).map((i) => fila(i, i >= TITULARES ? `<button type="button" data-entra="${i}" data-testid="cambio-entra">${elegido === i ? "✖" : "Entra"}</button>` : `<button type="button" data-entra="${i}" data-testid="cambio-entra">${elegido === i ? "✖" : "Vuelve"}</button>`)).join("");
		caja.innerHTML = `${abierto ? `<div class="mo-cb-panel" data-testid="cambio-panel">
			<h4>En la cancha</h4>${afuera ? "" : fila(orden[pos])}
			<h4>Vienen (en este orden)</h4>${vienen || "<p>No queda nadie por entrar.</p>"}
			<h4>Banco</h4>${banco || "<p>No tenés suplentes disponibles.</p>"}
			<p>${elegido != null ? "Tocá «Sale» en el que reemplaza." : pedido ? "✅ Anotado: se aplica cuando termine esta pelea." : `Se aplica cuando termine la pelea en curso. Podés hacer ${max === 1 ? "1 cambio" : "hasta " + max + " cambios"} con el banco.`}</p></div>` : ""}<button type="button" class="mo-cb-boton" data-testid="cambio-boton">${abierto ? "✖ Cerrar" : "🔁 Cambio"}</button>`;
	};
	const mandar = (nuevo) => {
		pedido = nuevo;
		(window.__mugenCambio ||= [null, null])[lado] = [...nuevo];
	};
	caja.addEventListener("click", (e) => {
		const b = e.target.closest("button");
		if (!b) return;
		const { real, pos } = estado(), orden = pedido || real;
		if (b.classList.contains("mo-cb-boton")) { abierto = !abierto; elegido = null; }
		else if (b.dataset.sube != null) mandar(subir(orden, +b.dataset.sube, pos));
		else if (b.dataset.entra != null) elegido = elegido === +b.dataset.entra ? null : +b.dataset.entra;
		else if (b.dataset.sale != null) {
			const puesto = +b.dataset.sale;
			// vuelve un titular que estaba en el banco: se intercambian
			const o = [...orden], de = o.indexOf(elegido);
			if (elegido < TITULARES) { [o[puesto], o[de]] = [o[de], o[puesto]]; mandar(o); } else mandar(entrar(orden, elegido, puesto, pos, max));
			elegido = null;
		}
		pintar();
	});
	// que el toque no le llegue al juego ni al pasaje a pantalla completa
	for (const ev of ["pointerdown", "touchstart", "touchend", "mousedown", "keydown"]) caja.addEventListener(ev, (e) => e.stopPropagation(), { passive: true });
	pintar();
	document.body.appendChild(caja);
	// cuando cae uno, cambia quién está en la cancha; lo pedido ya quedó aplicado
	const reloj = setInterval(() => {
		if (!caja.isConnected) return clearInterval(reloj);
		const ahora = JSON.stringify(estado());
		if (ahora === visto) return;
		if (visto) { elegido = null; if (!window.__mugenCambio?.[lado]) pedido = null; }
		visto = ahora;
		pintar();
	}, 500);
}
