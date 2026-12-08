// screen.js -- MUGEN Online: márgenes sin negro y pantalla completa.
//
// El área de pelea es SIEMPRE 16:9 (FightAspect 16:9 en la configuración del motor),
// igual para todos los jugadores: así la cámara, los límites de pantalla y las
// distancias de combate no dependen del monitor de cada uno. El canvas se escala
// sin deformar (relación fija) y, si la ventana no es 16:9, los márgenes se rellenan
// con una extensión difuminada de la propia escena en lugar de franjas negras.
//
// Costo: una copia de 256x144 del fotograma unas 5 veces por segundo (GPU a GPU),
// y solo cuando hay márgenes visibles. Se puede desactivar con ?ambient=0.
"use strict";
(() => {
	const params = new URLSearchParams(location.search);
	const stage = document.getElementById("stage");
	const main = document.getElementById("ikemen-canvas");
	if (!stage || !main) return;

	// ---------- relleno ambiental de los márgenes ----------
	const AMB_W = 256, AMB_H = 144, INTERVAL_MS = 200;
	let ctx = null, bars = false, last = 0;
	if (params.get("ambient") !== "0") {
		const amb = document.createElement("canvas");
		amb.id = "mugen-ambient";
		amb.width = AMB_W;
		amb.height = AMB_H;
		amb.setAttribute("aria-hidden", "true");
		stage.insertBefore(amb, main);
		try {
			ctx = amb.getContext("2d", { alpha: false, desynchronized: true });
			ctx.fillStyle = "#000";
			ctx.fillRect(0, 0, AMB_W, AMB_H);
			ctx.filter = "blur(6px)";
		} catch (e) { ctx = null; }
	}

	function measure() {
		const r = main.getBoundingClientRect();
		bars = (window.innerWidth - r.width) > 6 || (window.innerHeight - r.height) > 6;
		document.documentElement.classList.toggle("mo-has-bars", bars);
	}
	window.addEventListener("resize", measure);
	document.addEventListener("fullscreenchange", measure);
	measure();

	// Lo llama el motor (system_js.go, SwapBuffers) justo después de dibujar cada
	// fotograma, en la misma tarea, que es cuando el contenido WebGL se puede copiar.
	window.__mugenAmbientFrame = function () {
		if (!ctx || !bars || document.hidden) return;
		const now = performance.now();
		if (now - last < INTERVAL_MS) return;
		last = now;
		try {
			// Algo más grande que el lienzo para que el difuminado no oscurezca los bordes.
			ctx.drawImage(main, -12, -7, AMB_W + 24, AMB_H + 14);
		} catch (e) { ctx = null; }
	};

	// ---------- pantalla completa ----------
	const fsSupported = !!document.documentElement.requestFullscreen;
	function toggleFullscreen() {
		try {
			if (document.fullscreenElement) {
				document.exitFullscreen().catch(() => {});
			} else if (fsSupported) {
				document.documentElement.requestFullscreen({ navigationUI: "hide" }).catch(() => {});
			}
		} catch (e) { /* no soportado */ }
	}
	window.__mugenToggleFullscreen = toggleFullscreen;

	if (fsSupported) {
		const btn = document.createElement("button");
		btn.id = "mugen-fs";
		btn.type = "button";
		btn.dataset.testid = "fullscreen-toggle";
		btn.title = "Pantalla completa";
		btn.setAttribute("aria-label", "Pantalla completa");
		btn.tabIndex = -1; // que nunca se quede con el foco del teclado del juego
		btn.innerHTML = '<svg viewBox="0 0 24 24" width="20" height="20" aria-hidden="true"><path class="enter" d="M4 9V4h5M20 9V4h-5M4 15v5h5M20 15v5h-5"/><path class="exit" d="M9 4v5H4M15 4v5h5M9 20v-5H4M15 20v-5h5"/></svg>';
		btn.addEventListener("click", (e) => { e.preventDefault(); toggleFullscreen(); btn.blur(); });
		stage.appendChild(btn);

		const sync = () => {
			const on = !!document.fullscreenElement;
			btn.classList.toggle("on", on);
			btn.title = on ? "Salir de pantalla completa" : "Pantalla completa";
			btn.setAttribute("aria-label", btn.title);
		};
		document.addEventListener("fullscreenchange", sync);
		sync();

		// Se muestra al mover el mouse y se oculta solo tras 2,5 s quieto.
		let idle = 0;
		const wake = () => {
			btn.classList.add("show");
			clearTimeout(idle);
			idle = setTimeout(() => btn.classList.remove("show"), 2500);
		};
		window.addEventListener("mousemove", wake, { passive: true });
		window.addEventListener("touchstart", wake, { passive: true });
	}
})();
