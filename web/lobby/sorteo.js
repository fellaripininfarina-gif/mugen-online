// Animación del sorteo: van saliendo los 16 de a uno (ruleta) y caen en su grupo.
// Es solo visual: el torneo ya está armado y guardado, así que saltarla o recargar no cambia nada.
const esc = (s) => String(s ?? "").replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" }[c]));
const foto = (p) => (p && p.retrato ? `<img src="${esc(p.retrato)}" alt="">` : "<i>?</i>");

export function animarSorteo(t, roster) {
	document.querySelector(".mo-sorteo")?.remove();
	const quieto = window.matchMedia?.("(prefers-reduced-motion: reduce)").matches;
	const letras = ["A", "B", "C", "D"];
	// sin fase de grupos (Torneo Classic) se sortean los cruces de la primera ronda
	const conGrupos = t.grupos.length > 0;
	const bloques = conGrupos ? t.grupos : t.llave[0].map((m) => [m.a, m.b]);
	const titulo = (g) => (conGrupos ? `GRUPO ${letras[g]}` : `CLÁSICO ${g + 1}`);
	const el = document.createElement("div");
	el.className = "mo-sorteo" + (t.tipo === "oro" ? " oro" : "");
	el.dataset.testid = "sorteo";
	el.setAttribute("role", "dialog");
	el.setAttribute("aria-label", "Sorteo del torneo");
	el.innerHTML = `<div class="mo-so-caja">
		<h2>${t.tipo === "oro" ? "🏆 SHONEN DE ORO" : t.tipo === "classic" ? "⚔️ TORNEO CLASSIC" : "SORTEO DEL TORNEO"}</h2>
		<p class="mo-so-cuenta" data-testid="sorteo-cuenta">0 de ${t.part.length}</p>
		<div class="mo-so-ruleta"><div class="mo-so-foto"><i>?</i></div><b></b><small></small></div>
		<div class="mo-so-grupos">${bloques.map((g, gi) => `<div class="mo-so-grupo"><h3>${titulo(gi)}</h3>${g.map((_, j) => `<div class="mo-so-lugar" data-lugar="${gi}-${j}"></div>`).join("")}</div>`).join("")}</div>
		<button class="mo-so-btn" data-testid="sorteo-cerrar">Saltar sorteo</button>
	</div>`;
	document.body.appendChild(el);

	const boton = el.querySelector(".mo-so-btn"), ruleta = el.querySelector(".mo-so-ruleta");
	let cerrado = false;
	boton.onclick = () => { cerrado = true; el.remove(); };
	boton.focus();

	// caras que pasan por la ruleta: los participantes y algunas más del plantel
	const extras = roster.filter((c) => c.retrato).sort(() => Math.random() - .5).slice(0, 24);
	const caras = [...t.part, ...extras].filter((c) => c.retrato);
	for (const c of caras) new Image().src = c.retrato;
	const esperar = (ms) => new Promise((r) => setTimeout(r, ms));
	const mostrar = (p, detalle) => {
		ruleta.querySelector(".mo-so-foto").innerHTML = foto(p);
		ruleta.querySelector("b").textContent = p.nombre || p.name || "";
		ruleta.querySelector("small").textContent = detalle;
	};

	// orden de un sorteo real: el 1º de cada grupo, después el 2º, etc.
	const orden = [];
	if (conGrupos) for (let j = 0; j < bloques[0].length; j++) for (let g = 0; g < bloques.length; g++) orden.push([g, j]);
	else bloques.forEach((b, g) => b.forEach((_, j) => orden.push([g, j]))); // de a un clásico entero
	(async () => {
		await esperar(400);
		let n = 0;
		for (const [g, j] of orden) {
			if (cerrado) return;
			const p = t.part[bloques[g][j]];
			ruleta.classList.remove("salio");
			if (!quieto) for (const paso of [50, 50, 60, 70, 85, 100, 125]) {
				mostrar(caras[Math.floor(Math.random() * caras.length)], "…");
				await esperar(paso);
				if (cerrado) return;
			}
			mostrar(p, [p.serie, p.tier != null ? `Tier ${p.tier}` : "", titulo(g)].filter(Boolean).join(" · "));
			ruleta.classList.add("salio");
			await esperar(quieto ? 300 : 650);
			if (cerrado) return;
			const lugar = el.querySelector(`[data-lugar="${g}-${j}"]`);
			lugar.innerHTML = `${foto(p)}<span>${esc(p.nombre)}</span>`;
			lugar.classList.add("lleno");
			el.querySelector(".mo-so-cuenta").textContent = `${++n} de ${t.part.length}`;
		}
		boton.textContent = "¡A PELEAR!";
		boton.classList.add("listo");
	})();
}
