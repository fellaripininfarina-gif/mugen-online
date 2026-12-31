// tierhud.js -- MUGEN Online: indicador de tier durante la pelea.
//
// Una ficha pequeña bajo las barras de cada jugador: tier, vida máxima, ataque y defensa, y debajo
// el nombre del personaje y su serie (los deja el torneo en window.__mugenPeleadores).
// El motor llama a window.__mugenTierHUD(lista) solo al empezar la pelea/ronda y cuando
// alguien cambia de forma (tiers.go), nunca por fotograma. Al subir o bajar de tier la
// ficha destella un instante, sin tapar la pelea. La barra de vida y la apariencia las
// dibuja el propio motor (la barra usa la nueva vida máxima).
"use strict";
(() => {
	const stage = document.getElementById("stage");
	const canvas = document.getElementById("ikemen-canvas");
	if (!stage || !canvas) return;
	const box = document.createElement("div");
	box.id = "mugen-tierhud";
	box.setAttribute("aria-live", "polite");
	stage.appendChild(box);
	const chips = new Map();
	const campoEl = document.createElement("div"); // nombre del campo y su serie, entre las dos barras
	campoEl.className = "mo-campo";
	campoEl.dataset.testid = "campo";
	campoEl.hidden = true;
	box.appendChild(campoEl);
	const esc = (t) => String(t).replace(/[&<>"]/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;" }[c]));
	let last = [];

	function place() {
		const r = canvas.getBoundingClientRect(), s = stage.getBoundingClientRect();
		box.style.left = (r.left - s.left) + "px";
		box.style.top = (r.top - s.top) + "px";
		box.style.width = r.width + "px";
		box.style.height = r.height + "px";
		box.style.fontSize = Math.max(9, Math.round(r.height / 60)) + "px";
	}
	window.addEventListener("resize", place);
	document.addEventListener("fullscreenchange", place);

	window.__mugenTierHUD = (list) => {
		place();
		last = Array.from(list || []);
		const campo = window.__mugenCampo;
		campoEl.hidden = !campo;
		if (campo) campoEl.innerHTML = `<b>${esc(campo.nombre)}</b>${campo.serie ? `<small>${esc(campo.serie)}</small>` : ""}`;
		const seen = new Set();
		for (const p of last) {
			if (!p.tier) continue; // tier pendiente: sin ficha
			seen.add(p.p);
			let el = chips.get(p.p);
			if (!el) {
				el = document.createElement("div");
				el.className = "mo-tierchip " + (p.p % 2 ? "left" : "right") + (p.p > 2 ? " second" : "");
				el.dataset.testid = "tierchip-" + p.p;
				box.appendChild(el);
				chips.set(p.p, el);
			}
			let quien = (window.__mugenPeleadores || {})[p.p];
			// pelea de equipos: el que está peleando (con el botón CAMBIO el puesto puede ser de otro)
			if (Array.isArray(quien)) quien = quien[window.__mugenTurnos?.orden?.[(p.p - 1) % 2]?.[p.m || 0] ?? p.m ?? 0];
			const prev = el.dataset.tier;
			el.dataset.tier = p.tier;
			el.className = el.className.replace(/\bt-\S+/g, "").trim() + " t-" + (quien?.z ? "Z" : p.tier);
			el.innerHTML = `<div><b>${quien?.z ? "Z" : p.tier === "S" ? "S" : "T" + p.tier}</b><span>${p.vida}</span><span>ATQ ${p.ataque}</span><span>DEF ${p.defensa}</span>${p.forma > 0 ? `<i>F${p.forma}</i>` : ""}${p.local ? `<i class="home" title="Localía: +30 de ataque y defensa">LOCAL</i>` : ""}</div>${quien ? `<small>${esc(quien.nombre)}${quien.serie ? " · " + esc(quien.serie) : ""}</small>` : ""}`;
			if (prev && prev !== p.tier) {
				el.classList.remove("up", "down");
				void el.offsetWidth; // reiniciar la animación
				el.classList.add(order(p.tier) < order(prev) ? "up" : "down");
			}
		}
		for (const [k, el] of chips) if (!seen.has(k)) { el.remove(); chips.delete(k); }
	};
	const ORDER = ["S", "1", "2", "3", "4", "5"];
	const order = (t) => ORDER.indexOf(t);
	window.__mugenTierHUDState = () => last;
})();
