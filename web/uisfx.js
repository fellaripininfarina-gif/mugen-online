// uisfx.js -- sonidos del menú y los botones. Se generan con Web Audio (sin archivos, sin derechos de nadie).
// El volumen sale de la barra "Interfaz" (por el Maestro) de Configuración; si está en silencio, no suena nada.
"use strict";
(() => {
	let ctx = null, last = 0;
	const vol = () => {
		try {
			const p = window.__mugenAudio && window.__mugenAudio.get();
			if (!p) return 0.6;
			return p.muted ? 0 : (p.master / 100) * (p.ui / 100);
		} catch { return 0.6; }
	};
	const ac = () => {
		if (!ctx) { const C = window.AudioContext || window.webkitAudioContext; if (!C) return null; try { ctx = new C(); } catch { return null; } }
		if (ctx.state === "suspended") ctx.resume().catch(() => {});
		return ctx;
	};
	// una nota: tipo de onda, frecuencia (puede deslizarse a f2), duración, volumen, retraso
	const nota = (c, tipo, f, f2, dur, v, at = 0) => {
		const t = c.currentTime + at, o = c.createOscillator(), g = c.createGain();
		o.type = tipo; o.frequency.setValueAtTime(f, t);
		if (f2) o.frequency.exponentialRampToValueAtTime(f2, t + dur);
		g.gain.setValueAtTime(0.0001, t);
		g.gain.exponentialRampToValueAtTime(Math.max(0.0002, v), t + 0.008);
		g.gain.exponentialRampToValueAtTime(0.0001, t + dur);
		o.connect(g); g.connect(c.destination); o.start(t); o.stop(t + dur + 0.02);
	};
	const SONIDOS = {
		hover: (c, v) => nota(c, "sine", 880, 1040, 0.05, 0.05 * v),
		click: (c, v) => { nota(c, "square", 520, 780, 0.07, 0.07 * v); nota(c, "triangle", 1040, 1300, 0.05, 0.05 * v, 0.02); },
		atras: (c, v) => { nota(c, "square", 560, 330, 0.09, 0.07 * v); },
		ok: (c, v) => { nota(c, "square", 523, 0, 0.09, 0.07 * v); nota(c, "square", 784, 0, 0.14, 0.07 * v, 0.08); },
		listo: (c, v) => { nota(c, "triangle", 660, 0, 0.08, 0.09 * v); nota(c, "triangle", 880, 0, 0.08, 0.09 * v, 0.07); nota(c, "triangle", 1320, 0, 0.16, 0.09 * v, 0.14); },
		error: (c, v) => { nota(c, "sawtooth", 200, 120, 0.18, 0.07 * v); nota(c, "sawtooth", 150, 90, 0.18, 0.06 * v, 0.1); },
		aviso: (c, v) => { nota(c, "sine", 700, 0, 0.1, 0.07 * v); nota(c, "sine", 940, 0, 0.14, 0.07 * v, 0.09); },
		liberado: (c, v) => { [523, 659, 784, 1047, 1319].forEach((f, i) => nota(c, "triangle", f, 0, 0.22, 0.1 * v, i * 0.09)); nota(c, "sine", 130, 260, 0.5, 0.12 * v); },
	};
	function play(nombre) {
		const v = vol();
		if (v <= 0 || !SONIDOS[nombre]) return;
		const c = ac();
		if (c) SONIDOS[nombre](c, v);
	}
	window.__mugenUiSfx = { play };

	const SALIDA = /^(leave|back|hist-libro|hist-intro-volver|hist-reintentar-no|cancel|close)/;
	const OK = /^(start|create|join|ready|hist-confirmar|hist-combatir|save)/;
	// clic: según el botón suena distinto
	document.addEventListener("click", (e) => {
		const b = e.target.closest && e.target.closest("[data-go],[data-act],[data-av],.mo-btn,.mo-card");
		if (!b || b.disabled) return;
		const a = b.dataset.act || "";
		if (a === "locked" || a === "fuerte") return play("error");
		if (a === "ready") return play("listo");
		if (b.dataset.go === "menu" || SALIDA.test(a) || /volver|salir/i.test(b.textContent || "") && b.classList.contains("ghost")) return play("atras");
		if (OK.test(a)) return play("ok");
		play("click");
	}, true);
	// pasar el mouse por encima: tic suave (con freno para que no sea una ametralladora)
	let ultimo = null;
	document.addEventListener("mouseover", (e) => {
		const b = e.target.closest && e.target.closest(".mo-btn,.mo-card,.mo-char,.mo-slot,[data-go],[data-act]");
		if (!b || b === ultimo || b.disabled) return;
		ultimo = b;
		const now = performance.now();
		if (now - last < 45) return;
		last = now; play("hover");
	}, true);
	// avisos y cartel de liberado: se detectan cuando aparecen en pantalla
	const visto = {}; // cada render vuelve a pintar el cartel: que no se repita el sonido
	const una = (k, ms, f) => { const n = performance.now(); if (visto[k] && n - visto[k] < ms) return; visto[k] = n; f(); };
	const mo = new MutationObserver((ms) => {
		for (const m of ms) for (const n of m.addedNodes) {
			if (n.nodeType !== 1) continue;
			if (n.matches && n.matches("[data-testid=hist-liberado]") || n.querySelector && n.querySelector("[data-testid=hist-liberado]")) { una("lib", 6000, () => play("liberado")); return; }
			if (n.matches && n.matches(".mo-toast") || n.querySelector && n.querySelector(".mo-toast")) { una("toast", 2500, () => play("aviso")); return; }
		}
	});
	const iniciar = () => { const r = document.getElementById("lobby-root") || document.body; mo.observe(r, { childList: true, subtree: true }); };
	if (document.body) iniciar(); else document.addEventListener("DOMContentLoaded", iniciar);
})();
