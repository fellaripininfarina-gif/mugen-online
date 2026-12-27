// Ceremonia de premios: presenta de a uno los premios de una tanda de 10 torneos. Es solo visual.
const esc = (s) => String(s ?? "").replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" }[c]));

// premios: [{ titulo, nombre, serie, retrato, grande }]
export function animarCeremonia(premios, numero) {
	document.querySelector(".mo-ceremonia")?.remove();
	const quieto = window.matchMedia?.("(prefers-reduced-motion: reduce)").matches;
	const el = document.createElement("div");
	el.className = "mo-sorteo mo-ceremonia";
	el.dataset.testid = "ceremonia";
	el.setAttribute("role", "dialog");
	el.setAttribute("aria-label", "Entrega de premios");
	el.innerHTML = `<div class="mo-so-caja mo-cer-caja"><h2>🏅 ENTREGA DE PREMIOS ${numero}</h2><p class="mo-so-cuenta" data-testid="cer-cuenta"></p>
		<div class="mo-cer-premio" data-testid="cer-premio"></div>
		<div class="mo-cer-botones"><button class="mo-so-btn" data-testid="cer-sig">Siguiente</button><button class="mo-so-btn" data-testid="cer-salir">Cerrar</button></div></div>`;
	document.body.appendChild(el);
	const caja = el.querySelector(".mo-cer-premio"), sig = el.querySelector('[data-testid="cer-sig"]');
	let i = -1, reloj = 0;
	const cerrar = () => { clearTimeout(reloj); el.remove(); };
	const mostrar = () => {
		clearTimeout(reloj);
		if (++i >= premios.length) { cerrar(); return; }
		const p = premios[i];
		caja.className = "mo-cer-premio" + (p.grande ? " grande" : "");
		caja.innerHTML = `<h3>${esc(p.titulo)}</h3><div class="mo-so-foto">${p.retrato ? `<img src="${esc(p.retrato)}" alt="">` : "<i>?</i>"}</div><b>${esc(p.nombre)}</b><small>${esc(p.serie)}</small>`;
		if (!quieto) caja.animate([{ opacity: 0, transform: "scale(.6) translateY(30px)" }, { opacity: 1, transform: "scale(1.06)" }, { transform: "none" }], { duration: 550, easing: "ease-out" });
		el.querySelector('[data-testid="cer-cuenta"]').textContent = `${i + 1} de ${premios.length}`;
		const ultimo = i === premios.length - 1;
		sig.textContent = ultimo ? "Terminar" : "Siguiente";
		if (!ultimo) reloj = setTimeout(mostrar, p.grande ? 4500 : 2600); // avanza sola
	};
	sig.onclick = mostrar;
	el.querySelector('[data-testid="cer-salir"]').onclick = cerrar;
	mostrar();
	sig.focus();
}
