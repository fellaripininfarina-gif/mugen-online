// audio.js -- MUGEN-ONLINE: volumen por categoría. Preferencia local de cada
// jugador (localStorage), nunca se sincroniza en línea. Los valores se envían al
// motor con __mugenSetAudio solo cuando cambian (sin sondeo por cuadro).
"use strict";
(() => {
	const KEY = "mugen.audio";
	const CATS = [
		["master", "Maestro"], ["music", "Música"], ["sfx", "Efectos"],
		["voice", "Voces"], ["ui", "Interfaz"], ["amb", "Ambiente"],
	];
	const DEF = { master: 100, music: 80, sfx: 100, voice: 100, ui: 80, amb: 80 };
	const clamp = (v) => Math.max(0, Math.min(100, Math.round(+v || 0)));

	function load() {
		const p = { ...DEF, muted: false, prev: null };
		try {
			const s = JSON.parse(localStorage.getItem(KEY) || "null");
			if (s && typeof s === "object") {
				for (const [k] of CATS) if (k in s) p[k] = clamp(s[k]);
				p.muted = !!s.muted;
				if (s.prev && typeof s.prev === "object") {
					p.prev = {};
					for (const [k] of CATS) p.prev[k] = clamp(s.prev[k] ?? DEF[k]);
				}
			}
		} catch (e) { /* almacenamiento bloqueado o corrupto: valores por defecto */ }
		return p;
	}
	let P = load();

	function save() {
		try { localStorage.setItem(KEY, JSON.stringify(P)); } catch (e) { /* sin almacenamiento */ }
	}
	function apply() {
		const f = window.__mugenSetAudio;
		if (typeof f === "function") {
			try { f(P.master, P.music, P.sfx, P.voice, P.ui, P.amb); } catch (e) { /* motor no listo */ }
		}
		document.querySelectorAll("[data-audio-panel]").forEach(sync);
	}
	function set(k, v) {
		if (!(k in DEF)) return;
		P[k] = clamp(v);
		if (P.muted) { P.muted = false; P.prev = null; } // mover un control sale del silencio
		save(); apply();
	}
	function mute(on) {
		if (on === P.muted) return;
		if (on) {
			P.prev = {};
			for (const [k] of CATS) { P.prev[k] = P[k]; P[k] = 0; }
			P.muted = true;
		} else {
			const prev = P.prev || DEF;
			for (const [k] of CATS) P[k] = clamp(prev[k]);
			P.muted = false; P.prev = null;
		}
		save(); apply();
	}
	function reset() { P = { ...DEF, muted: false, prev: null }; save(); apply(); }

	function panelHTML() {
		const rows = CATS.map(([k, n]) => `<label class="mo-row mo-vol"><span>${n}</span>
			<input type="range" min="0" max="100" step="1" value="${P[k]}" data-audio="${k}" data-testid="vol-${k}" aria-label="Volumen ${n}">
			<output data-audio-out="${k}">${P[k]}%</output></label>`).join("");
		return `<div class="mo-audio" data-audio-panel>${rows}
		<div class="mo-inline"><label class="mo-mute"><input type="checkbox" data-audio-mute data-testid="vol-mute" ${P.muted ? "checked" : ""}> Silenciar todo</label>
		<button type="button" class="mo-btn ghost small" data-audio-reset data-testid="vol-reset">Restablecer</button></div></div>`;
	}
	function sync(panel) {
		for (const [k] of CATS) {
			const i = panel.querySelector(`[data-audio="${k}"]`), o = panel.querySelector(`[data-audio-out="${k}"]`);
			if (i && document.activeElement !== i) i.value = P[k];
			if (o) o.textContent = P[k] + "%";
		}
		const m = panel.querySelector("[data-audio-mute]");
		if (m) m.checked = P.muted;
	}

	// Delegación: un solo par de listeners para todos los paneles.
	document.addEventListener("input", (e) => {
		const k = e.target && e.target.dataset && e.target.dataset.audio;
		if (k) set(k, e.target.value);
	});
	document.addEventListener("change", (e) => {
		if (e.target && e.target.matches && e.target.matches("[data-audio-mute]")) mute(e.target.checked);
	});
	document.addEventListener("click", (e) => {
		const t = e.target && e.target.closest && e.target.closest("[data-audio-reset],[data-audio-toggle]");
		if (!t) return;
		if (t.hasAttribute("data-audio-reset")) reset();
		else toggleOverlay();
	});

	// Durante la pelea (lobby oculto): botón discreto que abre el mismo panel.
	let btn = null, box = null;
	function toggleOverlay(force) {
		if (!box) return;
		const open = force ?? box.hidden;
		box.hidden = !open;
		if (open) box.innerHTML = panelHTML();
	}
	function overlay() {
		if (btn) return;
		const st = document.createElement("style");
		st.textContent = `.mo-audio-btn{position:fixed;top:15px;right:60px;z-index:60;width:34px;height:34px;border-radius:50%;
			border:1px solid #c62828;background:rgba(10,10,12,.72);color:#eee;font:16px/1 sans-serif;cursor:pointer;opacity:.55}
			.mo-audio-btn:hover{opacity:1}
			.mo-audio-pop{position:fixed;top:56px;right:12px;z-index:60;width:min(320px,90vw);padding:10px 12px;border-radius:10px;
			background:rgba(14,14,18,.94);border:1px solid #c62828;color:#eee;font:13px system-ui,sans-serif}
			.mo-audio-pop .mo-row{display:flex;align-items:center;gap:8px;margin:4px 0}
			.mo-audio-pop .mo-row span{width:70px}.mo-audio-pop input[type=range]{flex:1;accent-color:#e53935}
			.mo-audio-pop output{width:40px;text-align:right}.mo-audio-pop .mo-inline{display:flex;justify-content:space-between;align-items:center;margin-top:6px}
			.mo-audio-pop button{background:none;border:1px solid #555;color:#eee;border-radius:6px;padding:4px 8px;cursor:pointer}`;
		document.head.appendChild(st);
		btn = document.createElement("button");
		btn.className = "mo-audio-btn"; btn.type = "button"; btn.title = "Sonido";
		btn.setAttribute("data-audio-toggle", ""); btn.setAttribute("data-testid", "fight-audio");
		btn.textContent = "🔊";
		box = document.createElement("div");
		box.className = "mo-audio-pop"; box.hidden = true;
		document.body.append(btn, box);
	}

	window.__mugenAudio = {
		get: () => ({ ...P }), set, mute, reset, apply, panelHTML, defaults: { ...DEF },
		// main.js lo llama al arrancar el motor.
		enFight: () => { overlay(); apply(); },
	};
})();
