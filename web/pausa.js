// MUGEN-ONLINE: con la pelea en curso, Esc abre un cuadro modal con los controles del teclado.
// La pelea se pausa sola mientras está abierto (salvo online, donde los dos jugadores van sincronizados y no se puede
// pausar a uno solo) y las teclas nuevas se aplican en el momento. Esc otra vez (o "Volver a la pelea") la reanuda.
// Depende de teclas.js y de los ganchos __mugenAplicarTeclas / __mugenPausa que expone el motor (keys_web_js.go).
(function () {
	"use strict";
	let abierto = false, esperando = null, pausada = false, root = null, dejaPasar = false;
	const T = () => globalThis.__mugenTeclas;
	const esTactil = () => !!(window.matchMedia && window.matchMedia("(pointer: coarse)").matches);
	const esc = (s) => String(s).replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" }[c]));

	const CSS = `
#mo-pausa{position:fixed;inset:0;z-index:100000;display:flex;align-items:center;justify-content:center;background:rgba(4,6,10,.72);backdrop-filter:blur(3px);font:15px/1.4 system-ui,sans-serif;color:#eef1f6}
#mo-pausa .box{width:min(520px,94vw);max-height:92vh;overflow:auto;background:#0d121b;border:1px solid #2b3446;border-radius:10px;padding:18px 20px;box-shadow:0 20px 60px rgba(0,0,0,.6)}
#mo-pausa h2{margin:0 0 2px;font-size:20px;letter-spacing:.04em}
#mo-pausa .sub{margin:0 0 12px;color:#9aa5b8;font-size:13px}
#mo-pausa .aviso{margin:0 0 12px;padding:8px 10px;border-radius:6px;background:#3a2a10;color:#f3c775;font-size:13px}
#mo-pausa .grid{display:grid;grid-template-columns:1fr 1fr;gap:6px 14px}
#mo-pausa .fila{display:flex;align-items:center;justify-content:space-between;gap:8px;padding:3px 0;border-bottom:1px solid #1b2331}
#mo-pausa .fila span{font-size:13px;color:#c9d1df}
#mo-pausa button{font:inherit;cursor:pointer;border-radius:6px;border:1px solid #33405a;background:#161d2b;color:#eef1f6;padding:5px 10px}
#mo-pausa button:hover{background:#1e2840}
#mo-pausa button:focus-visible{outline:2px solid #e63950;outline-offset:1px}
#mo-pausa .tecla{min-width:64px;text-align:center;font-weight:700}
#mo-pausa .tecla.espera{border-color:#e63950;color:#ff8a98;animation:mo-pp 1s infinite}
#mo-pausa .acciones{display:flex;flex-wrap:wrap;gap:8px;margin-top:14px}
#mo-pausa .primario{background:#e63950;border-color:#e63950;color:#fff;font-weight:700}
#mo-pausa .primario:hover{background:#f04a60}
#mo-pausa .peligro{margin-left:auto;color:#ff8a98}
@keyframes mo-pp{50%{opacity:.55}}
@media (max-width:480px){#mo-pausa .grid{grid-template-columns:1fr}}
@media (prefers-reduced-motion:reduce){#mo-pausa .tecla.espera{animation:none}}`;

	function pintar() {
		const t = T(), keys = t.get(1);
		const filas = t.ACCIONES.map(([k, label]) => {
			const w = esperando === k;
			return `<div class="fila"><span>${esc(label)}</span><button class="tecla ${w ? "espera" : ""}" data-k="${k}" data-testid="pausa-key-${k}">${w ? "Apretá una tecla…" : esc(t.nombre(keys[k]))}</button></div>`;
		}).join("");
		const aviso = pausada ? "" : `<p class="aviso" data-testid="pausa-aviso">En una pelea online no se puede pausar: la pelea sigue mientras cambiás las teclas.</p>`;
		root.innerHTML = `<div class="box" role="dialog" aria-modal="true" aria-labelledby="mo-pp-t">
		<h2 id="mo-pp-t">Controles${pausada ? " · pelea en pausa" : ""}</h2>
		<p class="sub">Hacé clic en una acción y apretá la tecla nueva: se aplica al instante y se guarda. Esc vuelve a la pelea.</p>
		${aviso}<div class="grid">${filas}</div>
		<div class="acciones"><button data-a="reset" data-testid="pausa-reset">Restaurar teclas</button>
		<button class="primario" data-a="volver" data-testid="pausa-volver">Volver a la pelea</button>
		<button class="peligro" data-a="salir" data-testid="pausa-salir">Salir de la pelea</button></div></div>`;
		const f = root.querySelector(esperando ? `[data-k="${esperando}"]` : '[data-a="volver"]');
		if (f) f.focus();
	}
	function aplicar() {
		const t = T();
		if (typeof globalThis.__mugenAplicarTeclas === "function") globalThis.__mugenAplicarTeclas(1, Object.entries(t.get(1)).map(([k, v]) => k + "=" + v).join(","));
	}
	function abrir() {
		if (abierto) return;
		abierto = true; esperando = null;
		pausada = typeof globalThis.__mugenPausa === "function" ? !!globalThis.__mugenPausa(true) : false;
		if (!document.getElementById("mo-pausa-css")) { const st = document.createElement("style"); st.id = "mo-pausa-css"; st.textContent = CSS; document.head.appendChild(st); }
		root = document.createElement("div"); root.id = "mo-pausa"; root.setAttribute("data-testid", "pausa");
		document.body.appendChild(root);
		root.addEventListener("click", (e) => {
			const b = e.target.closest("button"); if (!b) return;
			if (b.dataset.k) { esperando = esperando === b.dataset.k ? null : b.dataset.k; pintar(); }
			else if (b.dataset.a === "reset") { T().reset(1); esperando = null; aplicar(); pintar(); }
			else if (b.dataset.a === "volver") cerrar();
			else if (b.dataset.a === "salir") salir();
		});
		pintar();
	}
	function cerrar() {
		if (!abierto) return;
		abierto = false; esperando = null;
		if (root) { root.remove(); root = null; }
		if (pausada && typeof globalThis.__mugenPausa === "function") globalThis.__mugenPausa(false);
		pausada = false;
	}
	// "Salir de la pelea": se le entrega al motor el Esc que veníamos reteniendo (hace lo de siempre).
	function salir() {
		cerrar();
		dejaPasar = true;
		for (const type of ["keydown", "keyup"]) window.dispatchEvent(new KeyboardEvent(type, { code: "Escape", key: "Escape", bubbles: true, cancelable: true }));
		dejaPasar = false;
	}

	window.addEventListener("keydown", (e) => {
		if (dejaPasar) return;
		if (abierto) {
			// con el cuadro abierto, ninguna tecla llega al motor
			e.preventDefault(); e.stopImmediatePropagation();
			if (e.code === "Escape") { if (esperando) { esperando = null; pintar(); } else cerrar(); return; }
			if (esperando) {
				if (T().RESERVADAS.test(e.code)) return;
				T().set(1, esperando, e.code); esperando = null; aplicar(); pintar();
			} else if ((e.code === "Tab") && root) {
				const bs = [...root.querySelectorAll("button")], i = bs.indexOf(document.activeElement);
				e.preventDefault(); bs[(i + (e.shiftKey ? -1 : 1) + bs.length) % bs.length].focus();
			} else if (e.code === "Enter" || e.code === "Space") {
				const a = document.activeElement; if (a && a.tagName === "BUTTON") a.click();
			}
			return;
		}
		if (e.code !== "Escape" || e.ctrlKey || e.altKey || e.repeat) return;
		if (!window.__mugenEnPelea || esTactil()) return;
		e.preventDefault(); e.stopImmediatePropagation();
		abrir();
	}, true);
	// el Esc retenido tampoco debe llegar al motor al soltarlo
	window.addEventListener("keyup", (e) => {
		if (dejaPasar) return;
		if (e.code === "Escape" && (abierto || window.__mugenEnPelea)) { e.stopImmediatePropagation(); }
	}, true);
	window.addEventListener("blur", () => { /* se mantiene abierto: la pausa no depende del foco */ });
	globalThis.__mugenPausaCerrar = cerrar;
})();
