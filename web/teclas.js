// MUGEN-ONLINE: teclas configurables por el jugador.
// Se guardan en localStorage (permanentes en este navegador) como
// { accion: KeyboardEvent.code } y main.js las pasa al motor como
// -teclas1 / -teclas2 (engine/src/keys_web_js.go las aplica sobre la config).
(function () {
	"use strict";
	const ACCIONES = [
		["up", "Arriba"], ["down", "Abajo"], ["left", "Izquierda"], ["right", "Derecha"],
		["x", "Puño débil (X)"], ["y", "Puño medio (Y)"], ["z", "Puño fuerte (Z)"],
		["a", "Patada débil (A)"], ["b", "Patada media (B)"], ["c", "Patada fuerte (C)"],
		["start", "Start / pausa"], ["d", "Botón D (transformarse)"], ["w", "Botón W"],
	];
	const DEFAULT = {
		1: { up: "ArrowUp", down: "ArrowDown", left: "ArrowLeft", right: "ArrowRight", a: "KeyZ", b: "KeyX", c: "KeyC", x: "KeyA", y: "KeyS", z: "KeyD", start: "Enter", d: "KeyQ", w: "KeyW" },
		2: { up: "KeyI", down: "KeyK", left: "KeyJ", right: "KeyL", a: "KeyF", b: "KeyG", c: "KeyH", x: "KeyR", y: "KeyT", z: "KeyY", start: "ShiftRight", d: "BracketLeft", w: "BracketRight" },
	};
	// Reservadas: Esc (menú/volver), F1-F12 (atajos del motor), Tab y teclas del sistema.
	const RESERVADAS = /^(Escape|F\d+|Tab|Meta(Left|Right)|ContextMenu|OSLeft|OSRight)$/;
	const KEY = (p) => "mugen.teclas.p" + p;

	function get(p) {
		let saved = {};
		try { saved = JSON.parse(localStorage.getItem(KEY(p)) || "{}") || {}; } catch (e) { /* ignore */ }
		return Object.assign({}, DEFAULT[p], saved);
	}
	function set(p, accion, code) {
		if (!DEFAULT[p] || !(accion in DEFAULT[p])) return false;
		if (!code || RESERVADAS.test(code)) return false;
		const cur = get(p);
		// Si otra acción del mismo jugador usaba esa tecla, se intercambian.
		for (const [k, v] of Object.entries(cur)) if (v === code && k !== accion) cur[k] = cur[accion];
		cur[accion] = code;
		try { localStorage.setItem(KEY(p), JSON.stringify(cur)); } catch (e) { return false; }
		return true;
	}
	function reset(p) { try { localStorage.removeItem(KEY(p)); } catch (e) { /* ignore */ } }
	function nombre(code) {
		if (!code) return "—";
		const fijos = { ArrowUp: "↑", ArrowDown: "↓", ArrowLeft: "←", ArrowRight: "→", Enter: "Enter", Space: "Espacio", ShiftLeft: "Shift izq.", ShiftRight: "Shift der.", ControlLeft: "Ctrl izq.", ControlRight: "Ctrl der.", AltLeft: "Alt izq.", AltRight: "Alt der.", Backspace: "Retroceso", BracketLeft: "[", BracketRight: "]", Semicolon: ";", Quote: "'", Comma: ",", Period: ".", Slash: "/", Backslash: "\\", Minus: "-", Equal: "=", Backquote: "`" };
		if (fijos[code]) return fijos[code];
		let m = /^Key([A-Z])$/.exec(code); if (m) return m[1];
		m = /^Digit(\d)$/.exec(code); if (m) return m[1];
		m = /^Numpad(.+)$/.exec(code); if (m) return "Num " + m[1];
		return code;
	}
	// Teclas repetidas entre jugadores (en local, los dos comparten teclado)
	function conflictos() {
		const a = get(1), b = get(2), out = [];
		for (const [k, v] of Object.entries(a)) for (const [k2, v2] of Object.entries(b)) if (v === v2) out.push([k, k2, v]);
		return out;
	}
	function argv() {
		const out = [];
		for (const p of [1, 2]) {
			out.push("-teclas" + p, Object.entries(get(p)).map(([k, v]) => k + "=" + v).join(","));
		}
		return out;
	}
	globalThis.__mugenTeclas = { ACCIONES, DEFAULT, RESERVADAS, get, set, reset, nombre, conflictos, argv };
})();
