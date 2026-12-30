// Combate simulado en cámara rápida: repasa golpe a golpe lo que calculó la simulación y muestra el resultado.
// Es solo visual: el resultado ya está registrado, así que saltarla o recargar no cambia nada.
const esc = (s) => String(s ?? "").replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" }[c]));
const lado = (p, i) => `<div class="mo-co-lado l${i}"><div class="mo-so-foto">${p.retrato ? `<img src="${esc(p.retrato)}" alt="">` : "<i>?</i>"}</div>
	<b>${esc(p.nombre)}</b><small>${p.tier ? `<span class="mo-tier sm t-${esc(p.z ? "Z" : p.tier)}">${p.z || p.tier === "S" ? esc(p.z ? "Z" : "S") : "T" + esc(p.tier)}</span>` : ""}</small>
	<div class="mo-co-vida"><i></i></div><div class="mo-co-rounds" data-testid="combate-rounds-${i}"><span></span><span></span></div></div>`;

// rounds: [{ gana: 0|1, pasos: [[vidaA, vidaB] de 0 a 1] }]
export function animarCombate(a, b, rounds, titulo, alCerrar) {
	document.querySelector(".mo-combate")?.remove();
	const quieto = window.matchMedia?.("(prefers-reduced-motion: reduce)").matches;
	const el = document.createElement("div");
	el.className = "mo-sorteo mo-combate";
	el.dataset.testid = "combate";
	el.setAttribute("role", "dialog");
	el.setAttribute("aria-label", "Combate simulado");
	el.innerHTML = `<div class="mo-so-caja"><h2>${esc(titulo)}</h2><p class="mo-so-cuenta">⏩ cámara rápida</p>
		<div class="mo-co-ring">${lado(a, 0)}<div class="mo-co-vs">VS</div>${lado(b, 1)}</div>
		<p class="mo-co-cartel" data-testid="combate-cartel"></p>
		<button class="mo-so-btn" data-testid="combate-cerrar">Saltar</button></div>`;
	document.body.appendChild(el);

	const $ = (q) => el.querySelector(q), boton = $(".mo-so-btn"), cartel = $(".mo-co-cartel");
	const barras = [0, 1].map((i) => $(`.l${i} .mo-co-vida i`));
	const marca = [0, 0];
	const poner = (v) => barras.forEach((x, i) => { const antes = parseFloat(x.style.width || "100"), ahora = Math.max(0, v[i]) * 100; x.style.width = ahora + "%"; if (ahora < antes && !quieto) $(`.l${i} .mo-so-foto`).animate([{ transform: "translateX(-6px)" }, { transform: "translateX(6px)" }, { transform: "none" }], { duration: 120 }); });
	const punto = (g) => $(`.l${g} .mo-co-rounds`).children[marca[g]++]?.classList.add("on");
	let terminado = false, cerrado = false;
	const terminar = () => {
		if (terminado) return;
		terminado = true;
		for (const r of rounds.slice(marca[0] + marca[1])) punto(r.gana);
		poner(rounds.at(-1).pasos.at(-1));
		const g = marca[0] > marca[1] ? 0 : 1;
		$(`.l${g}`).classList.add("gana");
		cartel.textContent = `¡Ganó ${[a, b][g].nombre}! ${marca[g]}-${marca[1 - g]}`;
		boton.textContent = "Seguir";
		boton.classList.add("listo");
	};
	boton.onclick = () => {
		if (!terminado) { terminar(); return; } // "Saltar" muestra el resultado; "Seguir" cierra
		cerrado = true; el.remove(); alCerrar?.();
	};
	boton.focus();

	const esperar = (ms) => new Promise((r) => setTimeout(r, ms));
	(async () => {
		for (const [n, r] of rounds.entries()) {
			poner([1, 1]);
			cartel.textContent = `ROUND ${n + 1}`;
			await esperar(600);
			if (terminado || cerrado) return;
			const salto = Math.max(1, Math.ceil(r.pasos.length / 18)); // cada round dura ~2 s
			for (let k = 0; k < r.pasos.length; k += salto) {
				poner(r.pasos[Math.min(r.pasos.length - 1, k + salto - 1)]);
				await esperar(quieto ? 30 : 110);
				if (terminado || cerrado) return;
			}
			punto(r.gana);
			cartel.textContent = `K.O. · ${[a, b][r.gana].nombre}`;
			await esperar(800);
			if (terminado || cerrado) return;
		}
		terminar();
	})();
}

// 5 contra 5 en cadena: `duelos` = [{ a, b (peleadores), g1, pasos }] en orden.
export function animarEquipos(duelos, titulo, alCerrar) {
	document.querySelector(".mo-combate")?.remove();
	const quieto = window.matchMedia?.("(prefers-reduced-motion: reduce)").matches;
	const el = document.createElement("div");
	el.className = "mo-sorteo mo-combate";
	el.dataset.testid = "combate";
	el.setAttribute("role", "dialog");
	el.setAttribute("aria-label", "Combate simulado");
	el.innerHTML = `<div class="mo-so-caja"><h2>${esc(titulo)}</h2><p class="mo-so-cuenta" data-testid="combate-quedan"></p>
		<div class="mo-co-ring"></div><p class="mo-co-cartel" data-testid="combate-cartel"></p>
		<button class="mo-so-btn" data-testid="combate-cerrar">Saltar</button></div>`;
	document.body.appendChild(el);
	const $ = (q) => el.querySelector(q), boton = $(".mo-so-btn"), cartel = $(".mo-co-cartel");
	const quedan = [5, 5];
	const contar = () => { $(".mo-so-cuenta").textContent = `Quedan ${quedan[0]} - ${quedan[1]}`; };
	const poner = (v) => el.querySelectorAll(".mo-co-vida i").forEach((x, i) => { x.style.width = Math.max(0, v[i]) * 100 + "%"; });
	const mostrar = (d) => { $(".mo-co-ring").innerHTML = `${lado(d.a, 0)}<div class="mo-co-vs">VS</div>${lado(d.b, 1)}`; el.querySelectorAll(".mo-co-rounds").forEach((x) => x.remove()); };
	let terminado = false, cerrado = false;
	const terminar = () => {
		if (terminado) return;
		terminado = true;
		const u = duelos.at(-1), g = u.g1 ? 0 : 1;
		mostrar(u); poner(u.pasos.at(-1));
		quedan[0] = 5 - duelos.filter((d) => !d.g1).length; quedan[1] = 5 - duelos.filter((d) => d.g1).length; contar();
		$(`.l${g}`).classList.add("gana");
		cartel.textContent = `¡Ganó el equipo de ${[u.a, u.b][g].nombre}! Le quedaban ${quedan[g]}`;
		boton.textContent = "Seguir";
		boton.classList.add("listo");
	};
	boton.onclick = () => {
		if (!terminado) { terminar(); return; }
		cerrado = true; el.remove(); alCerrar?.();
	};
	boton.focus();
	const esperar = (ms) => new Promise((r) => setTimeout(r, ms));
	(async () => {
		for (const d of duelos) {
			mostrar(d); contar(); poner(d.pasos[0]); cartel.textContent = "";
			await esperar(500);
			if (terminado || cerrado) return;
			const salto = Math.max(1, Math.ceil(d.pasos.length / 12));
			for (let k = 0; k < d.pasos.length; k += salto) {
				poner(d.pasos[Math.min(d.pasos.length - 1, k + salto - 1)]);
				await esperar(quieto ? 30 : 100);
				if (terminado || cerrado) return;
			}
			quedan[d.g1 ? 1 : 0]--; contar();
			cartel.textContent = `K.O. · sigue ${(d.g1 ? d.a : d.b).nombre}`;
			await esperar(700);
			if (terminado || cerrado) return;
		}
		terminar();
	})();
}
