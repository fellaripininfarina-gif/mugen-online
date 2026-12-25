// velocidad.js -- botón chico para acelerar la pelea mientras se la mira (el motor lee window.__mugenVel).
"use strict";
(() => {
	const PASOS = [1, 2, 4, 8];
	window.__mugenVelocidadMostrar = () => {
		if (document.getElementById("mugen-vel")) return;
		let i = 0;
		const box = document.createElement("div");
		box.id = "mugen-vel";
		box.innerHTML = `<button type="button" data-testid="vel-menos" aria-label="Menos velocidad">−</button><span data-testid="vel-valor"></span><button type="button" data-testid="vel-mas" aria-label="Más velocidad">⏩</button>`;
		const [menos, mas] = box.querySelectorAll("button");
		const pintar = () => {
			window.__mugenVel = PASOS[i];
			box.querySelector("span").textContent = "x" + PASOS[i];
			menos.disabled = i === 0;
			mas.disabled = i === PASOS.length - 1;
		};
		menos.onclick = () => { i = Math.max(0, i - 1); pintar(); };
		mas.onclick = () => { i = Math.min(PASOS.length - 1, i + 1); pintar(); };
		// que el toque no le llegue al juego ni al pasaje a pantalla completa
		for (const ev of ["pointerdown", "touchstart", "touchend", "mousedown", "keydown"]) box.addEventListener(ev, (e) => e.stopPropagation(), { passive: true });
		pintar();
		document.body.appendChild(box);
	};
})();
